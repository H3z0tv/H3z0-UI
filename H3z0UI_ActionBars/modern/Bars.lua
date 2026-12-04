-- Stormcall Action Bars: an optional, OFF-by-default skin and arrangement for the game's own action buttons.
--
-- It restyles Blizzard's buttons (the "Stormcall Precision" look, in the V11 Stormlight material: a void well, the cropped
-- icon in the Precision chamfer, a 1-unit slate rim, stormlight for a proc, ink for a cooldown) and lets each bar be moved, scaled,
-- faded and given a panel. The buttons stay Blizzard's protected buttons, so keybindings, macros,
-- tooltips, dragging, paging and casting are exactly the game's. Stormcall never presses, casts,
-- targets or binds anything here. Every visual is a separate, switchable layer; switching the module
-- off puts the game's own look and place back.
--
-- State is mirrored from what the button already shows (the icon tint the game sets for range and
-- resource, the checked and equipped marks, the spell-alert glow); no state is read that the client
-- does not hand out. Nothing that touches a protected frame happens in combat: a change asked for in
-- combat waits until combat ends. (Opacity is not protected, so fading works in combat.)
--
-- Settings: account-wide defaults, per-bar settings, and per-character overrides (a "this character
-- only" switch on the page). Position, scale and lock are Stormcall's Layout (Edit layout).
--
-- /h3z0ui bars            status          /h3z0ui bars on|off          /h3z0ui bars set <key> <value>
-- /h3z0ui bars panel on|off              /h3z0ui bars probe           /h3z0ui bars reset [bar]

local SC = H3z0UI_SB
local U = SC.U
local K = SC.Kit

local B = {}
SC.Bars = B

-- Our per-button state lives here, not in fields written into the game's button tables (anything an addon
-- leaves on a protected frame is a way to taint the game's own code, which runs on these buttons in combat).
local SKINS = setmetatable({}, { __mode = "k" })
B.SHAPES = (SC.Stormlight and SC.Stormlight.SHAPES) or { chamfer = { tex = "", marks = true } }   -- the button shapes (Light.lua)
B.skins = SKINS

-- The game's bars, as this client names them (confirmed by /h3z0ui probebars on Forever 1.60.1).
B.BARS = {
  { id = "main", name = "Main bar", bar = "MainActionBar", prefix = "ActionButton" },
  { id = "bl", name = "Bottom left", bar = "MultiBarBottomLeft", prefix = "MultiBarBottomLeftButton" },
  { id = "br", name = "Bottom right", bar = "MultiBarBottomRight", prefix = "MultiBarBottomRightButton" },
  { id = "r1", name = "Right", bar = "MultiBarRight", prefix = "MultiBarRightButton" },
  { id = "r2", name = "Right 2", bar = "MultiBarLeft", prefix = "MultiBarLeftButton" },
  { id = "b5", name = "Bar 5", bar = "MultiBar5", prefix = "MultiBar5Button" },
  { id = "b6", name = "Bar 6", bar = "MultiBar6", prefix = "MultiBar6Button" },
  { id = "b7", name = "Bar 7", bar = "MultiBar7", prefix = "MultiBar7Button" },
}
-- The experience bar is its own element: moved and scaled on its own, never tied to a bar's arrangement.
B.XP = { id = "xp", name = "Experience bar", bar = "StatusTrackingBarManager" }

-- The settings a single bar can have of its own; everything else is account-wide.
B.perBar = { skin = true, marks = true, marksEmpty = true, strip = true, proc = true, panel = true, panelAlpha = true, energyLine = true,
  crop = true, keySize = true, showKeys = true, keyAbbrev = true, countSize = true, showCount = true, macroSize = true, showMacro = true,
  cdNumbers = true, cdSize = true, fade = true, fadeAlpha = true, hideArt = true, hideFrame = true,
  layout = true, orient = true, perLine = true, btnSize = true, spacing = true,
  wellColor = true, wellAlpha = true, panelColor = true, bezelColor = true, keyColor = true, btnShape = true }

B.defaults = {
  enabled = false,         -- off until you turn it on
  -- V11 Stormlight: the defaults below are the new look (void well, slate rim, stormlight proc, no corner marks or strip by default).
  -- A value you saved yourself is kept exactly as it is; only settings you never changed follow the new defaults.
  skin = true,             -- the frame: void well, chamfered slate rim, the line between rim and picture
  marks = false,           -- the lit corner marks (stormlight spark, gold tick); off in V11 (only state lights the rim)
  marksEmpty = false,      -- ... also on empty slots (very quiet)
  strip = false,           -- the state strip under the picture; off in V11 (the rim carries the state)
  stripAlways = true,      -- keep the dark groove showing when there is no state
  proc = true,             -- our proc look (stormlight edge, sweep and halo)
  -- V10's default restored (docs/v11/TAINT_INVESTIGATION.md): the game's spell-alert frame is left alone unless you ask. V11 had made this
  -- true, so Refresh (which runs inside the hooks on the game's buttons, in combat) set the alpha of Blizzard's pooled alert frames.
  -- A value you saved yourself is still kept (B:Get only falls back to this default when nothing is saved).
  hideBlizzProc = false,   -- hide the game's own spell-alert glow (ours replaces it)
  crop = 7,                -- icon crop, percent of each edge
  btnShape = "chamfer",    -- the buttons' shape (0.4.6): chamfer | bevel | square | rounded | circle | hex (SL.SHAPES); per bar
  inset = 3,               -- space between the bezel and the picture, pixels
  wellAlpha = 0.92,        -- the backdrop behind the picture (opacity)
  wellColor = { 0.012, 0.016, 0.024 },  -- ... and its colour (empty slots show it): void
  panelColor = { 0.024, 0.031, 0.043 }, -- the panel behind a bar: ink
  bezelColor = { 0.522, 0.573, 0.659 }, -- the rim: slate
  keyColor = false,        -- the keybind text: false = the game's own label and colour; a colour = H3z0UI_SB's own label in it (owner 2026-11-14)
  bezelAlpha = 1.0,
  keySize = 11, keyAbbrev = true, showKeys = true,
  countSize = 12, showCount = true,
  macroSize = 9, showMacro = true,
  cdNumbers = true,        -- show the cooldown number
  cdSize = 18, swipeAlpha = 0.75,
  panel = false,           -- an ink panel behind each bar (optional)
  panelAlpha = 0.62,
  energyLine = true,       -- the stormlight seam along the top of a panel
  fade = "off",            -- off | rest (faded until you point at it or fight) | mouseover (faded until you point at it)
  fadeAlpha = 0.35,
  hideFrame = true,        -- 0.4.32 (owner: a black box behind bar 1 and gold dividers between its buttons, after showing the gryphons): the main
                           -- bar's frame art and its dividers, hidden on their own (hideArt is now the gryphons only, so a saved choice keeps its meaning for them)
  hideArt = true,          -- the main bar's gryphons and frame art: hidden with the skin on (owner rule 2026-11-14: replacements on by default;
                           -- transparency only on the art, never Hide/SetParent on the bar). A saved false is kept.
  layout = "game",         -- game: the game's own arrangement | custom: ours (below)
  orient = "h",            -- h: fill across, then down | v: fill down, then across
  perLine = 12,            -- buttons in each row (or column, if vertical)
  btnSize = 44,            -- button size, pixels
  spacing = 4,             -- gap between buttons, pixels
}

B.ranges = { crop = { 0, 15, 1 }, keySize = { 8, 16, 1 }, countSize = { 8, 18, 1 }, macroSize = { 7, 14, 1 }, cdSize = { 10, 32, 2 }, perLine = { 1, 12, 1 }, btnSize = { 24, 64, 1 }, spacing = { 0, 24, 1 },
  panelAlpha = { 0, 1, 0.05 }, wellAlpha = { 0, 1, 0.05 }, fadeAlpha = { 0.2, 1, 0.05 } }

-- H3z0 UI: the profile's Modern bar settings (profile.actionBars.modern)
local function store()
  local ab = SC.BarsSettings and SC.BarsSettings()
  if not ab then return {} end
  ab.modern = type(ab.modern) == "table" and ab.modern or {}
  return ab.modern
end
local function charOver(id, create)
  if not SC.cdb then return nil end
  SC.cdb.barsOver = type(SC.cdb.barsOver) == "table" and SC.cdb.barsOver or {}
  if create then SC.cdb.barsOver[id] = type(SC.cdb.barsOver[id]) == "table" and SC.cdb.barsOver[id] or {} end
  return SC.cdb.barsOver[id]
end

-- A value for a bar: this character's own, else that bar's, else the account-wide setting, else the default.
function B:Get(k, id)
  if id and B.perBar[k] then
    local c = charOver(id); if c and c[k] ~= nil then return c[k] end
    local st = store(); local p = type(st.bars) == "table" and st.bars[id]; if type(p) == "table" and p[k] ~= nil then return p[k] end
  end
  local c = charOver("all"); if B.perBar[k] and c and c[k] ~= nil then return c[k] end
  local v = store()[k]; if v == nil then v = B.defaults[k] end
  return v
end

local function clamp(k, v)
  local r = B.ranges[k]
  if r and type(v) == "number" then v = math.max(r[1], math.min(r[2], v)); local step = r[3]; v = math.floor(v / step + 0.5) * step; if step >= 1 then v = math.floor(v + 0.5) end end
  return v
end

-- id nil: the account-wide setting. id given: that bar only. charOnly: this character only (any of them).
function B:Set(k, v, id, charOnly)
  if B.defaults[k] == nil then return false end
  v = clamp(k, v)
  if charOnly and B.perBar[k] then
    local o = charOver(id or "all", true); if o then o[k] = v end
  elseif id and B.perBar[k] then
    local st = store(); st.bars = type(st.bars) == "table" and st.bars or {}
    st.bars[id] = type(st.bars[id]) == "table" and st.bars[id] or {}; st.bars[id][k] = v
  else store()[k] = v end
  SC:Fire("SC_BARS_CHANGED", k, v)
  B:Request()
  return true
end

-- Forget one bar's own settings (and this character's overrides for it).
function B:ResetBar(id)
  -- its saved place (account and this character) goes too: the bar returns to where the game keeps it
  for _, d in ipairs(B.BARS) do
    if d.id == id and d.key and SC.Layout and SC.Layout.ResetWidget then
      pcall(SC.Layout.ResetWidget, SC.Layout, d.key, "account"); pcall(SC.Layout.ResetWidget, SC.Layout, d.key, "character")
    end
  end
  if SC.cdb and type(SC.cdb.barsFight) == "table" then SC.cdb.barsFight[id] = nil end
  if B.fight then B.fight[id] = nil end
  local st = store()
  if type(st.bars) == "table" then st.bars[id] = nil end
  if SC.cdb and type(SC.cdb.barsOver) == "table" then SC.cdb.barsOver[id] = nil end
  SC:Fire("SC_BARS_CHANGED", "reset", id)
  B:Request()
end
local function forgetPlaces()
  for _, d in ipairs(B.BARS) do
    if d.key and SC.Layout and SC.Layout.ResetWidget then
      pcall(SC.Layout.ResetWidget, SC.Layout, d.key, "account"); pcall(SC.Layout.ResetWidget, SC.Layout, d.key, "character")
    end
  end
  if SC.cdb then SC.cdb.barsFight = nil end
  B.fight = {}
