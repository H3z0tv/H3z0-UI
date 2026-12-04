-- Notification arbitration: every Stormcall module asks here before it
-- puts something on screen, so a boss warning is never buried under an
-- auction tip, and fourteen addons never compete for your attention.
--
-- Four tiers:
--   critical   the alert line, centre screen: boss mechanics, dispels and
--              interrupts, combat utility. Shown in combat. Never pushed off
--              by anything less important, nor by an unrelated module at
--              the same tier: those wait their turn (a short queue).
--   important  the alert line too, a step quieter: PvP, tracked rares.
--              Never displaces a critical alert.
--   ordinary   a toast card: guide, training, gold, Stormcall itself. Held
--              back in combat (gold and Stormcall notices are dropped);
--              click to dismiss.
--   low        no pop-up: kept in the notice history only.
-- Controls (the Notices tab, /h3z0ui alerts): a quiet mode ("all", "focused":
-- ordinary notices go to the history, "critical": only critical ones pop up),
-- each category on/off and sound on/off, each module on/off, a master sound
-- switch, and the history of the last 60 notices with what became of each.
-- A module that's suspended shows nothing; one whose interface is hidden
-- only adds to the history (SC.Addons).
--
-- SC.Notify:Post{ category, key, title, body, ttl, sound, owner, kind, module, toast, low }
-- Categories, most important first:
--   encounter (1)  dispel (2)  combat (3)  pvp (4)  rare (5)  journey (5)
--   progression (6)  economy (7)  system (8)

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI
local K = SC.Kit
local N = {}
SC.Notify = N

N.categories = {
  encounter   = { rank = 1, tier = "critical", label = "Boss mechanics", urgent = true, color = { 0.93, 0.36, 0.33 }, module = "H3z0UI_Tools" },
  dispel      = { rank = 2, tier = "critical", label = "Dispels and interrupts", urgent = true, color = { 0.24, 0.86, 0.66 }, module = "H3z0UI_Tools" },
  combat      = { rank = 3, tier = "critical", label = "Combat utility", urgent = true, color = { 0.42, 0.66, 0.98 }, module = "H3z0 UI" },
  pvp         = { rank = 4, tier = "important", label = "PvP", urgent = true, color = { 0.69, 0.55, 0.95 }, module = "H3z0UI_Tools" },
  rare        = { rank = 5, tier = "important", label = "Rares", urgent = true, color = { 0.95, 0.78, 0.34 }, module = "H3z0UI_Tools" },
  journey     = { rank = 5, tier = "ordinary", label = "Guide and quests", color = { 0.42, 0.66, 0.98 }, module = "H3z0UI_Tools" },
  progression = { rank = 6, tier = "ordinary", label = "Training and class quests", color = { 0.52, 0.84, 0.62 }, module = "H3z0 UI" },
  economy     = { rank = 7, tier = "ordinary", label = "Gold, items and professions", color = { 0.90, 0.75, 0.35 }, module = "H3z0UI_Tools" },
  system      = { rank = 8, tier = "ordinary", label = "H3z0 UI", color = { 0.67, 0.70, 0.73 }, module = "H3z0 UI" },
}
N.order = { "encounter", "dispel", "combat", "pvp", "rare", "journey", "progression", "economy", "system" }
N.modes = { "all", "focused", "critical" }
N.modeText = { all = "Everything: every kind you leave on can pop up, the most important first", focused = "Focused: guide, gold and H3z0 UI notices go to the history",
  critical = "Critical only: just boss, dispel and combat alerts pop up" }

local function settings()
  SC.settings.notify = type(SC.settings.notify) == "table" and SC.settings.notify or {}
  return SC.settings.notify
end
local function cfg(cat)
  local s = settings()
  local c = s[cat]
  if type(c) ~= "table" then c = {}; s[cat] = c end
  return c
end

function N:Enabled(cat) return cfg(cat).off ~= true end
function N:SoundOn(cat) return cfg(cat).mute ~= true and settings().sound ~= false end
function N:SetEnabled(cat, on) if N.categories[cat] then cfg(cat).off = (not on) or nil end end
function N:SetSound(cat, on) if N.categories[cat] then cfg(cat).mute = (not on) or nil end end
function N:Mode() local m = settings().mode; return (m == "focused" or m == "critical") and m or "all" end
function N:SetMode(m) if m == "all" or m == "focused" or m == "critical" then settings().mode = m; return true end return false end
function N:ModuleOn(module) local m = settings().modules; return not (type(m) == "table" and m[module] == false) end
function N:SetModule(module, on)
  local s = settings()
  s.modules = type(s.modules) == "table" and s.modules or {}
  if on then s.modules[module] = nil else s.modules[module] = false end
end

