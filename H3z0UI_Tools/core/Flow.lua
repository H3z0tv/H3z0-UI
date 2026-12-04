-- Stormcall Flow (M7): responsive layout primitives every page can use. See docs/v7/LAYOUT_API.md.
--
-- A node is a Frame with node:Fit(width) -> height. Fit sizes the node for that width (text measured with real GetStringWidth on the
-- real font, wrapped to the width) and returns the height it needs. A Stack/Columns/Card/Disclosure calls Fit on its children and
-- places them; the page owns only the root. A node that changes (SetText, an expanded section) calls Invalidate, which marks its root
-- dirty; ONE shared C_Timer (F.DELAY seconds) re-fits every dirty root once, however many changes arrived. No per-frame OnUpdate.
-- Frames are reused: nodes keep their FontStrings; Stack:Clear() hides and keeps them for F.New to hand out again.

local SC = H3z0UI_SB
local K = SC.Kit
local D = SC.Design
local F = { DELAY = 0.05, stats = { layouts = 0, timers = 0, created = 0, reused = 0 } }
SC.Flow = F

local dirty, pending, fitting = {}, false, 0

local function root(node)
  local r, guard = node, 0
  while rawget(r, "flowParent") and guard < 40 do r = rawget(r, "flowParent"); guard = guard + 1 end
  return r
end

-- A root's width: its own; the offline stub reports ~10 (or 0) for frames sized only by anchors, so then the parent's width is used.
local function rootWidth(r)
  local w = tonumber(r:GetWidth()) or 0
  if w <= 10 then
    local p = r.GetParent and r:GetParent()
    local pw = p and tonumber(p:GetWidth()) or 0
    if pw > 10 then w = pw end
  end
  return w
end
F.RootWidth = rootWidth

