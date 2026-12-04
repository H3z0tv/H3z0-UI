-- Stormcall Bags: layout tokens for the approved "Field Kit with brass"
-- design (docs/design/HYBRID.md). Colours and fonts come from the shared
-- kit (SC.Kit); this file holds what is specific to the bag window.

local SC = H3z0UI_SB
local B = SC.Bags
local K = SC.Kit

B.style = {
  pad = 16,             -- window side padding
  headerH = 52,
  fieldH = 34,
  chipsH = 36,
  footerH = 54,
  tile = 40,            -- item tile (secure button) size
  gap = 5,              -- between tiles in a section
  perSection = 5,       -- tiles per row inside a section column
  colGap = 26,          -- between section columns
  secGap = 18,          -- between sections in a column (each section sits on its own plate)
  platePadX = 8, platePadTop = 5, platePadBot = 7,   -- a section plate reaches this far beyond its tiles
  labelH = 26,          -- section title row (title, count, hairline)
  rowH = 38,            -- list view row
  listIcon = 32,
  rowHCompact = 26,     -- compact list rows: one line, smaller icon
  listIconCompact = 22,
  minW = 420, minH = 300,
  minWCompact = 300, minHCompact = 220,
  maxW = 1600, maxH = 1400,
  tileCompact = 32,     -- compact mode: smaller tiles (B:SetCompact)
  defaultColumns = 3,   -- section columns at the default width
}