---------------------------------------------------------------------------
-- Visual owners: when two modules could show the same thing (a purgeable
-- buff on a nameplate and in the PvP frame), only the owner shows it.
---------------------------------------------------------------------------
N.claims = {}   -- kind -> { { module, rank } }
-- active (optional): a function; the claim only counts while it returns
-- true (e.g. Encounters owns "interrupt" only during a fight, with its
-- banner on).
function N:Claim(kind, module, rank, active)
  N.claims[kind] = N.claims[kind] or {}
  for _, c in ipairs(N.claims[kind]) do if c.module == module then c.rank = rank or 50; c.active = active return end end
  table.insert(N.claims[kind], { module = module, rank = rank or 50, active = active })
end

-- The module that should draw this kind of thing: your choice, else the
-- lowest rank among modules that are loaded and switched on.
function N:Owner(kind)
  local pick = type(settings().owners) == "table" and settings().owners[kind]
  local best
  for _, c in ipairs(N.claims[kind] or {}) do
    local on = (not SC.ModuleEnabled or SC:ModuleEnabled(c.module)) and (not c.active or c.active() and true or false)
    if on and c.module == pick then return c.module end
    if on and (not best or c.rank < best.rank) then best = c end
  end
  return best and best.module
end
function N:Owns(kind, module) return N:Owner(kind) == module end

---------------------------------------------------------------------------
-- History: the last 60 notices, shown or not, and why
---------------------------------------------------------------------------
N.history = {}
N.HISTORY = 60
local function remember(t, cat, outcome)
  table.insert(N.history, 1, { t = time and time() or 0, category = cat, title = t.title, body = t.body or t.summary, module = t.module, outcome = outcome })
  while #N.history > N.HISTORY do table.remove(N.history) end
end

---------------------------------------------------------------------------
-- The gate every notice passes once: on, owned, not a duplicate, its
-- module running, the quiet mode. -> ok, reason, tier
---------------------------------------------------------------------------
N.DEDUP = 4         -- seconds before the same key can show again
N.SAME_TEXT = 10    -- seconds in which the same words from any module count as a duplicate
local recent, recentText = {}, {}

function N:Admit(t)
  if type(t) ~= "table" then return false, "bad notice" end
  local cat = N.categories[t.category] and t.category or "system"
  t.category = cat
  local meta = N.categories[cat]
  local tier = t.low and "low" or ((t.toast and meta.tier ~= "ordinary") and "ordinary" or meta.tier)
  -- Encounter honesty: only information the game itself reported (t.reliability == "live") may take a critical or
  -- important alert. Anything else that says how reliable it is (learned, heuristic, guide) is demoted to an ordinary
  -- notice. A notice that does not say (every other caller) is unchanged.
  if t.reliability and t.reliability ~= "live" and (tier == "critical" or tier == "important") then tier = "ordinary" end
  t.module = t.module or t.owner or meta.module
  local function no(reason) remember(t, cat, reason) return false, reason, tier end
  if not N:Enabled(cat) then return no("category off") end
  if not N:ModuleOn(t.module) then return no("module's notices off") end
  if t.owner and t.kind and not N:Owns(t.kind, t.owner) then return no("another module shows this") end
  -- A suspended module shows nothing; one whose interface is hidden only
  -- adds to the history.
  if SC.Addons and SC.Addons.State and t.module ~= "H3z0 UI" then
    local ok, st = pcall(SC.Addons.State, SC.Addons, t.module)
    if ok and st and st.loaded and st.running == false then return no("module suspended") end
    if ok and st and st.uiShown == false then tier = "low" end
  end
  local now = GetTime()
  local key = t.key or (cat .. ":" .. tostring(t.title))
  if recent[key] and now - recent[key] < (t.dedup or N.DEDUP) then return no("duplicate") end
  local words = tostring(t.title) .. "\n" .. tostring(t.body or "")
  local seen = recentText[words]
  if seen and now - seen.t < N.SAME_TEXT and seen.module ~= t.module then return no("same notice from another module") end
  -- In a battleground only critical and important notices pop up: the
  -- guide, gold and Stormcall's own wait in the history.
  if tier == "ordinary" and IsInInstance then
    local _, kind = U.Safe(IsInInstance)
    if U.Readable(kind) == "pvp" then tier = "low" end
  end
  -- Quiet modes move pop-ups to the history.
  local mode = N:Mode()
  if (mode == "focused" and tier == "ordinary") or (mode == "critical" and tier ~= "critical") then tier = "low" end
  if tier == "low" then recent[key] = now; recentText[words] = { t = now, module = t.module }; remember(t, cat, "history only") return false, "history only", "low" end
  t.__key, t.__words = key, words
  return true, nil, tier
