-- Stat search window (0.4.80). StatSearch.lua holds the index and the search; this is the window: pick stats (each with its own minimum),
-- any or all of them, slot, armour type, required level, price, and how to sort; the results list the gear on the auction house with what
-- it gives of your mix and its lowest price. A result opens the game's own search for that item (you check the roll and buy it there);
-- shift-click puts its link in chat; hovering shows the item's own tooltip for that exact roll.
-- A Layout element ("statSearch"): movable, lockable, scalable like every Stormcall window. Opened from the Stormcall strip on the auction
-- house ("Stat search") or /h3z0ui statsearch. Nothing here buys, bids or posts.

local SC = H3z0UI_SB
local U = SC.U
local K = SC.Kit
local UI = SC.UI
local M = SC.Market
local SS = M.StatSearch
local SSU = {}
M.StatSearchUI = SSU

SSU.W, SSU.H = 600, 720
SSU.COLS = 6
SSU.ROW = 52

local panel, list
local function query()
  local db = SC.db
  if type(db) ~= "table" then return { stats = {} } end
  db.statSearchQuery = type(db.statSearchQuery) == "table" and db.statSearchQuery or {}
  local q = db.statSearchQuery
  q.stats = type(q.stats) == "table" and q.stats or {}
  q.mode = q.mode == "all" and "all" or "any"
  q.sort = q.sort or "price"
  return q
end
SSU.Query = query

local QUALITY = { [0] = { 0.62, 0.62, 0.62 }, { 1, 1, 1 }, { 0.12, 1, 0 }, { 0, 0.44, 0.87 }, { 0.64, 0.21, 0.93 }, { 1, 0.5, 0 }, { 0.9, 0.8, 0.5 } }
local function qColor(ql)
  local c = rawget(_G, "ITEM_QUALITY_COLORS") and ITEM_QUALITY_COLORS[ql or 1]
  if type(c) == "table" and c.r then return { c.r, c.g, c.b } end
  return QUALITY[ql or 1] or QUALITY[1]
end
local function tipLines(owner, title, text)
  SC.Tip.Show(owner, { title = title, lines = { { text, nil, K.c.tx2[1], K.c.tx2[2], K.c.tx2[3] } }, sides = { "bottom", "top", "right" } })
end
local function untip(owner) SC.Tip.Hide(owner) end

---------------------------------------------------------------------------
-- The stat chips
---------------------------------------------------------------------------
local function chip(parent, tok)
  local def = SS.byToken[tok]
  local b = CreateFrame("Button", nil, parent)
  b.tok = tok
  b.bg = K.Slice(b, "V9_Plate", 4, "BACKGROUND", K.p.abyss, -2); b.bg:SetAllPoints(); b.bg:SetAlpha(0.7)
  b.rim = K.Slice(b, "V9_PlateRim", 4, "BORDER", K.p.steel); b.rim:SetAllPoints(); b.rim:SetAlpha(0.24)
  b.text = K.Text(b, "text", 11.5, "tx2", "CENTER"); b.text:SetPoint("LEFT", 4, 0); b.text:SetPoint("RIGHT", -4, 0); b.text:SetWordWrap(false)
  b.text:SetText(def and def.short or tok)
  function b:Paint()
    local on = query().stats[self.tok] ~= nil
    local present = SSU.present == nil or SSU.present[self.tok] or on
    if on then
      self.rim:SetVertexColor(K.p.gold[1], K.p.gold[2], K.p.gold[3], 1); self.rim:SetAlpha(0.9)
      self.text:SetTextColor(K.p.goldHi[1], K.p.goldHi[2], K.p.goldHi[3])
      self.bg:SetAlpha(0.95)
    else
      self.rim:SetVertexColor(K.p.steel[1], K.p.steel[2], K.p.steel[3], 1); self.rim:SetAlpha(self.hover and 0.5 or 0.24)
      local c = present and K.c.tx2 or K.c.tx3
      self.text:SetTextColor(c[1], c[2], c[3])
      self.bg:SetAlpha(present and 0.7 or 0.4)
    end
  end
  b:SetScript("OnClick", function(self)
    local q = query()
    if q.stats[self.tok] ~= nil then q.stats[self.tok] = nil else q.stats[self.tok] = 0 end
    SSU:Refresh(true)
  end)
  b:SetScript("OnEnter", function(self)
    self.hover = true; self:Paint()
    local present = SSU.present == nil or SSU.present[self.tok]
    tipLines(self, def and def.label or tok, (query().stats[self.tok] ~= nil and "Click to take it out of your mix." or "Click to add it to your mix.")
      .. (present and "" or " No gear in your last scan has it."))
  end)
  b:SetScript("OnLeave", function(self) self.hover = false; self:Paint(); untip(self) end)
  b:Paint()
  return b
