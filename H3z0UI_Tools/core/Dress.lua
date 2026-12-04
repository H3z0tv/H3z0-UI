-- Dress (M9 wave 2; V11: Summary and Light follow Stormlight): local composition helpers for the pages Stormcall owns (Settings, Features, Addons, Layout, Restore and the module pages in
-- the other folders). Additive, built only from the shared Kit pieces (K.Container, K.CardEdge, K.Tex): it gives a page the same "designed screen"
-- vocabulary as the shared Hero / StatTile / StepRow without touching the shared layer. Nothing here owns a setting or a behaviour.
local SC = H3z0UI_SB
local K = SC.Kit
local Dress = {}
SC.Dress = Dress

-- Colour of a page or group by name; a table is returned as is.
function Dress.Colour(x)
  if type(x) == "table" then return x end
  return K.PageColor(x)
end

-- V11: once a lit top haze and a coloured left edge (a page's module colour in its chrome). Stormlight keeps module colours out of chrome
-- (ART_DIRECTION rule 7) and atmosphere for window heads and one focal object (rule 1), so the surface is left as it is: the haze texture
-- is still made (callers may hold it) but stays hidden, and there is no coloured edge. Returns { haze }.
function Dress.Light(f, accent, o)
  o = o or {}
  local d = {}
  d.haze = K.Tex(f, "V9_Aurora", "BACKGROUND", accent, o.sub or -1)
  d.haze:SetPoint("TOPLEFT", 4, -1); d.haze:SetPoint("TOPRIGHT", -4, -1); d.haze:SetHeight(o.height or 56)
  d.haze:Hide()
  return d
end

-- A Flow group plate (UI.Flow) with a page-colour identity: an icon container at the heading, a lit top haze, a coloured edge. g = the group from
-- flow:Group; o = { icon = "N_journey" (a texture name), accent = colour or page id }. The heading and its line move right to make room.
function Dress.FlowGroup(g, o)
  o = o or {}
  local acc = Dress.Colour(o.accent or "overview")
  local plate = g.plate
  if g.mark then g.mark:Hide(); if g.mark.glow then g.mark.glow:Hide() end end
  plate:SetEdge(K.Mix(acc, K.p.steel, 0.55), 0.62)
  g.light = Dress.Light(plate, acc, { sub = 1, alpha = o.alpha or 0.20, height = 64 })
  g.container = K.Container(plate, 34, acc, K.tex(o.icon or "N_settings"))
  g.container:SetPoint("TOPLEFT", plate, "TOPLEFT", 14, -11)
  if K.SetFont then K.SetFont(g.head, "title", 16) end
  g.head:ClearAllPoints(); g.head:SetPoint("TOPLEFT", 58, -11)
  g.desc:ClearAllPoints(); g.desc:SetPoint("TOPLEFT", 58, -32)
  return g
end

-- A small tracked-caps tag ("3 of 5 on") at the right edge of a heading. Returns a font string; set it with :SetText.
function Dress.Count(parent, colour)
  local CS = SC.CharStyle
  local c = colour or K.c.tx3
  local fs = (CS and CS.Text) and CS.Text(parent, "caps", 11, c, "RIGHT") or K.Text(parent, "bold", 11, c, "RIGHT")
  return fs
end

-- UI.Flow sizes each heading to the card minus its padding; with the icon container the text starts 44 units further right. Wrap Relayout once so
-- the heading and its line stop at the card's inner edge (never under the right border).
function Dress.FlowFix(flow)
  if flow.dressFixed then return end
  flow.dressFixed = true
  local orig = flow.Relayout
  function flow:Relayout(...)
    orig(self, ...)
    for _, g in ipairs(self.groups) do
      local w = tonumber(g.plate:GetWidth()) or 0
      if g.container and w > 90 then g.head:SetWidth(w - 58 - 12); g.desc:SetWidth(w - 58 - 12) end
    end
  end
end

-- Summary: the lead of a page, as a flow node (it answers Fit(width) -> height). V11 Stormlight: no plate and no tiles. On the field: a tracked
-- kicker (tertiary), the display title (Marcellus 26), one secondary line, an optional right slot; under them a hairline and a row of quiet
-- figures (tracked label, the value in Barlow SemiBold 20 in its meaning's colour, a tertiary sub line, and, when the caller gives a fraction, a
-- slim Stormlight bar) that wraps to fewer per row as the width shrinks. Module colours do not appear (ART_DIRECTION rule 7): o.accent and
-- t.accent are accepted and ignored; o.icon too (the page's glyph is already in the window head).
-- o = { kicker, title, sub, right = function(slotFrame) -> width, tiles = { { label } ... }, minTile = 150 }.
-- Returns the node: node.hero (:Set{ title, sub, kicker }, .kicker/.title/.sub, .right, :SetRightWidth), node.tiles[i] (:Set(value, sub, colour, frac)).
function Dress.Summary(parent, o)
  o = o or {}
  local SL = SC.Stormlight
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 90)
  local h = CreateFrame("Frame", nil, n)
  n.hero = h
  h:SetPoint("TOPLEFT", n, "TOPLEFT", 0, 0); h:SetPoint("TOPRIGHT", n, "TOPRIGHT", 0, 0); h:SetHeight(76)
  h.kicker = SL.Label(h, o.kicker or "", "tertiary", 11.5); h.kicker:SetPoint("TOPLEFT", h, "TOPLEFT", 0, -2)
  h.title = SL.Display(h, 26, SL.c.tx1); h.title:SetPoint("TOPLEFT", h, "TOPLEFT", 0, -20)
  h.sub = K.Text(h, "text", 13.5, "tx2", "LEFT"); h.sub:SetPoint("TOPLEFT", h, "TOPLEFT", 0, -54); h.sub:SetWordWrap(false)
  h.right = CreateFrame("Frame", nil, h); h.right:SetPoint("TOPRIGHT", h, "TOPRIGHT", 0, 0); h.right:SetSize(1, 60)
  h.rightW = 0
  local full = {}
  -- long lines end in "..." at a word boundary instead of being cut mid-letter
  local function ell(fs, text, avail)
    fs:SetText(text)
    if avail < 40 then return end
    local t = text
    while #t > 4 and (tonumber(fs:GetStringWidth()) or 0) * 1.07 > avail do
      local cut = t:match("^(.*)%s+%S*$")
      t = (cut and cut ~= "") and cut or t:sub(1, -2)
      fs:SetText(t .. "...")
    end
  end
  function h:Fit()
    local W = tonumber(self:GetWidth()) or 0; if W < 100 then W = 600 end
    local tw = math.max(40, W - (self.rightW > 0 and (self.rightW + 16) or 0))
    for _, k in ipairs({ "kicker", "title", "sub" }) do self[k]:SetWidth(tw); if full[k] then ell(self[k], full[k], tw) end end
  end
  function h:Set(x)
    x = x or {}
    if x.kicker then full.kicker = string.upper(x.kicker) end
    if x.title then full.title = x.title end
    if x.sub then full.sub = x.sub end
    self:Fit()
    return self
  end
  function h:SetRightWidth(w) self.rightW = w or 0; self.right:SetWidth(math.max(1, self.rightW)); self:Fit() end
  if h.HookScript then h:HookScript("OnSizeChanged", function(self) self:Fit() end) end
  h:Set({ kicker = o.kicker or "", title = o.title or "", sub = o.sub or "" })
  if o.right then h:SetRightWidth(o.right(h.right) or 120) end
  n.rule = SL.Hairline(n, 0.14)
  n.tiles = {}
  for i, t in ipairs(o.tiles or {}) do
    local f = CreateFrame("Frame", nil, n)
    f:SetSize(150, 62)
    f.label = SL.Label(f, t.label or "", "tertiary", 11.5); f.label:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
    f.value = K.Text(f, "semi", 20, "tx", "LEFT"); f.value:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -17); f.value:SetWordWrap(false)
    f.sub = K.Text(f, "text", 12.5, "tx3", "LEFT"); f.sub:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -42); f.sub:SetWordWrap(false)
    f.gauge = SL.Bar(f, 3, "quiet"); f.gauge:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -60); f.gauge:SetWidth(120); f.gauge:Hide()
    function f:Set(value, sub, colour, frac)
      local W = math.max(40, (tonumber(self:GetWidth()) or 150) - 16)
      for _, fs in ipairs({ self.label, self.value, self.sub }) do fs:SetWidth(W) end
      self.value:SetText(value ~= nil and tostring(value) or "")
      self.sub:SetText(sub or "")
      local c = K.Color(colour, K.c.tx); self.value:SetTextColor(c[1], c[2], c[3])
      -- a long value steps down in size (never cut): 20 -> 17 -> 14
      for _, sz in ipairs({ 20, 17, 14 }) do K.SetFont(self.value, "semi", sz); if (tonumber(self.value:GetStringWidth()) or 0) * 1.07 <= W then break end end
      if frac then self.gauge:Show(); self.gauge:SetWidth(math.min(W, 160)); self.gauge:SetKind(colour == K.c.pos and "pos" or "quiet"); self.gauge:SetFrac(frac) else self.gauge:Hide() end
      self.args = { value, sub, colour, frac }
      return self
    end
    n.tiles[i] = f
  end
  function n:Set(x) self.hero:Set(x); return self end
  function n:Fit(width)
    self:SetWidth(width)
    self.hero:SetWidth(width); self.hero:Fit()
    local y = 76
    if #self.tiles == 0 then self.rule:Hide(); self:SetHeight(y); return y end
    self.rule:Show(); self.rule:ClearAllPoints(); self.rule:SetPoint("TOPLEFT", self, "TOPLEFT", 0, -(y + 8)); self.rule:SetWidth(width)
    y = y + 22
    local gap, minW, th = 24, o.minTile or 150, 66
    local cols = math.max(1, math.min(#self.tiles, math.floor((width + gap) / (minW + gap))))
    local w = math.floor((width - gap * (cols - 1)) / cols)
    for i, t in ipairs(self.tiles) do
      local c, r = (i - 1) % cols, math.floor((i - 1) / cols)
      t:ClearAllPoints(); t:SetPoint("TOPLEFT", self, "TOPLEFT", c * (w + gap), -(y + r * (th + 8)))
      t:SetSize(w, th)
      local a = rawget(t, "args")   -- our own field (rawget: a frame answers unknown keys through its metatable)
      if a then t:Set(a[1], a[2], a[3], a[4]) end
    end
    y = y + math.ceil(#self.tiles / cols) * (th + 8) - 8
    self:SetHeight(y)
    return y
  end
  return n
end

-- A lit card behind a UI.Column (or any frame) of a page that lays its controls out by hand (Plates, Atlas filters): the controls keep their places, the
-- column gets a surface. The card sits one level below the column so it never covers a control. Returns the card.
function Dress.ColumnCard(col, accent, o)
  o = o or {}
  local parent = col:GetParent() or col
  local card = K.Card(parent, { accent = accent, accentA = o.alpha or 0.16, edge = (o.edge ~= false) and accent or nil, edgeA = 0.12 })
  if card.SetFrameLevel and col.GetFrameLevel then card:SetFrameLevel(math.max(1, (col:GetFrameLevel() or 2) - 1)) end
  card:SetPoint("TOPLEFT", col, "TOPLEFT", o.left or 4, o.top or -2)
  card:SetPoint("BOTTOMRIGHT", col, "BOTTOMRIGHT", o.right or -4, o.bottom or 4)
  return card
end

---------------------------------------------------------------------------
-- Anchor-safe wrappers. The shared K.Hero / K.StatTile / K.StepRow pin a string by an edge AND a centre point on one axis (TOPLEFT + RIGHT). The project rule
-- (tools/render_hub.lint_anchors, tests/text_fit.py) is that no layout depends on the client sizing from a centre point, so these wrappers keep the shared
-- widget and replace those string anchors with one anchor and a width that follows the frame. (The textures inside K.Bar are the shared owner's: GAPS2_support2.md.)
---------------------------------------------------------------------------
local function widthOf(f) return tonumber(f.GetWidth and f:GetWidth()) or 0 end

function Dress.StatTile(parent, label, w, h, o)
  local t = K.StatTile(parent, label, w, h, o)
  local function fit()
    local W = widthOf(t); if W < 40 then W = tonumber(w) or 150 end
    t.value:SetWidth(math.max(20, W - 22)); t.sub:SetWidth(math.max(20, W - 22))
  end
  t.value:ClearAllPoints(); t.value:SetPoint("TOPLEFT", t.label, "BOTTOMLEFT", 0, -3)
  t.sub:ClearAllPoints(); t.sub:SetPoint("TOPLEFT", t.value, "BOTTOMLEFT", 0, -1)
  if t.value.SetWordWrap then t.value:SetWordWrap(false); t.sub:SetWordWrap(false) end
  if t.HookScript then t:HookScript("OnSizeChanged", fit) end
  fit()
  local set = t.Set
  function t:Set(...)
    local r = set(self, ...)
    fit()
    -- a long value steps down in size (never cut): 20 -> 16 -> 13
    local W = widthOf(t); if W < 40 then W = tonumber(w) or 150 end
    for _, sz in ipairs({ 20, 16, 13 }) do
      if K.SetFont then K.SetFont(t.value, "bold", sz) end
      if (tonumber(t.value:GetStringWidth()) or 0) * 1.07 <= W - 22 then break end
    end
    return r
  end
  return t
end

function Dress.StepRow(parent, o)
  local r = K.StepRow(parent, o)
  local function fit()
    local W = widthOf(r); if W < 60 then W = 300 end
    local mw = tonumber(r.meta.GetStringWidth and r.meta:GetStringWidth()) or 0
    local tw = math.max(30, W - 50 - 14 - mw - 10)
    r.title:SetWidth(tw); r.sub:SetWidth(tw)
  end
  r.title:ClearAllPoints(); r.title:SetPoint("TOPLEFT", r.disc, "TOPRIGHT", 12, 7)
  r.sub:ClearAllPoints(); r.sub:SetPoint("TOPLEFT", r.title, "BOTTOMLEFT", 0, -2)
  if r.title.SetWordWrap then r.title:SetWordWrap(false); r.sub:SetWordWrap(false) end
  if r.HookScript then r:HookScript("OnSizeChanged", fit) end
  fit()
  local set = r.Set
  function r:Set(...) local x = set(self, ...); fit(); return x end
  return r
end

function Dress.Hero(parent, o)
  local h = K.Hero(parent, o)
  local isz = (o and o.iconSize) or 52
  local function fit()
    local W = widthOf(h); if W < 100 then W = 600 end
    local tw = math.max(40, W - 20 - isz - 16 - widthOf(h.right) - 12 - 16)
    h.kicker:SetWidth(tw); h.title:SetWidth(tw); h.sub:SetWidth(tw)
  end
  for _, fs in ipairs({ h.kicker, h.title, h.sub }) do if fs.SetWordWrap then fs:SetWordWrap(false) end end
  h.kicker:ClearAllPoints(); h.kicker:SetPoint("TOPLEFT", h.container, "TOPRIGHT", 16, 1)
  h.title:ClearAllPoints(); h.title:SetPoint("TOPLEFT", h.kicker, "BOTTOMLEFT", 0, -3)
  h.sub:ClearAllPoints(); h.sub:SetPoint("TOPLEFT", h.title, "BOTTOMLEFT", 0, -4)
  if h.HookScript then h:HookScript("OnSizeChanged", fit) end
  -- long lines end in "..." at a word boundary instead of being cut mid-letter
  local function ell(fs, text)
    fs:SetText(text)
    local avail = (tonumber(fs.GetWidth and fs:GetWidth()) or 0)
    if avail < 40 then return end
    local t = text
    while #t > 4 and (tonumber(fs:GetStringWidth()) or 0) * 1.07 > avail do
      local cut = t:match("^(.*)%s+%S*$")
      t = (cut and cut ~= "") and cut or t:sub(1, -2)
      fs:SetText(t .. "...")
    end
  end
  local hset = h.Set
  function h:Set(o)
    local r = hset(self, o)
    fit()
    if o and o.sub then ell(self.sub, o.sub) end
    if o and o.title then ell(self.title, o.title) end
    return r
  end
  local sw = h.SetRightWidth
  function h:SetRightWidth(w) sw(self, w); fit() end
  fit()
  return h
end
