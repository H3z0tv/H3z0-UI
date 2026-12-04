-- Action bar arrangement through the game's own Edit Mode (0.4.6, owner 2026-11-15: "the layout tab is basically pointless if it doesnt
-- work properly.... NEED to fix that ASAP"; "it shouldnt change what people have set for their positions").
--
-- Stormcall never moves or sizes a game bar (B.ARRANGE stays false: that was the Edit Mode taint). The Layout tab's choices are written
-- into an Edit Mode layout instead, through the game's layout API (C_EditMode), and the game lays the bars out itself:
--   * only the settings of the bars set to a Stormcall arrangement change: orientation, rows, icon size, padding. Every bar's position
--     (anchor) and every other Edit Mode system stay exactly as they were; a bar left on "Game's own" is not touched at all
--   * on one of the game's preset layouts (which cannot be changed) a copy named "Stormcall" is made and made active
--   * Apply saves, keeps a copy of the layouts as they were (Undo), and reloads the interface so the game applies the layout through its
--     own login path. Never in combat, never while Edit Mode is open
--   * Copy code: the same layout as an Edit Mode import string (Edit Mode > Import), for anyone who would rather paste it themselves
local SC = H3z0UI_SB
local U = SC.U
local B = SC.Bars
local EW = {}
SC.BarsEditMode = EW

-- Stormcall's bar ids -> Edit Mode's ActionBar system index (Enum.EditModeActionBarSystemIndices, read live 2026-11-15)
EW.INDEX = { main = 1, bl = 2, br = 3, r1 = 4, r2 = 5, b5 = 6, b6 = 7, b7 = 8 }
-- Edit Mode's setting numbers (Enum.EditModeActionBarSetting, read live 2026-11-15); the enum wins when the client has it
local function setting(name, fallback)
  local e = rawget(_G, "Enum") and Enum.EditModeActionBarSetting
  local v = e and e[name]
  return type(v) == "number" and v or fallback
end
EW.BASE = 45          -- the game's action button at 100% icon size
EW.NAME = "H3z0 UI"