end

function B:ResetAll()
  forgetPlaces()
  do local ab = SC.BarsSettings and SC.BarsSettings(); if ab then ab.modern = nil end end
  if SC.cdb then SC.cdb.barsOver = nil end
  SC:Fire("SC_BARS_CHANGED", "reset", "all")
  B:Request()
end

-- "Use Blizzard bars" / emergency: Precision off, nothing deleted. The game's own bars and look come back;
-- your arrangements, places, colours and settings stay saved and return when Precision is switched on again.
-- (Discarding them is what Reset does, deliberately, with a confirmation and an Undo.)
-- Changes the buttons only out of combat; in combat it waits and is applied when combat ends.
-- Returns true if it was done now, false if it is waiting for combat to end.
function B:RestoreBlizzard()
  store().enabled = false
  SC:Fire("SC_BARS_CHANGED", "restore", "all")
  local now = not (InCombatLockdown and InCombatLockdown())
  B:Apply()      -- out of combat this is immediate; in combat it queues itself for PLAYER_REGEN_ENABLED
  return now
end

---------------------------------------------------------------------------
-- State colours (V11 Stormlight, ART_DIRECTION section 3 and 10): the rim says the state. Stormlight = live (a proc),
-- gold = yours (checked / selected), frost = pressed, pos = equipped, neg = out of range; slate at rest.
---------------------------------------------------------------------------
local P = K.p
local C = {
  pressed = P.frost, checked = P.gold, equipped = P.emerald, proc = P.tide,
  oor = P.crimson, mana = { 0.373, 0.643, 1.00 },
  spark = P.tide, tick = P.gold,
}
-- Rim opacity: at rest (filled / empty / unusable) and lit by a state.
local RIM = { rest = 0.50, empty = 0.22, unusable = 0.32, lit = 0.92, pressed = 0.70 }
-- The rim lights only for these states; the others say it on the picture (wash) and leave the rim slate.
local RIMLIT = { proc = true, pressed = true, checked = true, equipped = true }

-- A wash over the picture says what the button cannot do right now (the game also tints the icon itself).
-- { r, g, b, alpha }: out of range tints the picture neg, short of resource stormlight-blue, unusable sinks it into the well;
-- pressed / checked / proc a faint lift.
local WASH = {
  oor = { 1.00, 0.22, 0.22, 0.52 }, mana = { 0.18, 0.50, 0.75, 0.30 }, unusable = { 0.012, 0.016, 0.024, 0.50 },
  pressed = { 0.86, 0.90, 0.96, 0.10 }, checked = { 0.90, 0.71, 0.34, 0.06 }, proc = { 0.56, 0.83, 1.00, 0.06 },
}

local function plain(v)
  if v == nil then return nil end
  if U.IsSecret and U.IsSecret(v) then return nil end
  return v
end

-- Crisp lines: our textures sit on the screen's pixel grid, whatever the UI scale.
local function snap(t)
  if t and t.SetSnapToPixelGrid then pcall(t.SetSnapToPixelGrid, t, true) end
  if t and t.SetTexelSnappingBias then pcall(t.SetTexelSnappingBias, t, 0) end
  return t
end
local function px(frame, n)
  if PixelUtil and PixelUtil.GetNearestPixelSize and frame and frame.GetEffectiveScale then
    local ok, v = pcall(PixelUtil.GetNearestPixelSize, n, frame:GetEffectiveScale(), 1)
    if ok and type(v) == "number" and v > 0 then return v end
  end
  return n
end

-- A button's tint says whether it is out of range, short of resource, or unusable: the game sets
-- it, we only read it back (and ignore it if the client hands back a secret value).
local function tintState(icon)
  if not (icon and icon.GetVertexColor) then return nil end
  local ok, r, g, b = pcall(icon.GetVertexColor, icon)
  r, g, b = plain(r), plain(g), plain(b)
  if not (ok and type(r) == "number" and type(g) == "number" and type(b) == "number") then return nil end
  if r >= 0.7 and g <= 0.45 and b <= 0.45 then return "oor" end
  if b >= 0.7 and r <= 0.65 and g <= 0.65 and (b - r) >= 0.2 then return "mana" end
  if math.abs(r - g) < 0.08 and math.abs(g - b) < 0.08 and r < 0.62 and r > 0.15 then return "unusable" end
  return nil
end

-- Out of range (0.4.13): on this client the game does NOT tint the picture for range. Its range check (ActionButton_UpdateRangeIndicator)
-- only turns the key label red (RED_FONT_COLOR) through HotKey:SetVertexColor, and puts it back to grey when in range. So range is read
-- from that colour (read only: no hook on the game's buttons, no range API, nothing secret is compared; a colour that is not a plain
-- number is ignored). B:WatchRange looks a few times a second and refreshes a button only when its answer changed.
local function isRed(r, g, b)
  r, g, b = plain(r), plain(g), plain(b)
  if not (type(r) == "number" and type(g) == "number" and type(b) == "number") then return nil end
  return (r >= 0.7 and g <= 0.45 and b <= 0.45) and true or false
end
local function rangeOut(b)
  local hk = b.HotKey
  if hk and hk.GetVertexColor then
    local ok, r, g, bl = pcall(hk.GetVertexColor, hk)
    if ok then return isRed(r, g, bl) or false end
  end
  return false
end

local watching
function B:WatchRange()
  if watching or not (C_Timer and C_Timer.After) then return end
  watching = true
  local function step()
    for b, sk in pairs(SKINS) do
      if sk.on then
        local r = rangeOut(b)
        if r ~= sk.rangeSeen then sk.rangeSeen = r; B:Refresh(b) end
      end
    end
    C_Timer.After(0.15, step)
  end
  C_Timer.After(0.15, step)
end

-- Does this slot hold something? (empty slots get a quieter look)
local function hasAction(b)
  local a = rawget(b, "action")
  if type(a) == "number" then
    local f = (C_ActionBar and C_ActionBar.HasAction) or HasAction
    if f then local ok, h = pcall(f, a); if ok and plain(h) ~= nil then return h and true or false end end
  end
  if b.icon and b.icon.IsShown then local ok, s = pcall(b.icon.IsShown, b.icon); if ok and not U.IsSecret(s) then return s and true or false end end
  return true
end

---------------------------------------------------------------------------
-- One button
---------------------------------------------------------------------------
local fonts = {}
local function fontObject(size)
  if type(CreateFont) ~= "function" then return nil end
  size = math.floor(size + 0.5)
  local name = "H3z0UISBBarCD" .. size
  if not fonts[name] then
    -- V11: Barlow numerals on the ink swipe, a hard shadow instead of an outline (an outline fills in 0, 6, 8 and 9 at this size)
    local f = CreateFont(name)
    local ok = pcall(f.SetFont, f, K.fonts.bold, size, "")
    if not ok then pcall(f.SetFont, f, K.fonts.fallback, size, "") end
    f:SetTextColor(P.tx[1], P.tx[2], P.tx[3], 1)
    if f.SetShadowOffset then f:SetShadowOffset(1, -1) end
    if f.SetShadowColor then f:SetShadowColor(0, 0, 0, 0.95) end
    fonts[name] = true
  end
  return name
end

local function abbreviate(t)
  if type(t) ~= "string" or t == "" then return t end
  t = t:gsub("Mouse Button (%d+)", "M%1"):gsub("Middle Mouse", "M3"):gsub("Mouse Wheel Up", "MU"):gsub("Mouse Wheel Down", "MD")
  t = t:gsub("Num Pad ", "N"):gsub("NumPad ", "N"):gsub("Spacebar", "Sp"):gsub("Space", "Sp")
  t = t:gsub("s%-", "S"):gsub("c%-", "C"):gsub("a%-", "A")
  t = t:gsub("SHIFT%-", "S"):gsub("CTRL%-", "C"):gsub("ALT%-", "A"):gsub("Shift%-", "S"):gsub("Ctrl%-", "C"):gsub("Alt%-", "A")
  t = t:gsub("Page Up", "PU"):gsub("Page Down", "PD"):gsub("Home", "Hm"):gsub("Insert", "Ins"):gsub("Delete", "Del")
  return t
end
B.abbreviate = abbreviate

local function remember(sk, key, fn)
  if sk.orig[key] == nil then local ok, v = pcall(fn); sk.orig[key] = ok and v or false end
end

-- Letters stay legible at small sizes: no outline (it fills in Q and O), a hard shadow instead.
local function setFont(fs, role, size)
  if not fs or not fs.SetFont then return end
  local ok = pcall(fs.SetFont, fs, K.fonts[role], size, "")
  if not ok then pcall(fs.SetFont, fs, K.fonts.fallback, size, "") end
  if fs.SetShadowOffset then fs:SetShadowOffset(1, -1) end
  if fs.SetShadowColor then fs:SetShadowColor(0, 0, 0, 0.95) end
end