local function run()
  pending = false
  -- Roots are re-resolved now: a node marked dirty before it had a parent (F.Card{ title = ... }) may be inside a stack by this time,
  -- and the stack is what must be refit, not the old root at a stale width.
  local seen, list = {}, {}
  for r in pairs(dirty) do
    local rr = root(r)
    if not seen[rr] then seen[rr] = true; list[#list + 1] = rr end
  end
  dirty = {}
  for _, r in ipairs(list) do
    if r.IsShown == nil or r:IsShown() then
      local w = rootWidth(r)
      if w > 0 then F.stats.layouts = F.stats.layouts + 1; F.Refit(r, w) end
    else r.flowStale = true end
  end
end

-- Mark a node's root for a re-fit; many calls within F.DELAY cost one layout.
function F.Invalidate(node)
  if fitting > 0 or not node then return end
  local r = root(node)
  dirty[r] = true
  if pending then return end
  pending = true
  F.stats.timers = F.stats.timers + 1
  if C_Timer and C_Timer.After then C_Timer.After(F.DELAY, run) else run() end
end
-- Layout now (tests, and a page's first paint). Returns the root's height.
function F.Refit(node, width)
  local w = tonumber(width) or tonumber(node:GetWidth()) or 0
  node.flowW = w
  fitting = fitting + 1
  local ok, h = pcall(rawget(node, "Fit"), node, w)
  fitting = fitting - 1
  if not ok then error(h, 0) end
  node.flowStale = nil
  return h
end
function F.Flush() if pending then run() end end

-- A root node follows the width of the frame it sits in.
local function watch(node)
  if rawget(node, "flowWatched") then return end
  node.flowWatched = true
  node:HookScript("OnSizeChanged", function(self, w, h)
    w = tonumber(w) or tonumber(self:GetWidth()) or 0
    if rawget(self, "flowParent") ~= nil or w <= 0 then return end
    local hChanged = rawget(self, "flowWatchH") and math.abs((tonumber(h) or 0) - (rawget(self, "flowViewH") or -1)) > 0.5
    if math.abs(w - (rawget(self, "flowW") or -1)) > 0.5 or hChanged then
      self.flowViewH = tonumber(h) or rawget(self, "flowViewH")
      F.Invalidate(self)
    end
  end)
  node:HookScript("OnShow", function(self) if rawget(self, "flowParent") == nil and rawget(self, "flowStale") then F.Invalidate(self) end end)
end

local function adopt(parent, child) child.flowParent = parent end

-- Frame pool: hidden nodes wait here, by kind, and are handed out again (no frame churn on re-render).
local pool = {}
function F.New(kind, parent, opts)
  local list = pool[kind]
  local node = list and table.remove(list)
  if node then
    F.stats.reused = F.stats.reused + 1
    node:SetParent(parent); node.flowParent = nil
    if rawget(node, "Reset") then node:Reset(opts) end
    node:Show()
    return node
  end
  F.stats.created = F.stats.created + 1
  node = F[kind](parent, opts)
  node.flowKind = kind
  return node
end
function F.Release(node)
  node:Hide(); node:ClearAllPoints(); node.flowParent = nil
  local kind = rawget(node, "flowKind")
  if kind then pool[kind] = pool[kind] or {}; table.insert(pool[kind], node) end
end

local function tip(frame, text)
  frame.tipText = text
  frame:SetScript("OnEnter", function(self)
    if rawget(self, "tipText") and rawget(self, "tipText") ~= "" and SC.Tip then SC.Tip.Label(self, rawget(self, "tipText"), "bottom") end
  end)
  frame:SetScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)
end

---------------------------------------------------------------------------
-- TextBlock: wrapping text that reports its height
---------------------------------------------------------------------------
-- opts: style ("body"), color ("primary"), text, maxLines (cut with "..." and the full text in a tooltip), justify
function F.TextBlock(parent, opts)
  opts = opts or {}
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 1)
  n.fs = D.Text(n, opts.style or "body", opts.color or "secondary", opts.justify)
  n.fs:SetWordWrap(true)
  if n.fs.SetJustifyV then n.fs:SetJustifyV("TOP") end   -- (a block measured a line taller than the client draws it keeps its first line on top)
  n.text, n.maxLines = opts.text or "", opts.maxLines
  tip(n, nil)
  function n:Reset(o)
    o = o or {}
    self.maxLines = o.maxLines; self.text = o.text or ""
    local st = type(o.style) == "table" and o.style or D.type[o.style or "body"] or D.type.body
    self.fs.dStyle = st; K.SetFont(self.fs, st.role, math.max(st.size, D.min))
    local c = D.Color(o.color or "secondary"); self.fs:SetTextColor(c[1], c[2], c[3])
    self.fs:SetJustifyH(o.justify or "LEFT")
  end
  function n:SetText(t) t = t == nil and "" or tostring(t); if t ~= self.text then self.text = t; F.Invalidate(self) end end
  function n:SetColor(c) c = D.Color(c); self.fs:SetTextColor(c[1], c[2], c[3]) end
  function n:Fit(width)
    width = math.max(1, tonumber(width) or 1)
    local st = self.fs.dStyle
    local text = self.text
    self:SetWidth(width)
    if text == "" then self.fs:Hide(); self:SetHeight(0); self.lines = 0; self.truncated = false; self.tipText = nil; self:EnableMouse(false); return 0 end
    self.fs:Show()
    local size = math.max(st.size, D.min)
    local lines, h, _, list = D.Measure(text, st.role, size, width)
    self.truncated = false
    self.fs:ClearAllPoints(); self.fs:SetPoint("TOPLEFT", self, "TOPLEFT", 0, 0)
    self.fs:SetWidth(width)
    if rawget(self, "maxLines") and lines > rawget(self, "maxLines") then
      -- explicit lines: the last one ends in "..." and the full text is the tooltip
      local keep = {}
      for i = 1, rawget(self, "maxLines") do keep[i] = list[i] end
      local last = keep[#keep]
      local lane = width * D.safety
      while #last > 1 and D.Width(last .. "...", st.role, size) > lane do last = D.DropLast(last) end
      keep[#keep] = last .. "..."
      self.fs:SetText(table.concat(keep, "\n")); self.tipText = text; self:EnableMouse(true)
      lines, h, self.truncated = rawget(self, "maxLines"), rawget(self, "maxLines") * D.LineHeight(size), true
    else
      self.fs:SetText(text); self.tipText = nil; self:EnableMouse(false)
      -- the client's own wrapped height can be taller than ours (a wider font): never clip it
      local ch = tonumber(self.fs:GetStringHeight())
      if ch and ch > h then h = ch end
    end
    self.lines = lines
    self.fs:SetHeight(h)
    self:SetHeight(h)
    return h
  end
  return n
end

---------------------------------------------------------------------------
-- Truncate: one line, "..." when it does not fit, the full text in a tooltip
---------------------------------------------------------------------------
-- SetText(text [, detail]): detail (a longer explanation) is always the tooltip; otherwise the tooltip is the full text when cut.
function F.Truncate(parent, opts)
  opts = opts or {}
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 1)
  n.fs = D.Text(n, opts.style or "body", opts.color or "primary", opts.justify)
  n.fs:SetWordWrap(false)
  n.fs.scEllipsisOk = true
  n.text, n.detail = opts.text or "", nil
  tip(n, nil)
  function n:Reset(o)
    o = o or {}
    self.text, self.detail = o.text or "", nil
    local st = type(o.style) == "table" and o.style or D.type[o.style or "body"] or D.type.body
    self.fs.dStyle = st; K.SetFont(self.fs, st.role, math.max(st.size, D.min))
    local c = D.Color(o.color or "primary"); self.fs:SetTextColor(c[1], c[2], c[3])
  end
  function n:SetText(t, detail)
    t = t == nil and "" or tostring(t)
    if t ~= self.text or detail ~= rawget(self, "detail") then self.text, self.detail = t, detail; F.Invalidate(self) end
  end
  function n:SetColor(c) c = D.Color(c); self.fs:SetTextColor(c[1], c[2], c[3]) end
  function n:Fit(width)
    width = math.max(1, tonumber(width) or 1)
    local st = self.fs.dStyle
    local size = math.max(st.size, D.min)
    local lh = D.LineHeight(size)
    self:SetSize(width, lh)
    self.fs:ClearAllPoints(); self.fs:SetPoint("TOPLEFT", self, "TOPLEFT", 0, 0)
    local text = self.text
    local lane = width * D.safety
    local shown, cut = text, false
    if text ~= "" and D.Width(text, st.role, size) > lane then
      cut = true
      -- binary search on the longest prefix that fits with "..."
      local lo, hi = 0, #text
      while lo < hi do
        local mid = math.ceil((lo + hi) / 2)
        if D.Width(D.Utf8Cut(text, mid):gsub("%s+$", "") .. "...", st.role, size) <= lane then lo = mid else hi = mid - 1 end
      end
      shown = D.Utf8Cut(text, lo):gsub("%s+$", "") .. "..."
    end
    self.fs:SetWidth(width)
    self.fs:SetText(shown)
    self.fs:SetHeight(lh)
    self.truncated = cut
    self.tipText = rawget(self, "detail") or (cut and text) or nil
    self:EnableMouse(rawget(self, "tipText") ~= nil)
    return lh
  end
  return n
end

-- Status: the short message a surface shows (a few words); the full explanation is the tooltip. status:SetText("Slot 9 is free", "Briarthorn ...").
function F.Status(parent, opts)
  opts = opts or {}
  opts.style = opts.style or "small"; opts.color = opts.color or "secondary"
  return F.Truncate(parent, opts)
end

---------------------------------------------------------------------------
-- Stack: vertical, with a gap and an automatic content height
---------------------------------------------------------------------------
-- opts: gap (D.space.sm), padding (0). s:Add(node [, { gap = n, indent = n, fill = true }]) -> node.
function F.Stack(parent, opts)
  opts = opts or {}
  local s = CreateFrame("Frame", nil, parent)
  s:SetSize(10, 1)
  s.gap, s.padding, s.items = opts.gap or D.space.sm, opts.padding or 0, {}
  s.flowStack = true
  function s:Add(node, o)
    o = o or {}
    node:SetParent(self)
    if rawget(node, "Fit") then adopt(self, node) end
    node.flowHost = self   -- (any node, Fit or not: the jump row finds a section's place through it)
    self.items[#self.items + 1] = { node = node, gap = o.gap, indent = o.indent or 0, fill = o.fill ~= false }
    F.Invalidate(self)
    return node
  end
  function s:Clear(release)
    for _, it in ipairs(self.items) do
      it.node.flowHost = nil
      if release and rawget(it.node, "flowKind") then F.Release(it.node) else it.node:Hide(); it.node.flowParent = nil end
    end
    self.items = {}
    F.Invalidate(self)
  end
  function s:Fit(width)
    local pad = self.padding
    local w = math.max(1, width - 2 * pad)
    local y, first = 0, true
    for _, it in ipairs(self.items) do
      local node = it.node
      if node:IsShown() then
        local iw = w - it.indent
        local h
        if rawget(node, "Fit") then h = node:Fit(iw)
        else if it.fill then node:SetWidth(iw) end; h = tonumber(node:GetHeight()) or 0 end
        if h > 0 then
          -- a section (a flat titled card, a section title) keeps the rhythm's space above it (REFINEMENT R1: 28 units), whatever gap it was added with
          local g = it.gap or self.gap
          local above = rawget(node, "sectionAbove")
          if above and above > g then g = above end
          if not first then y = y + g end
          node:ClearAllPoints(); node:SetPoint("TOPLEFT", self, "TOPLEFT", pad + it.indent, -(pad + y))
          node.flowY = pad + y
          y = y + h; first = false
        else node:ClearAllPoints(); node:SetPoint("TOPLEFT", self, "TOPLEFT", pad + it.indent, -pad) end
      end
    end
    local total = y + 2 * pad
    self:SetWidth(width); self:SetHeight(total)
    self.contentHeight = total
    if rawget(self, "onHeight") then self.onHeight(self, total) end
    return total
  end
  watch(s)
  return s
end

---------------------------------------------------------------------------
-- Columns: a grid that drops columns as the width shrinks
---------------------------------------------------------------------------
-- opts: minWidth (240: each column at least this wide), max (4), gap (D.space.md), rowGap (gap),
--       thresholds = { { 0, 1 }, { 560, 2 }, { 900, 3 } } (width >= first -> that many columns; overrides minWidth)
function F.Columns(parent, opts)
  opts = opts or {}
  local g = CreateFrame("Frame", nil, parent)
  g:SetSize(10, 1)
  g.minWidth, g.max, g.gap = opts.minWidth or 240, opts.max or 4, opts.gap or D.space.md
  g.rowGap, g.thresholds, g.items, g.cols = opts.rowGap or g.gap, opts.thresholds, {}, 1
  g.flowStack = true   -- (the jump row looks inside a grid for sections too: side-by-side sections share a top)
  function g:Add(node, o)
    node:SetParent(self)
    if rawget(node, "Fit") then adopt(self, node) end
    node.flowHost = self
    self.items[#self.items + 1] = { node = node, fill = not o or o.fill ~= false }
    F.Invalidate(self)
    return node
  end
  function g:Clear(release)
    for _, it in ipairs(self.items) do
      it.node.flowHost = nil
      if release and rawget(it.node, "flowKind") then F.Release(it.node) else it.node:Hide(); it.node.flowParent = nil end
    end
    self.items = {}; F.Invalidate(self)
  end
  function g:ColumnsFor(width, count)
    local cols
    if rawget(self, "thresholds") then
      cols = 1
      for _, t in ipairs(rawget(self, "thresholds")) do if width >= t[1] then cols = t[2] end end
    else cols = math.floor((width + self.gap) / (self.minWidth + self.gap)) end
    return math.max(1, math.min(cols, self.max, math.max(1, count)))
  end
  function g:Fit(width)
    local vis = {}
    for _, it in ipairs(self.items) do if it.node:IsShown() then vis[#vis + 1] = it end end
    local cols = self:ColumnsFor(width, #vis)
    self.cols = cols
    local cw = math.floor((width - self.gap * (cols - 1)) / cols)
    local y, i = 0, 1
    while i <= #vis do
      local rowH = 0
      for c = 0, cols - 1 do
        local it = vis[i + c]
        if not it then break end
        local node = it.node
        local h
        if rawget(node, "Fit") then h = node:Fit(cw) else if it.fill then node:SetWidth(cw) end; h = tonumber(node:GetHeight()) or 0 end
        node:ClearAllPoints(); node:SetPoint("TOPLEFT", self, "TOPLEFT", c * (cw + self.gap), -y)
        node.flowY = y
        if h > rowH then rowH = h end
      end
      y = y + rowH + ((i + cols <= #vis) and self.rowGap or 0)
      i = i + cols
    end
    self:SetWidth(width); self:SetHeight(y)
    return y
  end
  watch(g)
  return g
end

---------------------------------------------------------------------------
-- LabelValue: a fixed label column and a wrapping value
---------------------------------------------------------------------------
-- opts: labelWidth (110), label, value, valueStyle ("body"), labelStyle ("small"), stackBelow (width under which the label sits above the value)
function F.LabelValue(parent, opts)
  opts = opts or {}
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 1)
  n.labelWidth, n.gapX = opts.labelWidth or 110, D.space.sm
  n.stackBelow = opts.stackBelow or (n.labelWidth + 150)
  n.label = F.Truncate(n, { style = opts.labelStyle or "small", color = "tertiary", text = opts.label })
  n.value = F.TextBlock(n, { style = opts.valueStyle or "body", color = opts.valueColor or "primary", text = opts.value })
  adopt(n, n.label); adopt(n, n.value)
  function n:SetLabel(t) self.label:SetText(t) end
  function n:SetValue(t, color) if color then self.value:SetColor(color) end; self.value:SetText(t) end
  function n:Fit(width)
    self:SetWidth(width)
    local h
    if width < self.stackBelow then
      self.stacked = true
      local lh = self.label:Fit(width)
      self.label:ClearAllPoints(); self.label:SetPoint("TOPLEFT", self, "TOPLEFT", 0, 0)
      local vh = self.value:Fit(width)
      self.value:ClearAllPoints(); self.value:SetPoint("TOPLEFT", self, "TOPLEFT", 0, -(lh + 2))
      h = lh + (vh > 0 and (2 + vh) or 0)
    else
      self.stacked = false
      local lw = math.min(self.labelWidth, math.floor(width * 0.4))
      local lh = self.label:Fit(lw)
      local vh = self.value:Fit(width - lw - self.gapX)
      self.label:ClearAllPoints(); self.label:SetPoint("TOPLEFT", self, "TOPLEFT", 0, 0)
      self.value:ClearAllPoints(); self.value:SetPoint("TOPLEFT", self, "TOPLEFT", lw + self.gapX, 0)
      h = math.max(lh, vh)
    end
    self:SetHeight(h)
    return h
  end
  return n
end

---------------------------------------------------------------------------
-- Disclosure: an expand/collapse section (state kept in SavedVariables: StormcallDB.ui.disclosure[key])
---------------------------------------------------------------------------
-- opts: key (persist under this id), title ("More details"), open (false: collapsed unless saved otherwise). No animation. d.body is a Stack: d:Add(node).
local function savedOpen(key, default)
  local ui = SC.db and SC.db.ui
  local v = ui and ui.disclosure and key and ui.disclosure[key]
  if v == nil then return default == true end
  return v == true
end
local function saveOpen(key, open)
  if not (SC.db and key) then return end
  SC.db.ui = type(SC.db.ui) == "table" and SC.db.ui or {}
  SC.db.ui.disclosure = type(SC.db.ui.disclosure) == "table" and SC.db.ui.disclosure or {}
  SC.db.ui.disclosure[key] = open and true or false
end

function F.Disclosure(parent, opts)
  opts = opts or {}
  local d = CreateFrame("Frame", nil, parent)
  d:SetSize(10, 1)
  d.key = opts.key
  d.head = CreateFrame("Button", nil, d)
  d.head:SetHeight(D.control.md)
  d.chev = K.Tex(d.head, "I_right", "ARTWORK", K.c.tx3)
  d.chev:SetSize(D.icon.sm, D.icon.sm); d.chev:SetPoint("LEFT", d.head, "LEFT", 0, 0)
  d.title = F.Truncate(d.head, { style = { role = "semi", size = 13 }, color = "primary", text = opts.title or "More details" })
  adopt(d, d.title)
  d.hl = K.Tex(d.head, nil, "BACKGROUND", { K.c.raised2[1], K.c.raised2[2], K.c.raised2[3], 0 })
  d.hl:SetAllPoints()
  d.head:SetScript("OnEnter", function() d.hl:SetVertexColor(K.c.raised2[1], K.c.raised2[2], K.c.raised2[3], 0.6); d.title:SetColor("primary") end)
  d.head:SetScript("OnLeave", function() d.hl:SetVertexColor(K.c.raised2[1], K.c.raised2[2], K.c.raised2[3], 0) end)
  d.body = F.Stack(d, { gap = opts.gap or D.space.sm })
  adopt(d, d.body)
  d.open = savedOpen(opts.key, opts.open)
  function d:Add(node, o) return self.body:Add(node, o) end
  function d:SetTitle(t) self.title:SetText(t); F.Invalidate(self) end
  function d:SetOpen(open, silent)
    open = open and true or false
    self.open = open
    self.chev:SetTexture(K.tex(open and "I_down" or "I_right"))
    self.body:SetShown(open)
    if not silent then saveOpen(self.key, open); F.Invalidate(self) end
  end
  d.head:SetScript("OnClick", function() d:SetOpen(not d.open) end)
  function d:Fit(width)
    self:SetWidth(width)
    local hh = D.control.md
    self.head:ClearAllPoints(); self.head:SetPoint("TOPLEFT", self, "TOPLEFT", 0, 0); self.head:SetSize(width, hh)
    self.title:Fit(width - D.icon.sm - D.space.sm)
    self.title:ClearAllPoints(); self.title:SetPoint("LEFT", self.head, "LEFT", D.icon.sm + D.space.sm, 0)
    -- one-line title centred on the header row
    self.title:SetPoint("LEFT", self.head, "LEFT", D.icon.sm + D.space.sm, 0)
    local h = hh
    self.chev:SetTexture(K.tex(self.open and "I_down" or "I_right"))
    if self.open then
      local bh = self.body:Fit(width - D.icon.sm - D.space.sm)
      self.body:ClearAllPoints(); self.body:SetPoint("TOPLEFT", self, "TOPLEFT", D.icon.sm + D.space.sm, -(hh + D.space.xs))
      self.body:Show()
      if bh > 0 then h = hh + D.space.xs + bh end
    else self.body:Hide() end
    self:SetHeight(h)
    return h
  end
  d.body:SetShown(d.open)
  watch(d)
  return d
end

---------------------------------------------------------------------------
-- Card: a surface whose height follows its content
---------------------------------------------------------------------------
-- opts: title, padding (D.space.lg), lit, accent (a colour: the coloured top light, e.g. K.PageColor("bags")), edge (a colour: the lit left edge).
-- c:SetAccent(colour) changes it later. c:Add(node) adds to the card's body stack. rawget(c, "titleNode"), c.body.
-- V11: opts.flat = true is a SECTION, not a card (ART_DIRECTION rule 3: structure by alignment, not boxes): no surface, no rim, no padding; the
-- title is a tracked-caps label with a hairline to the right edge (as SL.Section). Every field of the card is still there (hidden), so callers
-- that tint c.edge or call SetHover / SetAccent keep working without drawing anything.
local function sectionTitle(parent, text)
  local n = CreateFrame("Frame", nil, parent)
  local SL = SC.Stormlight
  local LH = (SL and SL.HEADING_H) or 22
  n:SetSize(10, LH)
  -- NAVUX (owner 2026-11-16, "the sub-categories are all blended together"): a section HEADING, the top of three levels (section heading >
  -- sub-group label > row): SemiBold at the title size in the game's heading gold (SL.HeadingText), its hairline on the heading's middle,
  -- SL.HEADING_ABOVE (32) units above it (sectionAbove, read by the Stack). Sub-group labels (SL.Label, 12 tx3) and rows stay quieter.
  n.text = (SL and SL.HeadingText) and SL.HeadingText(n, text or "") or K.Text(n, "semi", 17, K.WowGold())
  n.text:SetPoint("TOPLEFT", n, "TOPLEFT", 0, 0)
  n.label = n.text
  n.rule = n:CreateTexture(nil, "BORDER")
  n.rule:SetTexture(SC.UI and SC.UI.WHITE or "Interface\\Buttons\\WHITE8x8"); n.rule:SetVertexColor(K.p.steel[1], K.p.steel[2], K.p.steel[3], 1); n.rule:SetAlpha(0.16)
  n.rule:SetHeight(1)
  n.sectionAbove = (SL and SL.HEADING_ABOVE) or 32
  n.jumpTitle = text or ""
  function n:SetText(t)
    if self.text.SetLabel then self.text:SetLabel(t) else self.text:SetText(t or "") end
    self.jumpTitle = t or ""
    F.Invalidate(self)
  end
  function n:Fit(width)
    self:SetWidth(width)
    local tw = math.ceil((tonumber(self.text:GetStringWidth()) or 60) * 1.07)
    local mid = -math.floor(LH / 2)
    self.rule:ClearAllPoints(); self.rule:SetPoint("TOPLEFT", self, "TOPLEFT", tw + 14, mid); self.rule:SetPoint("TOPRIGHT", self, "TOPRIGHT", 0, mid)
    self:SetHeight(LH)
    return LH
  end
  return n
end
F.SectionTitle = sectionTitle
function F.Card(parent, opts)
  opts = opts or {}
  local flat = opts.flat == true
  local c = K.Card(parent, { lit = (not flat) and opts.lit or nil, accent = (not flat) and opts.accent or nil, edge = (not flat) and opts.edge or nil, corners = not flat })
  c:SetSize(10, 1)
  c.flat = flat
  if flat then
    for _, t in ipairs({ c.shadow, c.bg, c.shade, c.edge }) do t:Hide() end
    if c.depth then for _, t in pairs(c.depth) do if type(t) == "table" and t.Hide then t:Hide() end end end
    c.SetAccent = function(self) return self end
    c.SetHover = function() end
    if SC.Blackout and SC.Blackout.Release then SC.Blackout:Release(c) end   -- 0.4.15: a flat section has no surface, so no border (a shape under nothing would black it out)
  end
  c.pad = opts.padding or (flat and 0 or D.space.lg)
  c.body = F.Stack(c, { gap = opts.gap or D.space.sm })
  adopt(c, c.body)
  if opts.title and K.SectionMark and not flat then c.mark = K.SectionMark(c, 0.5, -(c.pad + 1), 18) end
  if opts.title then
    if flat then
      c.titleNode = sectionTitle(c.body, opts.title)
      adopt(c.body, c.titleNode)
      c.sectionAbove = c.titleNode.sectionAbove   -- the section's rhythm travels with the card (the page stack reads it)
    else
      c.titleNode = F.Truncate(c.body, { style = "heading", color = "primary", text = opts.title })
    end
    c.body:Add(rawget(c, "titleNode"))
  end
  function c:Add(node, o) return self.body:Add(node, o) end
  function c:SetTitle(t) if rawget(self, "titleNode") then rawget(self, "titleNode"):SetText(t) end end
  function c:Fit(width)
    local inner = math.max(1, width - 2 * self.pad)
    local bh = self.body:Fit(inner)
    self.body:ClearAllPoints(); self.body:SetPoint("TOPLEFT", self, "TOPLEFT", self.pad, -self.pad)
    self.body.flowY = self.pad
    local h = bh + 2 * self.pad
    self:SetSize(width, h)
    return h
  end
  watch(c)
  return c
end

---------------------------------------------------------------------------
-- JumpBar: a compact row of section names (chips) that takes you to a section (NAVUX, owner 2026-11-16: "makes it really hard to tell
-- where to go"). F.ScrollArea builds one by itself from its titled sections; Settings uses it for its groups. Plain frames only.
---------------------------------------------------------------------------
-- opts: onPick(i, title), onWheel(delta). jb:SetSections({ "Helpers", "Unit frames", ... }), jb:Layout(width) -> height (the names wrap to
-- more lines when they do not fit; a name too long for the width is cut with "..."), jb:SetCurrent(i) (the section in view). jb.chips[i].title.
-- The look is the tabs' (SL.TabPair: sentence-case words on the field, a 2-unit gold foot and goldHi text on the chosen one, a slate hairline
-- under the row), so it reads as "where on this page", not as one more setting: no plates (the settings' own choices are raised chips).
F.JUMP_H, F.JUMP_GAP, F.JUMP_BELOW, F.JUMP_PADX = 26, 4, 12, 10
local function jumpChip(jb, i)
  local b = CreateFrame("Button", nil, jb)
  b:SetHeight(F.JUMP_H)
  b.lift = K.Tex(b, nil, "BACKGROUND", K.p.frost); b.lift:SetAllPoints(); b.lift:SetAlpha(0.05); b.lift:Hide()
  b.mark = K.Tex(b, nil, "ARTWORK", K.p.gold); b.mark:SetHeight(2)
  b.mark:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", F.JUMP_PADX - 4, 0); b.mark:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -(F.JUMP_PADX - 4), 0); b.mark:Hide()
  b.label = K.Text(b, "semi", 13, "tx2", "CENTER"); b.label:SetPoint("LEFT", F.JUMP_PADX, 1); b.label:SetPoint("RIGHT", -F.JUMP_PADX, 1)
  b.label.scEllipsisOk = true   -- (a long section name is cut with "..."; K.Text shows the full name on hover)
  b.index = i
  function b:PaintState()
    local hv = rawget(self, "chipHover") == true
    local act = rawget(self, "active") == true
    self.mark:SetShown(act); self.lift:SetShown(hv and not act)
    local t = act and K.p.goldHi or (hv and K.c.tx or K.c.tx2)
    self.label:SetTextColor(t[1], t[2], t[3])
  end
  b:SetScript("OnEnter", function(self) self.chipHover = true; self:PaintState() end)
  b:SetScript("OnLeave", function(self) self.chipHover = false; self:PaintState() end)
  b:SetScript("OnClick", function(self) if rawget(jb, "onPick") then jb.onPick(self.index, self.title) end end)
  b:EnableMouseWheel(true)
  b:SetScript("OnMouseWheel", function(_, d) if rawget(jb, "onWheel") then jb.onWheel(d) end end)
  b.active = false
  b:PaintState()
  return b
end
function F.JumpBar(parent, opts)
  opts = opts or {}
  local jb = CreateFrame("Frame", nil, parent)
  jb:SetSize(10, F.JUMP_H)
  jb.chips, jb.titles, jb.onPick, jb.onWheel = {}, {}, opts.onPick, opts.onWheel
  jb.scJump = true
  jb.rule = K.Tex(jb, nil, "BORDER", K.p.steel); jb.rule:SetHeight(1); jb.rule:SetAlpha(0.10)
  jb:EnableMouseWheel(true)
  jb:SetScript("OnMouseWheel", function(_, d) if rawget(jb, "onWheel") then jb.onWheel(d) end end)
  function jb:SetSections(titles)
    self.titles = titles or {}
    for i, t in ipairs(self.titles) do
      local c = self.chips[i] or jumpChip(self, i)
      self.chips[i] = c
      c.title = t
      c.label:SetText(SC.Stormlight and SC.Stormlight.Sentence(t) or t)
      c:Show()
    end
    for i = #self.titles + 1, #self.chips do self.chips[i]:Hide() end
    if rawget(self, "current") and self.current > #self.titles then self.current = nil end
  end
  -- Names left to right, wrapping to a new line when the next one does not fit; returns the height (the names, the hairline, the gap).
  function jb:Layout(width)
    width = math.max(40, tonumber(width) or 40)
    local x, line = 0, 0
    for i = 1, #self.titles do
      local c = self.chips[i]
      local need = math.ceil((tonumber(c.label:GetStringWidth()) or 60) * 1.07) + 2 * F.JUMP_PADX
      local w = math.min(need, width)
      if x > 0 and x + w > width then x = 0; line = line + 1 end
      c:ClearAllPoints(); c:SetPoint("TOPLEFT", self, "TOPLEFT", x, -line * (F.JUMP_H + F.JUMP_GAP))
      c:SetWidth(w)
      x = x + w + F.JUMP_GAP
    end
    local lines = (#self.titles > 0) and (line + 1) or 0
    local chipsH = lines * F.JUMP_H + math.max(0, lines - 1) * F.JUMP_GAP
    self.rule:ClearAllPoints(); self.rule:SetPoint("TOPLEFT", self, "TOPLEFT", 0, -chipsH)
    self.rule:SetWidth(width)
    local h = chipsH + F.JUMP_BELOW
    self.lines = lines
    self:SetSize(width, h)
    return h
  end
  function jb:SetCurrent(i)
    self.current = i
    for k, c in ipairs(self.chips) do
      local on = (k == i)
      if rawget(c, "active") ~= on then c.active = on; c:PaintState() end
    end
  end
  return jb
end

---------------------------------------------------------------------------
-- ScrollArea: clipped content with a quiet scrollbar; the footer stays outside the scrolling region
---------------------------------------------------------------------------
-- opts: footer (height of a fixed region at the bottom for primary actions; sa.footer is that frame), bar (8), jump (false: never a jump row).
-- sa:Add(node) adds to sa.content (a Stack). Size the ScrollArea by anchors or SetSize; it re-fits on size change.
-- NAVUX: when the content is taller than the view and has F.JUMP_MIN (3) or more titled sections (F.Card{ flat = true, title },
-- F.SectionTitle, SL.Section(..., "heading")), a jump row of their names sits above the scrolling region (outside it): a click puts that
-- section's heading at the top; the chip of the section in view is lit as you scroll. A page that fits has no jump row.
-- sa.sections = { { title, node, y } } (y: the heading's top in the content).
F.JUMP_MIN = 3
-- The section in view, from the headings' tops (ys, ascending) and the scroll: the last heading that has reached the top of the view (within
-- 24 units); at the very bottom, the last heading in view (a short last section can never reach the top); the first when none has yet.
function F.JumpCurrent(ys, offset, range, viewH)
  if #ys == 0 then return nil end
  local cur
  for i, y in ipairs(ys) do if y <= offset + 24 and (not cur or y > ys[cur] + 0.5) then cur = i end end   -- (side-by-side sections: the first)
  if (range or 0) > 0 and offset >= range - 0.5 then
    for i, y in ipairs(ys) do if y >= offset - 0.5 and y < offset + (viewH or 0) and (not cur or y > ys[cur] + 0.5) then cur = i end end
  end
  return cur or 1
end

-- The titled sections in a stack, in order: a section node itself, or a flat card's title; other containers are looked into (not a
-- section's own body: a sub-label inside a section is not a section).
local function sectionOf(node)
  local t = rawget(node, "jumpTitle")
  if t then return t, node end
  local tn = rawget(node, "titleNode")
  if tn and rawget(node, "flat") and rawget(tn, "jumpTitle") then return tn.jumpTitle, tn end
end
local function collectSections(stack, out, depth)
  for _, it in ipairs(rawget(stack, "items") or {}) do
    local n = type(it) == "table" and rawget(it, "node")
    if type(n) == "table" and n:IsShown() then
      local t, head = sectionOf(n)
      if t then
        if t ~= "" then out[#out + 1] = { title = t, node = head } end
      elseif depth < 3 then
        local inner = rawget(n, "items") and n or rawget(n, "body")
        if inner and rawget(inner, "flowStack") and inner:IsShown() and rawget(n, "open") ~= false then collectSections(inner, out, depth + 1) end   -- (not inside a closed disclosure)
      end
    end
  end
  return out
end
F.CollectSections = function(stack) return collectSections(stack, {}, 0) end
-- A node's top inside a stack (the sum of the places the stacks and cards gave it on the way up), or nil when it is not inside.
local function topIn(node, stack)
  local y, n, guard = 0, node, 0
  while n and n ~= stack and guard < 24 do
    y = y + (rawget(n, "flowY") or 0)
    n = rawget(n, "flowParent") or rawget(n, "flowHost")
    guard = guard + 1
  end
  return n == stack and y or nil
end
F.TopIn = topIn

function F.ScrollArea(parent, opts)
  opts = opts or {}
  local sa = CreateFrame("Frame", nil, parent)
  sa:SetSize(10, 10)
  sa.barW, sa.footerH = opts.bar or 8, opts.footer or 0
  sa.jumpAllowed = opts.jump ~= false
  sa.footer = CreateFrame("Frame", nil, sa)
  sa.footer:SetPoint("BOTTOMLEFT", sa, "BOTTOMLEFT", 0, 0); sa.footer:SetPoint("BOTTOMRIGHT", sa, "BOTTOMRIGHT", 0, 0)
  sa.footer:SetHeight(math.max(0.01, sa.footerH)); sa.footer:SetShown(sa.footerH > 0)
  sa.scroll = CreateFrame("ScrollFrame", nil, sa)
  sa.scroll.scClip = true
  if sa.scroll.SetClipsChildren then sa.scroll:SetClipsChildren(true) end
  sa.scroll:SetPoint("TOPLEFT", sa, "TOPLEFT", 0, 0)
  sa.content = F.Stack(sa.scroll, { gap = opts.gap or D.space.sm })
  sa.scroll:SetScrollChild(sa.content)
  adopt(sa, sa.content)
  -- V11: a quiet scroll indicator in the bar's lane: a 1-unit slate groove and a 3-unit slate thumb (no lit gradient)
  sa.track = K.Tex(sa, nil, "BACKGROUND", K.p.steel); sa.track:SetAlpha(0.10)
  sa.thumb = K.Tex(sa, nil, "ARTWORK", K.p.steel)
  sa.thumb:SetAlpha(0.45)
  sa.offset, sa.range, sa.viewTop, sa.sections = 0, 0, 0, {}
  local function wheel(delta) sa.jumpPinned = nil; sa:SetOffset(sa.offset - delta * 36) end
  sa.Wheel = wheel
  sa.jump = F.JumpBar(sa, { onPick = function(i) sa:JumpTo(i) end, onWheel = wheel })
  sa.jump:SetPoint("TOPLEFT", sa, "TOPLEFT", 0, 0)
  sa.jump:Hide()
  function sa:Add(node, o) return self.content:Add(node, o) end
  function sa:SetOffset(v)
    v = math.max(0, math.min(self.range, tonumber(v) or 0))
    self.offset = v
    self.scroll:SetVerticalScroll(v)
    self:PaintThumb()
    self:PaintJump()
  end
  -- The section in view (F.JumpCurrent); a chip just clicked stays lit until the view moves.
  function sa:CurrentSection()
    local secs = self.sections
    if #secs == 0 then return nil end
    local pin = rawget(self, "jumpPinned")
    if pin and secs[pin] and math.abs((rawget(self, "jumpPinnedAt") or -1) - self.offset) < 0.5 then return pin end
    local ys = {}
    for i, s in ipairs(secs) do ys[i] = s.y end
    return F.JumpCurrent(ys, self.offset, self.range, tonumber(self.viewH) or 0)
  end
  function sa:PaintJump()
    if self.jump:IsShown() then self.jump:SetCurrent(self:CurrentSection()) end
  end
  -- Put section i's heading at the top of the view (as near as the content allows).
  function sa:JumpTo(i)
    local s = self.sections[i]
    if not s then return false end
    self:SetOffset(s.y)
    self.jumpPinned, self.jumpPinnedAt = i, self.offset
    self:PaintJump()
    return true
  end
  function sa:PaintThumb()
    local vh = tonumber(self.viewH) or 0
    local show = self.range > 0 and vh > 0
    self.track:SetShown(show); self.thumb:SetShown(show)
    if not show then return end
    local total = vh + self.range
    local th = math.max(24, vh * vh / total)
    local travel = vh - th
    local y = travel * (self.offset / self.range)
    local inset = math.max(0, math.floor((self.barW - 3) / 2))
    local top = rawget(self, "viewTop") or 0
    self.track:ClearAllPoints(); self.track:SetPoint("TOPRIGHT", self, "TOPRIGHT", -inset - 1, -top); self.track:SetSize(1, vh)
    self.thumb:ClearAllPoints(); self.thumb:SetPoint("TOPRIGHT", self, "TOPRIGHT", -inset, -top - y); self.thumb:SetSize(3, th)
  end
  -- A ScrollArea is a root: Fit(width) takes the width; its height comes from its own frame.
  function sa:Fit(width)
    local height = tonumber(self:GetHeight()) or 0
    local viewH = math.max(1, height - self.footerH)
    -- first pass without a bar, second with it if the content is taller than the view
    local vw = width
    local ch = self.content:Fit(vw)
    -- the jump row: only when the content overflows and has enough titled sections
    local secs = self.jumpAllowed and collectSections(self.content, {}, 0) or {}
    local top = 0
    if #secs >= F.JUMP_MIN and ch > viewH then
      local titles = {}
      for i, s in ipairs(secs) do titles[i] = s.title end
      self.jump:SetSections(titles)
      self.jump:Show()
      top = self.jump:Layout(width - self.barW - D.space.xs)
      viewH = math.max(1, viewH - top)
    else
      self.jump:Hide()
      secs = {}
    end
    self.viewTop, self.viewH = top, viewH
    self.scroll:ClearAllPoints()
    self.scroll:SetPoint("TOPLEFT", self, "TOPLEFT", 0, -top)
    if ch > viewH then vw = width - self.barW - D.space.xs; ch = self.content:Fit(vw) end
    self.scroll:SetSize(vw, viewH)
    self.content:SetWidth(vw)
    self.range = math.max(0, ch - viewH)
    for _, s in ipairs(secs) do s.y = topIn(s.node, self.content) or 0 end
    self.sections = secs
    self:SetOffset(math.min(self.offset, self.range))
    return height
  end
  sa.scroll:EnableMouseWheel(true)
  sa.scroll:SetScript("OnMouseWheel", function(_, delta) wheel(delta) end)
  sa.flowWatchH = true
  watch(sa)
  return sa
end

---------------------------------------------------------------------------
-- Tag: a small status chip ("estimate", "new", "paused") instead of a sentence
---------------------------------------------------------------------------
-- opts: text, tone = "neutral" | "positive" | "caution" | "negative" | "info" | "brass" (selected only). A Tag is as wide as its text
-- (never wider than the width it is given; then it is cut with "...").
local TAG_TONE = { neutral = "tertiary", positive = "positive", caution = "caution", negative = "negative", info = "info", brass = "brass" }
function F.Tag(parent, opts)
  opts = opts or {}
  local t = CreateFrame("Frame", nil, parent)
  t:SetSize(40, 18)
  t.bg = K.Slice(t, "Round", 10, "BACKGROUND", K.c.raised2)
  t.bg:SetAllPoints()
  t.label = D.Text(t, "caption", "secondary", "CENTER")
  t.text, t.tone = opts.text or "", opts.tone or "neutral"
  function t:SetTag(text, tone)
    if text ~= self.text or (tone or self.tone) ~= self.tone then self.text = text or ""; self.tone = tone or self.tone; F.Invalidate(self) end
  end
  function t:Fit(width)
    local c = D.Color(TAG_TONE[self.tone] or "tertiary")
    self.bg:SetVertexColor(c[1] * 0.22 + 0.05, c[2] * 0.22 + 0.05, c[3] * 0.22 + 0.05, 1)
    self.label:SetTextColor(c[1], c[2], c[3])
    local size = D.type.caption.size
    local w = D.Width(self.text, D.type.caption.role, size) + 12
    local shown = self.text
    if w > width then
      local lane = width - 12
      while #shown > 1 and D.Width(shown .. "...", D.type.caption.role, size) > lane do shown = D.DropLast(shown) end
      shown = shown .. "..."; w = width
    end
    self.label:SetText(shown)
    self.label:ClearAllPoints(); self.label:SetPoint("CENTER", self, "CENTER", 0, 0)
    self:SetSize(math.max(16, w), 18)
    self.bg:SetShown(self.text ~= ""); self.label:SetShown(self.text ~= "")
    return self.text == "" and 0 or 18
  end
  return t
end

---------------------------------------------------------------------------
-- Empty: the shared empty state as a Flow node (REFINEMENT R6: SL.Empty, a 32-unit glyph, one line of tx2, at most one action), centred
---------------------------------------------------------------------------
-- opts: icon (texture path) or glyph (a glyph name), title, hint, colour, action = { label, onClick }. The title and the hint become ONE
-- line: the hint when there is one (it says what to do), else the title. n:SetEmpty(title, hint [, icon [, colour]]).
-- (n.title / n.hint are kept as hidden strings, n.badge as a stand-in with .glyph, for callers that read them.)
local function emptyLine(title, hint) if hint and hint ~= "" then return hint end return title or "" end
function F.Empty(parent, opts)
  opts = opts or {}
  local n = SC.Stormlight.Empty(parent, { glyph = opts.glyph, icon = opts.icon, text = emptyLine(opts.title, opts.hint), action = opts.action, width = opts.width })
  n.title = K.Text(n, "semi", 13.5, "tx", "CENTER"); n.title:Hide(); n.title:SetText(opts.title or "")
  n.hint = K.Text(n, "text", 12, "tx3", "CENTER"); n.hint:Hide(); n.hint:SetText(opts.hint or "")
  n.badge = { glyph = n.icon, SetColor = function() end }
  n.flowW = nil
  function n:SetEmpty(title, hint, icon, colour)
    self.title:SetText(title or ""); self.hint:SetText(hint or "")
    self:Set(emptyLine(title, hint), icon)
    F.Invalidate(self)
  end
  function n:Fit(width) return self:Layout(width) end
  watch(n)
  return n
end

---------------------------------------------------------------------------
-- Actions: a row of buttons that wraps to a second row when the width is short
---------------------------------------------------------------------------
-- a:Add(button) for any Button with a width; the primary action first.
function F.Actions(parent, opts)
  opts = opts or {}
  local a = CreateFrame("Frame", nil, parent)
  a:SetSize(10, 1)
  a.items, a.gap = {}, opts.gap or D.space.sm
  function a:Add(btn) btn:SetParent(self); self.items[#self.items + 1] = btn; F.Invalidate(self); return btn end
  function a:Fit(width)
    local x, y, rowH = 0, 0, 0
    for _, b in ipairs(self.items) do
      if b:IsShown() then
        local bw, bh = tonumber(b:GetWidth()) or 80, tonumber(b:GetHeight()) or D.control.lg
        if x > 0 and x + bw > width then x, y, rowH = 0, y + rowH + self.gap, 0 end
        b:ClearAllPoints(); b:SetPoint("TOPLEFT", self, "TOPLEFT", x, -y)
        x = x + bw + self.gap
        if bh > rowH then rowH = bh end
      end
    end
    local h = (x > 0 or y > 0) and (y + rowH) or 0
    self:SetSize(width, h)
    return h
  end
  return a
end

---------------------------------------------------------------------------
-- SummaryCard: the surface pattern. One headline, one subline, one primary action, an optional secondary action, details behind a
-- "More details" disclosure (collapsed by default, remembered).
---------------------------------------------------------------------------
-- opts: headline, subline, tag = { text, tone }, primary = { label, onClick }, secondary = { label, onClick }, detailsKey (persist id).
-- sc:Set{ headline, subline, tag } updates text; sc:Details() -> the Disclosure (created on first use; sc:Details():Add(node)).
function F.SummaryCard(parent, opts)
  opts = opts or {}
  local c = F.Card(parent, { lit = opts.lit, padding = opts.padding })
  c.headline = F.TextBlock(c.body, { style = "heading", color = "primary", text = opts.headline, maxLines = 2 })
  c:Add(c.headline)
  c.subline = F.TextBlock(c.body, { style = "small", color = "secondary", text = opts.subline, maxLines = 2 })
  c:Add(c.subline, { gap = D.space.xs })
  c.tag = F.Tag(c.body, { text = opts.tag and opts.tag.text or "", tone = opts.tag and opts.tag.tone })
  c:Add(c.tag, { gap = D.space.xs })
  c.actions = F.Actions(c.body)
  if opts.primary then c.primary = c.actions:Add(K.Action(c.actions, opts.primary.label, opts.primary.onClick)) end
  if opts.secondary then c.secondary = c.actions:Add(K.Secondary(c.actions, opts.secondary.label, opts.secondary.onClick, D.control.lg)) end
  c:Add(c.actions, { gap = D.space.md })
  function c:Set(o)
    if o.headline ~= nil then self.headline:SetText(o.headline) end
    if o.subline ~= nil then self.subline:SetText(o.subline) end
    if o.tag then self.tag:SetTag(o.tag.text, o.tag.tone) end
  end
  function c:Details()
    if not rawget(self, "details") then
      self.details = F.Disclosure(self.body, { key = opts.detailsKey, title = "More details" })
      self:Add(self.details, { gap = D.space.md })
    end
    return self.details
  end
  return c
end

-- The width tier of a node or a number (compact / regular / wide).
function F.Tier(w) return D.Tier(type(w) == "table" and w:GetWidth() or w) end