end

-- One "at least" box per stat in the mix.
local function minBox(parent)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(150, 24)
  f.label = K.Text(f, "text", 11.5, "tx2", "LEFT"); f.label:SetPoint("LEFT", 0, 0); f.label:SetWordWrap(false)
  f.input = UI.Input(f, 44, 22); f.input:SetPoint("RIGHT", -18, 0); f.input:SetNumeric(true); f.input:SetMaxLetters(4)
  f.input:SetJustifyH("CENTER"); f.input:SetTextInsets(2, 2, 0, 0)
  f.x = K.IconButton(f, "close", 16, function() if f.tok then query().stats[f.tok] = nil; SSU:Refresh(true) end end)
  f.x:SetPoint("RIGHT", 0, 0)
  f.input:SetScript("OnTextChanged", function(self, user)
    if not user or not f.tok then return end
    local v = tonumber(self:GetText()) or 0
    query().stats[f.tok] = v
    SSU:Later()
  end)
  f.input:HookScript("OnEnter", function(self) tipLines(self, "At least", "The least of this stat an item must give (0: any amount). With Match: all, every stat in your mix must reach its amount; with any, one is enough.") end)
  f.input:HookScript("OnLeave", untip)
  return f
end

---------------------------------------------------------------------------
-- Building
---------------------------------------------------------------------------
local function smallButton(parent, label, w, onClick)
  local b = UI.Button(parent, label, w or 110, 24, onClick)
  return b
end

local function slotLabel(q)
  local s = q.slot and SS.slotByID[q.slot]
  return s and s[2] or "Any slot"
end
local function armorLabel(q)
  local a = q.armor and SS.armorByID[q.armor]
  return a and a[2] or "Any type"
end

