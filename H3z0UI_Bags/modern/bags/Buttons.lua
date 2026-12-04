-- Stormcall Bags: item tiles.
--
-- A tile is Blizzard's container item button (ContainerFrameItemButtonTemplate)
-- when the client has it, so clicking, right-click use, dragging, splitting
-- stacks, equipping and selling are Blizzard's own. The template reads its
-- bag from its parent's ID, so each tile sits on a small holder frame per
-- bag, with the slot as the button's ID. Buttons are made ahead of time and
-- re-assigned only out of combat (the template is protected).
-- On top: the V11 slot material on a plain child frame (SL.Slot: rarity light,
-- item level, count, one corner signal, a stormlight ring for new items) and
-- a small "more" button on hover that opens the item menu (Inspect, Compare,
-- Wishlist, Keep, Pin). Alt-click also opens the inspector.

local SC = H3z0UI_SB
local U = SC.U
local B = SC.Bags
local S = B.style
local K = SC.Kit

B.TEMPLATE = "ContainerFrameItemButtonTemplate"
B.holders = {}

-- One holder per (window, bag): the template's bag comes from its parent.
function B:Holder(parent, bag)
  B.holders[parent] = B.holders[parent] or {}
  local h = B.holders[parent][bag]
  if not h then
    h = CreateFrame("Frame", nil, parent)
    if h.SetID then h:SetID(bag) end
    h:SetAllPoints(parent)
    B.holders[parent][bag] = h
  end
  return h
end