-- V11 (Stormlight, docs/v11/ART_DIRECTION.md): colour only where it is a signal. Section keys are the short 3-unit bar beside a section
-- label; quiet groups get none (nil = no key). pos = upgrade, gold = yours (kept, wishlist), storm = new / live, warn = to sell.
local SLc = SC.Stormlight and SC.Stormlight.c or {}
local POS, GOLD, GOLDHI, STORM, WARN, SLATE = SLc.pos or K.p.emerald, SLc.gold or K.p.gold, SLc.goldHi or K.p.goldHi, SLc.storm or K.p.tide, SLc.warn or K.p.amber, SLc.slate or K.p.steel
B.sectionKey = {
  upgrades = POS, keep = GOLD, new = STORM, consumable = false, keys = false,
  quest = GOLDHI, profession = false, tradegoods = false,
  transfer = STORM, sell = WARN, junk = false,
  equipment = false, other = false,
}
-- Corner signal per badge, in priority order (one signal per tile): a V11 utility glyph on a small void corner plate.
B.flags = {
  { key = "upgrade", color = POS, label = "Upgrade", glyph = "chev_up" },
  { key = "wish", color = GOLDHI, label = "Wishlist", glyph = "star" },
  { key = "keep", color = GOLD, label = "Kept for a spec", glyph = "pin" },
  { key = "quest", color = GOLDHI, label = "Quest item", tex = "I_bang" },
  { key = "sell", color = WARN, label = "Sell", tex = "I_coin" },
}
-- Filter chips (bags window): tag, label, colour (the chip's signal dot).
B.chips = {
  { tag = "#upgrade", label = "Upgrades", color = POS, badge = "upgrade" },
  { tag = "#wish", label = "Wishlist", color = GOLDHI, badge = "wish" },
  { tag = "#sell", label = "To sell", color = WARN, badge = "sell" },
  { tag = "#new", label = "New", color = STORM, badge = "new" },
  { tag = "#junk", label = "Junk", color = SLATE, badge = "junk" },
}
-- Kept for older callers (tests, options): the badge list.
B.style.badges = B.flags

---------------------------------------------------------------------------
-- V5 helpers, local to Bags (the foundation's K.Plate is a frame; the window needs plates drawn as textures on a frame that
-- keeps its own regions above them, and a chamfered chip / segmented control built from the same recipe).
---------------------------------------------------------------------------
local MARGIN = { S = 9, M = 15, L = 22 }
B.socket = { 0.040, 0.043, 0.050, 1 }                      -- the floor of an item tile (a socket)
B.slot = { 0.082, 0.086, 0.102, 1 }                       -- a free slot: a lighter, empty socket
B.socketLo, B.socketHi = { 0.030, 0.034, 0.044 }, { 0.092, 0.100, 0.122 }   -- a filled tile's floor (the K.Socket recipe: lighter at the head)
B.wellLo, B.wellHi = { 0.026, 0.030, 0.040 }, { 0.072, 0.080, 0.098 }     -- a free slot: a recessed well, darker than any filled tile
-- Item tooltips stay on in combat: Tip hides everything but priority "essential" while fighting, so until Tip has its own combat option
-- the Bags tooltips use that one (docs/v9/GAPS2_bags.md). One place to change when it does.
B.TIP_COMBAT = "essential"
B.slotEdge = { 0.94, 0.88, 0.76, 0.17 }
B.well = { 0.055, 0.059, 0.071 }                       -- the well recipe: fill, hairline edge, no shadow
B.wellEdge = { 0.94, 0.88, 0.76, 0.10 }

-- A plate made of textures on `host`: host regions stay above it. o:Place(anchorTo, l, t, r, b) sets the corners (outsets, UI units),
-- o:SetFill(c [, c2]), o:SetEdge(c [, a]), o:SetShown(on), o:SetLift(0..1).
function B.PlateOn(host, size, opts)
  opts = opts or {}
  local o = { host = host }
  local lvl = opts.sub or -2
  if opts.shadow then
    o.shadow = K.Slice(host, "Shadow", 32, "BACKGROUND", { 0, 0, 0, 0.5 }, lvl - 2)
  end
  o.fill = K.Slice(host, "Cut" .. size, MARGIN[size], "BACKGROUND", nil, lvl)
  o.edge = K.Slice(host, "Cut" .. size .. "Edge", MARGIN[size], "BORDER", nil, lvl + 1)
  function o:Place(to, l, t, r, b)
    for _, tex in ipairs({ self.fill, self.edge }) do
      tex:ClearAllPoints(); tex:SetPoint("TOPLEFT", to, "TOPLEFT", l, -t); tex:SetPoint("BOTTOMRIGHT", to, "BOTTOMRIGHT", -r, b)
    end
    if self.shadow then
      self.shadow:ClearAllPoints()
      self.shadow:SetPoint("TOPLEFT", to, "TOPLEFT", l - 10, -t + 8); self.shadow:SetPoint("BOTTOMRIGHT", to, "BOTTOMRIGHT", -r + 10, b - 14)
    end
  end
  -- Absolute corners (x1, y1, x2, y2 from the top-left of `to`, y downwards), for plates that follow content.
  function o:Rect(to, x1, y1, x2, y2)
    for _, tex in ipairs({ self.fill, self.edge }) do
      tex:ClearAllPoints(); tex:SetPoint("TOPLEFT", to, "TOPLEFT", x1, -y1); tex:SetPoint("BOTTOMRIGHT", to, "TOPLEFT", x2, -y2)
    end
    if self.shadow then
      self.shadow:ClearAllPoints()
      self.shadow:SetPoint("TOPLEFT", to, "TOPLEFT", x1 - 10, -y1 + 8); self.shadow:SetPoint("BOTTOMRIGHT", to, "TOPLEFT", x2 + 10, -y2 - 14)
    end
  end
  function o:SetFill(c, c2)
    if c2 and K.SetGradient then K.SetGradient(self.fill, c, c2, c[4]) else self.fill:SetVertexColor(c[1], c[2], c[3], c[4] or 1) end
  end
  function o:SetEdge(c, a) self.edge:SetVertexColor(c[1], c[2], c[3], a or c[4] or 1) end
  function o:SetLift(v) if self.shadow then self.shadow:SetVertexColor(0, 0, 0, 0.5 + 0.28 * v) end end
  function o:SetShown(on)
    self.fill:SetShown(on); self.edge:SetShown(on)
    if self.shadow then self.shadow:SetShown(on) end
  end
  -- Depth (the K.CardDepth recipe, as textures on the host: the host's own regions must stay above the plate): a top-lit sheen, a one-pixel
  -- inner highlight and a shadow gathering at the foot; opts.depth = true. Plus an accent edge by meaning (o:SetAccent(colour [, a])).
  if opts.depth then
    o.sheen = K.Tex(host, "V9_Gloss", "BORDER", { 1, 1, 1, 1 }, lvl + 2); K.DesignAlpha(o.sheen, 0.14)
    o.foot = K.Tex(host, "V9_WashUp", "BORDER", { 0, 0, 0, 1 }, lvl + 2); K.DesignAlpha(o.foot, 0.34)
    o.hi = K.Tex(host, nil, "BORDER", { 1, 1, 1, 1 }, lvl + 3); o.hi:SetHeight(1); K.DesignAlpha(o.hi, 0.16)
    o.bar = K.Tex(host, nil, "BORDER", { 1, 1, 1, 1 }, lvl + 3); o.bar:SetWidth(2.5)
    o.glow = K.Tex(host, "V9_WashH", "BORDER", { 1, 1, 1, 1 }, lvl + 2); o.glow:SetWidth(84)
    if o.glow.SetBlendMode then o.glow:SetBlendMode("ADD") end
    o.depthA = {}
    function o:SetAccent(c, a)
      a = a or 1
      local b = K.Mix(c, { 1, 1, 1 }, 0.12)
      self.bar:SetVertexColor(b[1], b[2], b[3], 0.95 * a)
      self.glow:SetVertexColor(c[1], c[2], c[3], 1); K.DesignAlpha(self.glow, 0.17 * a)
    end
    local place0 = o.Place
    local function layDepth(self, x1, y1, x2, y2, to)
      local h = y2 - y1
      self.sheen:ClearAllPoints(); self.sheen:SetPoint("TOPLEFT", to, "TOPLEFT", x1 + 3, -(y1 + 2)); self.sheen:SetPoint("TOPRIGHT", to, "TOPLEFT", x2 - 3, -(y1 + 2)); self.sheen:SetHeight(math.max(4, math.min(34, h * 0.4)))
      self.foot:ClearAllPoints(); self.foot:SetPoint("BOTTOMLEFT", to, "TOPLEFT", x1 + 3, -(y2 - 2)); self.foot:SetPoint("BOTTOMRIGHT", to, "TOPLEFT", x2 - 3, -(y2 - 2)); self.foot:SetHeight(math.max(4, math.min(16, h * 0.3)))
      self.hi:ClearAllPoints(); self.hi:SetPoint("TOPLEFT", to, "TOPLEFT", x1 + 9, -(y1 + 2)); self.hi:SetPoint("TOPRIGHT", to, "TOPLEFT", x2 - 9, -(y1 + 2))
      self.bar:ClearAllPoints(); self.bar:SetPoint("TOPLEFT", to, "TOPLEFT", x1, -(y1 + 9)); self.bar:SetPoint("BOTTOMLEFT", to, "TOPLEFT", x1, -(y2 - 9))
      self.glow:ClearAllPoints(); self.glow:SetPoint("TOPLEFT", to, "TOPLEFT", x1 + 2, -(y1 + 3)); self.glow:SetPoint("BOTTOMLEFT", to, "TOPLEFT", x1 + 2, -(y2 - 3))
    end
    function o:Rect(to, x1, y1, x2, y2)
      for _, tex in ipairs({ self.fill, self.edge }) do
        tex:ClearAllPoints(); tex:SetPoint("TOPLEFT", to, "TOPLEFT", x1, -y1); tex:SetPoint("BOTTOMRIGHT", to, "TOPLEFT", x2, -y2)
      end
      if self.shadow then
        self.shadow:ClearAllPoints()
        self.shadow:SetPoint("TOPLEFT", to, "TOPLEFT", x1 - 10, -y1 + 8); self.shadow:SetPoint("BOTTOMRIGHT", to, "TOPLEFT", x2 + 10, -y2 - 14)
      end
      layDepth(self, x1, y1, x2, y2, to)
    end
    local show0 = o.SetShown
    function o:SetShown(on)
      show0(self, on)
      for _, k in ipairs({ "sheen", "foot", "hi", "bar", "glow" }) do self[k]:SetShown(on) end
    end
  end
  o:Place(host, 0, 0, 0, 0)
  -- V11: a raised surface is ink3 to ink4 with a slate rim (.22); fields and content sit on the window's own field.
  o:SetFill(K.p.btnLo, K.p.btnHi); o:SetEdge(K.p.steel, 0.22)
  return o
end

-- The capacity gauge (header): the V11 bar (SL.Bar: void trough, matte fill, top light, leading spark). SetValue(frac) as before; the fill is
-- gold (yours: progress) and turns warn from 85% and neg from 95% full. Kept as B.CapBar so callers and tests read the same API.
function B.CapBar(parent, w, h)
  local SL = SC.Stormlight
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(w, h)
  f.bar = SL.Bar(f, h, "gold")
  f.bar:SetPoint("LEFT", 0, 0); f.bar:SetSize(w, h)
  f.fill, f.cap = f.bar.fill, f.bar.spark
  function f:SetValue(frac)
    frac = math.max(0, math.min(1, tonumber(frac) or 0))
    self.frac = frac
    self.bar:SetKind(frac >= 0.95 and "neg" or (frac >= 0.85 and "neutral" or "gold"))
    self.bar:SetWidth(tonumber(self:GetWidth()) or w)
    self.bar:SetFrac(frac)
  end
  f:SetScript("OnSizeChanged", function(self) if self.frac then self:SetValue(self.frac) end end)
  return f
end

-- A well: the inset surface things are read into (the layout switch, the move toast).
function B.Well(host, sub)
  local o = {}
  -- V11 well: void, the small chamfer, a quiet slate rim (search, segmented control, toast).
  o.fill = K.Slice(host, "CutS", 9, "BACKGROUND", K.p.abyss, sub or -4)
  o.edge = K.Slice(host, "CutSEdge", 9, "BORDER", { K.p.steel[1], K.p.steel[2], K.p.steel[3], 0.16 }, (sub or -4) + 1)
  function o:Place(to, l, t, r, b)
    for _, tex in ipairs({ self.fill, self.edge }) do
      tex:ClearAllPoints(); tex:SetPoint("TOPLEFT", to, "TOPLEFT", l, -t); tex:SetPoint("BOTTOMRIGHT", to, "BOTTOMRIGHT", -r, b)
    end
  end
  function o:SetShown(on) self.fill:SetShown(on); self.edge:SetShown(on) end
  return o
end

-- The interaction colours shared by chips and segments (V11, SL.PaintSegment's rule): rest = ink3 with a slate rim (.22), hover = ink4 with a
-- frost rim (.45), chosen = raised with a gold rim (.90); pressed darkens the ground.
local function stateColours(on, h, p)
  local fill = K.Mix(K.p.btnLo, K.p.btnHi, on and 0.55 or h * 0.9)
  fill = K.Mix(fill, K.p.abyss, p * 0.5)
  local edge
  if on then edge = { K.p.gold[1], K.p.gold[2], K.p.gold[3], 0.90 }
  else edge = K.Mix({ K.p.steel[1], K.p.steel[2], K.p.steel[3], 0.22 }, { K.p.frost[1], K.p.frost[2], K.p.frost[3], 0.45 }, h) end
  return fill, edge
end
local ON_TEXT = K.p.goldHi

local function wireStates(b, paint)
  b.hv, b.pr = 0, 0
  local function go(key, to, dur) K.Tween(b, key, to, dur, function(v) b[key == "h" and "hv" or "pr"] = v; paint() end) end
  b:SetScript("OnEnter", function() go("h", 1, 0.12) end)
  b:SetScript("OnLeave", function() go("h", 0, 0.16); go("p", 0, 0.08) end)
  b:SetScript("OnMouseDown", function() go("p", 1, 0.04) end)
  b:SetScript("OnMouseUp", function() go("p", 0, 0.10) end)
end

-- The layout switch: text segments in a well (one coherent control). items = { key, long label, short label, tooltip }.
-- f:Set(key), f:SetShort(bool) swaps to the short labels (a narrow window), f.buttons[i].key, f.width.
function B.TextSegmented(parent, items, onSelect)
  local f = CreateFrame("Frame", nil, parent)
  f.well = B.Well(f, -4); f.well:Place(f, 0, 0, 0, 0)
  f.buttons = {}
  for i, it in ipairs(items) do
    local b = CreateFrame("Button", nil, f)
    b.plate = B.PlateOn(b, "S")
    b.text = K.Text(b, "semi", 12.5, "tx3"); b.text:SetPoint("CENTER")
    b.long, b.short, b.tip = it[2], it[3] or it[2], it[4]
    b.key = it[1]
    local function paint()
      local fill, edge = stateColours(b.on, b.hv, b.pr)
      if b.on then b.plate:SetFill(fill); b.plate:SetEdge(edge, edge[4]) else b.plate:SetFill(fill, fill); b.plate:SetEdge(edge, (b.hv or 0) > 0 and (0.25 + 0.75 * b.hv) or 0) end
      b.plate:SetShown(b.on or (b.hv or 0) > 0.01)
      local c = b.on and ON_TEXT or K.Mix(K.c.tx2, K.c.tx, b.hv)
      b.text:SetTextColor(c[1], c[2], c[3])
    end
    b.paint = paint
    wireStates(b, paint)
    if b.tip then
      b:HookScript("OnEnter", function(self)
        if SC.Tip then SC.Tip.Show(self, { title = self.long, lines = { self.tip }, sides = { "bottom" } }) end
      end)
      b:HookScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)
    end
    b:SetScript("OnClick", function() f:Set(it[1]); if onSelect then onSelect(it[1]) end end)
    paint()
    f.buttons[i] = b
  end
  function f:SetShort(short)
    short = short and true or false
    if self.short == short and self.width then return self.width end
    self.short = short
    local x = 3
    for _, b in ipairs(self.buttons) do
      local label = short and b.short or b.long
      b.text:SetText(label)
      local w = math.floor((tonumber(b.text:GetStringWidth()) or (#label * 7)) + (short and 18 or 22) + 0.5)
      b:ClearAllPoints(); b:SetSize(w, 28); b:SetPoint("LEFT", x, 0)
      x = x + w + 2
    end
    self.width = x + 1
    self:SetSize(self.width, 34)
    return self.width
  end
  f:SetShort(false)
  function f:Set(key)
    self.value = key
    for _, b in ipairs(self.buttons) do b.on = b.key == key; b.paint() end
  end
  return f
end

-- A filter chip (same API as K.Chip: dot, count, label, SetCount, SetActive, .active): the small chamfer, caps-free label.
function B.Chip(parent, label, color, onClick)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(26)
  b.plate = B.PlateOn(b, "S")
  b.dot = K.Tex(b, "Pill", "ARTWORK", color or K.c.tx3); b.dot:SetSize(6, 6); b.dot:SetPoint("LEFT", 10, 0)
  b.count = K.Text(b, "bold", 12.5, "tx"); b.count:SetPoint("LEFT", b.dot, "RIGHT", 6, 0)
  b.label = K.Text(b, "text", 12, "tx2"); b.label:SetPoint("LEFT", b.count, "RIGHT", 4, 0)
  b.label:SetText(label)
  local function paint()
    local fill, edge = stateColours(b.active, b.hv, b.pr)
    b.plate:SetFill(fill); b.plate:SetEdge(edge, edge[4])
    local t = b.active and ON_TEXT or K.Mix(K.c.tx2, K.c.tx, b.hv)
    b.label:SetTextColor(t[1], t[2], t[3])
  end
  b.paint = paint
  function b:SetCount(n)
    self.count:SetText(tostring(n))
    local w = 10 + 6 + 6 + (tonumber(self.count:GetStringWidth()) or 8) + 4 + (tonumber(self.label:GetStringWidth()) or 40) + 12
    self:SetWidth(math.floor(w + 0.5))
  end
  function b:SetActive(on) self.active = on and true or false; paint() end
  wireStates(b, paint)
  b:SetScript("OnClick", onClick)
  b:SetCount(0); paint()
  return b
end

-- The view switch: icons in a well, the chosen one a raised brass-edged chamfer. f:Set(key), f.buttons[i].key (same as K.Segmented).
function B.Segmented(parent, items, onSelect)
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(#items * 34 + 6, 34)
  f.well = B.Well(f, -4); f.well:Place(f, 0, 0, 0, 0)
  f.buttons = {}
  for i, it in ipairs(items) do
    local b = CreateFrame("Button", nil, f)
    b:SetSize(32, 28); b:SetPoint("LEFT", 3 + (i - 1) * 34, 0)
    b.plate = B.PlateOn(b, "S")
    b.icon = K.Tex(b, "I_" .. it[2], "ARTWORK", K.c.tx3); b.icon:SetSize(15, 15); b.icon:SetPoint("CENTER")
    b.key = it[1]
    local function paint()
      local fill, edge = stateColours(b.on, b.hv, b.pr)
      if b.on then b.plate:SetFill(fill); b.plate:SetEdge(edge, edge[4]) else b.plate:SetFill(fill, fill); b.plate:SetEdge(edge, (b.hv or 0) > 0 and (0.25 + 0.75 * b.hv) or 0) end
      b.plate:SetShown(b.on or (b.hv or 0) > 0.01)
      local c = b.on and ON_TEXT or K.Mix(K.c.tx3, K.c.tx, b.hv)
      b.icon:SetVertexColor(c[1], c[2], c[3], 1)
    end
    b.paint = paint
    wireStates(b, paint)
    b:SetScript("OnClick", function() f:Set(it[1]); if onSelect then onSelect(it[1]) end end)
    paint()
    f.buttons[i] = b
  end
  function f:Set(key)
    self.value = key
    for _, b in ipairs(self.buttons) do b.on = b.key == key; b.paint() end
  end
  return f
end