local function build()
  if panel then return panel end
  local SL = SC.Stormlight
  panel = CreateFrame("Frame", "H3z0UISBStatSearch", UIParent)
  panel:SetSize(SSU.W, SSU.H)
  SL.Plate(panel, "M"); panel.sl:SetFillAlpha(0.97)
  panel:SetFrameStrata("DIALOG")
  panel:SetClampedToScreen(true)
  panel:EnableMouse(true)
  panel.light = K.Tex(panel, "V11_Storm", "BACKGROUND", K.p.stormLo, -3)
  panel.light:SetPoint("TOPLEFT", 2, -2); panel.light:SetPoint("TOPRIGHT", -2, -2); panel.light:SetHeight(88)
  if panel.light.SetBlendMode then panel.light:SetBlendMode("ADD") end
  K.DesignAlpha(panel.light, 0.26)
  panel.mark = SL.Glyph(panel, "market", 22, "idle"); panel.mark:SetPoint("TOPLEFT", 16, -16)
  panel.kick = SL.Label(panel, "H3z0 UI · Auction", "tertiary", 11.5); panel.kick:SetPoint("TOPLEFT", 48, -11)
  panel.title = K.Text(panel, "semi", 17, "tx"); panel.title:SetPoint("TOPLEFT", 48, -26); panel.title:SetText("Stat search")
  panel.close = K.IconButton(panel, "close", 24, function() SSU:Hide() end)
  panel.close:SetPoint("TOPRIGHT", -10, -10)
  panel.sub = K.Text(panel, "text", 11.5, "tx3", "LEFT"); panel.sub:SetPoint("TOPLEFT", 16, -54); panel.sub:SetPoint("RIGHT", panel, "RIGHT", -136, 0)
  panel.sub:SetWordWrap(false)
  panel.scan = smallButton(panel, "Scan now", 108, function()
    if M.Scanner and M.Scanner.Start then M.Scanner:Start(false, true) end
    C_Timer.After(0.3, function() SSU:Refresh() end)
  end)
  panel.scan:SetPoint("TOPRIGHT", -16, -48)
  panel.scan:HookScript("OnEnter", function(b) tipLines(b, "Scan the auction house", "Reads every listing (read-only) and keeps the gear for this search. The game allows a full scan about every 15 minutes; H3z0 UI also scans by itself when you open the auction house.") end)
  panel.scan:HookScript("OnLeave", untip)
  panel.rule = SL.Hairline(panel, 0.16); panel.rule:SetPoint("TOPLEFT", 16, -80); panel.rule:SetPoint("TOPRIGHT", -16, -80)

  -- STATS
  panel.statsLabel = SL.Label(panel, "Stats", "tertiary", 11.5); panel.statsLabel:SetPoint("TOPLEFT", 16, -90)
  panel.clear = smallButton(panel, "Clear", 64, function() query().stats = {}; SSU:Refresh(true) end)
  panel.clear:SetHeight(20); panel.clear:SetPoint("TOPRIGHT", -16, -86)
  panel.chips = {}
  panel.chipHost = CreateFrame("Frame", nil, panel)
  panel.chipHost:SetPoint("TOPLEFT", 16, -110); panel.chipHost:SetPoint("RIGHT", panel, "RIGHT", -16, 0)
  for _, s in ipairs(SS.STATS) do panel.chips[#panel.chips + 1] = chip(panel.chipHost, s[1]) end

  -- YOUR MIX: an "at least" box per chosen stat, and any/all
  panel.mixLabel = SL.Label(panel, "Your mix", "tertiary", 11.5)
  panel.mode = UI.Choice(panel, { { "any", "Any of them", "An item needs one stat of your mix at its amount." },
    { "all", "All of them", "An item needs every stat of your mix at its amount." } }, 220,
    function() return query().mode end, function(v) query().mode = v; SSU:Refresh() end)
  panel.mins = {}
  panel.mixHint = K.Text(panel, "text", 11.5, "tx3", "LEFT"); panel.mixHint:SetWordWrap(false)
  panel.mixHint:SetText("Pick one or more stats above. With none, every piece of gear is listed.")

  -- FILTERS
  panel.filterLabel = SL.Label(panel, "Filters", "tertiary", 11.5)
  panel.slot = smallButton(panel, "Any slot", 132, function(b)
    local q = query()
    local entries = { { (q.slot == nil and "> " or "") .. "Any slot", function() q.slot = nil; SSU:Refresh() end } }
    for _, s in ipairs(SS.SLOTS) do
      local id = s[1]
      entries[#entries + 1] = { (q.slot == id and "> " or "") .. s[2], function() q.slot = id; SSU:Refresh() end }
    end
    K.Menu(b, entries, "Slot")
  end)
  panel.armor = smallButton(panel, "Any type", 104, function(b)
    local q = query()
    local entries = { { (q.armor == nil and "> " or "") .. "Any type", function() q.armor = nil; SSU:Refresh() end } }
    for _, a in ipairs(SS.ARMOR) do
      local id = a[1]
      entries[#entries + 1] = { (q.armor == id and "> " or "") .. a[2], function() q.armor = id; SSU:Refresh() end }
    end
    K.Menu(b, entries, "Armour")
  end)
  panel.armor:HookScript("OnEnter", function(b) tipLines(b, "Armour type", "Cloth, leather, mail or plate. Weapons, rings, necks, cloaks and trinkets are not armour: choose Any type to see them.") end)
  panel.armor:HookScript("OnLeave", untip)
  local function numInput(w, tipTitle, tipText, field, scale)
    local e = UI.Input(panel, w, 24); e:SetNumeric(true); e:SetMaxLetters(6); e:SetJustifyH("CENTER"); e:SetTextInsets(2, 2, 0, 0)
    e:SetScript("OnTextChanged", function(self, user)
      if not user then return end
      local v = tonumber(self:GetText())
      query()[field] = v and v * (scale or 1) or nil
      SSU:Later()
    end)
    e:HookScript("OnEnter", function(self) tipLines(self, tipTitle, tipText) end)
    e:HookScript("OnLeave", untip)
    return e
  end
  panel.lvLabel = K.Text(panel, "text", 11.5, "tx2", "LEFT"); panel.lvLabel:SetText("Level")
  panel.minLv = numInput(38, "Required level, from", "Only gear that needs at least this level.", "minLevel")
  panel.lvDash = K.Text(panel, "text", 11.5, "tx3", "CENTER"); panel.lvDash:SetText("to")
  panel.maxLv = numInput(38, "Required level, up to", "Only gear that needs at most this level.", "maxLevel")
  panel.priceLabel = K.Text(panel, "text", 11.5, "tx2", "LEFT"); panel.priceLabel:SetText("Max gold")
  panel.maxPrice = numInput(58, "Most you would pay", "In gold, for one item. Empty: any price.", "maxPrice", 10000)
  panel.usable = UI.Check(panel, "Only gear I can wear now", function() return query().usable == true end,
    function(v) query().usable = v and true or nil; SSU:Refresh() end, "Hides gear that needs a higher level than yours.")
  panel.nameBox = UI.Input(panel, 150, 24)
  panel.nameBox:SetScript("OnTextChanged", function(self, user) if user then query().text = self:GetText(); SSU:Later() end end)
  panel.nameHint = K.Text(panel.nameBox, "text", 11.5, "tx3", "LEFT"); panel.nameHint:SetPoint("LEFT", 8, 0); panel.nameHint:SetText("Name contains...")
  panel.nameBox:HookScript("OnEditFocusGained", function() panel.nameHint:Hide() end)
  panel.nameBox:HookScript("OnEditFocusLost", function(self) panel.nameHint:SetShown((self:GetText() or "") == "") end)

  -- SORT
  panel.sortLabel = SL.Label(panel, "Sort", "tertiary", 11.5)
  panel.sort = UI.Choice(panel, { { "price", "Cheapest", "The lowest price first." }, { "total", "Most of the mix", "The most of your chosen stats added together first." },
    { "perpoint", "Price per point", "The least gold for each point of your mix first: the best value." } }, 360,
    function() return query().sort end, function(v) query().sort = v; SSU:Refresh() end)

  panel.count = K.Text(panel, "text", 11.5, "tx3", "RIGHT"); panel.count:SetWordWrap(false)
  panel.rule2 = SL.Hairline(panel, 0.16)

  -- RESULTS
  list = UI.List(panel, SSU.ROW, function(row)
    row.tile = SC.Stormlight.Slot(CreateFrame("Frame", nil, row), 36); row.tile:SetPoint("LEFT", 6, 0)
    row.name = K.Text(row, "semi", 13, "tx", "LEFT"); row.name:SetPoint("TOPLEFT", 50, -7); row.name:SetWordWrap(false)
    row.meta = K.Text(row, "text", 11.5, "tx3", "LEFT"); row.meta:SetPoint("TOPLEFT", 50, -23); row.meta:SetWordWrap(false)
    row.stats = K.Text(row, "text", 11.5, "tx2", "LEFT"); row.stats:SetPoint("TOPLEFT", 50, -37); row.stats:SetWordWrap(false)
    row.price = K.Text(row, "semi", 13, "tx", "RIGHT"); row.price:SetPoint("TOPRIGHT", -24, -9); row.price:SetWordWrap(false)
    row.listed = K.Text(row, "text", 11.5, "tx3", "RIGHT"); row.listed:SetPoint("TOPRIGHT", -24, -27); row.listed:SetWordWrap(false)
    row:RegisterForClicks("LeftButtonUp")
    row:SetScript("OnClick", function(self)
      local r = self.item
      if not r then return end
      if IsShiftKeyDown and IsShiftKeyDown() then
        local ins = rawget(_G, "ChatEdit_InsertLink")
        if ins then ins(r.e.l) end
        return
      end
      if not SS:SearchAH(r.e) then SC:Print("Open the auction house to search for " .. (r.e.l or r.e.nm or "this item") .. ".") end
    end)
    function row:OnEnterRow()
      local r = self.item
      if not (r and GameTooltip) then return end
      GameTooltip:SetOwner(self, "ANCHOR_LEFT")
      pcall(GameTooltip.SetHyperlink, GameTooltip, r.e.l)
      GameTooltip:AddLine(" ")
      GameTooltip:AddLine("Click: search the auction house for it. Shift-click: link it in chat.", 0.6, 0.65, 0.72, true)
      GameTooltip:Show()
    end
  end, function(row, r)
    local e = r.e
    row.tile:SetIcon(select(5, (rawget(_G, "C_Item") and C_Item.GetItemInfoInstant or GetItemInfoInstant)(e.id)) or nil)
    if row.tile.SetQuality then row.tile:SetQuality(e.ql) end
    local c = qColor(e.ql)
    row.name:SetText(e.nm or (e.l and e.l:match("%[(.-)%]")) or ("Item " .. tostring(e.id)))
    row.name:SetTextColor(c[1], c[2], c[3])
    local bits = {}
    local sn = SS.SlotName(e.eq)
    if sn then bits[#bits + 1] = sn end
    if e.cl == 4 then for _, a in ipairs(SS.ARMOR) do if e.sc == a[3] then bits[#bits + 1] = a[2] end end end
    if e.lv and e.lv > 1 then bits[#bits + 1] = "Requires level " .. e.lv end
    if e.il and e.il > 0 then bits[#bits + 1] = "Item level " .. e.il end
    row.meta:SetText(table.concat(bits, "  ·  "))
    local parts = {}
    local order = {}
    for tok, v in pairs(r.sel) do order[#order + 1] = { tok, v } end
    table.sort(order, function(a, b) return (SS.byToken[a[1]].order or 999) < (SS.byToken[b[1]].order or 999) end)
    for _, p in ipairs(order) do parts[#parts + 1] = "+" .. p[2] .. " " .. (SS.byToken[p[1]].short or p[1]) end
    if #order > 1 then parts[#parts + 1] = "= " .. r.total end
    if #order == 0 then
      -- no mix chosen: the item's own stats, briefly
      local tot = SS.Totals(e.st)
      local all = {}
      for tok, v in pairs(tot) do if SS.byToken[tok] and tok ~= "DPS" then all[#all + 1] = { tok, v } end end
      table.sort(all, function(a, b) return (SS.byToken[a[1]].order or 999) < (SS.byToken[b[1]].order or 999) end)
      for i = 1, math.min(5, #all) do parts[#parts + 1] = "+" .. all[i][2] .. " " .. (SS.byToken[all[i][1]].short or all[i][1]) end
    end
    row.stats:SetText(table.concat(parts, "   "))
    row.price:SetText(U.MoneyIcons(math.floor((e.p or 0) + 0.5), true, 12))
    local listed = (e.q or 0) == 1 and "1 listed" or ((e.q or 0) .. " listed")
    if query().sort == "perpoint" and r.total > 0 then listed = U.MoneyIcons(math.floor(r.perPoint + 0.5), true, 11) .. " per point  ·  " .. listed end
    row.listed:SetText(listed)
    local nameRight = 50 + 24 + 150
    row.name:SetWidth(math.max(80, (tonumber(row:GetWidth()) or SSU.W) - nameRight))
    row.meta:SetWidth(math.max(80, (tonumber(row:GetWidth()) or SSU.W) - nameRight))
    row.stats:SetWidth(math.max(80, (tonumber(row:GetWidth()) or SSU.W) - 60))
  end)
  panel.list = list

  -- A Layout element: movable, lockable, scalable like the rest.
  if SC.Layout and SC.Layout.Register then
    SC.Layout:Register(panel, "statSearch", { "TOP", UIParent, "TOP", 0, -96 }, { group = "tools", contextual = false, title = "Auction: stat search" })
  end
  SC:Listen("SC_STATSEARCH_UPDATED", function() if panel and panel:IsShown() then SSU:Later() end end)
  panel:Hide()
  return panel
end
SSU.Build = build

-- Lays out the parts that move with the number of chosen stats.
local function layoutBody()
  local q = query()
  local w = (tonumber(panel:GetWidth()) or SSU.W) - 32
  local cw, ch, gap = math.floor((w - (SSU.COLS - 1) * 6) / SSU.COLS), 22, 6
  -- chips (and any stat the index knows that the list does not)
  for _, tok in ipairs(SSU.extraTokens or {}) do
    local have = false
    for _, c in ipairs(panel.chips) do if c.tok == tok then have = true end end
    if not have then panel.chips[#panel.chips + 1] = chip(panel.chipHost, tok) end
  end
  for i, c in ipairs(panel.chips) do
    local col, rowi = (i - 1) % SSU.COLS, math.floor((i - 1) / SSU.COLS)
    c:SetSize(cw, ch)
    c:ClearAllPoints(); c:SetPoint("TOPLEFT", panel.chipHost, "TOPLEFT", col * (cw + gap), -rowi * (ch + gap))
    c:Paint()
  end
  local rows = math.ceil(#panel.chips / SSU.COLS)
  local y = 110 + rows * (ch + gap) + 6
  panel.chipHost:SetHeight(rows * (ch + gap))
  -- the mix
  panel.mixLabel:ClearAllPoints(); panel.mixLabel:SetPoint("TOPLEFT", 16, -y)
  panel.mode:ClearAllPoints(); panel.mode:SetPoint("TOPRIGHT", -16, -(y - 6))
  y = y + 22
  local chosen = {}
  for tok in pairs(q.stats) do if SS.byToken[tok] then chosen[#chosen + 1] = tok end end
  table.sort(chosen, function(a, b) return (SS.byToken[a].order or 999) < (SS.byToken[b].order or 999) end)
  for _, m in ipairs(panel.mins) do m:Hide(); m.tok = nil end
  local per = 3
  local bw = math.floor((w - (per - 1) * 12) / per)
  for i, tok in ipairs(chosen) do
    local m = panel.mins[i]
    if not m then m = minBox(panel); panel.mins[i] = m end
    m.tok = tok
    m:SetWidth(bw)
    m.label:SetText((SS.byToken[tok].short or tok) .. " at least")
    m.label:SetWidth(bw - 70)
    local v = q.stats[tok] or 0
    if not m.input:HasFocus() then m.input:SetText(v > 0 and tostring(v) or "") end
    m:ClearAllPoints(); m:SetPoint("TOPLEFT", 16 + ((i - 1) % per) * (bw + 12), -(y + math.floor((i - 1) / per) * 28))
    m:Show()
  end
  panel.mixHint:SetShown(#chosen == 0)
  panel.mixHint:ClearAllPoints(); panel.mixHint:SetPoint("TOPLEFT", 16, -(y + 4)); panel.mixHint:SetPoint("RIGHT", panel, "RIGHT", -16, 0)
  panel.mode:SetShown(#chosen > 1)
  y = y + math.max(1, math.ceil(#chosen / per)) * 28 + 8
  -- filters: slot, armour, level, price; then the usable switch and the name
  panel.filterLabel:ClearAllPoints(); panel.filterLabel:SetPoint("TOPLEFT", 16, -y)
  y = y + 18
  panel.slot:ClearAllPoints(); panel.slot:SetPoint("TOPLEFT", 16, -y); panel.slot.text:SetText(slotLabel(q))
  panel.armor:ClearAllPoints(); panel.armor:SetPoint("LEFT", panel.slot, "RIGHT", 8, 0); panel.armor.text:SetText(armorLabel(q))
  panel.lvLabel:ClearAllPoints(); panel.lvLabel:SetPoint("LEFT", panel.armor, "RIGHT", 14, 0)
  panel.minLv:ClearAllPoints(); panel.minLv:SetPoint("LEFT", panel.lvLabel, "RIGHT", 6, 0)
  panel.lvDash:ClearAllPoints(); panel.lvDash:SetPoint("LEFT", panel.minLv, "RIGHT", 4, 0)
  panel.maxLv:ClearAllPoints(); panel.maxLv:SetPoint("LEFT", panel.lvDash, "RIGHT", 4, 0)
  panel.priceLabel:ClearAllPoints(); panel.priceLabel:SetPoint("LEFT", panel.maxLv, "RIGHT", 14, 0)
  panel.maxPrice:ClearAllPoints(); panel.maxPrice:SetPoint("LEFT", panel.priceLabel, "RIGHT", 6, 0)
  if not panel.minLv:HasFocus() then panel.minLv:SetText(q.minLevel and tostring(q.minLevel) or "") end
  if not panel.maxLv:HasFocus() then panel.maxLv:SetText(q.maxLevel and tostring(q.maxLevel) or "") end
  if not panel.maxPrice:HasFocus() then panel.maxPrice:SetText(q.maxPrice and tostring(math.floor(q.maxPrice / 10000)) or "") end
  y = y + 32
  panel.usable:ClearAllPoints(); panel.usable:SetPoint("TOPLEFT", 16, -y - 2)
  if panel.usable.Update then panel.usable:Update() elseif panel.usable.SetChecked then panel.usable:SetChecked(q.usable == true) end
  panel.nameBox:ClearAllPoints(); panel.nameBox:SetPoint("TOPRIGHT", -16, -y)
  if not panel.nameBox:HasFocus() then panel.nameBox:SetText(q.text or ""); panel.nameHint:SetShown((q.text or "") == "") end
  y = y + 32
  panel.sortLabel:ClearAllPoints(); panel.sortLabel:SetPoint("TOPLEFT", 16, -(y + 6))
  panel.sort:ClearAllPoints(); panel.sort:SetPoint("TOPLEFT", 60, -y)
  panel.count:ClearAllPoints(); panel.count:SetPoint("TOPRIGHT", -16, -(y + 6))
  if panel.sort.Update then panel.sort:Update() end
  if panel.mode.Update then panel.mode:Update() end
  y = y + 32
  panel.rule2:ClearAllPoints(); panel.rule2:SetPoint("TOPLEFT", 16, -y); panel.rule2:SetPoint("TOPRIGHT", -16, -y)
  list:ClearAllPoints(); list:SetPoint("TOPLEFT", 10, -(y + 4)); list:SetPoint("BOTTOMRIGHT", -30, 12)
  SSU.listTop = y + 4
end

local function ago(t)
  if not t or t <= 0 then return nil end
  local s = (time and time() or t) - t
  if s < 60 then return "just now" end
  local d = U.Duration and U.Duration(s) or nil
  return d and (d .. " ago") or nil
end

function SSU:Refresh(fromChip)
  if not panel or not panel:IsShown() then return end
  SSU.present = SS:Present()
  -- stats the index knows that the fixed list does not (a client-specific key): offered as chips too
  local extra = {}
  for tok in pairs(SSU.present) do if SS.byToken[tok] and SS.byToken[tok].group == "other" then extra[#extra + 1] = tok end end
  table.sort(extra)
  SSU.extraTokens = extra
  layoutBody()
  local x = SS:Index()
  local n, ready = SS:Count()
  local apInstalled = SC.Price and SC.Price.adapters and SC.Price.adapters[1] and SC.Price.adapters[1].available and SC.Price.adapters[1].available()
  if n == 0 then
    panel.sub:SetText("No gear indexed yet: open the auction house and scan (H3z0 UI scans by itself when it opens).")
  else
    local a = ago(x.at)
    panel.sub:SetText(string.format("%d pieces of gear from your scan%s%s", n, a and (" " .. a) or "",
      (ready < n) and string.format(" (%d still loading)", n - ready) or ""))
  end
  local q = query()
  local results, matched = SS:Find(q)
  list:SetEmpty(n == 0 and (apInstalled and "Press Scan now with the auction house open: H3z0 UI reads the gear for this search (Auctionator keeps doing your prices)." or "Open the auction house: H3z0 UI scans it and lists the gear here.")
    or "Nothing matches. Lower an amount, choose Any of them, or widen the filters.")
  list:SetItems(results)
  panel.count:SetText(matched > #results and string.format("%d shown of %d", #results, matched) or (matched == 1 and "1 item" or (matched .. " items")))
  SSU.lastResults, SSU.lastMatched = results, matched
end

function SSU:Later()
  if SSU.queued then return end
  SSU.queued = true
  C_Timer.After(0.15, function() SSU.queued = nil; SSU:Refresh() end)
end

function SSU:Show()
  build()
  panel:Show()
  if SC.Layout and SC.Layout.Place then pcall(SC.Layout.Place, SC.Layout, "statSearch") end
  if select(2, SS:Count()) < select(1, SS:Count()) then SS:Fill() end   -- items that were still loading: try them again
  SSU:Refresh()
end
function SSU:Hide() if panel then panel:Hide() end end
function SSU:Toggle() if panel and panel:IsShown() then SSU:Hide() else SSU:Show() end end
function SSU:Panel() return panel end

-- Edit layout shows where the window goes even before it was opened.
if SC.Layout and SC.Layout.Builder then SC.Layout:Builder("statSearch", function() build() end) end

-- The Stormcall strip on the auction house gets a "Stat search" button.
local docked
local function dock()
  if docked then return end
  local host = rawget(_G, "AuctionHouseFrame") or rawget(_G, "AuctionFrame")
  if not host or not M.DockButton then return end
  docked = M.DockButton(host, "Stat search", "Find gear by its stats: one stat or a mixture (Health/5, Spell power and Stamina...), by slot, armour type, level and price. From your last scan; read-only.", function() SSU:Toggle() end)
end
SSU.Dock = dock
SC:On("AUCTION_HOUSE_SHOW", function() dock() end)
SC:On("AUCTION_HOUSE_CLOSED", function() SSU:Hide() end)

if SC.RegisterSlash then
  SC:RegisterSlash("statsearch", "statsearch: find auction house gear by its stats (from your last scan)", function() SSU:Toggle() end)
end