-- Each tile has a holder of its own (a frame carrying the bag's number, as the template wants), not one shared by every tile of a bag:
-- a gamepad cursor (ConsolePort) looks first among the tiles under the same parent, so with shared holders it went from an item to
-- the next item of the same bag, skipping the ones between it on screen. With one tile per holder it goes to the nearest tile.
function B:TileHolder(t, parent, bag)
  local h = rawget(t, "holder")
  if not h then
    h = CreateFrame("Frame", nil, parent)
    h:SetAllPoints(parent)
    t.holder = h
  elseif h:GetParent() ~= parent then
    h:SetParent(parent); h:ClearAllPoints(); h:SetAllPoints(parent)
  end
  if h.SetID and h:GetID() ~= bag then h:SetID(bag) end
  if t:GetParent() ~= h and t.SetParent then t:SetParent(h) end
  return h
end

local function hideArt(t)
  for _, k in ipairs({ "IconBorder", "IconOverlay", "IconOverlay2", "searchOverlay", "BattlepayItemTexture", "NewItemTexture", "flash",
                       "JunkIcon", "UpgradeIcon", "ItemContextOverlay", "Count", "Stock" }) do
    local r = rawget(t, k)
    if type(r) == "table" and r.SetAlpha then r:SetAlpha(0) end
  end
  local n = t.GetNormalTexture and t:GetNormalTexture()
  if type(n) == "table" and n.SetAlpha then n:SetAlpha(0) end
  local icon = rawget(t, "icon") or rawget(t, "Icon")
  if type(icon) == "table" and icon.SetAlpha then icon:SetAlpha(0) end
end

-- A tile that stands for no real slot (another character's saved bags, the bank away from the banker, a free tile with no slot) must not
-- keep the bag and slot it pointed at before: the game's button would act on THAT real slot (use it, or put a dropped item in it).
-- It is parked on a bag that does not exist, slot 0, where every game call is a no-op.
B.NOBAG = 99
local function park(t, parent)
  if t.plain or not parent then return end
  B:TileHolder(t, parent, B.NOBAG)
  if t.SetID then t:SetID(0) end
end

-- The slot's slice margin at a tile size (as SL.Slot's Resize: 8 at 44, 3 to 8).
function B.SlotMargin(sz) return math.max(3, math.min(8, math.floor((tonumber(sz) or 44) * 8 / 44 + 0.5))) end

function B:NewTile(parent, i, size)
  size = size or B:TileSize()
  local ok, t = pcall(CreateFrame, "ItemButton", nil, B:Holder(parent, 0), B.TEMPLATE)
  if ok and t then t.plain = false else
    t = CreateFrame("Button", nil, parent)
    t.plain = true
  end
  t:SetSize(size, size)
  t.item, t.where = false, false
  t:Hide()
  hideArt(t)
  local sc = {}
  t.sc = sc
  -- V11 tile (docs/v11/ART_DIRECTION.md sections 6 and 9 F5): the SL.Slot material (void well, the picture cropped and masked to the
  -- Precision chamfer, a black kerf, a 1-unit rim, the rarity light rising from the foot) on a plain child frame. The child takes no
  -- mouse and is never secure, so every click, drag, split and use stays the template's own; Blizzard's art on the button is only made
  -- invisible (hideArt), never replaced or re-pointed. Signals are small and consistent: one corner glyph (upgrade, wishlist, kept, sell,
  -- quest), a stormlight ring and pip for new, the junk coin, the count and item level as numerals over a foot shade.
  local SL = SC.Stormlight
  sc.skin = CreateFrame("Frame", nil, t)
  sc.skin:SetPoint("CENTER", t, "CENTER", 0, 0)
  if sc.skin.EnableMouse then sc.skin:EnableMouse(false) end
  SL.Slot(sc.skin, size)
  local skin = sc.skin
  sc.icon, sc.edge, sc.well = skin.icon, skin.rim, skin.well
  -- 0.4.8 Blackout borders (Blackout.lua): a black chamfer one border-width larger, under the slot's well (on the plain skin frame;
  -- placed out of combat, with the tile's size)
  if SC.Blackout then SC.Blackout:Border(skin, { area = "bags", shape = "chamfer", margin = function() return B.SlotMargin(skin.size or size) end }) end
  local function masked(tex) if skin.mask and tex.AddMaskTexture then tex:AddMaskTexture(skin.mask) end return tex end
  -- Hover (a frost lift and a frost ring) and pressed (darker): over the picture, under the signals.
  sc.wash = masked(K.Tex(skin, nil, "ARTWORK", { K.p.frost[1], K.p.frost[2], K.p.frost[3], 0 }, 6))
  sc.wash:SetAllPoints(skin.icon)
  sc.dark = masked(K.Tex(skin, nil, "ARTWORK", { 0, 0, 0, 0 }, 7))
  sc.dark:SetAllPoints(skin.icon)
  sc.hring = SL.Ring(skin, 5, K.p.frost, 0)
  -- New: a stormlight ring and pip ("live / now"). The inspected tile uses the slot's own checked state (gold: yours, selected).
  sc.ring = SL.Ring(skin, 5, K.p.tide, 0.62); sc.ring:Hide()
  -- Quest items: a gold border round the slot (over the rarity rim) and, for an item that starts a quest, a gold ! badge.
  local QY = { 1, 0.82, 0.18 }
  sc.qring = SL.Ring(skin, 5, QY, 1, 0); sc.qring:SetDrawLayer("OVERLAY", 3); sc.qring:Hide()
  sc.qring2 = SL.Ring(skin, 5, QY, 0.55, 1); sc.qring2:SetDrawLayer("OVERLAY", 2); sc.qring2:Hide()
  sc.qstart = K.Slice(skin, "CutS", 4, "OVERLAY", { 0.95, 0.74, 0.20, 1 }, 6)
  sc.qstart:SetSize(16, 18); sc.qstart:SetPoint("TOPLEFT", 2, -2); sc.qstart:Hide()
  sc.qstartBang = K.Tex(skin, "I_bang", "OVERLAY", { 0.06, 0.05, 0.02, 1 }, 7)
  sc.qstartBang:SetSize(14, 14); sc.qstartBang:SetPoint("CENTER", sc.qstart, "CENTER", 0, 0); sc.qstartBang:Hide()
  sc.pip = K.Tex(skin, "Pill", "OVERLAY", K.p.stormHi, 6)
  sc.pip:SetSize(6, 6); sc.pip:SetPoint("TOPLEFT", 4, -4); sc.pip:Hide()
  sc.pipRim = K.Tex(skin, "Pill", "OVERLAY", { 0.012, 0.016, 0.024, 0.9 }, 5)
  sc.pipRim:SetSize(9, 9); sc.pipRim:SetPoint("CENTER", sc.pip, "CENTER"); sc.pipRim:Hide()
  -- The corner signal: a void chamfer plate in the top-right corner, the badge's glyph on it in the signal colour.
  sc.flagBg = K.Slice(skin, "CutS", 4, "OVERLAY", { 0.012, 0.016, 0.024, 0.86 }, 5)
  sc.flagBg:SetSize(15, 15); sc.flagBg:SetPoint("TOPRIGHT", -2, -2); sc.flagBg:Hide()
  sc.flag = K.Tex(skin, "V11_U_chev_up", "OVERLAY", nil, 6)
  sc.flag:SetSize(11, 11); sc.flag:SetPoint("CENTER", sc.flagBg, "CENTER", 0, 0)
  -- Junk: a small coin at the lower left (junk has no item level, so the corner is free).
  sc.junk = K.Tex(skin, "I_coin", "OVERLAY", { K.p.tx3[1], K.p.tx3[2], K.p.tx3[3], 0.95 }, 6)
  sc.junk:SetSize(11, 11); sc.junk:SetPoint("BOTTOMLEFT", 4, 4); sc.junk:Hide()
  -- Stack count (lower right) and item level (lower left, gear): numerals with a soft shadow over a faint foot shade.
  sc.footShade = masked(K.Tex(skin, "V9_WashUp", "OVERLAY", { 0, 0, 0, 1 }, 4))
  sc.footShade:SetPoint("BOTTOMLEFT", 2, 2); sc.footShade:SetPoint("BOTTOMRIGHT", -2, 2); sc.footShade:SetHeight(16); sc.footShade:SetAlpha(0.82); sc.footShade:Hide()
  -- 0.4.14 cooldown (owner: no spin when an elixir or a quest item is used): a Cooldown child of the plain skin frame, over the picture and
  -- the rim; the count and item level sit on a frame above it so the numerals stay readable under the swipe. Our own frames only: nothing on
  -- the game's button is touched, hooked or secure.
  sc.cd = CreateFrame("Cooldown", nil, skin, "CooldownFrameTemplate")
  sc.cd:SetAllPoints(skin)
  if sc.cd.EnableMouse then sc.cd:EnableMouse(false) end
  if sc.cd.SetDrawEdge then pcall(sc.cd.SetDrawEdge, sc.cd, false) end
  if sc.cd.SetDrawBling then pcall(sc.cd.SetDrawBling, sc.cd, false) end
  if sc.cd.SetSwipeColor then pcall(sc.cd.SetSwipeColor, sc.cd, K.p.abyss[1], K.p.abyss[2], K.p.abyss[3], 0.72) end
  if sc.cd.SetFrameLevel and skin.GetFrameLevel then sc.cd:SetFrameLevel(skin:GetFrameLevel() + 2) end
  sc.top = CreateFrame("Frame", nil, skin)
  sc.top:SetAllPoints(skin)
  if sc.top.EnableMouse then sc.top:EnableMouse(false) end
  if sc.top.SetFrameLevel and skin.GetFrameLevel then sc.top:SetFrameLevel(skin:GetFrameLevel() + 4) end
  sc.ilvl = sc.top:CreateFontString(nil, "OVERLAY")
  K.SetFont(sc.ilvl, "bold", 11.5)
  sc.ilvl:SetDrawLayer("OVERLAY", 7)
  sc.ilvl:SetShadowColor(0, 0, 0, 0.95); sc.ilvl:SetShadowOffset(1, -1)
  sc.ilvl:SetPoint("BOTTOMLEFT", 5, 4); sc.ilvl:SetJustifyH("LEFT")
  sc.ilvl:SetTextColor(K.c.tx[1], K.c.tx[2], K.c.tx[3])
  sc.count = sc.top:CreateFontString(nil, "OVERLAY")
  K.SetFont(sc.count, "bold", 12.5)
  sc.count:SetDrawLayer("OVERLAY", 7)
  sc.count:SetShadowColor(0, 0, 0, 0.95); sc.count:SetShadowOffset(1, -1)
  sc.count:SetPoint("BOTTOMRIGHT", -5, 4); sc.count:SetJustifyH("RIGHT")
  sc.hv, sc.pr = 0, 0
  -- The discoverable item menu: a small button that appears on hover. It
  -- covers only its own corner, so every other click is Blizzard's.
  sc.more = CreateFrame("Button", nil, skin)
  sc.more:SetSize(16, 16); sc.more:SetPoint("TOPRIGHT", 1, 1)
  sc.more.bg = K.Slice(sc.more, "CutS", 4, "BACKGROUND", { 0.012, 0.016, 0.024, 0.92 }); sc.more.bg:SetAllPoints()
  sc.more.icon = K.Tex(sc.more, "V11_U_more", "ARTWORK", K.c.tx); sc.more.icon:SetSize(12, 12); sc.more.icon:SetPoint("CENTER")
  sc.more:SetScript("OnClick", function() B:ItemMenu(t) end)
  sc.more:Hide()
  t:HookScript("OnEnter", function(self) B.hoverWhere = rawget(self, "where") or nil; B.hoverVirtual = (self.virtualFree and rawget(self, "where")) and { w = self.where } or nil; B:TileEnter(self); B:TileState(self, "h", 1, 0.12) end)
  t:HookScript("OnMouseDown", function(self) if self.item then B:TileState(self, "p", 1, 0.04) end end)
  t:HookScript("OnMouseUp", function(self) B:TileState(self, "p", 0, 0.10) end)
  t:HookScript("OnLeave", function(self)
    B:TileState(self, "h", 0, 0.16); B:TileState(self, "p", 0, 0.08)
    if B.hoverWhere == rawget(self, "where") then B.hoverWhere = nil end   -- (kept until the next tile is entered when the pointer moves tile to tile)
    if SC.Tip then SC.Tip.Hide(self) end
    if not (self.sc.more.IsMouseOver and self.sc.more:IsMouseOver()) then self.sc.more:Hide() end
  end)
  sc.more:SetScript("OnLeave", function(self) if not (t.IsMouseOver and t:IsMouseOver()) then self:Hide() end end)
  -- Drop safety net (B:DropCheck, Move.lua): the game's own button normally places a held item in this very slot, asynchronously.
  -- Only when that visibly did not happen (same item still on the cursor, slot unchanged, pointer still here) is the single
  -- fallback call made, then verified; anything unexpected pauses it for the session. Counters: B.drop.* (/h3z0ui probe).
  local function held() if not GetCursorInfo then return nil end local k, id = GetCursorInfo(); if k == "item" then return id end end
  local function dropCheck(self) B:DropCheck(self) end
  sc.dropCheck = dropCheck   -- (also how the tests drive it)
  t:HookScript("OnReceiveDrag", function(self) dropCheck(self) end)
  t:HookScript("OnMouseUp", function(self, button) if button == "LeftButton" then dropCheck(self) end end)
  t:HookScript("OnEnter", function(self) self.sc.cur = held() end)
  t:HookScript("OnMouseDown", function(self) self.sc.cur = held() end)
  -- Alt-click: the inspector. A post-hook, so Blizzard's own click runs first.
  t:HookScript("OnClick", function(self, button)
    if button == "LeftButton" and IsAltKeyDown() and self.item then B:Inspect(self.item, self) end
  end)
  return t
end

local function tint(tex, c, a) tex:SetVertexColor(c[1], c[2], c[3], a or c[4] or 1) end

-- Hover and pressed: tweened washes and a frost ring round the slot (the rarity rim is never replaced).
local function paintState(t)
  local sc = t.sc
  if not sc then return end
  local h, p = sc.hv or 0, sc.pr or 0
  if not t.item then h = h * 0.6 end                      -- a free slot only whispers
  sc.wash:SetVertexColor(K.p.frost[1], K.p.frost[2], K.p.frost[3], 0.08 * h)
  sc.dark:SetVertexColor(0, 0, 0, 0.30 * p)
  sc.hring:SetVertexColor(K.p.frost[1], K.p.frost[2], K.p.frost[3], 1); sc.hring:SetAlpha(0.45 * h * (1 - 0.6 * p))
end
function B:TileState(t, key, to, dur)
  local sc = t.sc
  if not sc then return end
  K.Tween(sc, key, to, dur, function(v) sc[key == "h" and "hv" or "pr"] = v; paintState(t) end)
end

-- Draw one tile: it = an item, or nil for an empty slot. dim = a search miss.
-- opts.inPlace (combat): only the art changes; the button isn't sized,
-- shown, re-parented or pointed at another slot.
function B:Paint(t, it, dim, parent, opts)
  opts = opts or {}
  local sc = t.sc
  local skin = sc.skin
  local fixed = opts.inPlace or InCombatLockdown()
  t.item = it or false
  local size = opts.size or B:TileSize()
  if not fixed then t:SetSize(size, size) end
  if skin.size ~= size and not fixed then skin:Resize(size) end   -- (the skin is a plain frame; still only resized out of combat, with its button)
  if not fixed and SC.Blackout and SC.Blackout.borders[skin] and sc.bo ~= size then sc.bo = size; SC.Blackout:Border(skin, SC.Blackout.borders[skin].opts) end   -- (0.4.8: the border follows the size)
  -- Small tiles (list rows) carry smaller signals.
  local small = size < 30
  if sc.small ~= small then
    sc.small = small
    K.SetFont(sc.count, "bold", small and 10.4 or 12.5)
    K.SetFont(sc.ilvl, "bold", small and 10.4 or 11.5)
    sc.count:ClearAllPoints(); sc.count:SetPoint("BOTTOMRIGHT", small and -2 or -5, small and 1.5 or 4)
    sc.footShade:SetHeight(small and 11 or 16)
    sc.pip:SetSize(small and 4 or 6, small and 4 or 6); sc.pipRim:SetSize(small and 7 or 9, small and 7 or 9)
    sc.flagBg:SetSize(small and 11 or 15, small and 11 or 15); sc.flag:SetSize(small and 8 or 11, small and 8 or 11)
  end
  if not it then
    -- A free slot: point the button at it, so dropping an item, or a stack
    -- split from the cursor, lands in this very slot.
    if not fixed then
      t.virtualFree = (opts.emptyBag and not opts.physical) and true or false   -- a Categories 'Free space' tile: stands for a free slot, not a chosen one
      if opts.emptyBag and not t.plain then
        t.where = { opts.emptyBag, opts.emptySlot }
        if parent then B:TileHolder(t, parent, opts.emptyBag) end
        if t.SetID then t:SetID(opts.emptySlot) end
      else
        t.where = false
        park(t, parent)
      end
    end
    -- A free slot is quiet: the void well and a faint rim (SL.Slot's empty state); nothing else.
    skin:SetQuality(nil); skin:SetState("empty"); skin:SetIcon(nil)
    sc.flag:Hide(); sc.flagBg:Hide(); sc.ring:Hide(); sc.pip:Hide(); sc.pipRim:Hide(); sc.junk:Hide()
    sc.qring:Hide(); sc.qring2:Hide(); sc.qstart:Hide(); sc.qstartBang:Hide()
    sc.ilvl:SetText(""); sc.count:SetText(""); sc.footShade:Hide()
    B:TileCooldown(t)
    t:SetAlpha(1)
    paintState(t)
    if not fixed then t:Show() end
    return
  end
  -- Point the template at this bag and slot (out of combat only).
  if not fixed then t.virtualFree = false end   -- (a tile that held a Free-space marker earlier must not keep claiming 'first free slot' for an item)
  if not fixed and it.bag and not it.saved then t.where = { it.bag, it.slot } elseif not fixed then t.where = false; park(t, parent) end
  if not t.plain and it.bag and not fixed and parent then
    B:TileHolder(t, parent, it.bag)
    if t.SetID then t:SetID(it.slot) end
  end
  -- The quality is the slot's rarity light: uncommon and better a rarity rim and a wash from the foot; poor and common the slate rim.
  local q = it.quality or 1
  skin:SetState(opts.selected and "checked" or "ready")
  skin:SetQuality(q)
  skin:SetIcon(it.icon)
  local qc = q >= 2 and SC.Stormlight.rarity[q]
  local showIlvl = B:Get("itemLevel") and it.ilvl and (it.classID == 2 or it.classID == 4) and q >= 1 and not opts.noIlvl
  local ilv = showIlvl and tostring(it.ilvl) or ""
  sc.ilvl:SetText(ilv)
  local ic = qc and K.Mix(qc, { 1, 1, 1 }, 0.55) or K.c.tx
  sc.ilvl:SetTextColor(ic[1], ic[2], ic[3])
  local n = it.count or 1
  local cnt = n > 1 and (n >= 10000 and (math.floor(n / 1000) .. "k") or tostring(n)) or ""
  sc.count:SetText(cnt)
  sc.footShade:SetShown(ilv ~= "" or cnt ~= "")
  local flag
  for _, f in ipairs(B.flags) do if it.badges and it.badges[f.key] then flag = f break end end
  if flag then
    sc.flag:SetTexture(K.tex(flag.tex or SC.Stormlight.GlyphFile(flag.glyph)))
    sc.flag:SetVertexColor(flag.color[1], flag.color[2], flag.color[3], 1)
    sc.flag:Show(); sc.flagBg:Show()
  else sc.flag:Hide(); sc.flagBg:Hide() end
  -- quest items: a gold border, a larger ! in the corner; a quest starter gets the gold ! badge at the top left instead
  local quest = it.badges and it.badges.quest and B:Get("questBorder") and true or false
  local starter = quest and it.questStarter and true or false
  sc.qring:SetShown(quest); sc.qring2:SetShown(quest)
  sc.qstart:SetShown(starter); sc.qstartBang:SetShown(starter)
  local big = quest and flag and flag.key == "quest" and not small
  sc.flagBg:SetSize(big and 19 or 15, big and 19 or 15)
  sc.flag:SetSize(big and 15 or 11, big and 15 or 11)
  if starter and flag and flag.key == "quest" then sc.flag:Hide(); sc.flagBg:Hide() end
  -- New: the stormlight ring and pip. Selected (the inspected item): the slot's checked state (gold rim, gold wash).
  local isNew = it.isNew and not opts.selected
  sc.ring:SetShown((isNew or opts.selected) and true or false)
  local rc = opts.selected and K.p.gold or K.p.tide
  sc.ring:SetVertexColor(rc[1], rc[2], rc[3], 1); sc.ring:SetAlpha(opts.selected and 0.90 or 0.62)
  sc.pip:SetShown(isNew and true or false); sc.pipRim:SetShown(isNew and true or false)
  local junk = q == 0 and B:Get("junkDim")
  if sc.icon.SetDesaturated then sc.icon:SetDesaturated(junk and true or false) end
  sc.icon:SetAlpha(junk and 0.62 or 1)
  sc.junk:SetShown(q == 0 and cnt == "" and not small)
  t:SetAlpha(dim and 0.16 or (it.locked and 0.45 or 1))
  B:TileCooldown(t)
  paintState(t)
  if not fixed then t:Show() end
end

-- Cooldown swipe and countdown on a tile (0.4.14). The start and duration come from C_Container.GetContainerItemCooldown (the game's own
-- bag slot answer); where the client offers a duration object for a bag slot it is used first. A secret answer (in combat) goes to the swipe
-- unread inside a pcall and is never compared. No cooldown, no item, a saved (other character / bank snapshot) tile: the swipe is cleared,
-- which is also what a recycled button does when it is given another item.
local cdFonts = {}
local function cdFont(size)
  if type(CreateFont) ~= "function" then return nil end
  size = math.max(7, math.floor(size + 0.5))
  local name = "H3z0UISBBagCD" .. size
  if not cdFonts[name] then
    local f = CreateFont(name)
    local ok = pcall(f.SetFont, f, K.fonts.bold, size, "")
    if not ok then pcall(f.SetFont, f, K.fonts.fallback, size, "") end
    f:SetTextColor(K.c.tx[1], K.c.tx[2], K.c.tx[3], 1)
    if f.SetShadowOffset then f:SetShadowOffset(1, -1) end
    if f.SetShadowColor then f:SetShadowColor(0, 0, 0, 0.95) end
    cdFonts[name] = f
  end
  return cdFonts[name]
end
local function isSecret(v) return issecretvalue and issecretvalue(v) end
function B:TileCooldown(t)
  local sc = rawget(t, "sc")
  local cd = sc and sc.cd
  if not cd then return end
  local it = rawget(t, "item")
  local w = rawget(t, "where")
  local bag, slot
  if type(w) == "table" then bag, slot = w[1], w[2] end
  if not (it and bag and slot) then
    if sc.cdOn then sc.cdOn = false; if cd.Clear then pcall(cd.Clear, cd) end end
    return
  end
  local size = (sc.skin and sc.skin.size) or t:GetWidth() or 44
  if sc.cdSize ~= size or sc.cdNum ~= (B:Get("cdNumbers") ~= false) then
    sc.cdSize, sc.cdNum = size, (B:Get("cdNumbers") ~= false)
    local fo = cdFont(size * 0.34)
    if cd.SetCountdownFont and fo then pcall(cd.SetCountdownFont, cd, fo) end
    if cd.SetHideCountdownNumbers then pcall(cd.SetHideCountdownNumbers, cd, not sc.cdNum) end
  end
  local C = C_Container
  local on = false
  if C and C.GetContainerItemCooldownDuration and cd.SetCooldownFromDurationObject then
    local ok, dur = pcall(C.GetContainerItemCooldownDuration, bag, slot)
    if ok and dur then on = pcall(cd.SetCooldownFromDurationObject, cd, dur, true) end
  end
  if not on then
    local get = (C and C.GetContainerItemCooldown) or GetContainerItemCooldown
    local ok, start, duration, enable = false, nil, nil, nil
    if get then ok, start, duration, enable = pcall(get, bag, slot) end
    if ok and start ~= nil and duration ~= nil then
      if isSecret(start) or isSecret(duration) then
        on = pcall(cd.SetCooldown, cd, start, duration)
      else
        start, duration = tonumber(start), tonumber(duration)
        local live = start and duration and duration > 1.5 and start > 0 and not (enable == 0 or enable == false)
        if live then on = pcall(cd.SetCooldown, cd, start, duration) end
      end
    end
  end
  if not on then on = B:SpellCooldownFallback(cd, it) end
  if on then sc.cdOn = true
  elseif sc.cdOn then sc.cdOn = false; if cd.Clear then pcall(cd.Clear, cd) end end
end

-- Some quest-use items, trinkets and potions keep their cooldown on the item's SPELL, not on the bag slot (the slot call answers "none").
-- When the slot has no cooldown the item's spell is asked instead: item -> spell (a spell is cached for good; "none" is asked again after 30 s), then C_Spell.GetSpellCooldown. Secret start / duration go to the swipe unread (never compared); plain
-- answers of the global cooldown (1.5 s or less) or a paused / not-started spell show nothing. A duration object is the last resort,
-- only when the table call is not there (it can't be told apart from the global cooldown, so it never runs beside the table).
local spellOf, spellRetry = {}, {}
local function itemSpellID(id)
  local c = spellOf[id]
  if c then return c end
  local now = GetTime and GetTime() or 0
  if spellRetry[id] and now < spellRetry[id] then return nil end
  if not (C_Item and C_Item.GetItemSpell) then return nil end
  local ok, a, b2 = pcall(C_Item.GetItemSpell, id)
  if not ok then spellRetry[id] = now + 30; return nil end
  local sid = (type(b2) == "number" and b2) or (type(a) == "number" and a) or nil
  if sid and sid > 0 then spellOf[id] = sid; spellRetry[id] = nil; return sid end
  spellRetry[id] = now + 30   -- no spell, or the item is not described yet: ask again in half a minute, not on every cooldown event
  return nil
end
function B:SpellCooldownFallback(cd, it)
  local id = type(it) == "table" and rawget(it, "itemID")
  if not id or isSecret(id) then return false end
  local sid = itemSpellID(id)
  if not sid then return false end
  local CS = C_Spell
  if CS and CS.GetSpellCooldown then
    local ok, info = pcall(CS.GetSpellCooldown, sid)
    if ok and type(info) == "table" then
      local start, duration, enabled = info.startTime, info.duration, info.isEnabled
      if start ~= nil and duration ~= nil then
        if isSecret(start) or isSecret(duration) then
          return (pcall(cd.SetCooldown, cd, start, duration))
        end
        start, duration = tonumber(start), tonumber(duration)
        if start and duration and duration > 1.5 and start > 0 and not (enabled == false or enabled == 0) then
          return (pcall(cd.SetCooldown, cd, start, duration))
        end
      end
      return false
    end
  end
  if CS and CS.GetSpellCooldownDuration and cd.SetCooldownFromDurationObject then
    local ok, dur = pcall(CS.GetSpellCooldownDuration, sid)
    if ok and dur then return (pcall(cd.SetCooldownFromDurationObject, cd, dur, true)) end
  end
  return false
end

-- Every shown tile of every Stormcall item window (bags, bank, list rows): after a cooldown event.
function B:RefreshCooldowns()
  for _, w in pairs(B.windows or {}) do
    for _, t in ipairs(w.tiles or {}) do
      if rawget(t, "item") and (not t.IsShown or t:IsShown()) then B:TileCooldown(t) end
    end
  end
end

-- A drop's target tile lights briefly in the outcome colour (ok green, elsewhere amber, refused red). Art only: no frame is moved or protected.
function B:FlashTarget(where, state)
  if type(where) ~= "table" then return end
  local c = state == "ok" and K.c.pos or (state == "elsewhere" and K.c.cau or K.c.neg)
  if not c then return end
  for _, kind in ipairs({ "bags", "bank" }) do
    local w = B.windows and B.windows[kind]
    for _, t in ipairs(w and w.tiles or {}) do
      local tw = rawget(t, "where")
      if tw and tw[1] == where[1] and tw[2] == where[2] and t.sc and t.sc.hring then
        t.sc.hring:SetVertexColor(c[1], c[2], c[3], 1); t.sc.hring:SetAlpha(1)
        if C_Timer and C_Timer.After then C_Timer.After(0.9, function() B:TileState(t, "h", 0, 0.05) end) end
      end
    end
  end
end

function B:TileEnter(t)
  local it = t.item
  -- (not while the gamepad cursor is up: the button would sit in its way; Gamepad.lua)
  if it and not (B.Gamepad and B.Gamepad:Active()) then t.sc.more:Show() end
  -- A Categories 'Free space' tile is virtual: it points at a real free slot, but not one you chose. Say so, quietly.
  local w = rawget(t, "where")
  if not it and t.virtualFree and w and SC.Tip then
    SC.Tip.Show(t, { title = "Free space", sides = { "left" }, lines = {
      "A drop here goes into " .. B:BagName(w[1], B:IsBankBag(w[1])) .. ", slot " .. w[2] .. ", the next free slot.",
      { "Slots view lets you pick the exact slot.", nil, 0.6, 0.7, 0.8 } } })
    return
  end
  if not (it and SC.Tip) then return end
  if not it.saved and it.bag then SC.Tip.Show(t, { kind = "item", bag = it.bag, slot = it.slot, sides = { "left" }, priority = B.TIP_COMBAT })
  elseif it.link then SC.Tip.Show(t, { kind = "item", link = it.link, sides = { "left" }, priority = B.TIP_COMBAT }) end
  if it.isNew and C_NewItems and C_NewItems.RemoveNewItem and not it.saved then U.Safe(C_NewItems.RemoveNewItem, it.bag, it.slot) end
end