function B:Refresh(b)
  local sk = SKINS[b]
  if not (sk and sk.on) then return end
  local id = sk.id
  if sk.keyOn and sk.key and b.HotKey then
    -- the own-colour key label: the game's text (shortened if asked), red out of range like the game's; a text the game keeps secret
    -- (or none) hands the label back to the game
    local ok, t = pcall(b.HotKey.GetText, b.HotKey)
    local okS, vis = pcall(b.HotKey.IsShown, b.HotKey)
    -- 0.4.51 audit: a hidden (secret) answer is never tested (a hidden 'shown' counts as shown)
    if ok and not U.IsSecret(t) and t and t ~= "" and ((not okS) or U.IsSecret(vis) or vis) then
      if B:Get("keyAbbrev", id) then t = abbreviate(t) end
      sk.key:SetText(t)
      local kc = B:Get("keyColor", id)
      if rangeOut(b) or tintState(b.icon) == "oor" then sk.key:SetTextColor(1, 0.25, 0.25, 1) elseif type(kc) == "table" then sk.key:SetTextColor(kc[1], kc[2], kc[3], 1) end
      sk.key:Show(); b.HotKey:SetAlpha(0)
    else
      sk.key:Hide(); b.HotKey:SetAlpha(B:Get("showKeys", id) and 1 or 0)
    end
  end
  local filled = hasAction(b)
  local st = "ready"
  local tint = tintState(b.icon)
  if rangeOut(b) then tint = "oor" end
  local checked = false
  -- 0.4.51 audit: a hidden (secret) answer is never tested: the state reads below count only a readable answer
  if b.GetChecked then local ok, c = pcall(b.GetChecked, b); checked = (ok and not U.IsSecret(c) and c) and true or false end
  local pushed = false
  if b.GetButtonState then local ok, s = pcall(b.GetButtonState, b); pushed = (ok and not U.IsSecret(s) and s == "PUSHED") and true or false end
  local equipped = false
  if type(b.Border) == "table" and b.Border.IsShown then local ok, s = pcall(b.Border.IsShown, b.Border); equipped = (ok and not U.IsSecret(s) and s) and true or false end
  local procOn = false
  local al = rawget(b, "SpellActivationAlert")
  if al and al.IsShown then local ok, s = pcall(al.IsShown, al); procOn = (ok and not U.IsSecret(s) and s) and true or false end
  if B:Get("proc", id) and procOn then st = "proc"
  elseif pushed then st = "pressed"
  elseif checked then st = "checked"
  elseif equipped then st = "equipped"
  elseif tint == "oor" then st = "oor"
  elseif tint == "mana" then st = "mana"
  elseif tint == "unusable" then st = "unusable" end
  if not filled then st = "ready" end
  sk.state = st
  local col = C[st]
  local skin = B:Get("skin", id)
  -- the rim: slate at rest (quieter on an empty or unusable slot), lit in the state's colour for a proc, press, check or equipped item.
  -- Colour and opacity are written separately (vertex colour opaque, then SetAlpha), so the client and the harness agree on the result.
  if sk.bezel then
    local a
    if col and RIMLIT[st] then sk.bezel:SetVertexColor(col[1], col[2], col[3], 1); a = (st == "pressed") and RIM.pressed or RIM.lit
    else
      local bc = B:Get("bezelColor", id); sk.bezel:SetVertexColor(bc[1], bc[2], bc[3], 1)
      a = (not filled and RIM.empty) or (st == "unusable" and RIM.unusable) or RIM.rest
      a = a * (B:Get("bezelAlpha") or 1)
    end
    sk.bezel:SetAlpha(a)
  end
  -- the line between rim and picture only where there is a picture (an empty slot is just the well and a faint rim)
  if sk.kerf then sk.kerf:SetShown((skin and filled) and true or false) end
  -- a proc: the 2-unit stormlight edge, the sweep across the picture and a low halo outside the slot
  local procLook = st == "proc" and B:Get("proc", id) and true or false
  if sk.edge then sk.edge:SetShown((procLook and skin) and true or false) end
  if sk.sweep then
    sk.sweep:SetShown(procLook)
    local g = sk.sweepAnim
    if g then
      if procLook then if not (g.IsPlaying and g:IsPlaying()) then g:Play() end
      elseif g.IsPlaying and g:IsPlaying() then g:Stop() end
    end
  end
  -- the marks: on filled slots; empty ones stay clean (or very quiet, if asked)
  local marks = B:Get("marks", id) and skin and (B.SHAPES[sk.shape or "chamfer"] or {}).marks ~= false
  local showMarks = marks and (filled or B:Get("marksEmpty", id))
  if sk.wash then
    local w = filled and WASH[st]
    if w then sk.wash:SetVertexColor(w[1], w[2], w[3], 1); sk.wash:SetAlpha(w[4]); sk.wash:Show() else sk.wash:Hide() end
  end
  if sk.spark then
    local sc = RIMLIT[st] and col or C.spark
    sk.spark:SetVertexColor(sc[1], sc[2], sc[3], 1)
    sk.spark:SetShown(showMarks and true or false); sk.spark:SetAlpha(filled and 0.9 or 0.3)
    sk.tick:SetShown(showMarks and true or false); sk.tick:SetAlpha(filled and 0.9 or 0.3)
  end
  if sk.strip then
    local on = B:Get("strip", id) and filled
    sk.groove:SetShown(on and B:Get("stripAlways"))
    if on and col and st ~= "ready" and st ~= "unusable" then
      sk.fill:SetVertexColor(col[1], col[2], col[3], 1); sk.fill:Show(); sk.groove:Show()
    else sk.fill:Hide() end
  end
  if sk.glow then
    if procLook then sk.glow:Show() else sk.glow:Hide() end
  end
  -- The game's alert frame (pooled and reused by Blizzard's spell-alert code): touched only when you asked to hide it, and never in combat
  -- (Refresh runs inside Blizzard's button updates; in combat the alert is left as the game draws it until the next refresh after combat).
  local calm = not (InCombatLockdown and InCombatLockdown())
  if al and calm and B:Get("hideBlizzProc") and al.SetAlpha then pcall(al.SetAlpha, al, 0); sk.hidAlert = true
  elseif al and calm and al.SetAlpha and sk.hidAlert then pcall(al.SetAlpha, al, 1); sk.hidAlert = false end
end

-- The button's shape (0.4.6). Sliced shapes re-texture the built set (nine-sliced at 8: the corners keep their size); a stretched shape
-- (circle, hex) uses a second set of our own textures, made once, never sliced. The icon's and the wash's masks only change texture (no
-- new mask on the game's icon). Out of combat only, like the rest of the skin.
local function applyShape(b, sk, id)
  local SH = B.SHAPES
  local name = B:Get("btnShape", id)
  if not SH[name] then name = "chamfer" end
  local d = SH[name]
  if sk.shape == name then return d end
  if d.stretch and not sk.stretched then
    local ov = sk.ov
    local st = {}
    st.well = snap(b:CreateTexture(nil, "BACKGROUND", nil, -6)); st.well:SetAllPoints(b)
    st.kerf = snap(ov:CreateTexture(nil, "OVERLAY", nil, 1)); st.kerf:SetAllPoints(ov); st.kerf:SetVertexColor(0, 0, 0, 1); st.kerf:SetAlpha(0.6)
    st.bezel = snap(ov:CreateTexture(nil, "OVERLAY", nil, 2)); st.bezel:SetAllPoints(ov)
    st.edge = snap(ov:CreateTexture(nil, "OVERLAY", nil, 4)); st.edge:SetAllPoints(ov)
    st.edge:SetVertexColor(C.proc[1], C.proc[2], C.proc[3], 1); st.edge:SetAlpha(0.95); st.edge:Hide()
    sk.stretched = st
    -- the state strip stays inside a round or pointed picture
    if sk.mask2 then for _, t in ipairs({ sk.groove, sk.fill }) do if t then pcall(t.AddMaskTexture, t, sk.mask2) end end end
  end
  local set = d.stretch and sk.stretched or sk.sliced
  local other = d.stretch and sk.sliced or sk.stretched
  if other then for _, t in pairs(other) do t:Hide() end end
  set.well:SetTexture(K.tex("V11_ABWell" .. d.tex)); set.kerf:SetTexture(K.tex("V11_ABKerf" .. d.tex))
  set.bezel:SetTexture(K.tex("V11_ABRim" .. d.tex)); set.edge:SetTexture(K.tex("V11_ABEdge" .. d.tex))
  sk.well, sk.kerf, sk.bezel, sk.edge = set.well, set.kerf, set.bezel, set.edge
  local mt = K.tex("V11_ABMask" .. d.tex)
  if sk.mask then sk.mask:SetTexture(mt, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE") end
  if sk.mask2 then sk.mask2:SetTexture(mt, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE") end
  sk.shape = name
  return d
end
B.ApplyShape = applyShape   -- (the tests drive it)

local function build(b)
  if SKINS[b] then return SKINS[b] end
  local sk = { orig = {}, on = false }
  SKINS[b] = sk
  local ov = CreateFrame("Frame", nil, b)
  ov:SetAllPoints(b); ov:SetFrameLevel((b:GetFrameLevel() or 1) + 6); ov:EnableMouse(false)
  sk.ov = ov
  -- V11 Stormlight material (textures from tools/v11_art/build_bar_assets.py): the Precision chamfer, nine-sliced at 8 so the cuts keep
  -- their size at any button size. well = void slot; kerf = the black line inside the rim; bezel = the 1-unit rim; edge = the proc's
  -- 2-unit stormlight edge.
  sk.well = snap(b:CreateTexture(nil, "BACKGROUND", nil, -6))
  sk.well:SetTexture(K.tex("V11_ABWell")); sk.well:SetAllPoints(b)
  if sk.well.SetTextureSliceMargins then sk.well:SetTextureSliceMargins(8, 8, 8, 8) end
  sk.kerf = snap(ov:CreateTexture(nil, "OVERLAY", nil, 1)); sk.kerf:SetTexture(K.tex("V11_ABKerf")); sk.kerf:SetAllPoints(ov)
  sk.kerf:SetVertexColor(0, 0, 0, 1); sk.kerf:SetAlpha(0.6)
  sk.bezel = snap(ov:CreateTexture(nil, "OVERLAY", nil, 2)); sk.bezel:SetTexture(K.tex("V11_ABRim")); sk.bezel:SetAllPoints(ov)
  sk.edge = snap(ov:CreateTexture(nil, "OVERLAY", nil, 4)); sk.edge:SetTexture(K.tex("V11_ABEdge")); sk.edge:SetAllPoints(ov)
  sk.edge:SetVertexColor(C.proc[1], C.proc[2], C.proc[3], 1); sk.edge:SetAlpha(0.95); sk.edge:Hide()
  for _, t in ipairs({ sk.kerf, sk.bezel, sk.edge }) do if t.SetTextureSliceMargins then t:SetTextureSliceMargins(8, 8, 8, 8) end end
  sk.sliced = { well = sk.well, kerf = sk.kerf, bezel = sk.bezel, edge = sk.edge }
  sk.shape = "chamfer"
  sk.spark = snap(ov:CreateTexture(nil, "OVERLAY", nil, 3)); sk.spark:SetTexture(K.tex("AB_Spark")); sk.spark:SetSize(6, 6); sk.spark:SetPoint("TOPLEFT", ov, "TOPLEFT", 1, -1)
  sk.tick = snap(ov:CreateTexture(nil, "OVERLAY", nil, 3)); sk.tick:SetTexture(K.tex("AB_Spark")); sk.tick:SetSize(6, 6); sk.tick:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", -1, 1)
  sk.tick:SetVertexColor(C.tick[1], C.tick[2], C.tick[3], 1)
  sk.foot = snap(ov:CreateTexture(nil, "ARTWORK", nil, 5)); sk.foot:SetTexture("Interface\\Buttons\\WHITE8X8")
  sk.foot:SetPoint("BOTTOMLEFT", ov, "BOTTOMLEFT", 3, 3); sk.foot:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", -3, 3); sk.foot:SetHeight(16)
  if sk.foot.SetGradient and CreateColor then sk.foot:SetGradient("VERTICAL", CreateColor(0, 0, 0, 0.58), CreateColor(0, 0, 0, 0)) else sk.foot:SetVertexColor(0, 0, 0, 0.25) end
  -- the top scrim sits under the key label (a plate in effect: the label reads on any icon), the wash is the state tint
  sk.head = snap(ov:CreateTexture(nil, "ARTWORK", nil, 5)); sk.head:SetTexture("Interface\\Buttons\\WHITE8X8")
  sk.head:SetPoint("TOPLEFT", ov, "TOPLEFT", 3, -3); sk.head:SetPoint("TOPRIGHT", ov, "TOPRIGHT", -3, -3); sk.head:SetHeight(15)
  if sk.head.SetGradient and CreateColor then sk.head:SetGradient("VERTICAL", CreateColor(0, 0, 0, 0), CreateColor(0, 0, 0, 0.46)) else sk.head:SetVertexColor(0, 0, 0, 0.2) end
  sk.wash = snap(ov:CreateTexture(nil, "ARTWORK", nil, 4)); sk.wash:SetColorTexture(1, 1, 1, 1)
  sk.wash:SetPoint("TOPLEFT", ov, "TOPLEFT", 3, -3); sk.wash:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", -3, 3); sk.wash:Hide()
  if ov.CreateMaskTexture and sk.wash.AddMaskTexture then
    local okm, m2 = pcall(ov.CreateMaskTexture, ov)
    if okm and m2 then
      m2:SetTexture(K.tex("V11_ABMask"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); m2:SetPoint("TOPLEFT", ov, "TOPLEFT", 3, -3); m2:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", -3, 3)
      for _, t in ipairs({ sk.wash, sk.head, sk.foot }) do pcall(t.AddMaskTexture, t, m2) end
      sk.mask2 = m2
    end
  end
  local gh = px(ov, 2)
  sk.groove = snap(ov:CreateTexture(nil, "OVERLAY", nil, 4)); sk.groove:SetColorTexture(0, 0, 0, 0.55)
  sk.groove:SetPoint("BOTTOMLEFT", ov, "BOTTOMLEFT", 7, 4); sk.groove:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", -9, 4); sk.groove:SetHeight(gh)
  sk.fill = snap(ov:CreateTexture(nil, "OVERLAY", nil, 5)); sk.fill:SetColorTexture(1, 1, 1, 1)
  sk.fill:SetPoint("BOTTOMLEFT", sk.groove, "BOTTOMLEFT", 0, 0); sk.fill:SetPoint("BOTTOMRIGHT", sk.groove, "BOTTOMRIGHT", 0, 0); sk.fill:SetHeight(gh)
  sk.strip = true
  -- the proc halo: stormlight, low and close (it lifts the slot off the bar; it is not a glow around it)
  sk.glow = b:CreateTexture(nil, "BACKGROUND", nil, -8); sk.glow:SetTexture(K.tex("V11_Halo"))
  sk.glow:SetPoint("TOPLEFT", b, "TOPLEFT", -9, 9); sk.glow:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", 9, -9)
  sk.glow:SetVertexColor(C.proc[1], C.proc[2], C.proc[3], 1); sk.glow:SetAlpha(0.42); if sk.glow.SetBlendMode then sk.glow:SetBlendMode("ADD") end
  sk.glow:Hide()
  -- the proc sweep: a band of stormlight across the picture (masked to it), moved by an animation on our own texture. With reduced
  -- motion (or a client without animation groups) it rests across the middle of the picture instead.
  sk.sweep = ov:CreateTexture(nil, "ARTWORK", nil, 6); sk.sweep:SetTexture(K.tex("V11_ABSweep"))
  sk.sweep:SetVertexColor(P.stormHi[1], P.stormHi[2], P.stormHi[3], 1); sk.sweep:SetAlpha(0.42)
  if sk.sweep.SetBlendMode then sk.sweep:SetBlendMode("ADD") end
  local moving = K.motion ~= false and sk.sweep.CreateAnimationGroup
  local g = moving and sk.sweep:CreateAnimationGroup() or nil
  local tr = g and g.CreateAnimation and g:CreateAnimation("Translation") or nil
  local sw = U.Num(b:GetWidth()) or 44
  if tr then
    g:SetLooping("REPEAT")
    tr:SetOffset(sw * 1.2, 0); tr:SetDuration(1.0); tr:SetOrder(1); if tr.SetSmoothing then tr:SetSmoothing("IN_OUT") end
    local rest = g:CreateAnimation("Alpha"); if rest then rest:SetFromAlpha(0); rest:SetToAlpha(0); rest:SetDuration(0.8); rest:SetOrder(2) end
    sk.sweepAnim = g
    sk.sweep:SetPoint("TOPLEFT", ov, "TOPLEFT", 3 - sw * 0.6, -3); sk.sweep:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", -3 - sw * 0.6, 3)
  else
    sk.sweep:SetPoint("TOPLEFT", ov, "TOPLEFT", 3, -3); sk.sweep:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", -3, 3)
  end
  if sk.mask2 then pcall(sk.sweep.AddMaskTexture, sk.sweep, sk.mask2) end
  sk.sweep:Hide()
  if b.CreateMaskTexture and b.icon and b.icon.AddMaskTexture then
    local ok, m = pcall(b.CreateMaskTexture, b)
    if ok and m then m:SetTexture(K.tex("V11_ABMask"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE"); sk.mask = m end
  end
  return sk
end

local function hookOnce(b, sk)
  if sk.hooked then return end
  sk.hooked = true
  -- Switch precisionButtonHooks (SC.Diag): read once at startup; off = no hooks on the game's buttons.
  if not SC.Diag:Allowed("precisionButtonHooks") then return end
  SC.Diag:Registered("precisionButtonHooks", "button method hooks")
  for _, name in ipairs({ "UpdateUsable", "UpdateState", "Update", "UpdateAction" }) do
    if type(b[name]) == "function" then pcall(hooksecurefunc, b, name, function(self) B:Refresh(self) end) end
  end
  if type(b.SetButtonState) == "function" then pcall(hooksecurefunc, b, "SetButtonState", function(self) B:Refresh(self) end) end
  if type(b.UpdateHotkeys) == "function" then
    pcall(hooksecurefunc, b, "UpdateHotkeys", function(self)
      local s = SKINS[self]
      if s and s.on and self.HotKey and self.HotKey.GetText then
        local t = self.HotKey:GetText()
        if B:Get("keyAbbrev", s.id) and t and t ~= "" and not (U.IsSecret and U.IsSecret(t)) then pcall(self.HotKey.SetText, self.HotKey, abbreviate(t)) end
      end
    end)
  end
  -- (No script hooks on the game's buttons: hovering shows the game's own highlight, left as it is.)
  if b.icon and b.icon.SetTexCoord then
    pcall(hooksecurefunc, b.icon, "SetTexCoord", function(icon)
      local s = SKINS[b]
      if s and s.on and not s.busy then
        s.busy = true
        local t = (B:Get("crop", s.id) or 7) / 100
        pcall(icon.SetTexCoord, icon, t, 1 - t, t, 1 - t)
        s.busy = false
      end
    end)
  end
  local al = rawget(b, "SpellActivationAlert")
  if al and al.HookScript then
    pcall(al.HookScript, al, "OnShow", function() B:Refresh(b) end)
    pcall(al.HookScript, al, "OnHide", function() B:Refresh(b) end)
  end
end

local function skinButton(b, def)
  local sk = build(b)
  sk.on = true; sk.id = def.id
  B:WatchRange()
  local S = U.Num(b:GetWidth()) or 44
  local id = def.id
  local inset = B:Get("inset")
  local skin = B:Get("skin", id)
  local shape = applyShape(b, sk, id)
  local kin = shape.stretch and math.floor(S * 0.12 + 0.5) or 0   -- a round or pointed button: the key label steps in off the outline
  local nt = b.GetNormalTexture and b:GetNormalTexture() or b.NormalTexture
  if type(nt) ~= "table" then nt = nil end
  if nt and nt.SetAlpha then remember(sk, "ntAlpha", function() return nt:GetAlpha() end); nt:SetAlpha(0) end
  for _, k in ipairs({ "SlotBackground", "SlotArt", "IconMask", "Border" }) do
    local r = rawget(b, k) or b[k]
    if type(r) == "table" and r.SetAlpha and r.GetAlpha then remember(sk, k, function() return r:GetAlpha() end); r:SetAlpha(0) end
  end
  for _, g in ipairs({ "GetCheckedTexture", "GetPushedTexture" }) do
    local t = b[g] and b[g](b)
    if t and t.SetAlpha then remember(sk, g, function() return t:GetAlpha() end); t:SetAlpha(0) end
  end
  if b.icon and b.icon.SetPoint then
    remember(sk, "iconPoints", function()
      local pts = {}
      for i = 1, b.icon:GetNumPoints() do pts[i] = { b.icon:GetPoint(i) } end
      return pts
    end)
    b.icon:ClearAllPoints()
    b.icon:SetPoint("TOPLEFT", b, "TOPLEFT", inset, -inset); b.icon:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -inset, inset)
    sk.busy = true
    local t = (B:Get("crop", id) or 7) / 100
    pcall(b.icon.SetTexCoord, b.icon, t, 1 - t, t, 1 - t)
    sk.busy = false
    if sk.mask then
      sk.mask:ClearAllPoints(); sk.mask:SetAllPoints(b.icon)
      if not sk.maskOn then pcall(b.icon.AddMaskTexture, b.icon, sk.mask); sk.maskOn = true end
    end
  end
  if b.HotKey and b.HotKey.SetFont then
    remember(sk, "hotkey", function() local f, s, fl = b.HotKey:GetFont(); local p = { b.HotKey:GetPoint(1) }; return { f, s, fl, p } end)
    setFont(b.HotKey, "semi", B:Get("keySize", id))   -- V11: Barlow SemiBold, the label size
    b.HotKey:ClearAllPoints(); b.HotKey:SetPoint("TOPRIGHT", b, "TOPRIGHT", -(inset + 1 + kin), -(inset + kin * 0.5))
    b.HotKey:SetJustifyH("RIGHT"); b.HotKey:SetWidth(S - inset * 2)
    if b.HotKey.SetWordWrap then b.HotKey:SetWordWrap(false) end
    if b.HotKey.SetMaxLines then b.HotKey:SetMaxLines(1) end
    b.HotKey:SetAlpha(B:Get("showKeys", id) and 1 or 0)
    if B:Get("keyAbbrev", id) then local tx = b.HotKey:GetText(); if tx and tx ~= "" and not (U.IsSecret and U.IsSecret(tx)) then pcall(b.HotKey.SetText, b.HotKey, abbreviate(tx)) end end
    -- A key colour of your own (bars in other colours need other text): the game re-tints its own label (range), so the colour is Stormcall's
    -- own label on its overlay, a copy of the game's text, and the game's label steps back (alpha, as "Show key labels" off does). B:Refresh
    -- keeps the copy current and red when out of range. No colour chosen: nothing here, the game's label as before.
    local kc = B:Get("keyColor", id)
    if type(kc) == "table" and B:Get("showKeys", id) then
      if not sk.key then sk.key = sk.ov:CreateFontString(nil, "OVERLAY") end
      setFont(sk.key, "semi", B:Get("keySize", id))
      sk.key:ClearAllPoints(); sk.key:SetPoint("TOPRIGHT", b, "TOPRIGHT", -(inset + 1 + kin), -(inset + kin * 0.5))
      sk.key:SetJustifyH("RIGHT"); sk.key:SetWidth(S - inset * 2)
      if sk.key.SetWordWrap then sk.key:SetWordWrap(false) end
      sk.keyOn = true
    else
      sk.keyOn = false
      if sk.key then sk.key:Hide() end
    end
  end
  if b.Count and b.Count.SetFont then
    remember(sk, "count", function() local f, s, fl = b.Count:GetFont(); local p = { b.Count:GetPoint(1) }; return { f, s, fl, p } end)
    setFont(b.Count, "bold", B:Get("countSize", id))
    b.Count:ClearAllPoints(); b.Count:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -(inset + 1), inset + 7)
    b.Count:SetAlpha(B:Get("showCount", id) and 1 or 0)
  end
  if b.Name and b.Name.SetFont then
    remember(sk, "name", function() local f, s, fl = b.Name:GetFont(); local p = { b.Name:GetPoint(1) }; return { f, s, fl, p } end)
    setFont(b.Name, "semi", B:Get("macroSize", id))
    b.Name:ClearAllPoints(); b.Name:SetPoint("BOTTOM", b, "BOTTOM", 0, inset + 7); b.Name:SetWidth(S - inset * 2 - 2)
    b.Name:SetAlpha(B:Get("showMacro", id) and 1 or 0)
  end
  local cd = b.cooldown
  if cd then
    -- 0.4.6: the swipe takes the button's shape once a shape other than the chamfer was chosen (until then the game's swipe is untouched)
    if (sk.shape ~= "chamfer" or sk.swipeSet) and cd.SetSwipeTexture then
      if pcall(cd.SetSwipeTexture, cd, K.tex("V11_ABMask" .. shape.tex)) then sk.swipeSet = true end
    end
    -- V11: the swipe is ink (void at 0.75 by default) with no bright edge line; the numerals are Barlow (fontObject)
    if cd.SetSwipeColor then pcall(cd.SetSwipeColor, cd, P.abyss[1], P.abyss[2], P.abyss[3], B:Get("swipeAlpha")) end
    if cd.SetDrawEdge then pcall(cd.SetDrawEdge, cd, false) end
    if cd.SetCountdownFont then local fo = fontObject(B:Get("cdSize", id) * math.max(0.8, math.min(1.4, S / 44))); if fo then pcall(cd.SetCountdownFont, cd, fo) end end
    if cd.SetHideCountdownNumbers then pcall(cd.SetHideCountdownNumbers, cd, not B:Get("cdNumbers", id)) end
    if cd.ClearAllPoints then cd:ClearAllPoints(); cd:SetPoint("TOPLEFT", b, "TOPLEFT", inset, -inset); cd:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -inset, inset) end
  end
  sk.well:SetShown(skin); local wc = B:Get("wellColor", id); sk.well:SetVertexColor(wc[1], wc[2], wc[3], B:Get("wellAlpha", id))
  sk.kerf:SetShown(skin); sk.bezel:SetShown(skin)
  sk.foot:Hide(); sk.head:Hide()   -- V11: no scrims; the labels carry a hard shadow instead (cleaner picture, no grey film on the icon)
  -- 0.4.8 Blackout borders (Blackout.lua): a black border in the button's own shape, under the well (Square: a square frame outside it).
  -- Only while the skin is on; out of combat like the rest of the skin.
  if SC.Blackout then
    local shp = B:Get("btnShape", id)
    SC.Blackout:Border(b, { area = "bars", shape = B.SHAPES[shp] and shp or "chamfer", margin = 8,
      when = function() local s2 = SKINS[b]; return (s2 and s2.on and B:Get("skin", s2.id)) and true or false end })
  end
  hookOnce(b, sk)
  B:Refresh(b)
end

local function unskinButton(b)
  local sk = SKINS[b]
  if not (sk and sk.on) then return end
  sk.on = false
  for _, t in ipairs({ sk.well, sk.kerf, sk.bezel, sk.edge, sk.sweep, sk.spark, sk.tick, sk.foot, sk.head, sk.wash, sk.groove, sk.fill, sk.glow }) do if t then t:Hide() end end
  if sk.keyOn and b.HotKey and b.HotKey.SetAlpha then b.HotKey:SetAlpha(1) end   -- the game's key label back (it stepped back for ours)
  sk.keyOn = false; if sk.key then sk.key:Hide() end
  if SC.Blackout then SC.Blackout:Release(b) end   -- (0.4.8) the black border goes with the skin
  if sk.sweepAnim and sk.sweepAnim.Stop then sk.sweepAnim:Stop() end
  local o = sk.orig
  local nt = b.GetNormalTexture and b:GetNormalTexture() or b.NormalTexture
  if type(nt) ~= "table" then nt = nil end
  if nt and nt.SetAlpha and o.ntAlpha then nt:SetAlpha(o.ntAlpha) end
  for _, k in ipairs({ "SlotBackground", "SlotArt", "IconMask", "Border" }) do
    local r = rawget(b, k) or b[k]
    if type(r) == "table" and r.SetAlpha and o[k] then r:SetAlpha(o[k]) end
  end
  for _, g in ipairs({ "GetCheckedTexture", "GetPushedTexture" }) do
    local t = b[g] and b[g](b)
    if t and t.SetAlpha and o[g] then t:SetAlpha(o[g]) end
  end
  if b.icon and sk.maskOn and b.icon.RemoveMaskTexture and sk.mask then pcall(b.icon.RemoveMaskTexture, b.icon, sk.mask); sk.maskOn = false end
  if b.icon and o.iconPoints then
    b.icon:ClearAllPoints()
    for _, p in ipairs(o.iconPoints) do b.icon:SetPoint(unpack(p)) end
    pcall(b.icon.SetTexCoord, b.icon, 0, 1, 0, 1)
  end
  for _, e in ipairs({ { "HotKey", "hotkey" }, { "Count", "count" }, { "Name", "name" } }) do
    local fs, rec = b[e[1]], o[e[2]]
    if fs and rec and rec[1] then
      pcall(fs.SetFont, fs, rec[1], rec[2], rec[3])
      fs:ClearAllPoints(); if rec[4] and rec[4][1] then fs:SetPoint(unpack(rec[4])) end
      fs:SetAlpha(1)
    end
  end
  if b.cooldown and b.cooldown.SetSwipeColor then pcall(b.cooldown.SetSwipeColor, b.cooldown, 0, 0, 0, 0.8) end
  if sk.swipeSet and b.cooldown and b.cooldown.SetSwipeTexture then pcall(b.cooldown.SetSwipeTexture, b.cooldown, "Interface\\Buttons\\WHITE8X8"); sk.swipeSet = false end
  if b.Update then pcall(b.Update, b) end
end

---------------------------------------------------------------------------
-- Panels (optional, per bar): an ink panel behind a bar, anchored to the bar's own frame
---------------------------------------------------------------------------
local panels = {}
local function panelFor(def)
  if panels[def.id] then return panels[def.id] end
  local bar = _G[def.bar]
  if type(bar) ~= "table" then return nil end
  local p = CreateFrame("Frame", nil, bar)    -- a child of the bar: it follows the bar's visibility with no hooks on the game's frame
  p:SetFrameStrata("BACKGROUND"); p:EnableMouse(false)
  -- V11: an ink panel in the Precision chamfer with a faint slate rim; the "energy line" is a 1-unit stormlight seam that fades out to the
  -- right from a short bright core at its left end (the window horizon, at bar size).
  p.bg = snap(p:CreateTexture(nil, "BACKGROUND")); p.bg:SetTexture(K.tex("V11_ABWell")); p.bg:SetAllPoints(p)
  if p.bg.SetTextureSliceMargins then p.bg:SetTextureSliceMargins(8, 8, 8, 8) end
  p.edge = snap(p:CreateTexture(nil, "BORDER")); p.edge:SetTexture(K.tex("V11_ABRim")); p.edge:SetAllPoints(p); p.edge:SetVertexColor(P.steel[1], P.steel[2], P.steel[3], 1); p.edge:SetAlpha(0.22)
  if p.edge.SetTextureSliceMargins then p.edge:SetTextureSliceMargins(8, 8, 8, 8) end
  p.line = snap(p:CreateTexture(nil, "ARTWORK")); p.line:SetColorTexture(1, 1, 1, 1)
  p.line:SetPoint("TOPLEFT", p, "TOPLEFT", 8, -1); p.line:SetPoint("TOPRIGHT", p, "TOPRIGHT", -8, -1); p.line:SetHeight(px(p, 1))
  if p.line.SetGradient and CreateColor then p.line:SetGradient("HORIZONTAL", CreateColor(P.tide[1], P.tide[2], P.tide[3], 0.75), CreateColor(P.tide[1], P.tide[2], P.tide[3], 0)) end
  p.tick = snap(p:CreateTexture(nil, "ARTWORK", nil, 1)); p.tick:SetColorTexture(P.stormHi[1], P.stormHi[2], P.stormHi[3], 0.9)
  p.tick:SetPoint("TOPLEFT", p, "TOPLEFT", 8, -1); p.tick:SetSize(18, px(p, 1))
  p.bar = bar
  panels[def.id] = p
  return p
end

local function applyPanel(def)
  local bar = _G[def.bar]
  local want = B:Get("enabled") and B:Get("panel", def.id)
  if not want or type(bar) ~= "table" then
    if panels[def.id] then panels[def.id]:Hide() end
    return
  end
  local p = panelFor(def)
  if not p then return end
  p:ClearAllPoints(); p:SetPoint("TOPLEFT", bar, "TOPLEFT", -6, 6); p:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT", 6, -6)
  local pc = B:Get("panelColor", def.id); p.bg:SetVertexColor(pc[1], pc[2], pc[3], B:Get("panelAlpha", def.id))
  p.line:SetShown(B:Get("energyLine", def.id)); p.tick:SetShown(B:Get("energyLine", def.id))
  p:Show()      -- a child of the bar, so it is seen exactly when the bar is
end

---------------------------------------------------------------------------
-- Arrangement: rows, columns, orientation, button size and spacing (native buttons, moved out of combat only)
---------------------------------------------------------------------------
local snapshot, restoreBar   -- defined below (the game's remembered place and putting it back)
local function near(a, b) return type(a) == "number" and type(b) == "number" and math.abs(a - b) < 0.01 end

local function barButtons(def)
  local t = {}
  for i = 1, 12 do local b = _G[def.prefix .. i]; if type(b) == "table" and b.SetPoint then t[#t + 1] = b end end
  return t
end

-- Where the game had a frame: every anchor and its size, so it can be put back exactly (not by asking the game
-- to guess). Captured the first time Stormcall arranges a bar, never again while it is arranged, so what is
-- remembered is always the game's own state and never one Stormcall made.
local function capture(f)
  local pts = {}
  for i = 1, (U.Num(f:GetNumPoints()) or 0) do local a, r, c, x, y = f:GetPoint(i); pts[i] = { a, r, c, x, y } end
  return { pts = pts, w = U.Num(f:GetWidth()), h = U.Num(f:GetHeight()) }
end
local function reinstate(f, rec)
  if not rec then return end
  if #rec.pts > 0 then
    f:ClearAllPoints()
    for _, q in ipairs(rec.pts) do pcall(f.SetPoint, f, q[1], q[2], q[3], q[4], q[5]) end
  end
  if rec.w and rec.h then f:SetSize(rec.w, rec.h) end
end

-- A bar whose new size would run off the screen is brought back just enough to be whole. Its anchor stays the
-- anchor it has (the game's, or the one you gave it in Edit layout); only the offset moves, and only when needed.
local function keepVisible(def)
  local bar = _G[def.bar]
  if type(bar) ~= "table" or not bar.GetLeft or (U.Num(bar:GetNumPoints()) or 0) ~= 1 then return end
  local l, t, r, b = U.Num(bar:GetLeft()), U.Num(bar:GetTop()), U.Num(bar:GetRight()), U.Num(bar:GetBottom())
  local bs, us = U.Num(bar:GetEffectiveScale()) or 1, U.Num(UIParent:GetEffectiveScale()) or 1
  local uw, uh = U.Num(UIParent:GetWidth()), U.Num(UIParent:GetHeight())
  if not (l and t and r and b and uw and uh) or bs <= 0 then return end
  local sw, sh = uw * us / bs, uh * us / bs
  local dx, dy = 0, 0
  if r > sw then dx = sw - r end
  if l + dx < 0 then dx = -l end
  if t > sh then dy = sh - t end
  if b + dy < 0 then dy = -b end
  if dx ~= 0 or dy ~= 0 then
    local p, rel, rp, x, y = bar:GetPoint(1)
    x, y = U.Num(x), U.Num(y)
    if not (p and x and y) then return end
    B.placing = true
    bar:ClearAllPoints(); bar:SetPoint(p, rel, rp, x + dx, y + dy)
    B.placing = false
    if def.reg and SC.Layout and SC.Layout.SavedPoint and SC.Layout:SavedPoint(def.key) then SC.Layout:SavePoint(def.key) end
  end
end

-- Put the game's own arrangement back, explicitly: every button's remembered anchors and size, the bar's own
-- anchors and size (unless you moved it in Edit layout, which Layout owns), then ask the game to lay it out.
local function releaseLayout(def)
  if not def.laid then return end
  local bar = _G[def.bar]
  B.laying = true
  for _, b in ipairs(barButtons(def)) do reinstate(b, def.lay and def.lay[b]) end
  if type(bar) == "table" then
    def.releasing = true
    if not def.placed then restoreBar(def) elseif def.origW and def.origH then bar:SetSize(def.origW, def.origH) end
    def.releasing = false
    if type(bar.UpdateGridLayout) == "function" then pcall(bar.UpdateGridLayout, bar) end
  end
  B.laying = false
  def.laid = false; def.lay = nil; def.slots = nil
end

local function applyLayout(def)
  local bar = _G[def.bar]
  if type(bar) ~= "table" or not bar.SetSize then return end
  -- The main bar's buttons sit in a container frame inside the bar. Until that is confirmed in the live client
  -- (see /h3z0ui probebars), custom arrangement is offered on the other bars only.
  local want = B.ARRANGE and B:Get("enabled") and not B.fight[def.id] and B:Get("layout", def.id) == "custom" and (def.id ~= "main" or B.allowMainLayout)
  if not want then releaseLayout(def) return end
  local em = _G.EditModeManagerFrame
  if em and em.IsShown and em:IsShown() then return end       -- never while the game's Edit Mode is open
  local btns = barButtons(def)
  if #btns == 0 then return end
  if not def.laid then       -- remember the game's own state first
    def.lay = {}
    for _, b in ipairs(btns) do def.lay[b] = capture(b) end
    if not def.origPoints then snapshot(def) end
    local c = capture(bar); def.origW, def.origH = c.w, c.h
  end
  local shown = {}
  for _, b in ipairs(btns) do local ok, v = pcall(b.IsShown, b); if ok and not U.IsSecret(v) and v then shown[#shown + 1] = b end end
  if #shown == 0 then shown = btns end
  local n = #shown
  local S, G = B:Get("btnSize", def.id), B:Get("spacing", def.id)
  local P = math.max(1, math.min(n, B:Get("perLine", def.id)))
  local vertical = B:Get("orient", def.id) == "v"
  local lines = math.ceil(n / P)
  local cols, rows = (vertical and lines or P), (vertical and P or lines)
  local w, h = cols * S + (cols - 1) * G, rows * S + (rows - 1) * G
  B.laying = true
  local slots = {}   -- where each button belongs in this arrangement (checked later by layoutIntact)
  for k, b in ipairs(shown) do
    local i = k - 1
    local col, row
    if vertical then row = i % P; col = math.floor(i / P) else col = i % P; row = math.floor(i / P) end
    local x, y = col * (S + G), -row * (S + G)
    slots[#slots + 1] = { b = b, x = x, y = y }
    local p, rel, _, px0, py0 = b:GetPoint(1)
    if not (b:GetNumPoints() == 1 and p == "TOPLEFT" and rel == bar and near(U.Num(px0), x) and near(U.Num(py0), y)) then
      b:ClearAllPoints(); b:SetPoint("TOPLEFT", bar, "TOPLEFT", x, y)
    end
    if not (near(U.Num(b:GetWidth()), S) and near(U.Num(b:GetHeight()), S)) then b:SetSize(S, S) end
  end
  if not (near(U.Num(bar:GetWidth()), w) and near(U.Num(bar:GetHeight()), h)) then bar:SetSize(w, h) end
  B.laying = false
  def.laid = true
  def.gridW, def.gridH = w, h
  def.slots = slots
end

-- Is the bar still arranged the way the selected Stormcall layout says? Reads only: the bar's size and where its
-- first and last button sit. A value that cannot be read counts as "fine" (never act on what we cannot see).
local function layoutIntact(def)
  local bar = _G[def.bar]
  if type(bar) ~= "table" or not def.laid or not def.gridW then return true end
  local w, h = U.Num(bar:GetWidth()), U.Num(bar:GetHeight())
  if (w ~= nil and not near(w, def.gridW)) or (h ~= nil and not near(h, def.gridH)) then return false end
  local s = def.slots
  if s and #s > 0 then
    for _, k in ipairs({ 1, #s }) do
      local e = s[k]
      if e and e.b and e.b.GetPoint then
        local p, rel, _, x, y = e.b:GetPoint(1)
        x, y = U.Num(x), U.Num(y)
        if p ~= nil and x ~= nil and y ~= nil and not (e.b:GetNumPoints() == 1 and p == "TOPLEFT" and rel == bar and near(x, e.x) and near(y, e.y)) then return false end
      end
    end
  end
  return true
end
B.layoutIntact = layoutIntact

-- The game re-laying a bar out (Edit Mode, bar changes) asks us to re-apply, once, after a short pause.
-- If the two ever keep undoing each other, we stop and give the game its arrangement back.
local function layoutHook(def)
  if B.laying or B.fight[def.id] then return end
  local now = GetTime and GetTime() or 0
  def.hookTimes = def.hookTimes or {}
  local t = def.hookTimes
  t[#t + 1] = now
  while #t > 0 and now - t[1] > 60 do table.remove(t, 1) end
  local recent = 0
  for _, x in ipairs(t) do if now - x <= 3 then recent = recent + 1 end end
  -- Two ways to be fighting the game's layout manager: a burst (more than 8 in 3 s) or a slow, steady tug of war (12 in a minute).
  if (recent > 8 or #t >= 12) and B:Get("layout", def.id) == "custom" then
    B.fight[def.id] = true            -- handed back; nothing restarts it by itself ...
    if SC.cdb then SC.cdb.barsFight = type(SC.cdb.barsFight) == "table" and SC.cdb.barsFight or {}; SC.cdb.barsFight[def.id] = true end   -- ... not even a /reload
    SC:Print("Action bars: the game keeps re-arranging " .. def.name .. ", so H3z0 UI has handed it back. The Action bars page says how to try again.")
    B.stats.handedBack = (B.stats.handedBack or 0) + 1
    if SC.Diag and SC.Diag.Note then   -- diagnostics only: a note in our own timeline
      SC.Diag:Note(string.format("BAR HANDED BACK TO BLIZZARD bar=%s after %d repairs in 3 s / %d in 60 s (the game keeps undoing the arrangement); Try again on the Action bars page", def.id, recent, #t))
    end
    SC:Fire("SC_BARS_CHANGED", "fight", def.id)
  end
  B:Request()
end

-- A bar handed back stays handed back across /reload, until the player says "Try again".
function B:LoadFight()
  B.fight = {}
  if SC.cdb and type(SC.cdb.barsFight) == "table" then for id, v in pairs(SC.cdb.barsFight) do if v then B.fight[id] = true end end end
end
SC:OnReady(function() B:LoadFight() end)
B.noteRelayout = layoutHook   -- the game re-laid a bar out (also how the tests simulate it)

function B:TryAgain(id)
  local def
  for _, d in ipairs(B.BARS) do if d.id == id then def = d end end
  if not def then return end
  B.fight[id] = nil; def.hookTimes = nil
  if SC.cdb and type(SC.cdb.barsFight) == "table" then SC.cdb.barsFight[id] = nil end
  SC:Fire("SC_BARS_CHANGED", "fight", id)
  B:Request()
end

-- The main bar's gryphons and frame: hidden on request, put back on switching off.
local function applyArt(def)
  if def.id ~= "main" then return end
  local bar = _G[def.bar]
  if type(bar) ~= "table" then return end
  local on = B:Get("enabled")
  local parts = { { "EndCaps", on and B:Get("hideArt", def.id) }, { "BorderArt", on and B:Get("hideFrame", def.id) } }
  -- the dividers between the main bar's buttons (gold, the game's own art; found by their art name, a read)
  local hideDiv = on and B:Get("hideFrame", def.id)
  def.dividers = def.dividers or setmetatable({}, { __mode = "k" })
  local function scan(f, depth)
    if depth > 2 or type(f) ~= "table" then return end
    local okR, regs = pcall(function() return { f:GetRegions() } end)
    if okR then
      for _, t in ipairs(regs) do
        local okA, at = pcall(function() return t.GetAtlas and t:GetAtlas() end)
        if okA and type(at) == "string" and not (issecretvalue and issecretvalue(at)) and at:lower():find("divider", 1, true) then def.dividers[t] = true end
      end
    end
    local okC, kids = pcall(function() return { f:GetChildren() } end)
    if okC then for _, c in ipairs(kids) do if c ~= bar.EndCaps then scan(c, depth + 1) end end end
  end
  pcall(scan, bar, 0)
  def.divAlpha = def.divAlpha or setmetatable({}, { __mode = "k" })
  for t in pairs(def.dividers) do
    if hideDiv then
      if def.divAlpha[t] == nil then local okG, a = pcall(t.GetAlpha, t); def.divAlpha[t] = (okG and type(a) == "number" and not (issecretvalue and issecretvalue(a)) and a > 0.05) and a or 1 end
      pcall(t.SetAlpha, t, 0)
    elseif def.divAlpha[t] ~= nil then pcall(t.SetAlpha, t, def.divAlpha[t]); def.divAlpha[t] = nil end
  end
  for _, part in ipairs(parts) do
    local k, hide = part[1], part[2]
    local r = bar[k]
    if type(r) == "table" and r.SetAlpha then
      if hide then
        if def.artAlpha == nil then def.artAlpha = {} end
        -- (0.4.32: a remembered 0 would never bring the art back; "back" is always visible)
        if def.artAlpha[k] == nil then local ok, a = pcall(r.GetAlpha, r); def.artAlpha[k] = (ok and type(a) == "number" and not (issecretvalue and issecretvalue(a)) and a > 0.05) and a or 1 end
        r:SetAlpha(0)
      elseif def.artAlpha and def.artAlpha[k] ~= nil then r:SetAlpha(def.artAlpha[k]); def.artAlpha[k] = nil end
    end
  end
end

---------------------------------------------------------------------------
-- Layout: each bar joins Stormcall's Layout (Edit layout: move, lock, scale, opacity, profiles)
---------------------------------------------------------------------------
B.allowMainLayout = false
-- Look only (owner 2026-11-14, 0.4.1): Stormcall no longer moves, scales or re-arranges the game's action bars. Moving an Edit Mode bar
-- from addon code taints the game's own re-layout of it, which the game then blocks in combat (live probe: MultiBarBottomLeft/Right and
-- StanceBar ClearAllPointsBase/SetPointBase blocked) and a bar left half-placed can vanish. Until arrangement goes through the game's
-- Edit Mode layouts, the bars are not registered with Layout, never placed or snapshotted, and the custom arrangement is not applied.
-- The look (skin, colours, text, panels) and fading (opacity is not protected) still apply.
B.ARRANGE = false
B.fight = {}            -- bars handed back to the game after repeated conflicts; cleared only by /reload or "Try again"
B.stats = { buttons = 0, bars = 0, errors = 0, checks = 0, corrections = 0 }
local function allDefs()
  local t = {}
  for _, d in ipairs(B.BARS) do t[#t + 1] = d end
  t[#t + 1] = B.XP
  return t
end

function B:RegisterLayout()
  if not B.ARRANGE then return end   -- look only: the game's Edit Mode places the bars
  local L = SC.Layout
  if not L or (InCombatLockdown and InCombatLockdown()) then return end
  for _, def in ipairs(allDefs()) do
    local bar = _G[def.bar]
    if type(bar) == "table" and bar.GetPoint and not def.reg then
      local n = U.Num(bar.GetNumPoints and bar:GetNumPoints()) or 0
      if n >= 1 then
        snapshot(def)
        local first = def.origPoints[1]
        local key = "bar." .. def.id
        local ok = pcall(L.Register, L, bar, key, { first[1], first[2], first[3], first[4] or 0, first[5] or 0 },
          { group = "bars", title = (def.id == "xp") and "Experience bar" or ("Action bar: " .. def.name), contextual = false, native = true,
            ownAlpha = true, noHudScale = true, nativePlace = true, anchorTopLeft = true, active = function() return B:Get("enabled") end })
        def.reg = ok and true or false
        def.key = key
      end
    end
  end
end

-- Who owns a bar's place?
--   * A bar you have NOT moved in Edit layout belongs to the game (Blizzard's Edit Mode). We never place it;
--     we only remember where the game has it, so we can put it back exactly there.
--   * A bar you HAVE moved belongs to Stormcall while the module is on. Blizzard's Edit Mode is left alone
--     while it is open; when it closes (or the game re-applies its layout) we check once and re-place the bar
--     only if it is no longer where you put it.
--   * Module off, or "Reset position": the bar goes back to the place we remembered.
-- No timer: the check runs on events (Edit Mode closing or re-applying, entering the world, combat ending,
-- a new resolution or UI scale), after a short pause so bursts count once, and does nothing if nothing moved.

snapshot = function(def)
  local bar = _G[def.bar]
  if type(bar) ~= "table" or not bar.GetNumPoints then return end
  local n = U.Num(bar:GetNumPoints()) or 0
  if n < 1 then return end
  local pts = {}
  for i = 1, n do pts[i] = { bar:GetPoint(i) } end
  def.origPoints = pts
  def.origW, def.origH = U.Num(bar:GetWidth()), U.Num(bar:GetHeight())
  local ok, sc = pcall(bar.GetScale, bar)
  def.origScale = ok and U.Num(sc) or 1
end

-- A bar back to the game's own place and look (module off, or Reset).
restoreBar = function(def)
  local bar = _G[def.bar]
  if type(bar) ~= "table" or not def.origPoints then return end
  if InCombatLockdown and InCombatLockdown() then B.restorePending = true return end
  B.placing = true
  bar:ClearAllPoints()
  for _, p in ipairs(def.origPoints) do pcall(bar.SetPoint, bar, p[1], p[2], p[3], p[4], p[5]) end
  if not def.laid or def.releasing then if def.origW and def.origH and bar.SetSize then pcall(bar.SetSize, bar, def.origW, def.origH) end end
  if bar.SetScale then pcall(bar.SetScale, bar, def.origScale or 1) end
  if bar.SetAlpha then pcall(bar.SetAlpha, bar, 1) end
  B.placing = false
  def.placed = false
end

local function sameSpot(bar, pos)
  local p, rel, _, x, y = bar:GetPoint(1)
  x, y = U.Num(x), U.Num(y)
  return p == pos[1] and rel == UIParent and x and y and math.abs(x - pos[3]) <= 0.6 and math.abs(y - pos[4]) <= 0.6
end

local function editingNow()
  local em = _G.EditModeManagerFrame
  if em and em.IsShown and em:IsShown() then return true end
  return SC.Layout and SC.Layout.editing and true or false
end

-- While one of our arrangements is applied, a bar nobody moved in Edit layout is still the game's to place. If the game moved
-- it (a saved Edit Mode change), remember where it is now, so putting the game's own place back later is not out of date.
-- Anchors only: the bar's size is ours while it is arranged, so it is not touched here.
-- Diagnostics only: a recovery that had to wait for combat to end is noted once per kind per combat (a note in our own
-- timeline; no frame is read or changed). Cleared when combat ends.
local deferNoted = {}
local function noteDeferred(kind, why)
  B.deferredOpen = true
  if deferNoted[kind] then return end
  deferNoted[kind] = true
  B.stats.deferred = (B.stats.deferred or 0) + 1
  if SC.Diag and SC.Diag.Note then
    SC.Diag:Note(string.format("LAYOUT RECOVERY DEFERRED (combat lockdown): %s%s; it runs when combat ends", kind, why and (" requested by " .. tostring(why)) or ""))
  end
end
SC:On("PLAYER_REGEN_ENABLED", function() deferNoted = {} end)

local function refreshPlace(def)
  local bar = _G[def.bar]
  if def.placed or type(bar) ~= "table" or not bar.GetNumPoints then return end
  local n = U.Num(bar:GetNumPoints()) or 0
  if n < 1 then return end
  local pts = {}
  for i = 1, n do pts[i] = { bar:GetPoint(i) } end
  def.origPoints = pts
end

function B:Reconcile()
  local L = SC.Layout
  if not (L and L.SavedPoint) or not B:Get("enabled") then return end
  if InCombatLockdown and InCombatLockdown() then B.reconcilePending = true; noteDeferred("layout check", B.reconcileWhy) return end
  if editingNow() then B.reconcilePending = true return end   -- never while either editor is open
  B.reconcilePending = false
  B.stats.checks = B.stats.checks + 1
  for _, def in ipairs(allDefs()) do
    local bar = _G[def.bar]
    if def.reg and type(bar) == "table" then
      local pos = L:SavedPoint(def.key)
      if pos then
        if not sameSpot(bar, pos) then
          B.placing = true; L:Place(def.key); B.placing = false
          def.placed = true; B.stats.corrections = B.stats.corrections + 1
        end
      elseif def.placed then
        restoreBar(def)                   -- its saved place was reset: back to the game's
      else
        if not def.laid then snapshot(def) else refreshPlace(def) end   -- the game's own place, remembered as it is now (never a place we made)
      end
      if def.laid and not layoutIntact(def) then
        -- The game re-laid it out under us (Edit Mode discarding or reverting, a layout switch ...): the bar no longer matches the
        -- selected arrangement. Counted for the guard, noted for the diagnostics, and applied again.
        B.stats.mismatches = (B.stats.mismatches or 0) + 1
        def.recovering = true
        if SC.Diag and SC.Diag.Note then
          local function n(v) v = U.Num(v); return v and (math.floor(v * 10 + 0.5) / 10) or "?" end
          SC.Diag:Note(string.format("LAYOUT MISMATCH bar=%s (%s): the bar is %sx%s, the selected arrangement is %sx%s; re-applying", def.id, tostring(B.reconcileWhy or "check"), n(bar:GetWidth()), n(bar:GetHeight()), n(def.gridW), n(def.gridH)))
        end
        layoutHook(def)
      end
      if def.laid then keepVisible(def) end   -- a new resolution or UI scale: keep the whole bar on screen
    end
  end
  if B.deferredOpen then   -- diagnostics only: the check that waited for combat has now run (reads only)
    B.deferredOpen = false
    local armed, off = 0, 0
    for _, def in ipairs(B.BARS) do if def.laid then armed = armed + 1; if not layoutIntact(def) then off = off + 1 end end end
    if SC.Diag and SC.Diag.Note then
      SC.Diag:Note(string.format("LAYOUT RECOVERY RAN AFTER COMBAT: %d of %d arranged bar(s) match their arrangement%s", armed - off, armed, off > 0 and " (the rest are repaired by the next check)" or ""))
    end
  end
end

local rtimer
function B:RequestReconcile(why)
  if why and not B.reconcileWhy then B.reconcileWhy = why end
  if rtimer or B.placing then return end
  rtimer = true
  C_Timer.After(0.3, function() rtimer = nil; B:Reconcile(); B.reconcileWhy = nil end)
end

-- The safety net. Recovery used to depend on being told that Edit Mode closed (one callback). If that is ever not
-- delivered (switched off, not registered, or a close that raises no event, like Discard), a bar stayed wrong until /reload.
-- This looks, once a second, at two things, and only while one of our arrangements is applied (otherwise it returns at
-- once): whether Edit Mode has just closed, and whether a bar still matches the arrangement selected for it. Reads only;
-- never in combat; the repair itself goes through the same single, de-duplicated path as every other trigger.
function B:Watch()
  if not B:Get("enabled") then return end
  local armed = false
  for _, def in ipairs(B.BARS) do if def.laid then armed = true; break end end
  if not armed then B.sawEdit = false; return end
  if InCombatLockdown and InCombatLockdown() then return end
  if editingNow() then B.sawEdit = true; return end
  if B.sawEdit then B.sawEdit = false; B:RequestReconcile("edit mode closed"); return end
  for _, def in ipairs(B.BARS) do
    if def.laid and not B.fight[def.id] and not layoutIntact(def) then B:RequestReconcile("geometry check"); return end
  end
end

---------------------------------------------------------------------------
-- Fade: a bar can rest faded until you point at it (or fight). Opacity is not protected, so it runs in combat.
---------------------------------------------------------------------------
local fade = CreateFrame("Frame")
local acc, wacc = 0, 0
fade:SetScript("OnUpdate", function(_, dt)
  if not B:Get("enabled") then return end
  wacc = wacc + (dt or 0)
  if wacc >= 1 then wacc = 0; local ok = pcall(B.Watch, B); if not ok then B.stats.errors = B.stats.errors + 1 end end
  acc = acc + (dt or 0)
  if acc < 0.04 then return end
  local step = math.min(1, acc * 9); acc = 0
  local L = SC.Layout
  for _, def in ipairs(allDefs()) do
    local bar = _G[def.bar]
    if (def.reg or not B.ARRANGE) and type(bar) == "table" and bar.SetAlpha then
      local mode = B:Get("fade", def.id)
      local base = (def.reg and L and L:Get(def.key).alpha) or 1
      -- Nothing to do (no fading, full opacity): leave the game's frame completely alone.
      if not (mode == "off" and def.fadeCur == nil and base == 1) then
        local want = 1
        if mode == "mouseover" or mode == "rest" then
          local over = false
          if bar.IsMouseOver then local ok, v = pcall(bar.IsMouseOver, bar); over = (ok and not U.IsSecret(v) and v) and true or false end   -- 0.4.51 audit: a hidden (secret) answer is never tested
          local fighting = InCombatLockdown and InCombatLockdown()
          if over or (mode == "rest" and fighting) then want = 1 else want = B:Get("fadeAlpha", def.id) end
        end
        local cur = def.fadeCur or 1
        cur = cur + (want - cur) * step
        if math.abs(cur - want) < 0.01 then cur = want end
        if cur ~= def.fadeCur or def.fadeBase ~= base then def.fadeCur = cur; def.fadeBase = base; pcall(bar.SetAlpha, bar, (cur < 1) and math.max(0.15, base * cur) or base) end
        if mode == "off" and cur == 1 and base == 1 then def.fadeCur = nil end   -- back to full: stop touching it
      end
    end
  end
end)

---------------------------------------------------------------------------
-- Apply, restore, and the combat rule
---------------------------------------------------------------------------
local pending = false

function B:Apply()
  if InCombatLockdown and InCombatLockdown() then pending = true; noteDeferred("arrangement apply") return false end
  pending = false
  B.stats.errors = 0
  local on = B:Get("enabled")
  if on then B:RegisterLayout() end
  local n, bars = 0, 0
  for _, def in ipairs(B.BARS) do
    if _G[def.bar] then bars = bars + 1 end
    do local okL, eL = pcall(applyLayout, def); if not okL then B.laying = false; B.stats.errors = B.stats.errors + 1; B.lastError = "arrangement: " .. tostring(eL) end end
    if def.recovering and def.laid and layoutIntact(def) then
      def.recovering = nil
      B.stats.recovered = (B.stats.recovered or 0) + 1
      if SC.Diag and SC.Diag.Note then SC.Diag:Note("LAYOUT RECOVERED bar=" .. def.id .. " (back to the selected arrangement)") end
    end
    local skinOn = on and B:Get("skin", def.id) ~= nil
    for i = 1, 12 do
      local b = _G[def.prefix .. i]
      if type(b) == "table" and b.SetAlpha then
        local ok, e = pcall(on and skinButton or unskinButton, b, def)
        if ok then n = n + 1 else B.stats.errors = B.stats.errors + 1; B.lastError = tostring(e) end
      end
    end
    pcall(applyPanel, def); pcall(applyArt, def)
    if not on then restoreBar(def); def.fadeCur = nil end
  end
  restoreBar(B.XP)
  if not on then B.XP.fadeCur = nil end
  if on and SC.Layout then
    for _, def in ipairs(allDefs()) do if def.reg and def.key then B.placing = true; SC.Layout:Place(def.key); SC.Layout:Apply(def.key); B.placing = false; def.placed = SC.Layout:SavedPoint(def.key) ~= nil; if def.laid then keepVisible(def) end end end
  end
  B.stats.buttons = on and n or 0
  B.stats.bars = bars
  return true
end

local timer
function B:Request()
  if not SC.isReady then return end
  if timer then return end
  timer = true
  C_Timer.After(0.1, function() timer = nil; B:Apply() end)
end

SC:On("PLAYER_REGEN_ENABLED", function() if pending then B:Apply() end end)
SC:On("PLAYER_ENTERING_WORLD", function() if B:Get("enabled") then C_Timer.After(1.5, function() B:Request() end); C_Timer.After(4, function() B:Request() end) end end)
SC:On("EDIT_MODE_LAYOUTS_UPDATED", function() if B:Get("enabled") then B:Request() end end)
SC:OnReady(function() if B:Get("enabled") then C_Timer.After(2, function() B:Request() end) end end)
SC:Listen("SC_LAYOUT_WIDGET", function(key) if type(key) == "string" and key:match("^bar%.") then B:Request() end end)
-- Blizzard's Edit Mode closing: the game's own EventRegistry (no script hooks on its frames).
SC:OnReady(function()
  local er = _G.EventRegistry
  -- Switch precisionEditCallback (SC.Diag): read once at startup; off = this registration never happens.
  if er and er.RegisterCallback and not B.emHooked and SC.Diag:Allowed("precisionEditCallback") then
    B.emHooked = true
    SC.Diag:Registered("precisionEditCallback", "EventRegistry EditMode.Exit")
    pcall(er.RegisterCallback, er, "EditMode.Exit", function() B:Request(); B:RequestReconcile("edit mode exit") end, B)
  end
end)
-- Events that can change where the game puts a bar.
SC:On("EDIT_MODE_LAYOUTS_UPDATED", function() B:RequestReconcile() end)
SC:On("PLAYER_ENTERING_WORLD", function() B:RequestReconcile() end)
SC:On("PLAYER_REGEN_ENABLED", function() if B.reconcilePending or B.restorePending then B.restorePending = false; B:RequestReconcile() end end)
SC:Listen("SC_LAYOUT_EDIT", function(on) if not on then B:RequestReconcile() end end)
SC:Listen("SC_SCREEN_CHANGED", function() B:RequestReconcile() end)
SC:Listen("SC_POSITIONS_RESET", function() B:RequestReconcile() end)
-- (No hooks on the game's bar frames: a bar the game re-lays out is noticed by the checks above, which run on events.)

---------------------------------------------------------------------------
-- Combat visibility log (read only): how each bar looks a moment after combat starts, a few seconds in, and
-- when it ends. Kept per character (the last six), shown by /h3z0ui probebars. It changes nothing; it is how a bar
-- that goes missing in combat is caught with facts (shown, opacity, size, whether a button takes the mouse).
---------------------------------------------------------------------------
local function barState(def)
  local bar = _G[def.bar]
  if type(bar) ~= "table" then return def.id .. "=missing" end
  local function n(v) v = U.Num(v); return v and (math.floor(v * 100 + 0.5) / 100) or "?" end
  local shown = bar.IsShown and select(2, pcall(bar.IsShown, bar))
  local a = bar.GetAlpha and select(2, pcall(bar.GetAlpha, bar))
  local ea = bar.GetEffectiveAlpha and select(2, pcall(bar.GetEffectiveAlpha, bar))
  local w = bar.GetWidth and select(2, pcall(bar.GetWidth, bar))
  local h = bar.GetHeight and select(2, pcall(bar.GetHeight, bar))
  local b1 = _G[def.prefix .. "1"]
  local bt = ""
  if type(b1) == "table" then
    local bs = b1.IsShown and select(2, pcall(b1.IsShown, b1))
    local bea = b1.GetEffectiveAlpha and select(2, pcall(b1.GetEffectiveAlpha, b1))
    local bm = b1.IsMouseEnabled and select(2, pcall(b1.IsMouseEnabled, b1))
    bt = string.format(" b1(shown=%s ea=%s mouse=%s)", tostring(bs), tostring(n(bea)), tostring(bm))
  end
  return string.format("%s shown=%s a=%s ea=%s %sx%s%s", def.id, tostring(shown), tostring(n(a)), tostring(n(ea)), tostring(n(w)), tostring(n(h)), bt)
end
function B:SnapshotCombat(tag)
  if not SC.cdb then return end
  local parts = {}
  for _, def in ipairs(B.BARS) do parts[#parts + 1] = barState(def) end
  local log = type(SC.cdb.barsCombatLog) == "table" and SC.cdb.barsCombatLog or {}
  SC.cdb.barsCombatLog = log
  log[#log + 1] = string.format("%s %s skin=%s | %s", (date and date("%H:%M:%S")) or "?", tag, B:Get("enabled") and "ON" or "off", table.concat(parts, " | "))
  while #log > 6 do table.remove(log, 1) end
end
function B:CombatLines()
  local out = {}
  local log = SC.cdb and SC.cdb.barsCombatLog
  if type(log) == "table" and #log > 0 then for _, l in ipairs(log) do out[#out + 1] = "bars combat log: " .. l end
  else out[1] = "bars combat log: nothing recorded yet (it fills in at the next combat)" end
  return out
end
SC:On("PLAYER_REGEN_DISABLED", function()
  C_Timer.After(0.5, function() B:SnapshotCombat("combat +0.5s") end)
  C_Timer.After(5, function() B:SnapshotCombat("combat +5s") end)
end)
SC:On("PLAYER_REGEN_ENABLED", function() C_Timer.After(0.5, function() B:SnapshotCombat("combat over") end) end)

---------------------------------------------------------------------------
-- Report and slash command
---------------------------------------------------------------------------
function B:ProbeLine()
  local masks, reg = 0, 0
  for _, def in ipairs(B.BARS) do
    for i = 1, 12 do local b = _G[def.prefix .. i]; local sk = type(b) == "table" and SKINS[b]; if sk and sk.maskOn then masks = masks + 1 end end
    if def.reg then reg = reg + 1 end
  end
  return string.format("action bars skin: %s · %d buttons on %d bars · icon masks %d · bars in Layout %d%s · position checks %d, corrections %d · layout: mismatches %d, recovered %d, deferred by combat %d, handed back %d · errors %d%s",
    B:Get("enabled") and "ON" or "off", B.stats.buttons, B.stats.bars, masks, reg + (B.XP.reg and 1 or 0), "", B.stats.checks, B.stats.corrections, B.stats.mismatches or 0, B.stats.recovered or 0, B.stats.deferred or 0, B.stats.handedBack or 0, B.stats.errors, B.lastError and (" (" .. B.lastError .. ")") or "")
end

SC:RegisterSlash("bars", "action bars: on|off, panel on|off, set <key> <value>, reset [bar], probe", function(arg)
  local a, rest = (arg or ""):match("^(%S*)%s*(.-)$")
  a = a:lower()
  if a == "on" or a == "off" then
    B:Set("enabled", a == "on"); SC:Print("H3z0UISB Action Bars " .. a .. (a == "off" and ". Your bars are back to the game's look; /reload makes sure." or "."))
  elseif a == "panel" and (rest == "on" or rest == "off") then B:Set("panel", rest == "on"); SC:Print("Bar panels " .. rest .. ".")
  elseif a == "reset" then
    if rest ~= "" then B:ResetBar(rest); SC:Print("Reset " .. rest .. ".") else B:ResetAll(); SC:Print("All action bar settings reset.") end
  elseif a == "set" then
    local k, v = rest:match("^(%S+)%s+(%S+)$")
    if not k or B.defaults[k] == nil then SC:Print("Settings: " .. (function() local t = {} for key in pairs(B.defaults) do t[#t + 1] = key end table.sort(t) return table.concat(t, ", ") end)()) return end
    local val = v
    if v == "true" or v == "on" then val = true elseif v == "false" or v == "off" then val = false elseif tonumber(v) then val = tonumber(v) end
    B:Set(k, val); SC:Print(k .. " = " .. tostring(val))
  elseif a == "probe" then
    if SC.Diagnostics and SC.Diagnostics.Show then SC.Diagnostics:Show(B:ProbeLine() .. "\n" .. table.concat(SC:BarProbeLines(), "\n"), "H3z0UISB action bars") else SC:Print(B:ProbeLine()) end
  else
    SC:Print(B:ProbeLine() .. ". /h3z0ui bars on|off | panel on|off | set <key> <value> | reset [bar] | probe. Move, scale and lock bars in Edit layout.")
  end
end)