end
local function stamp(t) local now = GetTime(); recent[t.__key] = now; recentText[t.__words] = { t = now, module = t.module } end

---------------------------------------------------------------------------
-- The alert line (critical and important): kit type, a soft backing so
-- it reads over a bright sky, the category's colour in a dot and the title.
---------------------------------------------------------------------------
local alert
local hideAlert   -- defined below; the alert's right-click handler needs it
local active      -- { category, key, expire, rank, tier, module }
local pending = {} -- urgent notices waiting their turn: { t, cat, rank, posted }

-- V11 Stormlight (F9 banner): the alert line is the toast family's loud member. A solid HUD plate (ink .97: readable over any sky, chamfer S,
-- slate rim, inner top light), the tier's light on the left edge (critical = neg, important = amber), the title in Barlow SemiBold, the
-- line under it in tx2. Module colours never reach the chrome: the tier says how urgent it is. The entrance wash runs only out of combat
-- (in combat nothing of Stormcall's animates except the cast spark).
N.TIER_LIGHT = { critical = K.p.crimson, important = K.p.amber }
local function buildAlert()
  alert = CreateFrame("Frame", "H3z0UISBAlert", UIParent)
  alert:SetSize(460, 44)
  alert:SetFrameStrata("HIGH")
  local SL = SC.Stormlight
  -- the plate reaches 8 units past the frame at the sides and 6 at top and foot, as the old one did (the words keep their room)
  alert.holder = CreateFrame("Frame", nil, alert)
  alert.holder:SetPoint("TOPLEFT", alert, "TOPLEFT", -8, 6); alert.holder:SetPoint("BOTTOMRIGHT", alert, "BOTTOMRIGHT", 8, -6)
  alert.holder:SetFrameLevel(math.max(0, (alert:GetFrameLevel() or 1) - 1))
  alert.sl = SL.Plate(alert.holder, "S")
  alert.sl:SetFillAlpha(0.97)
  K.DesignAlpha(alert.sl.top, 0.10)   -- (see HUD.lua: SL.Plate's top light keeps alpha 1 otherwise)
  alert.plate = { fill = alert.sl.fill, edge = alert.sl.rim }
  function alert.plate:SetFill() end
  function alert.plate:SetEdge(c, a) K.Recolour(self.edge, c); K.DesignAlpha(self.edge, a or 0.28) end
  alert.back = alert.plate.fill   -- the layout's background control fades the fill; the edge and the text stay
  alert.now = SL.NowEdge(alert.holder, K.p.crimson)
  alert.now.halo:Hide()                -- the light stays inside the plate
  alert.dot = alert.now.bar
  -- The one entrance (out of combat only): a tier-coloured wash that settles in a third of a second (the frame's own alpha belongs to the layout).
  alert.flash = K.Tex(alert.holder, nil, "OVERLAY", K.c.brass)
  alert.flash:SetAllPoints(alert.holder); alert.flash:SetAlpha(0)
  -- V11 W10: the critical tier is unmistakable without a glow: a neg seam along the top edge (the window horizon, in the danger light), a
  -- quiet neg wash rising from the left edge, the warning glyph before a white title. The important tier keeps the plain amber edge.
  alert.seam = K.Tex(alert.holder, "V11_Horizon", "OVERLAY", K.p.crimson, 1)
  alert.seam:SetHeight(3); alert.seam:SetPoint("TOPLEFT", alert.holder, "TOPLEFT", 6, 1); alert.seam:SetPoint("TOPRIGHT", alert.holder, "TOPRIGHT", -6, 1)
  if alert.seam.SetBlendMode then alert.seam:SetBlendMode("ADD") end
  K.DesignAlpha(alert.seam, 0.9)
  alert.wash = K.Tex(alert.holder, "V9_WashH", "BORDER", K.p.crimson, -1)
  alert.wash:SetPoint("TOPLEFT", alert.holder, "TOPLEFT", 3, -1); alert.wash:SetPoint("BOTTOMLEFT", alert.holder, "BOTTOMLEFT", 3, 1); alert.wash:SetWidth(120)
  K.DesignAlpha(alert.wash, 0.14)
  alert.glyph = K.Tex(alert, "V11_U_warning", "ARTWORK", K.p.crimson); alert.glyph:SetSize(22, 22)
  alert.text = K.Text(alert, "semi", 22, "tx", "CENTER"); alert.text:SetPoint("TOP", 0, -4)
  -- the glyph sits in the plate's left padding beside the now-edge (the backing does not grow for it: the HUD defaults stay clear)
  alert.glyph:SetPoint("LEFT", alert, "LEFT", 2, 0)
  alert.sub = K.Text(alert, "text", 14, "tx2", "CENTER"); alert.sub:SetPoint("TOP", alert.text, "BOTTOM", 0, -3)
  alert.sub:SetWordWrap(true)
  if alert.sub.SetMaxLines then alert.sub:SetMaxLines(3) end
  alert:Hide()
  -- Upper screen by default, out of the middle of the action.
  UI.Movable(alert, "alerts", { "CENTER", UIParent, "CENTER", 0, 185 }, { group = "alerts", contextual = false, passive = true, lane = { unless = "zoneCritical" }, title = "Alert line" })
  -- Right-click closes it (Alt-right-click still resets its place).
  alert:HookScript("OnMouseUp", function(self, btn)
    if btn == "RightButton" and not IsAltKeyDown() and active then hideAlert() end
  end)
  SC.HUD:Register(alert)
end

-- The tier's paint: critical = the warning glyph, the neg seam and wash, a white 22 title, the neg edge and rim; important = amber edge and
-- rim, an 18 title, nothing else. One function so the sample and a real alert can never differ.
function N.PaintTier(tier)
  if not alert then buildAlert() end
  local crit = tier == "critical"
  local c = N.TIER_LIGHT[tier] or K.p.amber
  K.SetFont(alert.text, "semi", crit and 22 or 18, "")
  local tc = K.c.tx
  alert.text:SetTextColor(tc[1], tc[2], tc[3])
  alert.now:SetColor(c)
  alert.plate:SetEdge(c, crit and 0.80 or 0.40)
  alert.glyph:SetShown(crit); alert.seam:SetShown(crit); alert.wash:SetShown(crit)
  alert.tier = tier
end

local function entrance(c)
  if not (alert and alert.flash) then return end
  if U.Readable(U.Safe(InCombatLockdown)) == true then alert.flash:SetAlpha(0); return end
  alert.flash:SetVertexColor(c[1], c[2], c[3], 1)
  K.Settle(alert, "ent", 0.24, function(v) alert.flash:SetAlpha(v) end)
  K.Tween(alert, "ent", 0, 0.22, function(v) alert.flash:SetAlpha(v) end)
end

local showAlert
function hideAlert()
  active = nil
  if alert then alert:Hide(); alert:SetScript("OnUpdate", nil) end
  -- The next urgent notice still worth showing, most important first.
  table.sort(pending, function(a, b) return a.rank < b.rank end)
  while pending[1] do
    local p = table.remove(pending, 1)
    if GetTime() - p.posted < (p.t.ttl or 4) then showAlert(p.t, p.cat, p.tier) return end
  end
  if SC.HUD.FlushToasts then SC.HUD:FlushToasts() end
end

local sample   -- the "move me" sample is showing
local function endSample()
  if not sample then return end
  sample = nil
  if SC.Layout then SC.Layout.moving.alerts = nil; SC.Layout:Apply("alerts") end
  if alert and not active then alert:Hide(); alert:SetScript("OnUpdate", nil) end
end

function showAlert(t, cat, tier)
  local meta = N.categories[cat]
  if not alert then buildAlert() end
  -- A real alert always wins over the positioning sample.
  if sample then endSample() end
  -- A toast on screen steps aside (it comes back when the line is clear),
  -- so the two never overlap.
  if SC.HUD.SuspendToast then SC.HUD:SuspendToast() end
  active = { category = cat, key = t.__key, expire = GetTime() + (t.ttl or 4), rank = meta.rank, tier = tier, module = t.module }
  local c = N.TIER_LIGHT[tier] or K.p.amber
  alert.text:SetText(t.title or "")
  N.PaintTier(tier)
  -- The backing fits the words, and the body wraps inside it (it used to run
  -- out of its box): a short alert covers little of the world.
  -- Measured with the new words (a wide first pass), so the plate fits what it holds and the body wraps only past the 520 cap.
  alert.sub:SetWidth(520 - 28)
  alert.sub:SetText(t.body or "")
  local tw = math.max(tonumber(alert.text:GetStringWidth()) or 0, (tonumber(alert.sub:GetStringWidth()) or 0))
  local W = math.max(240, math.min(520, tw + 56))
  alert:SetWidth(W)
  alert.sub:SetWidth(W - 28)
  alert.sub:SetText(t.body or "")
  local hasBody = t.body and t.body ~= ""
  local sh = hasBody and (tonumber(alert.sub:GetStringHeight()) or 16) or 0
  alert:SetHeight(hasBody and math.max(48, 8 + (tier == "critical" and 28 or 22) + 4 + sh + 6) or 34)
  alert:Show()
  entrance(c)
  alert:SetScript("OnUpdate", function() if active and GetTime() > active.expire then hideAlert() end end)
  if t.sound and N:SoundOn(cat) and PlaySound and SOUNDKIT then pcall(PlaySound, SOUNDKIT[t.sound] or t.sound) end
  remember(t, cat, "alert")
  SC:Fire("SC_ALERT", cat, t.__key)
end

function N:Active() return active end
function N:Pending() return pending end

-- Is something urgent on screen right now? Toasts wait while it is.
function N:Busy()
  if active and GetTime() > active.expire then hideAlert() end
  return active ~= nil
end

-- Returns true if shown (or handed to the toast), false if suppressed or
-- held back, and the reason.
function N:Post(t)
  local ok, why, tier = N:Admit(t)
  if not ok then return false, why end
  local cat = t.category
  local meta = N.categories[cat]
  if tier == "ordinary" then
    -- Gold and Stormcall notices never appear in combat; they're dropped,
    -- not queued, so they don't pile up for later.
    if (cat == "economy" or cat == "system") and U.Readable(U.Safe(InCombatLockdown)) == true then remember(t, cat, "in combat"); return false, "in combat" end
    stamp(t)
    t.__admitted = true
    -- A caller may present its own ordinary notice (t.present, e.g. the Encounters zones); it returns true when it did.
    if type(t.present) == "function" and SC.settings.toasts then
      local ok, shown = pcall(t.present, t)
      if ok and shown then remember(t, cat, "zone"); return true, "zone" end
    end
    remember(t, cat, "toast")
    SC.HUD:Toast(t)
    return true, "toast"
  end
  -- Urgent: a more important alert, or the same tier from another module,
  -- keeps the line; this one waits its turn (and lapses with its ttl).
  if N:Busy() then
    local sameSource = active.module == t.module
    if active.rank < meta.rank or (active.rank == meta.rank and not sameSource) then
      stamp(t)
      table.insert(pending, { t = t, cat = cat, rank = meta.rank, tier = tier, posted = GetTime() })
      while #pending > 3 do table.remove(pending) end
      remember(t, cat, "waiting")
      return false, "a more important alert is showing"
    end
  end
  stamp(t)
  showAlert(t, cat, tier)
  return true, "alert"
end

function N:Clear(key)
  if active and (key == nil or active.key == key) then hideAlert() end
end
-- Only the alert one module posted (a module ending its own business).
function N:ClearModule(module)
  if active and active.module == module then hideAlert() end
end

---------------------------------------------------------------------------
-- Moving the alert line: a sample you can drag (out of combat only; a real
-- alert, or entering combat, ends it), a per-line lock, and a reset.
---------------------------------------------------------------------------
N.SAMPLE_SECONDS = 20
function N:ShowSample()
  if U.Readable(U.Safe(InCombatLockdown)) == true then return false, "not in combat" end
  if N:Busy() then return false, "an alert is showing" end
  if not alert then buildAlert() end
  sample = GetTime() + N.SAMPLE_SECONDS
  if SC.Layout then SC.Layout.moving.alerts = true; SC.Layout:Apply("alerts") end
  alert.text:SetText("Alert line")
  N.PaintTier("critical")
  alert.sub:SetWidth(440)
  alert.sub:SetText("Drag to move (hold Alt in combat) · right-click closes · Alt-right-click resets")
  alert:SetWidth(480)
  alert.sub:SetWidth(480 - 28)
  alert:SetHeight(math.max(48, 8 + 26 + 4 + (tonumber(alert.sub:GetStringHeight()) or 16) + 6))
  alert:Show()
  alert:SetScript("OnUpdate", function() if sample and GetTime() > sample then endSample() end end)
  return true
end
function N:SampleShowing() return sample ~= nil end
function N:ResetPosition() return SC.Layout and SC.Layout:ResetWidget("alerts") end
function N:LineLocked() return SC.Layout and SC.Layout:Get("alerts").locked == true end
function N:SetLineLocked(on) if SC.Layout then SC.Layout:Set("alerts", "locked", on and true or false) end end
SC:On("PLAYER_REGEN_DISABLED", function() endSample() end)
-- In combat the line lets clicks through to the world, so it could not be
-- moved when it matters. Hold Alt: it takes the mouse for as long as you do
-- (a plain, unprotected frame: dragging it is allowed in combat).
SC:On("MODIFIER_STATE_CHANGED", function()
  if not (alert and alert:IsShown()) then return end
  if U.Readable(U.Safe(InCombatLockdown)) == true then
    alert:EnableMouse(IsAltKeyDown() and true or false)
  end
end)

-- Test and preview helper: forget what was recently shown.
function N:Reset()
  endSample()
  recent, recentText, pending = {}, {}, {}; active = nil
  if alert then alert:Hide() end
  if SC.HUD.ClearToasts then SC.HUD:ClearToasts() end
end

---------------------------------------------------------------------------
-- /h3z0ui alerts
---------------------------------------------------------------------------
SC:RegisterSlash("alerts", "notices: list | mode all|focused|critical | on|off <category> | sound on|off [category] | history | move | lock | unlock | reset", function(arg)
  local a, b, c = (arg or ""):lower():match("^(%S*)%s*(%S*)%s*(%S*)")
  if a == "move" then
    local ok, why = N:ShowSample()
    SC:Print(ok and "Drag the alert line where you want it (20 seconds). /h3z0ui alerts lock when you're done." or ("Can't move it now: " .. why .. "."))
  elseif a == "lock" or a == "unlock" then
    N:SetLineLocked(a == "lock"); SC:Print("Alert line " .. a .. "ed.")
  elseif a == "reset" then
    N:ResetPosition(); SC:Print("Alert line back to its default place.")
  elseif (a == "on" or a == "off") and N.categories[b] then
    N:SetEnabled(b, a == "on"); SC:Print(N.categories[b].label .. (a == "on" and " on." or " off."))
  elseif a == "sound" and (b == "on" or b == "off") and N.categories[c] then
    N:SetSound(c, b == "on"); SC:Print(N.categories[c].label .. " sound " .. b .. ".")
  elseif a == "sound" and (b == "on" or b == "off") then
    settings().sound = b == "on"; SC:Print("All notice sounds " .. b .. ".")
  elseif a == "mode" and N:SetMode(b) then
    SC:Print("Notices: " .. N.modeText[b] .. ".")
  elseif a == "history" then
    for i = 1, math.min(10, #N.history) do
      local h = N.history[i]
      SC:Print(string.format("%s · %s · %s", N.categories[h.category] and N.categories[h.category].label or h.category, tostring(h.title), h.outcome))
    end
  else
    local out = {}
    for _, k in ipairs(N.order) do
      table.insert(out, k .. (N:Enabled(k) and "" or " (off)") .. (N:SoundOn(k) and "" or " (muted)"))
    end
    SC:Print("Notices (" .. N:Mode() .. "), most important first: " .. table.concat(out, ", ") .. ". /h3z0ui alerts mode focused, /h3z0ui alerts off economy, /h3z0ui alerts history")
  end
end)

---------------------------------------------------------------------------
-- The Notices tab: how much pops up, which kinds, which modules, sounds,
-- and what happened to the last few notices.
---------------------------------------------------------------------------
local function buildTab(page)
  -- M7: cards on the Flow primitives. "How much pops up" (a mode and two switches), "Kinds of notice" (show / sound per kind), "Alert line"
  -- (move, reset, lock); the addons and the recent notices are under collapsed Disclosures. Same settings, same keys.
  local K = SC.Kit
  local F, D = SC.Flow, SC.Design
  local area = CreateFrame("Frame", nil, page)
  area:SetPoint("TOPLEFT", page, "TOPLEFT", 16, -14); area:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", -16, 12)
  local sa = F.ScrollArea(area, { gap = D.space.md })
  sa:SetPoint("TOPLEFT", area, "TOPLEFT", 0, 0); sa:SetPoint("BOTTOMRIGHT", area, "BOTTOMRIGHT", 0, 0)
  page.sa = sa
  local function sync()
    local w, h = tonumber(area:GetWidth()) or 0, tonumber(area:GetHeight()) or 0
    if w > 40 then sa:SetWidth(w) end
    if h > 40 then sa:SetHeight(h) end
  end

  -- A switch in a node: cb sits at the node's left; the label is cut to the width the node gives it.
  local function switch(parent, label, get, set, tip, desc)
    local n = CreateFrame("Frame", nil, parent)
    n:SetSize(10, desc and 38 or 24)
    n.cb = UI.Check(n, label, get, set, tip, desc)
    n.cb:SetPoint("TOPLEFT", n, "TOPLEFT", 0, -2)
    function n:Fit(width)
      self:SetWidth(width)
      self.cb.labelMax = math.max(60, width - 40)
      local on = self.cb:GetScript("OnShow"); if on then on(self.cb) end
      local h = desc and 38 or 24
      self:SetHeight(h)
      return h
    end
    return n
  end
  local function buttons(parent, list, gap)
    local n = CreateFrame("Frame", nil, parent)
    n:SetSize(10, 26)
    function n:Fit(width)
      self:SetWidth(width)
      local x, y = 0, 0
      for _, b in ipairs(list) do
        local bw = b:GetWidth()
        if x > 0 and x + bw > width then x = 0; y = y + (tonumber(b:GetHeight()) or 26) + (gap or 4) end
        b:SetParent(self); b:ClearAllPoints(); b:SetPoint("TOPLEFT", self, "TOPLEFT", x, -y)
        x = x + bw + (gap or 4)
      end
      local bh = 26
      for _, b in ipairs(list) do bh = math.max(bh, tonumber(b:GetHeight()) or 26) end
      self:SetHeight(y + bh)
      return y + bh
    end
    return n
  end

  -- V11 W10: the page is sections on the field (wave-1 setup pages): tracked-caps labels over hairlines, no cards. How much pops up is ONE
  -- segmented control (the mode) with its sentence and two switches; the kinds are rows on hairlines (name, tier in tracked caps, show and
  -- sound switches under column labels); the alert line has the page's one gold action (Move) beside Reset and the lock. Same settings.
  local SLm = SC.Stormlight
  local c1 = F.Card(sa.content, { title = "How much pops up", flat = true, gap = D.space.sm })
  local modeSeg = SLm.Segmented(c1, { { "all", "Everything" }, { "focused", "Focused" }, { "critical", "Critical only" } }, function(key) N:SetMode(key); page.refreshAll() end, 30, 13)
  local segNode = CreateFrame("Frame", nil, c1)
  segNode:SetSize(10, 30)
  modeSeg:SetParent(segNode); modeSeg:ClearAllPoints(); modeSeg:SetPoint("TOPLEFT", segNode, "TOPLEFT", 0, 0)
  function segNode:Fit(width) self:SetWidth(width); modeSeg:SetSize(math.min(width, 420), 30); modeSeg:Fit(); self:SetHeight(30); return 30 end
  local modeBtns = {}   -- (the M7 buttons are the segments now; refreshAll selects through modeSeg)
  c1:Add(segNode, { gap = D.space.sm })
  local modeNote = F.TextBlock(c1, { style = "small", color = "secondary" })
  c1:Add(modeNote)
  c1:Add(switch(c1, "Notice sounds", function() return settings().sound ~= false end, function(v) settings().sound = v end,
    "Off silences every H3z0 UI notice. Each kind can also be muted on its own."), { gap = D.space.md })
  c1:Add(switch(c1, "Notice cards", function() return SC.settings.toasts end, function(v) SC.settings.toasts = v end,
    "The small card for guide, training and gold notices. Off sends them to the history only."))

  -- Kinds of notice: show and sound for each, as rows on hairlines ------------------------------------------------------------------
  local c2 = F.Card(sa.content, { title = "Kinds of notice", flat = true, gap = D.space.sm })
  local KR = CreateFrame("Frame", nil, c2)
  KR:SetSize(10, 1)
  KR.rows = {}
  KR.head = { show = SLm.Label(KR, "Show", "tertiary", 11.5), sound = SLm.Label(KR, "Sound", "tertiary", 11.5) }
  KR.head.show:SetJustifyH("CENTER"); KR.head.sound:SetJustifyH("CENTER")
  local RH = 32
  for _, k in ipairs(N.order) do
    local meta = N.categories[k]
    local r = {}
    r.name = F.Truncate(KR, { style = "body", color = "primary", text = meta.label })
    r.tier = SLm.Label(KR, meta.tier == "critical" and "Critical" or (meta.tier == "important" and "Important" or ""), meta.tier == "critical" and K.p.crimson or K.p.amber, 11.5)
    r.sep = SLm.Hairline(KR, 0.08)
    r.on = UI.Check(KR, "", function() return N:Enabled(k) end, function(v) N:SetEnabled(k, v) end, "Show " .. meta.label:lower() .. " notices.")
    r.snd = UI.Check(KR, "", function() return N:SoundOn(k) end, function(v) N:SetSound(k, v) end, "Play a sound for " .. meta.label:lower() .. " notices.")
    KR.rows[#KR.rows + 1] = r
  end
  function KR:Fit(width)
    self:SetWidth(width)
    local sw = 52
    local showX, soundX = width - 2 * sw - 8, width - sw
    self.head.show:ClearAllPoints(); self.head.show:SetPoint("TOPLEFT", self, "TOPLEFT", showX, 0); self.head.show:SetWidth(sw)
    self.head.sound:ClearAllPoints(); self.head.sound:SetPoint("TOPLEFT", self, "TOPLEFT", soundX, 0); self.head.sound:SetWidth(sw)
    local y = 22
    for _, r in ipairs(self.rows) do
      local tierW = 92
      local nameW = math.max(60, showX - tierW - 16)
      r.name:Fit(nameW)
      r.name:ClearAllPoints(); r.name:SetPoint("TOPLEFT", self, "TOPLEFT", 0, -(y + 8))
      r.tier:ClearAllPoints(); r.tier:SetPoint("TOPLEFT", self, "TOPLEFT", nameW + 12, -(y + 10))
      r.on:ClearAllPoints(); r.on:SetPoint("TOPLEFT", self, "TOPLEFT", showX + 12, -(y + 6))
      r.snd:ClearAllPoints(); r.snd:SetPoint("TOPLEFT", self, "TOPLEFT", soundX + 12, -(y + 6))
      r.sep:ClearAllPoints(); r.sep:SetPoint("TOPLEFT", self, "TOPLEFT", 0, -(y + RH)); r.sep:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, -(y + RH))
      y = y + RH
    end
    self:SetHeight(y + 1)
    return y + 1
  end
  for _, r in ipairs(KR.rows) do r.name.flowParent = KR end
  c2:Add(KR)

  -- The alert line ---------------------------------------------------------------------------------------------------------------
  local c3 = F.Card(sa.content, { title = "Alert line", flat = true, gap = D.space.sm })
  local moveBtn = K.Action(c3, "Move alert line", function()
    local ok, why = N:ShowSample()
    if not ok then SC:Print("Can't move it now: " .. why .. ".") end
  end)
  moveBtn.tooltip = "Shows a sample alert for 20 seconds so you can drag it."
  local resetBtn = UI.Button(c3, "Reset", 80, 32, function() N:ResetPosition() end)
  c3:Add(buttons(c3, { moveBtn, resetBtn }, 8))
  c3:Add(switch(c3, "Lock the alert line", function() return N:LineLocked() end, function(v) N:SetLineLocked(v) end,
    "Locked, it can't be dragged even while the HUD is unlocked. It never takes mouse clicks in combat either way."), { gap = D.space.sm })
  c3:Add(F.TextBlock(c3, { style = "caption", color = "tertiary",
    text = "Boss mechanics, dispels and interrupts always come first. /h3z0ui alerts has the same controls." }))

  -- Two columns when wide
  local cols = F.Columns(sa.content, { thresholds = { { 0, 1 }, { 860, 2 } }, gap = D.space.xl, rowGap = D.space.lg })
  local left = F.Stack(cols, { gap = D.space.xl })
  left:Add(c1); left:Add(c3)
  local right = F.Stack(cols, { gap = D.space.xl })
  right:Add(c2)
  cols:Add(left); cols:Add(right)
  sa:Add(cols)

  -- Collapsed: notices from each addon, and the recent notices ---------------------------------------------------------------------
  local mods = {}
  local seenMod = {}
  for _, spec in ipairs(SC.Addons and SC.Addons.list or {}) do
    if not seenMod[spec.id] and not spec.button then seenMod[spec.id] = true; table.insert(mods, spec) end
  end
  local modDisc = F.Disclosure(sa.content, { key = "notices.addons", title = "Notices from each addon" })
  local grid = F.Columns(modDisc, { minWidth = 150, max = 4, gap = D.space.sm, rowGap = 0 })
  for _, spec in ipairs(mods) do
    local st = SC.Addons.State and SC.Addons:State(spec.id)
    if st and st.installed then
      grid:Add(switch(grid, spec.title, function() return N:ModuleOn(spec.id) end, function(v) N:SetModule(spec.id, v) end))
    end
  end
  modDisc:Add(grid)
  sa:Add(modDisc)
  local histDisc = F.Disclosure(sa.content, { key = "notices.recent", title = "Recent notices" })
  local hist = F.TextBlock(histDisc, { style = "small", color = "secondary" })
  histDisc:Add(hist)
  sa:Add(histDisc)

  page.refreshAll = function()
    local cur = N:Mode()
    modeSeg:Select(cur)
    for _, b in ipairs(modeBtns) do b:SetSelected(b.mode == cur) end
    modeNote:SetText(N.modeText[cur] .. ".")
    local lines = {}
    for i = 1, math.min(12, #N.history) do
      local h = N.history[i]
      local meta = N.categories[h.category]
      table.insert(lines, tostring(h.title or "") .. "  (" .. (meta and meta.label or tostring(h.category)) .. ", " .. tostring(h.outcome) .. ")")
    end
    hist:SetText(#lines > 0 and table.concat(lines, "\n") or "Nothing yet this session. Notices appear here as they arrive, shown or held back.")
  end
  page:HookScript("OnShow", function() sync(); F.Invalidate(sa) end)
  page:HookScript("OnSizeChanged", function() sync(); F.Invalidate(sa) end)
  sync()
  page.refreshAll()
  F.Refit(sa, math.max(300, tonumber(sa:GetWidth()) or 0))
end
SC:RegisterTab({ id = "notices", title = "Notices", order = 87, build = buildTab, refresh = function(page) if page.refreshAll then page.refreshAll() end end })
SC.Layout:Builder("alerts", function() if not alert then buildAlert() end end)
