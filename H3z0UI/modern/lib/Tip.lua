if H3z0UI_SB.libs["Tip"] then return end
H3z0UI_SB.libs["Tip"] = true
-- Stormcall.Tip: the ONE owner of tooltips Stormcall shows (M9 foundation; docs/v9/TOOLTIP_AUDIT.md section 3, docs/v9/MODULE_ADAPTATION.md).
--
-- Why: about 150 call sites called GameTooltip:SetOwner / Hide directly, four item post-calls stacked unrelated lines, a comparison panel could
-- land on the game's own, long tooltips slid over the row that opened them, and a leave handler could hide a tooltip another frame had just opened.
--
--   local T = H3z0UI_SB.Tip
--   T.Label(owner, "Text", "right")                    -- the common case: one wrapped line, beside the owner (side: right|left|top|bottom or ANCHOR_*)
--   T.Show(owner, { title = "Name", lines = { { "Left", "Right", r, g, b }, "plain line" }, sides = { "right", "left" }, priority = "info" })
--   T.Show(owner, { kind = "item", link = link })      -- or bag = b, slot = s | inventory = slot | kind = "spell", spell = id
--   T.Hide(owner)                                      -- hides ONLY if `owner` still owns the tooltip (an OnLeave can never close someone else's)
--   T.AddItemProvider(name, fn, order)                 -- lines appended to ANY item tooltip, in one place, capped and pcall'd (replaces per-module post-calls)
--
-- What it does NOT do (no taint): it never replaces, reskins or hooks GameTooltip's own scripts. It positions with SetOwner(ANCHOR_NONE) plus
-- SetPoint (the method UI.TipPlace has used since V5), and only for tooltips Stormcall opens. Native item data still comes from the game
-- (SetBagItem / SetHyperlink / SetInventoryItem), so secure item interactions and Blizzard's own behaviour are untouched.
--
-- Rules (the audit's): at most one Stormcall tooltip at a time; never over the owner; combat hides everything except tooltips that opt in
-- (`priority = "essential"`, `priority = "item"`, `combat = true`, or any `kind = "item"` unless `combat = false`: item tiles, secure item buttons and combat-strip abilities, which showed
-- tooltips in combat before M9 and must keep doing so; info-only tooltips stay hidden in combat. Opting in calls the same GameTooltip methods as
-- before and never touches the secure frame itself);
-- one blank spacer between native text and the provider block; at most T.providerBudget (6) provider lines; truncation hints never append to
-- another module's tooltip. Offline tested with the harness' GameTooltip stub (tests/v9_tip.py); live placement is UNVERIFIED on Forever.

local SC = H3z0UI_SB
local T = {}
SC.Tip = T

T.current, T.spec = nil, nil
T.margin, T.gap = 8, 8
T.maxLines = 22              -- own lines beyond this are cut with "..." (a tooltip taller than the screen slides over its owner)
T.providerBudget = 6         -- lines all providers together may add to one item tooltip
T.providers = {}
T.stats = { shown = 0, placed = 0, fallback = 0, hidden = 0, combatHidden = 0, providerErrors = 0 }

local function tt() return _G.GameTooltip end
-- The tooltip Stormcall is using right now: its own (below) for its text tooltips, else the game's.
local function cur() return T.active or tt() end
local function inCombat() return InCombatLockdown and InCombatLockdown() end
-- A spec shows (and stays up) in combat when it opts in: priority "essential" or "item", or combat = true.
local function combatOK(spec)
  if type(spec) ~= "table" then return false end
  if spec.combat == false then return false end
  -- native item tooltips (Bags tiles, GearSense, inventory slots) are the game's own data on a button the player is using: on by default
  return spec.priority == "essential" or spec.priority == "item" or spec.combat == true or spec.kind == "item"
end
T.CombatAllowed = combatOK

local SIDE = { ANCHOR_RIGHT = "right", ANCHOR_LEFT = "left", ANCHOR_TOP = "top", ANCHOR_BOTTOM = "bottom", ANCHOR_TOPRIGHT = "right", ANCHOR_TOPLEFT = "left",
  ANCHOR_BOTTOMRIGHT = "right", ANCHOR_BOTTOMLEFT = "left" }
local function sidesOf(s)
  if type(s) == "string" then return { SIDE[s] or s, "right", "left", "bottom", "top" } end
  if type(s) == "table" then local out = {}; for _, v in ipairs(s) do out[#out + 1] = SIDE[v] or v end; for _, v in ipairs({ "right", "left", "bottom", "top" }) do out[#out + 1] = v end; return out end
  return { "right", "left", "bottom", "top" }
end

-- The owner's rectangle in UIParent units, or nil when it has none yet.
local function rectOf(owner)
  if not (owner and owner.GetLeft) then return nil end
  local l, r, b, t = owner:GetLeft(), owner:GetRight(), owner:GetBottom(), owner:GetTop()
  if not (tonumber(l) and tonumber(r) and tonumber(b) and tonumber(t)) then return nil end
  local us = UIParent:GetEffectiveScale() or 1
  local f = ((owner.GetEffectiveScale and owner:GetEffectiveScale()) or 1) / (us > 0 and us or 1)
  return l * f, r * f, b * f, t * f
end
T.rectOf = rectOf

-- Where a tooltip of (tw, th) goes beside an owner rect (l, r, b, t) on a screen (sw, sh): returns x (left edge), top, and the side used. Pure
-- geometry (tests/v9_tip.py checks it on a grid): try the sides in order; the first that fits wins; else the side with the most room; the
-- tooltip's top lines up with the owner's top, moved to stay on screen; below or above when neither side fits. Never overlaps the owner when
-- any placement is possible.
function T.Geometry(l, r, b, t, tw, th, sw, sh, sides, gap, m)
  gap, m = gap or T.gap, m or T.margin
  local fits = {
    right = r + gap + tw <= sw - m, left = l - gap - tw >= m,
    bottom = b - gap - th >= m, top = t + gap + th <= sh - m,
  }
  local room = { right = sw - m - (r + gap), left = (l - gap) - m, bottom = (b - gap) - m, top = (sh - m) - (t + gap) }
  local side
  for _, s in ipairs(sides or { "right", "left", "bottom", "top" }) do if fits[s] then side = s break end end
  if not side then
    local best = -1e9
    for _, s in ipairs({ "right", "left", "bottom", "top" }) do
      local hv = (s == "right" or s == "left") and tw or th
      local over = room[s] - hv
      if over > best then best, side = over, s end
    end
  end
  local x, top
  if side == "right" then x = r + gap
  elseif side == "left" then x = l - gap - tw
  else x = math.max(m, math.min(sw - m - tw, (l + r) / 2 - tw / 2)) end
  if side == "right" or side == "left" then
    top = math.max(th + m, math.min(sh - m, t))
  elseif side == "bottom" then top = math.max(th + m, b - gap)
  else top = math.min(sh - m, t + gap + th) end
  x = math.max(m, math.min(sw - m - tw, x))
  return x, top, side
end

local function place(owner, sides)
  local g = cur()
  if not (g and g.SetPoint and g.ClearAllPoints) then return false end
  local ok = pcall(function()
    local l, r, b, t = rectOf(owner)
    g:ClearAllPoints()
    if not l then   -- the owner has no rectangle yet: anchor to it directly (always valid), right-hand side
      g:SetPoint("TOPLEFT", owner, "TOPRIGHT", T.gap, 0)
      T.stats.fallback = T.stats.fallback + 1
      return
    end
    local us = UIParent:GetEffectiveScale() or 1
    local ts = ((g.GetEffectiveScale and g:GetEffectiveScale()) or us) / us
    if not (ts > 0) then ts = 1 end
    local tw, th = (g:GetWidth() or 0) * ts, (g:GetHeight() or 0) * ts
    local sw, sh = UIParent:GetWidth(), UIParent:GetHeight()
    local x, top, side = T.Geometry(l, r, b, t, tw, th, sw, sh, sides)
    g:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x / ts, top / ts)
    T.side = side
    T.stats.placed = T.stats.placed + 1
  end)
  return ok
end

-- ---------------------------------------------------------------------------
-- Native compare: Stormcall's own tooltip is the only comparison surface while it is up (GearSense's Shift panel). Hide the game's compare
-- tooltips when they open under a Stormcall-owned tooltip. A HookScript on the SHOPPING tooltips, never on GameTooltip; non-secure, hide only.
-- UNVERIFIED on Forever (the Shift check in docs/v9/TOOLTIP_AUDIT.md section 3.3). Off with settings.nativeCompare = true.
-- ---------------------------------------------------------------------------
local hooked = false
local function ours()
  local g = cur()
  return T.current ~= nil and g and g.IsShown and g:IsShown() and g.GetOwner and g:GetOwner() == T.current
end
function T.InstallCompareGuard()
  if hooked then return end
  hooked = true
  for _, name in ipairs({ "ShoppingTooltip1", "ShoppingTooltip2" }) do
    local f = _G[name]
    if f and f.HookScript then
      pcall(f.HookScript, f, "OnShow", function(self)
        if SC.settings and SC.settings.nativeCompare == true then return end
        if ours() then self:Hide() end
      end)
    end
  end
end

-- ---------------------------------------------------------------------------
-- Item providers: one TooltipDataProcessor post-call (registered on first use) runs every provider in order, capped and pcall'd.
-- fn(tooltip, data, ctx): ctx:Line(left, right, r, g, b) adds a line within the shared budget; ctx:Blank() adds the single spacer;
-- ctx.suppressVerdict / ctx.equipped / ctx.owner say what the opener asked for. Providers must not call SetOwner / Show / Hide.
-- ---------------------------------------------------------------------------
-- ---------------------------------------------------------------------------
-- V11 Stormlight look (ART_DIRECTION F8: Tip head, Section, Line). One treatment for every GameTooltip (item, unit, spell, Stormcall's own):
-- an ink panel in the chamfer M (ink2 at the top to ink1, .96), a 1-unit slate rim (.30) and the inner top light (frost .10), a 2-unit header
-- bar along the top edge in the tooltip's meaning (item: its rarity; unit: hostile neg / neutral warn / friendly pos, players their class
-- colour; Stormcall's own: stormlight; anything else: none) over a soft wash of the same colour, and Stormcall's provider lines grouped under
-- one hairline that starts with the small Stormcall mark (it is drawn on the blank spacer line, which stays: the layout is the game's).
-- TAINT (docs/v11/TAINT_INVESTIGATION.md): this look touches Blizzard's shared tooltips (SetAlpha on their NineSlice, textures and a watcher
-- frame created on them, partly from inside Blizzard's tooltip post-call). It is the prime suspect of the V11 live taint reports, so it is
-- behind the SC.Diag switch tipBlizzardSkin, OFF by default: with it off, nothing here ever runs on a Blizzard tooltip and the tooltips keep
-- the game's own look. The post-call is registered for ITEMS ONLY, as in V10, switch on or off: the V11 registration for every tooltip data
-- type (AllTypes: units, spells, actions, auras...) put Stormcall code inside every tooltip Blizzard builds and is not used any more.
-- With the switch on (opt-in, /h3z0ui diag set tipBlizzardSkin on + full restart): the header colour comes from the item post-call and T.Show.
-- No HookScript, no hooksecurefunc. Off with /h3z0ui tooltips native (settings.nativeTooltip = true): the game's backdrop comes back.
-- Implemented and offline tested (tests/v11_overlay.py, tools/v11_art/render_overlay.py); the look on the live client is UNVERIFIED.
-- ---------------------------------------------------------------------------
T.SKINNED = { "GameTooltip", "ShoppingTooltip1", "ShoppingTooltip2", "ItemRefTooltip" }
T.REACTION = { hostile = { 1.00, 0.435, 0.514 }, neutral = { 1.00, 0.745, 0.361 }, friendly = { 0.357, 0.890, 0.627 } }   -- neg, warn, pos
T.STORM = { 0.561, 0.827, 1.00 }
local skins = setmetatable({}, { __mode = "k" })
T.skins = skins
local function nativeLook() return SC.settings and SC.settings.nativeTooltip == true end
-- The diag switch (read once at startup): off = this look never touches a Blizzard tooltip.
local function skinAllowed() return SC.Diag ~= nil and SC.Diag.Allowed ~= nil and SC.Diag:Allowed("tipBlizzardSkin") == true end
T.SkinAllowed = skinAllowed
local function now() return GetTime and GetTime() or 0 end
local function alpha(t, a) local K = SC.Kit; if K and K.DesignAlpha then K.DesignAlpha(t, a) elseif t.SetAlpha then t:SetAlpha(a) end end

local function buildSkin(tip)
  local K = SC.Kit
  if not (K and K.Slice and tip and tip.CreateTexture and CreateFrame) then return nil end
  local P = K.p
  local s = {}
  s.fill = K.Slice(tip, "CutM", 15, "BACKGROUND", nil, -8); s.fill:SetAllPoints()
  K.SetGradient(s.fill, P.pageLo, P.pageHi, 0.96)
  s.rim = K.Slice(tip, "CutMEdge", 15, "BACKGROUND", P.steel, 6); s.rim:SetAllPoints()
  alpha(s.rim, 0.30)
  s.top = K.Tex(tip, nil, "BACKGROUND", P.frost, 6); s.top:SetHeight(1)
  s.top:SetPoint("TOPLEFT", tip, "TOPLEFT", 10, -1); s.top:SetPoint("TOPRIGHT", tip, "TOPRIGHT", -2, -1)
  alpha(s.top, 0.10)
  -- the header: a soft wash under the first line (a vertical gradient from the header colour at the top edge to the field) and the 2-unit
  -- bar just inside the rim
  s.wash = K.Tex(tip, nil, "BACKGROUND", { 1, 1, 1 }, -6)
  s.wash:SetPoint("TOPLEFT", tip, "TOPLEFT", 2, -2); s.wash:SetPoint("TOPRIGHT", tip, "TOPRIGHT", -2, -2); s.wash:SetHeight(28)
  s.bar = K.Tex(tip, nil, "BACKGROUND", { 1, 1, 1 }, 7); s.bar:SetHeight(2)
  s.bar:SetPoint("TOPLEFT", tip, "TOPLEFT", 10, -1); s.bar:SetPoint("TOPRIGHT", tip, "TOPRIGHT", -1, -1)
  -- the small H3z0 UI logo and a hairline on the spacer line
  s.mark = K.Logo(tip, 7); alpha(s.mark, 0.85)
  s.rule = K.Tex(tip, nil, "ARTWORK", P.steel); s.rule:SetHeight(1); alpha(s.rule, 0.24)
  s.watch = CreateFrame("Frame", nil, tip)
  s.watch:SetSize(1, 1); s.watch:SetPoint("TOPLEFT")
  s.base = { s.fill, s.rim, s.top }
  s.parts = { s.fill, s.rim, s.top, s.wash, s.bar, s.mark, s.rule }
  s.tip, s.name = tip, tip.GetName and tip:GetName() or nil
  if not s.name then for _, n in ipairs(T.SKINNED) do if _G[n] == tip then s.name = n end end end
  return s
end

local function lineText(s, i)
  local fs = s.name and _G[s.name .. "TextLeft" .. i]
  return fs, fs and fs.GetText and fs:GetText() or nil
end

local function placeRule(s)
  local fs = s.divLine and lineText(s, s.divLine)
  if not fs then s.mark:Hide(); s.rule:Hide() return end
  s.mark:ClearAllPoints(); s.mark:SetPoint("LEFT", fs, "LEFT", 0, 0)
  local w = (tonumber(s.tip:GetWidth()) or 0) - 2 * 10 - 17
  s.rule:ClearAllPoints(); s.rule:SetPoint("LEFT", s.mark, "RIGHT", 6, 0); s.rule:SetWidth(math.max(8, w))
  s.ruleW = s.tip:GetWidth()
  s.mark:Show(); s.rule:Show()
end

local function clearHead(s) s.head, s.headTitle = nil, nil; s.bar:Hide(); s.wash:Hide() end
local function clearDiv(s) s.divLine, s.divTitle = nil, nil; s.mark:Hide(); s.rule:Hide() end

-- The watcher: keeps the hairline as wide as the tooltip, and drops the header colour and the hairline once the tooltip shows something else
-- (its first line changed) or hides. It runs only while the tooltip is shown (a hidden parent does not update its children).
local function watch(self)
  local s = self.skin
  local _, first = lineText(s, 1)
  if s.head and s.headTitle ~= first then clearHead(s) end
  if s.divLine then
    local _, t = lineText(s, s.divLine)
    if s.divTitle ~= first or t ~= " " then clearDiv(s)
    elseif s.ruleW ~= s.tip:GetWidth() then placeRule(s) end
  end
end
T.Watch = watch

-- Apply (or take off) the look on one tooltip. Returns the skin while it is on.
function T.Skin(tip)
  if not tip then return nil end
  if not skinAllowed() then return nil end   -- tipBlizzardSkin off (the default): the game's tooltip is left exactly as it is
  local s = skins[tip]
  if nativeLook() then
    if s then
      for _, p in ipairs(s.parts) do p:Hide() end; s.on = false; s.head, s.divLine = nil, nil
      if tip.NineSlice and tip.NineSlice.SetAlpha then pcall(tip.NineSlice.SetAlpha, tip.NineSlice, 1) end   -- only a backdrop we faded
    end
    return nil
  end
  if not s then
    s = buildSkin(tip)
    if not s then return nil end
    skins[tip] = s
    s.watch.skin = s
    s.watch:SetScript("OnUpdate", watch)
    s.watch:SetScript("OnHide", function(self) clearHead(self.skin); clearDiv(self.skin) end)
    clearHead(s); clearDiv(s)
  end
  if not s.on then s.on = true; for _, p in ipairs(s.base) do p:Show() end end
  if tip.NineSlice and tip.NineSlice.SetAlpha then pcall(tip.NineSlice.SetAlpha, tip.NineSlice, 0) end
  return s
end

-- The header bar's colour (nil: no bar). Stamped with the tooltip's first line so a later, unrelated tooltip never inherits it.
function T.SetHead(tip, colour)
  local s = T.Skin(tip)
  if not s then return end
  if not colour then clearHead(s) return end
  local _, first = lineText(s, 1)
  s.head, s.headTitle = colour, first
  s.bar:SetVertexColor(colour[1], colour[2], colour[3], 1); alpha(s.bar, 0.95); s.bar:Show()
  local K = SC.Kit
  K.SetGradient(s.wash, K.p.pageHi, colour, 0.22); s.wash:Show()
end

-- What a tooltip is about, from what the game put in it: an item's rarity, a unit's reaction or class colour. nil when unknown or secret.
local function readable(v) local U = SC.U; if U and U.Readable then return U.Readable(v) end return v end
local function rarityOf(tip)
  local link
  if tip.GetItem then local ok, _, l = pcall(tip.GetItem, tip); if ok then link = readable(l) end end
  if type(link) ~= "string" then return nil end
  local q
  if C_Item and C_Item.GetItemQualityByID then local ok, v = pcall(C_Item.GetItemQualityByID, link); if ok then q = readable(v) end end
  if q == nil and GetItemInfo then local ok, _, _, v = pcall(GetItemInfo, link); if ok then q = readable(v) end end
  if type(q) ~= "number" then return nil end
  local r = SC.Stormlight and SC.Stormlight.rarity
  return r and r[math.max(0, math.min(5, math.floor(q)))] or nil
end
T.RarityOf = rarityOf
local function reactionOf(tip)
  local unit
  if tip.GetUnit then local ok, _, u = pcall(tip.GetUnit, tip); if ok then unit = readable(u) end end
  if type(unit) ~= "string" then return nil end
  local function read(fn, ...) if type(fn) ~= "function" then return nil end local ok, v, w = pcall(fn, ...); if not ok then return nil end return readable(v), readable(w) end
  if read(UnitIsPlayer, unit) == true then
    local _, class = read(UnitClass, unit)
    local cc = type(class) == "string" and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
    if cc and type(cc.r) == "number" then return { cc.r, cc.g, cc.b } end
  end
  local r = read(UnitReaction, unit, "player")
  if type(r) ~= "number" then return nil end
  if r <= 3 then return T.REACTION.hostile elseif r == 4 then return T.REACTION.neutral end
  return T.REACTION.friendly
end
T.ReactionOf = reactionOf

-- The ONE post-call (items only, as in V10): the look's header (only with tipBlizzardSkin on), then the providers.
local function isSkinned(tooltip) for _, n in ipairs(T.SKINNED) do if _G[n] == tooltip then return true end end return false end
local function onData(tooltip, data)
  local dt = Enum and Enum.TooltipDataType or {}
  local kind = type(data) == "table" and data.type or nil
  if skinAllowed() and isSkinned(tooltip) then
    local ok = pcall(function()
      local c
      if kind == nil or kind == dt.Item then c = rarityOf(tooltip)
      elseif kind == dt.Unit then c = reactionOf(tooltip) end
      T.SetHead(tooltip, c)
      local s = skins[tooltip]
      if s and s.divT ~= now() then clearDiv(s) end   -- (the providers below draw it again for this tooltip)
    end)
    if not ok then T.stats.lookErrors = (T.stats.lookErrors or 0) + 1 end
  end
  if kind == nil or kind == dt.Item then T.RunProviders(tooltip, data) end
end
T.OnData = onData

local registered = false
local function register()
  if registered or not (TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType) then return end
  registered = true
  -- Items only (V10's scope). Never TooltipDataProcessor.AllTypes: see the TAINT note above and tests/v11_taint_guard.py.
  TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, onData)
end
T.Register = register
local function runProviders(tooltip, data)
  local g = tt()
  -- the hover tooltip, and the window a clicked chat link opens (owner 2026-11-15: counts on a linked item)
  local ref = rawget(_G, "ItemRefTooltip")
  if not (tooltip == g or (ref and tooltip == ref)) or #T.providers == 0 then return end
  local spec = (tooltip == g and T.spec) or {}
  local ctx = { used = 0, budget = T.providerBudget, blank = false, suppressVerdict = spec.suppressVerdict == true, equipped = spec.equipped == true, owner = (tooltip == g) and T.current or nil, spec = spec }
  function ctx:Blank()
    if self.blank then return end
    self.blank = true
    tooltip:AddLine(" ")
    -- V11: the spacer carries the hairline and the mark (Stormcall's block starts here)
    local s = (not nativeLook()) and skins[tooltip] or nil
    if s and tooltip.NumLines then
      local ok, n = pcall(tooltip.NumLines, tooltip)
      if ok and type(n) == "number" and n > 0 then
        local _, first = lineText(s, 1)
        s.divLine, s.divTitle, s.divT = n, first, now()
        placeRule(s)
      end
    end
  end
  function ctx:Line(left, right, r, gg, b)
    if self.used >= self.budget then return false end
    self:Blank()
    self.used = self.used + 1
    if right and right ~= "" then tooltip:AddDoubleLine(left, right, r or 0.7, gg or 0.75, b or 0.85, r or 0.7, gg or 0.75, b or 0.85)
    else tooltip:AddLine(left, r or 0.7, gg or 0.75, b or 0.85, true) end
    return true
  end
  for _, p in ipairs(T.providers) do
    local ok = pcall(p.fn, tooltip, data, ctx)
    if not ok then T.stats.providerErrors = T.stats.providerErrors + 1 end
  end
end
T.RunProviders = runProviders   -- (tooltip, data): module tests call this directly instead of digging the post-call out of TooltipDataProcessor
-- Test reset: forget the providers and the registered flag so a suite that stubs TooltipDataProcessor can register again. Never used at runtime.
function T.ResetForTests()
  T.providers = {}
  registered = false
  T.current, T.spec, T.side = nil, nil, nil
  for k in pairs(T.stats) do T.stats[k] = 0 end
end
function T.AddItemProvider(name, fn, order)
  for i, p in ipairs(T.providers) do if p.name == name then table.remove(T.providers, i) break end end
  T.providers[#T.providers + 1] = { name = name, fn = fn, order = tonumber(order) or 50 }
  table.sort(T.providers, function(a, b) if a.order ~= b.order then return a.order < b.order end return a.name < b.name end)
  register()
end

-- ---------------------------------------------------------------------------
-- Stormcall's own tooltip (0.4.4, owner: "every single part" in the V11 art direction)
-- ---------------------------------------------------------------------------
-- Stormcall's text tooltips (a title over lines: buttons, rows, labels) are drawn on Stormcall's own frame in the V11 look: the CutM
-- surface, the slate rim, a stormlight header bar, Barlow type. The game's GameTooltip is not touched for them at all (no skin, no hooks;
-- the tipBlizzardSkin switch stays off). Items, spells and anything with an `extra` function still use the game's tooltip, which the game
-- fills itself. It answers the GameTooltip calls Tip makes (SetOwner, GetOwner, ClearLines, SetText, AddLine, AddDoubleLine, NumLines, Show,
-- Hide, IsShown), so placement and ownership work the same way. T.useOwn = false sends everything to the game's tooltip again.
T.useOwn = true
T.OWN = { pad = 12, maxW = 340, minW = 60, gap = 3, titleSize = 14, lineSize = 12.5 }
local own
local function ownTip()
  if own then return own end
  local K = SC.Kit
  if not (K and K.Text and K.Tex and CreateFrame and UIParent) then return nil end
  local f = CreateFrame("Frame", "H3z0UISBTooltip", UIParent)
  f:SetFrameStrata("TOOLTIP")
  if f.SetClampedToScreen then f:SetClampedToScreen(true) end
  f:EnableMouse(false)
  f:Hide()
  if K.Slice then
    f.fill = K.Slice(f, "CutM", 15, "BACKGROUND", nil, -8); f.fill:SetAllPoints()
    K.SetGradient(f.fill, K.p.pageLo, K.p.pageHi, 0.97)
    f.rim = K.Slice(f, "CutMEdge", 15, "BORDER", K.p.steel, 0); f.rim:SetAllPoints(); alpha(f.rim, 0.32)
  else
    f.fill = K.Tex(f, nil, "BACKGROUND", K.p.pageLo, -8); f.fill:SetAllPoints()
  end
  f.top = K.Tex(f, nil, "BORDER", K.p.frost, 1); f.top:SetHeight(1)
  f.top:SetPoint("TOPLEFT", f, "TOPLEFT", 10, -1); f.top:SetPoint("TOPRIGHT", f, "TOPRIGHT", -2, -1); alpha(f.top, 0.10)
  f.bar = K.Tex(f, nil, "ARTWORK", T.STORM, 2); f.bar:SetHeight(2)
  f.bar:SetPoint("TOPLEFT", f, "TOPLEFT", 10, -1); f.bar:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -1); f.bar:Hide()
  f.wash = K.Tex(f, nil, "BACKGROUND", { 1, 1, 1 }, -6)
  f.wash:SetPoint("TOPLEFT", f, "TOPLEFT", 2, -2); f.wash:SetPoint("TOPRIGHT", f, "TOPRIGHT", -2, -2); f.wash:SetHeight(26); f.wash:Hide()
  f.lines, f.L, f.R = {}, {}, {}
  f.owner = nil
  local function fs(i, side)
    local t = side == "L" and f.L or f.R
    if not t[i] then t[i] = K.Text(f, (i == 1 and side == "L") and "semi" or "text", T.OWN.lineSize, "tx", side == "L" and "LEFT" or "RIGHT") end
    return t[i]
  end
  function f:SetOwner(o) self.owner = o; self.head = nil end
  function f:GetOwner() return self.owner end
  function f:ClearLines() self.lines = {}; for _, t in ipairs(self.L) do t:Hide() end; for _, t in ipairs(self.R) do t:Hide() end end
  function f:NumLines() return #self.lines end
  function f:AddLine(text, r, g, b, wrap)
    self.lines[#self.lines + 1] = { l = tostring(text or ""), lc = { r or 1, g or 0.82, b or 0 }, wrap = wrap and true or false }
  end
  function f:AddDoubleLine(l, rt, lr, lg, lb, rr, rg, rb)
    self.lines[#self.lines + 1] = { l = tostring(l or ""), r = tostring(rt or ""), lc = { lr or 1, lg or 1, lb or 1 }, rc = { rr or 1, rg or 1, rb or 1 } }
  end
  function f:SetText(text, r, g, b, _, wrap)
    self:ClearLines()
    self.lines[1] = { l = tostring(text or ""), lc = { r or 1, g or 1, b or 1 }, wrap = wrap ~= false, title = true }
  end
  -- Lay the lines out (the width the widest unwrapped line needs, up to maxW; wrapped lines take the width), then size the frame.
  function f:Layout()
    local O = T.OWN
    local w = O.minW
    for i, ln in ipairs(self.lines) do
      local L = fs(i, "L")
      K.SetFont(L, (i == 1 and ln.title ~= false and #self.lines >= 1 and self.lines[1].title) and "semi" or "text", (i == 1 and self.lines[1].title) and O.titleSize or O.lineSize)
      if L.SetWordWrap then L:SetWordWrap(false) end
      L:SetWidth(0); L:SetText(ln.l)
      local lw = tonumber(L:GetStringWidth()) or 0
      if ln.r then local R = fs(i, "R"); K.SetFont(R, "text", O.lineSize); R:SetText(ln.r); lw = lw + 16 + (tonumber(R:GetStringWidth()) or 0) end
      if ln.wrap then lw = math.min(lw, O.maxW) end
      w = math.max(w, math.min(O.maxW, math.ceil(lw * 1.04) + 2))
    end
    local y = O.pad
    for i, ln in ipairs(self.lines) do
      local L = fs(i, "L")
      L:SetTextColor(ln.lc[1], ln.lc[2], ln.lc[3])
      L:ClearAllPoints(); L:SetPoint("TOPLEFT", self, "TOPLEFT", O.pad, -y)
      local h
      if ln.r then
        local R = fs(i, "R")
        R:SetTextColor(ln.rc[1], ln.rc[2], ln.rc[3])
        R:ClearAllPoints(); R:SetPoint("TOPRIGHT", self, "TOPRIGHT", -O.pad, -y); R:Show()
        L:SetWidth(math.max(20, w - 16 - (tonumber(R:GetStringWidth()) or 0)))
        h = tonumber(L:GetStringHeight()) or O.lineSize
      else
        if self.R[i] then self.R[i]:Hide() end
        if L.SetWordWrap then L:SetWordWrap(ln.wrap and true or false) end
        L:SetWidth(w)
        h = tonumber(L:GetStringHeight()) or O.lineSize
      end
      L:Show()
      y = y + h + ((i == 1 and self.lines[1].title and #self.lines > 1) and 6 or O.gap)
    end
    for i = #self.lines + 1, #self.L do self.L[i]:Hide(); if self.R[i] then self.R[i]:Hide() end end
    y = y - O.gap + O.pad
    self:SetSize(w + 2 * O.pad, math.max(y, 2 * O.pad + O.lineSize))
  end
  -- The header: a stormlight bar and a soft wash under the title (a tooltip with a title over lines); none on a one-line hint.
  function f:SetHead(c)
    self.head = c
    if c then
      self.bar:SetVertexColor(c[1], c[2], c[3], 1); alpha(self.bar, 0.95); self.bar:Show()
      K.SetGradient(self.wash, K.p.pageHi, c, 0.20); self.wash:Show()
    else self.bar:Hide(); self.wash:Hide() end
  end
  local show = f.Show
  function f:Show() self:Layout(); show(self) end
  own = f
  if SC.Blackout and SC.Blackout.Ink then SC.Blackout:Ink(f, "tooltip") end   -- 0.4.15 Blackout over everything (area "tips")
  return f
end
T.OwnTip = ownTip

-- ---------------------------------------------------------------------------
-- Show / Hide
-- ---------------------------------------------------------------------------
function T.Hide(owner)
  local g = cur()
  if not g then return end
  if owner ~= nil and T.current ~= owner then return end   -- someone else owns it now: not ours to close
  if g.GetOwner and owner ~= nil and g:GetOwner() ~= owner then T.current, T.spec = nil, nil return end
  if T.current ~= nil or owner == nil then g:Hide(); T.stats.hidden = T.stats.hidden + 1 end
  if owner == nil and own and own:IsShown() then own:Hide() end
  T.current, T.spec, T.active = nil, nil, nil
end

function T.Show(owner, spec)
  spec = spec or {}
  -- Stormcall's own text tooltips go on its own V11 frame; items, spells and `extra` callers stay on the game's tooltip.
  local k0 = spec.kind or "text"
  local mine = T.useOwn ~= false and (k0 == "text" or k0 == "rich") and type(spec.extra) ~= "function" and ownTip() or nil
  local g = mine or tt()
  if not (g and owner and g.SetOwner) then return false end
  if inCombat() and not combatOK(spec) then return false end
  -- one Stormcall tooltip at a time: close the other surface if Stormcall had it open
  local prev = T.active or tt()
  if prev and prev ~= g and T.current ~= nil and prev.IsShown and prev:IsShown() and prev.GetOwner and prev:GetOwner() == T.current then prev:Hide() end
  T.active = mine
  if not mine then T.InstallCompareGuard() end
  g:SetOwner(owner, "ANCHOR_NONE")
  if g.ClearLines then g:ClearLines() end
  T.current, T.spec = owner, spec
  local kind = spec.kind or "text"
  local gotNative = false
  if kind == "item" then
    if spec.link and g.SetHyperlink then gotNative = pcall(g.SetHyperlink, g, spec.link)
    elseif spec.bag and spec.slot and g.SetBagItem then gotNative = pcall(g.SetBagItem, g, spec.bag, spec.slot)
    elseif spec.inventory and g.SetInventoryItem then gotNative = pcall(g.SetInventoryItem, g, "player", spec.inventory) end
  elseif kind == "spell" and spec.spell and g.SetSpellByID then
    gotNative = pcall(g.SetSpellByID, g, spec.spell)
  end
  local n = 0
  if not gotNative or kind == "text" or kind == "rich" then
    if spec.title then
      local c = spec.color or { 1, 1, 1 }
      if g.SetText then g:SetText(tostring(spec.title), c[1], c[2], c[3], 1, spec.wrap ~= false) else g:AddLine(tostring(spec.title), c[1], c[2], c[3], true) end
      n = n + 1
    end
  end
  for _, ln in ipairs(spec.lines or {}) do
    if n >= T.maxLines then g:AddLine("...", 0.6, 0.65, 0.75); break end
    if type(ln) == "string" then g:AddLine(ln, 0.74, 0.78, 0.86, true)
    elseif type(ln) == "table" then
      if ln[2] and ln[2] ~= "" then g:AddDoubleLine(tostring(ln[1] or ""), tostring(ln[2]), ln[3] or 0.74, ln[4] or 0.78, ln[5] or 0.86, ln[3] or 1, ln[4] or 1, ln[5] or 1)
      else g:AddLine(tostring(ln[1] or ""), ln[3] or 0.74, ln[4] or 0.78, ln[5] or 0.86, ln.wrap ~= false) end
    end
    n = n + 1
  end
  if type(spec.extra) == "function" then pcall(spec.extra, g) end
  g:Show()
  if mine then
    local head = spec.head
    if head == nil then head = (type(spec.lines) == "table" and #spec.lines > 0) and T.STORM or false end
    g:SetHead(head or nil)
    place(owner, sidesOf(spec.sides))
    T.stats.shown = T.stats.shown + 1
    T.stats.own = (T.stats.own or 0) + 1
    return true
  end
  -- V11 look: Stormcall's own tooltips (a title over lines) carry the stormlight header; a one-line hint carries none; a native item or spell
  -- keeps what the post-call set (its rarity). spec.head = a colour, or false for none.
  if not skinAllowed() then
    -- tipBlizzardSkin off: the game's look; nothing more is done to GameTooltip than V10 did
  elseif not gotNative then
    local head = spec.head
    if head == nil then head = (type(spec.lines) == "table" and #spec.lines > 0 or type(spec.extra) == "function") and T.STORM or false end
    pcall(T.SetHead, g, head or nil)
  else
    pcall(T.Skin, g)
  end
  place(owner, sidesOf(spec.sides))
  T.stats.shown = T.stats.shown + 1
  return true
end

-- The common case: one wrapped line (a button's explanation). side = right|left|top|bottom or an ANCHOR_* name.
function T.Label(owner, text, side, priority)
  if not text or text == "" then return false end
  return T.Show(owner, { kind = "text", title = text, sides = side or "top", priority = priority })
end

-- Re-place after content changed (late lines, a compare panel opened beside it).
function T.Relayout()
  if T.current and T.spec and ours() then place(T.current, sidesOf(T.spec.sides)) end
end

-- Combat: everything but essential tooltips closes when combat starts.
if SC.On then
  SC:On("PLAYER_REGEN_DISABLED", function()
    if T.current and not combatOK(T.spec) then T.stats.combatHidden = T.stats.combatHidden + 1; T.Hide(T.current) end
  end)
end

-- The look on the game's tooltips from login, only with tipBlizzardSkin on (the post-call is shared with the providers: still ONE
-- registration, items only), and its setting.
function T.SetNative(on)
  SC.settings.nativeTooltip = on and true or nil
  if not skinAllowed() then return end
  for _, n in ipairs(T.SKINNED) do if _G[n] then pcall(T.Skin, _G[n]) end end
  if SC.Blackout and SC.Blackout.Refresh then SC.Blackout:Refresh() end   -- (0.4.78) the tooltips' black ring takes the new outline
end
if SC.OnReady then
  SC:OnReady(function()
    register()
    if not skinAllowed() then return end
    for _, n in ipairs(T.SKINNED) do if _G[n] then pcall(T.Skin, _G[n]) end end
  end)
end
if SC.RegisterSlash then
  SC:RegisterSlash("tooltips", "tooltips native | stormcall: the game's own tooltip look, or H3z0 UI's (the default)", function(arg)
    local a = (arg or ""):lower():match("^(%S*)")
    if a == "native" or a == "stormcall" then
      T.SetNative(a == "native")
      -- 0.4.46 (roadmap item 10): never claim a look that is not there (the Stormcall skin can be switched off for taint safety)
      if a == "stormcall" and not skinAllowed() then
        SC:Print("Tooltips: kept as the game's own look for now (the H3z0 UI look on the game's tooltips is switched off: diag switch tipBlizzardSkin, see /h3z0ui diag list). Your choice is saved for when it is allowed.")
      else
        SC:Print(a == "native" and "Tooltips: the game's own look." or "Tooltips: H3z0 UI's look.")
      end
    else
      if not skinAllowed() then
        SC:Print("Tooltips: the game's own look (the H3z0 UI look on the game's tooltips is switched off: diag switch tipBlizzardSkin, see /h3z0ui diag list).")
      else
        SC:Print("Tooltips: " .. (SC.settings.nativeTooltip and "the game's own look" or "H3z0UISB's look") .. ". /h3z0ui tooltips native or /h3z0ui tooltips stormcall.")
      end
    end
  end)
end