-- What Edit Mode can draw for a Stormcall arrangement (12 buttons; Edit Mode has 1 to 4 rows, and a vertical bar's rows are columns).
-- per = buttons per line, vert = columns fill down. Returns orientation (0/1), rows, and the arrangement as it will look.
function EW.Grid(per, vert)
  per = math.max(1, math.min(12, math.floor(tonumber(per) or 12)))
  local lines = math.ceil(12 / per)
  local orient, rows
  if lines <= 4 then orient, rows = vert and 1 or 0, lines
  else orient, rows = vert and 0 or 1, math.max(1, math.min(4, per)) end   -- 2 across x 6 down is a 2-column vertical bar
  -- what it looks like: buttons across x down
  local across, down
  local each = math.ceil(12 / rows)
  if orient == 0 then across, down = each, rows else across, down = rows, each end
  return orient, rows, across, down
end
-- Button size in pixels -> Edit Mode's icon size step (0 = 50% ... 15 = 200%) and the size that step draws.
function EW.Size(px)
  px = tonumber(px) or 44
  local pct = px / EW.BASE * 100
  local step = math.max(0, math.min(15, math.floor((pct - 50) / 10 + 0.5)))
  return step, EW.BASE * (50 + 10 * step) / 100
end
function EW.Padding(px) return math.max(2, math.min(10, math.floor((tonumber(px) or 2) + 0.5))) end

local function inCombat() return U.Readable(U.Safe(InCombatLockdown)) == true end
local function editModeOpen()
  local em = rawget(_G, "EditModeManagerFrame")
  if type(em) ~= "table" or not em.IsShown then return false end
  local ok, v = pcall(em.IsShown, em)
  return ok and not U.IsSecret(v) and v == true
end
local function copy(t, seen)
  if type(t) ~= "table" then return t end
  seen = seen or {}
  if seen[t] then return seen[t] end
  local o = {}; seen[t] = o
  for k, v in pairs(t) do o[copy(k, seen)] = copy(v, seen) end
  return o
end
EW.Copy = copy

-- The game's layouts now: { layouts = {...}, activeLayout = n }, and how many presets come before the stored ones in that numbering.
function EW:Read()
  if not (C_EditMode and C_EditMode.GetLayouts) then return nil, "this client has no Edit Mode layouts" end
  local ok, info = pcall(C_EditMode.GetLayouts)
  if not ok or type(info) ~= "table" or type(info.layouts) ~= "table" then return nil, "the game did not hand over its layouts" end
  local presets, presetList = 0, nil
  local EML = rawget(_G, "EditModePresetLayoutManager")
  if type(EML) == "table" and type(EML.GetCopyOfPresetLayouts) == "function" then
    local okp, pl = pcall(EML.GetCopyOfPresetLayouts, EML)
    if okp and type(pl) == "table" then presets, presetList = #pl, pl end
  end
  local active = U.Num(info.activeLayout)
  if not active then return nil, "the game's active layout could not be read" end
  return info, nil, presets, presetList, active
end

local function findBar(layout, idx)
  local sysAB = (rawget(_G, "Enum") and Enum.EditModeSystem and Enum.EditModeSystem.ActionBar) or 0
  for _, s in ipairs(layout.systems or {}) do
    if s.system == sysAB and s.systemIndex == idx then return s end
  end
end
local function put(sys, id, value)
  sys.settings = sys.settings or {}
  for _, st in ipairs(sys.settings) do if st.setting == id then st.value = value return end end
  table.insert(sys.settings, { setting = id, value = value })
end
local function get(sys, id) for _, st in ipairs(sys and sys.settings or {}) do if st.setting == id then return st.value end end end

-- What each bar set to a Stormcall arrangement should read in Edit Mode: { id, idx, name, orient, rows, size, pad, across, down }
function EW:Wanted()
  local out = {}
  for _, def in ipairs(B.BARS) do
    local idx = EW.INDEX[def.id]
    if idx and B:Get("layout", def.id) == "custom" then
      local orient, rows, across, down = EW.Grid(B:Get("perLine", def.id), B:Get("orient", def.id) == "v")
      local size = EW.Size(B:Get("btnSize", def.id))
      out[#out + 1] = { id = def.id, idx = idx, name = def.name, orient = orient, rows = rows, size = size, pad = EW.Padding(B:Get("spacing", def.id)), across = across, down = down }
    end
  end
  return out
end

-- The bars whose Edit Mode settings differ from what the Layout tab says (reads only). nil, why when the layouts cannot be read.
function EW:Differs()
  local info, why, presets, _, active = EW:Read()
  if not info then return nil, why end
  local want = EW:Wanted()
  local cur = active > presets and info.layouts[active - presets] or nil
  local out = {}
  for _, w in ipairs(want) do
    local sys = cur and findBar(cur, w.idx)
    if not sys or get(sys, setting("Orientation", 0)) ~= w.orient or get(sys, setting("NumRows", 1)) ~= w.rows
      or get(sys, setting("IconSize", 3)) ~= w.size or get(sys, setting("IconPadding", 4)) ~= w.pad then
      out[#out + 1] = w.name
    end
  end
  return out, nil, cur and cur.layoutName or nil
end

-- Build the layouts with the Layout tab's arrangement in (nothing saved). Returns info (the whole set, active set), the layout written,
-- and whether a new layout was made; or nil, why.
function EW:Build()
  local info, why, presets, presetList, active = EW:Read()
  if not info then return nil, why end
  local out = copy(info)
  local made = false
  local layout
  if active <= presets then
    -- a preset is active: a copy of it, named Stormcall (or Stormcall 2 ...), becomes the active layout
    local base = presetList and presetList[active]
    if type(base) ~= "table" then return nil, "the game's preset layout could not be read" end
    local taken = {}
    for _, l in ipairs(out.layouts) do taken[tostring(l.layoutName)] = true end
    local name, n = EW.NAME, 1
    while taken[name] do n = n + 1; name = EW.NAME .. " " .. n end
    local lt = (rawget(_G, "Enum") and Enum.EditModeLayoutType and Enum.EditModeLayoutType.Account) or 1
    layout = { layoutName = name, layoutType = lt, systems = copy(base.systems or {}) }
    table.insert(out.layouts, layout)
    out.activeLayout = presets + #out.layouts
    made = true
  else
    layout = out.layouts[active - presets]
    if type(layout) ~= "table" then return nil, "the game's active layout could not be found" end
  end
  local wrote = {}
  for _, w in ipairs(EW:Wanted()) do
    local sys = findBar(layout, w.idx)
    if sys then
      put(sys, setting("Orientation", 0), w.orient)
      put(sys, setting("NumRows", 1), w.rows)
      put(sys, setting("IconSize", 3), w.size)
      put(sys, setting("IconPadding", 4), w.pad)
      wrote[#wrote + 1] = string.format("%s %dx%d", w.name, w.across, w.down)
    end
  end
  return out, layout, made, wrote
end

-- The layout as an Edit Mode import string (nothing saved).
function EW:Code()
  local out, layout = EW:Build()
  if not out then return nil, layout end
  if not (C_EditMode and C_EditMode.ConvertLayoutInfoToString) then return nil, "this client cannot export a layout" end
  local ok, s = pcall(C_EditMode.ConvertLayoutInfoToString, layout)
  if not ok or type(s) ~= "string" then return nil, "the game could not export the layout" end
  return s
end

local function store() return SC.BarsEditStore() end

-- Save the arrangement into Edit Mode and reload so the game applies it. Returns true, or false and why (nothing changed).
function EW:Apply(noReload)
  if inCombat() then return false, "Not in combat: try again when the fight is over." end
  if editModeOpen() then return false, "Close the game's Edit Mode first." end
  if #EW:Wanted() == 0 then return false, "No bar is set to a H3z0 UI arrangement (every bar is on Game's own)." end
  local before, why = EW:Read()
  if not before then return false, "Edit Mode: " .. tostring(why) end
  local out, layout, made, wrote = EW:Build()
  if not out then return false, "Edit Mode: " .. tostring(layout) end
  if made and C_EditMode.IsValidLayoutName then
    local okn, valid = pcall(C_EditMode.IsValidLayoutName, layout.layoutName)
    if okn and valid == false then return false, "Edit Mode would not take the name '" .. layout.layoutName .. "'." end
  end
  local db = store()
  db.barsEditBackup = { at = time and time() or 0, info = copy(before) }
  local ok, err = pcall(C_EditMode.SaveLayouts, out)
  if not ok then db.barsEditBackup = nil; return false, "Edit Mode refused the layout: " .. tostring(err) end
  if C_EditMode.SetActiveLayout then pcall(C_EditMode.SetActiveLayout, out.activeLayout) end
  db.barsEditApplied = { at = time and time() or 0, layout = layout.layoutName, made = made, wrote = wrote, verify = true }
  EW.last = db.barsEditApplied
  if not noReload and ReloadUI then ReloadUI() end
  return true
end

-- Put the layouts back as they were before the last Apply.
function EW:Undo(noReload)
  if inCombat() then return false, "Not in combat: try again when the fight is over." end
  if editModeOpen() then return false, "Close the game's Edit Mode first." end
  local db = store()
  local bk = db.barsEditBackup
  if not (bk and type(bk.info) == "table") then return false, "There is nothing to undo." end
  local ok, err = pcall(C_EditMode.SaveLayouts, copy(bk.info))
  if not ok then return false, "Edit Mode refused the old layout: " .. tostring(err) end
  if C_EditMode.SetActiveLayout and bk.info.activeLayout then pcall(C_EditMode.SetActiveLayout, bk.info.activeLayout) end
  db.barsEditBackup = nil
  db.barsEditApplied = { at = time and time() or 0, undone = true }
  EW.last = db.barsEditApplied
  if not noReload and ReloadUI then ReloadUI() end
  return true
end
function EW:CanUndo() local db = SC.BarsEditStore(); return db and db.barsEditBackup and type(db.barsEditBackup.info) == "table" or false end

-- After the reload: did the game take it? (reads only; the result is shown on the Layout tab and in /h3z0ui probe)
function EW:Verify()
  local db = SC.BarsEditStore()
  local a = db and db.barsEditApplied
  if not (a and a.verify) then return end
  local diff = EW:Differs()
  a.verify = nil
  a.checked = diff and (#diff == 0 and "ok" or ("differs: " .. table.concat(diff, ", "))) or "not read"
  EW.last = a
end
SC:OnReady(function() if C_Timer and C_Timer.After then C_Timer.After(3, function() EW:Verify() end) else EW:Verify() end end)

function EW:ProbeLine()
  local a = EW.last or (SC.BarsEditStore().barsEditApplied)
  local diff, why, name = EW:Differs()
  return string.format("bars editmode: %d bars set to a H3z0 UI arrangement, active layout %s, differ: %s | last apply: %s",
    #EW:Wanted(), tostring(name or "a preset"), diff and (#diff == 0 and "none" or table.concat(diff, ", ")) or ("unread (" .. tostring(why) .. ")"),
    a and ((a.undone and "undone") or (tostring(a.layout) .. (a.made and " (new)" or "") .. " " .. tostring(a.checked or "pending"))) or "never")
end

-- One-time restore after an update (owner 2026-11-15: "we did NOT want people to have to redo setup every time they do an update").
-- Someone whose Stormcall arrangement is not in their Edit Mode layout (it was laid out by Stormcall itself before 0.4.1, or never
-- applied) is asked once, after login, out of combat. Yes = Apply (saved in Edit Mode, reload). Not now = never asked again; the Layout
-- tab still says what is not applied. Someone who applied before and changed Edit Mode since is not asked: their Edit Mode is theirs.
function EW:OfferRestore()
    local db = SC.BarsEditStore()
  if db.barsEditOffered or db.barsEditApplied then return "done" end
  if inCombat() or editModeOpen() then return "later" end
  if #EW:Wanted() == 0 then return "none" end
  local diff = EW:Differs()
  if not diff then return "unread" end
  db.barsEditOffered = true
  if #diff == 0 then return "same" end
  local list = table.concat(diff, ", ")
  if SC.Print then SC:Print("Your H3z0 UI bar layout (" .. list .. ") is not in the game's Edit Mode yet. Bars > Layout > Apply and reload puts it there.") end
  if StaticPopupDialogs and StaticPopup_Show then
    StaticPopupDialogs.H3Z0UI_SB_BARS_RESTORE = StaticPopupDialogs.H3Z0UI_SB_BARS_RESTORE or {
      text = "H3z0UISB: your action bar layout (%s) is not in the game's Edit Mode yet.\n\nPut it back now? The interface reloads. Your bars keep their places.",
      button1 = "Restore and reload", button2 = "Not now",
      OnAccept = function() local ok, why = EW:Apply() if not ok and why and SC.Print then SC:Print(why) end end,
      timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
    }
    StaticPopup_Show("H3Z0UI_SB_BARS_RESTORE", list)
  end
  return "asked"
end
local function offer()
  local r = EW:OfferRestore()
  if r == "later" and C_Timer and C_Timer.After then C_Timer.After(15, offer) end
end
SC:OnReady(function() if C_Timer and C_Timer.After then C_Timer.After(6, offer) else offer() end end)
