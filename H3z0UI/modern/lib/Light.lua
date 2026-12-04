if H3z0UI_SB.libs["Stormlight"] then return end
H3z0UI_SB.libs["Stormlight"] = true
-- Stormcall V11 "Stormlight" components (docs/v11/ART_DIRECTION.md; the component sheet and notes: docs/v11/COMPONENTS.md). The ONE place a V11
-- surface gets its label, section rule, focal plate, "now" edge, bar, HUD plate, button, switch, segmented control, row, tabs, glyph, slot,
-- compass, exact chamfer, state colours and attention pulse from. Modules compose these; they do not draw their own chamfers, glows or
-- gradients. Every piece is plain textures, font strings and plain (non-secure) frames, safe to create and update in combat; nothing here
-- animates in combat (SL.Pulse checks InCombatLockdown and Kit.motion; controls move through K.Motion, which settles at once in combat and
-- with Reduce motion; the slot's proc sweep rests). REFINEMENT (docs/v11/REFINEMENT.md) R1 type, R3 controls v2 + motion, R6 empty states,
-- R8 HUD plate language live here.
--
--   local SL = H3z0UI_SB.Stormlight
-- Type and structure
--   SL.Label(parent, text [, colour, size])           a label: sentence case Barlow SemiBold 12 in tx3 (REFINEMENT R1); fs:SetLabel(t)
--   SL.Sentence(text)                                 capitals from an older caller in sentence case (abbreviations kept); mixed case unchanged
--   SL.Display(parent [, size, colour])              display text (Marcellus) for heroes and big numerals
--   SL.Section(parent, text [, colour, size])        a label followed by a hairline to the right edge of the parent (height 18); SL.above / SL.below = 28 / 10
--   SL.Section(parent, text, "heading")              the SECTION HEADING (NAVUX): SemiBold 17 in the game's heading gold + hairline; SL.HeadingText(parent, text)
--   SL.Hairline(parent [, alpha, layer, colour])      1-unit slate rule; anchor it yourself
--   SL.Figure(parent [, opts])                        a number with its label (label 12 tx3 above, value SemiBold 20, optional sub line); fig:Set(value, sub, colour)
--   SL.Empty(parent [, opts])                         the one empty / sparse state (R6): a 32-unit glyph, one tx2 line, at most one action; e:Set, e:SetAction, e:Layout
-- Surfaces
--   SL.Focus(frame [, { now, atmosphere, rim }])      the ONE raised focal object of a view: ink plate, quiet atmosphere, stormlight rim, now-edge
--   SL.NowEdge(frame [, colour, { halo = false }])   the 3-unit stormlight bar on a frame's left edge with its halo
--   SL.Plate(frame [, "S"|"M", signal])               a HUD plate (R8): ink 0.90, 1-unit slate rim, inner top light (chamfer S or M), optional 2-unit signal edge
--   SL.Bar(parent, height, kind)                      trough + matte fill + top light + leading spark; bar:SetFrac(0..1), bar:SetValue(v, max), bar:SetKind(kind)
-- Controls (F4)
--   SL.Button(parent, kind, label, onClick [, height])  "primary" flat gold / "secondary" transparent with a hairline / "quiet" word (R3)
--   SL.Switch(parent, onToggle)                       the bare switch (UI.Check's look, track 28 x 14): s:SetOn(on [, instant]), s:GetOn(), s:SetEnabled(on)
--   SL.PaintSwitch(box, rim, knob, p, hover, on)      the switch paint rule (UI.Check and SL.Switch)
--   SL.Segmented(parent, items, onPick [, height, textSize])  equal text options with the sliding gold underline; f:Select(key), f:Fit(), f:SetEnabledAll(on)
--   SL.Choice(parent, options, get, set)              the same at natural widths (the Settings rows): f.need, f.buttons, f:Update([animate]), f:Paint()
--   SL.PaintSegment(button, on, hover)                the segment paint rule (UI.Choice, SL.Segmented, SL.Choice)
--   SL.UnderlineSet(frame), SL.Underline(frame, button [, instant])  the 2-unit gold underline under a chosen word (slides 120 ms)
--   SL.SliderParts(f), SL.PaintSlider(f, frac, dragging, hover)       the slider: 2-unit track, flat gold fill, 12-unit knob (UI.Slider, Settings)
-- Lists (F3)
--   SL.Row(parent [, opts])                            a flat pressable row: hairline, frost lift, 3-unit gold selection bar, optional glyph / meta
--   SL.TabPair(parent, items, onPick [, opts])         tabs on the field (sentence-case labels, a 2-unit gold foot on the chosen one); seg:Select(key)
-- Iconography
--   SL.Glyph(parent, name, size [, state, layer])      a V11 glyph (page id -> V11_G_*, utility name -> V11_U_*), tinted by state; t:SetState, t:SetGlyph
--   SL.GlyphFile(name)                                 the texture name a glyph name resolves to
-- Slots (F5)
--   SL.Slot(frame, size)                               the action-bar slot material, non-secure: f:SetIcon, f:SetQuality(q), f:SetState(st [, text]), f:SetMaterial, f:Resize
-- Instruments and shape
--   SL.Compass(parent)                                 the step compass: f:Fit(size [, arrow]), f:Point(rel | nil, facing)
--   SL.Chamfer(textures, anchor, c)                    an exact c-unit opposite-corner cut on textures (two CLAMPTOWHITE corner masks); m:Fit, m:Add, m:Remove
--   SL.Ring(frame, c [, colour, alpha, out])           a 1-unit chamfered ring round a frame (nine-sliced V11_Ring)
-- Attention and colour
--   SL.Pulse(texture [, false])                        attention pulse, at most one on screen, off in combat / reduced motion
--   SL.c, SL.barKind, SL.glyph, SL.slotState, SL.rarity, SL.pages, SL.utility   role colours, bar ramps, glyph state colours, slot states, rarity, glyph names

local SC = H3z0UI_SB
local K = SC.Kit
local SL = {}
SC.Stormlight = SL
SL.VERSION = "v11-4"

local P = K.p
SL.c = {
  void = P.abyss, ink0 = P.sideHi, ink1 = P.pageLo, ink2 = P.pageHi, ink3 = P.btnLo, ink4 = P.btnHi, mist = P.lift,
  slate = P.steel, frost = P.frost,
  storm = P.tide, stormHi = P.stormHi, stormLo = P.stormLo, stormDeep = P.stormDeep,
  gold = P.gold, goldHi = P.goldHi, goldLo = P.goldLo, goldInk = P.goldInk,
  pos = P.emerald, warn = P.amber, neg = P.crimson,
  tx1 = P.tx, tx2 = P.tx2, tx3 = P.tx3,
}
local C = SL.c

-- Bar kinds: { low end, high end, spark colour }. Health and power ramps are the M9 HUD ones (DESIGN_SPEC section 3).
SL.barKind = {
  storm = { C.stormLo, C.storm, C.stormHi },
  gold = { C.goldLo, C.goldHi, { 1, 1, 1 } },
  pos = { K.Hex("#1F9A62"), C.pos, { 0.85, 1, 0.92 } },
  neg = { K.Hex("#A81F3A"), K.Hex("#F4586E"), { 1, 0.85, 0.88 } },
  friendly = { K.Hex("#12905A"), K.Hex("#4DEBA2"), { 0.85, 1, 0.92 } },
  hostile = { K.Hex("#A81F3A"), K.Hex("#F4586E"), { 1, 0.85, 0.88 } },
  neutral = { K.Hex("#B07418"), K.Hex("#FFC15A"), { 1, 0.95, 0.8 } },
  mana = { K.Hex("#1F56C9"), K.Hex("#5FA4FF"), { 0.85, 0.93, 1 } },
  rage = { K.Hex("#8E1F24"), K.Hex("#F0504A"), { 1, 0.85, 0.85 } },
  energy = { K.Hex("#B88A12"), K.Hex("#FFE066"), { 1, 1, 0.85 } },
  quiet = { C.mist, C.slate, C.frost },
}

---------------------------------------------------------------------------
-- Type
---------------------------------------------------------------------------
-- Sentence case for a label (REFINEMENT R1: no untracked capitals). Text that arrives in capitals ("LEVELING GUIDE", from a caller that still
-- upper-cases) is turned into sentence case with the usual abbreviations kept (XP, PvP, AH, ...: UI.Sentence); mixed-case text is unchanged.
function SL.Sentence(t)
  if t == nil then return "" end
  t = tostring(t)
  if SC.UI and SC.UI.Sentence then return SC.UI.Sentence(t) end
  return t
end

-- A label: sentence case, Barlow SemiBold 12, tx3 (R1). Section labels, column heads, the label of a figure. fs:SetLabel(t).
-- (The API is the V11 one; the label no longer upper-cases: the tracked capitals face does not ship, and untracked capitals read cramped.)
function SL.Label(parent, text, color, size)
  local CS = SC.CharStyle
  local col = color or "tertiary"
  local sz = math.max(12, tonumber(size) or 12)
  local fs = (CS and CS.Text) and CS.Text(parent, "caps", sz, col, "LEFT") or K.Text(parent, "semi", sz, col)
  if fs.SetWordWrap then fs:SetWordWrap(false) end
  function fs:SetLabel(t) self:SetText(SL.Sentence(t)) end
  fs:SetLabel(text)
  return fs
end

-- Display text (Marcellus) for heroes and big numerals.
function SL.Display(parent, size, color)
  local fs = K.Text(parent, "title", size or 26, color or C.tx1)
  if fs.SetWordWrap then fs:SetWordWrap(false) end
  return fs
end

function SL.Hairline(parent, alpha, layer, color)
  local c = color or C.slate
  local t = parent:CreateTexture(nil, layer or "BORDER")
  t:SetTexture(SC.UI and SC.UI.WHITE or "Interface\\Buttons\\WHITE8x8")
  t:SetVertexColor(c[1], c[2], c[3], 1)   -- colour first, alpha last: the client keeps one alpha per texture, the last call wins
  t:SetAlpha(alpha or 0.14)
  t:SetHeight(1)
  return t
end

-- A section: a label at the frame's top-left, its hairline running from the label to the right edge. Returns a frame with .label, .rule, height 18.
-- Rhythm (R1/R2): a section label sits SL.above (28) units under what precedes it and SL.below (10) above its content; the Flow sections
-- (F.Card{ flat = true }, F.SectionTitle) apply it themselves, a hand-placed section reads the two numbers.
SL.above, SL.below = 28, 10

-- A section HEADING (owner 2026-11-16: "the sub-categories are all blended together"): the top of the three levels a settings page shows
-- (section heading > sub-group label > row). Barlow SemiBold at the title size (ART_DIRECTION: title 17, "section titles") in the game's
-- heading gold (K.WowGold, as the nav category labels and the page title), sentence case, no glow. Sub-group labels stay SL.Label (12, tx3).
-- fs:SetLabel(t); fs.scHeading = true (read by the checks). SL.HEADING_H is the heading line's height, SL.HEADING_ABOVE the space above it.
SL.HEADING_SIZE, SL.HEADING_H, SL.HEADING_ABOVE = 17, 22, 32
function SL.HeadingText(parent, text, size)
  local fs = K.Text(parent, "semi", size or SL.HEADING_SIZE, K.WowGold(), "LEFT")
  if fs.SetWordWrap then fs:SetWordWrap(false) end
  fs.scHeading = true
  function fs:SetLabel(t) self:SetText(SL.Sentence(t)) end
  fs:SetLabel(text)
  return fs
end

-- SL.Section(parent, text, "heading") is the section heading with its hairline (height SL.HEADING_H); any other colour is the quiet label.
function SL.Section(parent, text, color, size)
  local f = CreateFrame("Frame", nil, parent)
  local heading = color == "heading"
  f:SetHeight(heading and SL.HEADING_H or 18)
  f.label = heading and SL.HeadingText(f, text, size) or SL.Label(f, text, color, size)
  f.label:SetPoint("LEFT", f, "LEFT", 0, 0)
  if heading then f.jumpTitle = text; f.sectionAbove = SL.HEADING_ABOVE end
  f.rule = SL.Hairline(f, heading and 0.16 or 0.12)
  f.rule:SetPoint("LEFT", f.label, "RIGHT", 12, 0)
  f.rule:SetPoint("RIGHT", f, "RIGHT", 0, 0)
  function f:SetLabel(t) self.label:SetLabel(t); if heading then self.jumpTitle = t end end
  return f
end

-- A figure (R1): one way to show a number with its label. The label (meta, tx3, sentence case) above the value (Barlow SemiBold 20, the
-- numerals right-aligned when asked so columns of figures line up), an optional sub line (meta, tx2) under it. Plain font strings on a plain
-- frame. opts = { label, value, sub, colour (the value's), align = "LEFT" | "RIGHT", size (value size, default 20) }.
-- fig:Set(value [, sub [, colour]]), fig:SetLabel(t), fig.label / fig.value / fig.sub; height 50 with a sub line, 34 without.
function SL.Figure(parent, opts)
  opts = opts or {}
  local f = CreateFrame("Frame", nil, parent)
  local j = opts.align == "RIGHT" and "RIGHT" or "LEFT"
  f.label = SL.Label(f, opts.label or "", "tertiary", 12)
  f.label:SetJustifyH(j)
  f.value = K.Text(f, "semi", opts.size or 20, opts.colour or C.tx1, j)
  f.sub = K.Text(f, "text", 12, "tx2", j)
  local a = j == "RIGHT" and "TOPRIGHT" or "TOPLEFT"
  f.label:SetPoint(a, f, a, 0, 0)
  f.value:SetPoint(a, f.label, j == "RIGHT" and "BOTTOMRIGHT" or "BOTTOMLEFT", 0, -4)
  f.sub:SetPoint(a, f.value, j == "RIGHT" and "BOTTOMRIGHT" or "BOTTOMLEFT", 0, -3)
  function f:SetLabel(t) self.label:SetLabel(t) end
  function f:Set(value, sub, colour)
    self.value:SetText(value ~= nil and tostring(value) or "")
    if sub ~= nil then self.sub:SetText(sub) end
    if colour then local c = K.Color(colour, C.tx1); self.value:SetTextColor(c[1], c[2], c[3]) end
    local hasSub = (self.sub:GetText() or "") ~= ""
    self.sub:SetShown(hasSub)
    self:SetHeight(hasSub and 50 or 34)
    return self
  end
  f:SetSize(opts.width or 140, 34)
  f:Set(opts.value, opts.sub)
  return f
end

-- An empty or sparse state (R6): ONE pattern. A 32-unit glyph (tx3), one line of tx2 under it, and at most one action (a secondary
-- SL.Button) under that, centred in the width it is given. No container, no glow, no title-plus-paragraph. opts = { glyph = a glyph name
-- (SL.Glyph) or icon = a texture path, text, action = { label, onClick }, width }. e:Set(text [, glyph]), e:SetAction(label, onClick | nil),
-- e:Layout(width) -> height. Fields: e.icon, e.text, e.action.
function SL.Empty(parent, opts)
  opts = opts or {}
  local e = CreateFrame("Frame", nil, parent)
  e.icon = SL.Glyph(e, opts.glyph or "info", 32, "idle")
  if opts.icon then e.icon:SetTexture(opts.icon) end
  e.icon:SetVertexColor(C.tx3[1], C.tx3[2], C.tx3[3], 1); e.icon:SetAlpha(0.75)
  e.text = K.Text(e, "text", 13.5, "tx2", "CENTER")
  if e.text.SetWordWrap then e.text:SetWordWrap(true) end
  if e.text.SetMaxLines then e.text:SetMaxLines(2) end
  e.textValue = ""
  function e:SetAction(label, onClick)
    if label then
      if not rawget(self, "action") then self.action = SL.Button(self, "secondary", label, onClick, 30) else self.action:SetLabel(label); self.action:SetScript("OnClick", onClick) end
      self.action:Show()
    elseif rawget(self, "action") then self.action:Hide() end
    return self:Layout(self.laidW)
  end
  function e:Layout(width)
    width = math.max(60, tonumber(width) or rawget(self, "laidW") or 320)
    self.laidW = width
    local D = SC.Design
    local lane = math.min(width, 420)
    local y = 8
    self.icon:ClearAllPoints(); self.icon:SetPoint("TOP", self, "TOP", 0, -y)
    y = y + 32 + 12
    local th = 17
    if D and D.Measure then local _, h = D.Measure(self.textValue, "text", 13.5, lane); th = math.min(h, 2 * D.LineHeight(13.5)) end
    self.text:ClearAllPoints(); self.text:SetPoint("TOP", self, "TOP", 0, -y); self.text:SetWidth(lane); self.text:SetHeight(th)
    self.text:SetShown(self.textValue ~= "")
    y = y + (self.textValue ~= "" and th or 0)
    local a = rawget(self, "action")
    if a and a:IsShown() then
      y = y + 16
      a:ClearAllPoints(); a:SetPoint("TOP", self, "TOP", 0, -y)
      y = y + (tonumber(a:GetHeight()) or 30)
    end
    y = y + 8
    self:SetSize(width, y)
    return y
  end
  function e:Set(text, glyph)
    self.textValue = text and tostring(text) or ""
    self.text:SetText(self.textValue)
    if glyph then
      if type(glyph) == "string" and not glyph:find("\\", 1, true) then self.icon:SetGlyph(glyph) else self.icon:SetTexture(glyph) end
      self.icon:SetVertexColor(C.tx3[1], C.tx3[2], C.tx3[3], 1)
    end
    return self:Layout(self.laidW)
  end
  e.laidW = opts.width or 320
  if opts.action then e:SetAction(opts.action[1] or opts.action.label, opts.action[2] or opts.action.onClick) end
  e:Set(opts.text or "")
  return e
end

---------------------------------------------------------------------------
-- Surfaces
---------------------------------------------------------------------------
-- The stormlight edge: a 3-unit bar (stormHi at the top to stormLo at the foot) on the left of `f`, with a soft halo (ADD).
function SL.NowEdge(f, color, opts)
  local col = color or C.storm
  local e = {}
  e.bar = f:CreateTexture(nil, "OVERLAY", nil, 2)
  e.bar:SetTexture(SC.UI and SC.UI.WHITE or "Interface\\Buttons\\WHITE8x8")
  K.SetGradient(e.bar, col == C.storm and C.stormLo or K.Mix(col, { 0, 0, 0 }, 0.35), col == C.storm and C.stormHi or K.Mix(col, { 1, 1, 1 }, 0.4))
  e.bar:SetWidth(3); e.bar:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0); e.bar:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0)
  e.halo = K.Tex(f, "V11_Halo", "OVERLAY", col, 1)
  e.halo:SetWidth(28); e.halo:SetPoint("TOPLEFT", f, "TOPLEFT", -12, 6); e.halo:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", -12, -6)
  if e.halo.SetBlendMode then e.halo:SetBlendMode("ADD") end
  K.DesignAlpha(e.halo, 0.35)
  e.noHalo = opts and opts.halo == false   -- HUD plates: the halo reaches 12 units past the frame, which containment checks reject
  if e.noHalo then e.halo:Hide() end
  function e:SetShown(on) self.bar:SetShown(on); self.halo:SetShown(on and not self.noHalo) end
  function e:SetColor(c) K.SetGradient(self.bar, K.Mix(c, { 0, 0, 0 }, 0.35), K.Mix(c, { 1, 1, 1 }, 0.4)); K.Recolour(self.halo, c) end
  return e
end

-- The focal plate. Chamfer M (the Cut slices), ink4-to-ink3 at .78, the storm atmosphere at low alpha clipped to the plate's height, a 1-unit
-- inner top light, a stormlight rim at .30 and (opts.now ~= false) the now-edge. Stored on f.sl.
function SL.Focus(f, opts)
  opts = opts or {}
  local s = {}
  s.fill = K.Slice(f, "CutM", 15, "BACKGROUND", nil, -4); s.fill:SetAllPoints()
  K.SetGradient(s.fill, C.ink3, C.ink4, 0.78)
  s.atmo = K.Tex(f, "V11_Storm", "BACKGROUND", C.stormLo, -3)
  s.atmo:SetPoint("TOPLEFT", 2, -2); s.atmo:SetPoint("BOTTOMRIGHT", -2, 2)
  if s.atmo.SetBlendMode then s.atmo:SetBlendMode("ADD") end
  if s.atmo.SetTexCoord then s.atmo:SetTexCoord(0.1, 0.55, 0, 0.6) end
  K.DesignAlpha(s.atmo, opts.atmosphere or 0.30)
  s.rim = K.Slice(f, "CutMEdge", 15, "BORDER", C.storm, 0); s.rim:SetAllPoints()
  K.DesignAlpha(s.rim, opts.rim or 0.30)
  s.top = SL.Hairline(f, 0.10, "BORDER", C.frost)
  s.top:SetPoint("TOPLEFT", 10, -1); s.top:SetPoint("TOPRIGHT", -2, -1)
  if opts.now ~= false then s.now = SL.NowEdge(f) end
  function s:SetRim(c, a) K.Recolour(self.rim, c); K.DesignAlpha(self.rim, a or 0.30) end
  f.sl = s
  return s
end

-- A HUD plate (REFINEMENT R8: toasts, alert line, step card, timers, strips, unit plates share it): ink at .90, a 1-unit slate rim (.28), an
-- inner top light, chamfer S or M; signal = a colour gives it a 2-unit signal edge on the left (s.signal; s:SetSignal(c | nil)), flat, no halo:
-- the one "needs you now" light is the caller's NowEdge. size "S" | "M".
function SL.Plate(f, size, signal, area)
  size = size or "M"
  local m = size == "S" and 9 or 15
  local s = {}
  -- 0.4.15 blackout: a cut-shaped black border under the plate's fill, in the area the frame belongs to (area == false: none, a plain row or panel)
  if area ~= false and SC.Blackout and SC.Blackout.Ink and SC.Blackout.HudArea then
    SC.Blackout:Ink(f, size == "S" and "hudS" or "hudM", { area = SC.Blackout.HudArea(f, area) })
  end
  s.fill = K.Slice(f, "Cut" .. size, m, "BACKGROUND", C.ink0, -4); s.fill:SetAllPoints()
  K.DesignAlpha(s.fill, 0.90)
  s.rim = K.Slice(f, "Cut" .. size .. "Edge", m, "BORDER", C.slate, 0); s.rim:SetAllPoints()
  K.DesignAlpha(s.rim, 0.28)
  s.top = SL.Hairline(f, 0.10, "BORDER", C.frost)
  s.top:SetPoint("TOPLEFT", m - 4, -1); s.top:SetPoint("TOPRIGHT", -2, -1)
  function s:SetRim(c, a) K.Recolour(self.rim, c); K.DesignAlpha(self.rim, a or 0.28) end
  function s:SetFillAlpha(a) K.DesignAlpha(self.fill, a) end
  function s:SetSignal(c)
    if not c then if rawget(self, "signal") then self.signal:Hide() end return end
    if not rawget(self, "signal") then
      self.signal = f:CreateTexture(nil, "BORDER", nil, 2); self.signal:SetTexture(SC.UI and SC.UI.WHITE or K.tex("V9_WashH"))
      self.signal:SetWidth(2); self.signal:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -(m - 6)); self.signal:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 4)
    end
    self.signal:SetVertexColor(c[1], c[2], c[3], 1); self.signal:Show()
  end
  if signal then s:SetSignal(signal) end
  f.sl = s
  return s
end

---------------------------------------------------------------------------
-- Bars
---------------------------------------------------------------------------
-- trough (void, 1-unit slate rim at .14), a matte fill (vertical: kind low at the foot to high at the top, then a 1-unit top light), a spark on the
-- leading edge (V11_Spark, ADD, hidden at 0 and 1). Width comes from anchors; SetFrac sizes the fill from the bar's current width.
function SL.Bar(parent, height, kind)
  local b = CreateFrame("Frame", nil, parent)
  b:SetHeight(height or 6)
  b.trough = b:CreateTexture(nil, "BACKGROUND", nil, -2)
  b.trough:SetTexture(SC.UI and SC.UI.WHITE or "Interface\\Buttons\\WHITE8x8"); b.trough:SetAllPoints()
  b.trough:SetVertexColor(C.void[1], C.void[2], C.void[3], 0.92)
  b.rim = K.Tex(b, "BoxEdge", "BACKGROUND", C.slate, -1); b.rim:SetAllPoints(); K.DesignAlpha(b.rim, 0.14)
  b.fill = b:CreateTexture(nil, "ARTWORK")
  b.fill:SetTexture(SC.UI and SC.UI.WHITE or "Interface\\Buttons\\WHITE8x8")
  b.fill:SetPoint("TOPLEFT", 0, 0); b.fill:SetPoint("BOTTOMLEFT", 0, 0); b.fill:SetWidth(0.01)
  b.light = b:CreateTexture(nil, "ARTWORK", nil, 1)
  b.light:SetTexture(SC.UI and SC.UI.WHITE or "Interface\\Buttons\\WHITE8x8"); b.light:SetVertexColor(1, 1, 1, 1); b.light:SetAlpha(0.22)
  b.light:SetHeight(1); b.light:SetPoint("TOPLEFT", b.fill, "TOPLEFT", 0, 0); b.light:SetPoint("TOPRIGHT", b.fill, "TOPRIGHT", 0, 0)
  b.spark = K.Tex(b, "V11_Spark", "OVERLAY", { 1, 1, 1 }, 1)
  if b.spark.SetBlendMode then b.spark:SetBlendMode("ADD") end
  b.spark:SetSize(math.max(16, (height or 6) * 4), math.max(10, (height or 6) * 2.4))
  b.spark:SetPoint("RIGHT", b.fill, "RIGHT", math.max(4, (height or 6) * 0.7), 0)
  b.frac = 0
  function b:SetKind(k)
    local d = SL.barKind[k] or SL.barKind.storm
    self.kind = k
    K.SetGradient(self.fill, d[1], d[2])
    self.spark:SetVertexColor(d[3][1], d[3][2], d[3][3], 1)
  end
  function b:SetFrac(f)
    f = tonumber(f) or 0
    if f ~= f then f = 0 end
    if f < 0 then f = 0 elseif f > 1 then f = 1 end
    self.frac = f
    local w = tonumber(self:GetWidth()) or 0
    self.fill:SetWidth(math.max(0.01, w * f))
    self.fill:SetShown(f > 0)
    self.light:SetShown(f > 0)
    self.spark:SetShown(f > 0.005 and f < 0.995)
  end
  function b:SetValue(v, max) if max and max > 0 then self:SetFrac((tonumber(v) or 0) / max) else self:SetFrac(v) end end
  b:SetScript("OnSizeChanged", function(self) self:SetFrac(self.frac) end)
  b:SetKind(kind or "storm")
  return b
end

---------------------------------------------------------------------------
-- Attention
---------------------------------------------------------------------------
-- One pulsing element at a time (ART_DIRECTION section 8): starting a pulse stops the previous one. No pulse in combat or with reduced motion.
local pulsing
function SL.Pulse(tex, on)
  if not tex then return end
  if on == false then
    local g = rawget(tex, "slPulse")
    if g then g:Stop() end
    if pulsing == tex then pulsing = nil end
    return
  end
  if K.motion == false or (InCombatLockdown and InCombatLockdown()) then return end
  if pulsing and pulsing ~= tex then SL.Pulse(pulsing, false) end
  if not rawget(tex, "slPulse") and tex.CreateAnimationGroup then
    local g = tex:CreateAnimationGroup()
    local a = g and g.CreateAnimation and g:CreateAnimation("Alpha")
    if not a then return end   -- a client (or the offline stub) without animation groups: no pulse, nothing else changes
    g:SetLooping("BOUNCE")
    a:SetFromAlpha(1); a:SetToAlpha(0.6); a:SetDuration(0.8)
    if a.SetSmoothing then a:SetSmoothing("IN_OUT") end
    rawset(tex, "slPulse", g)
  end
  local g = rawget(tex, "slPulse")
  if g then g:Play(); pulsing = tex end
end

-- Glyph state colours (ART_DIRECTION section 7).
SL.glyph = { idle = C.tx3, hover = C.frost, selected = C.goldHi, live = C.storm, off = C.mist }

---------------------------------------------------------------------------
-- Controls (F4)
---------------------------------------------------------------------------
local WHITE = function() return SC.UI and SC.UI.WHITE or "Interface\\Buttons\\WHITE8x8" end
local function tipOn(self) if SC.Tip and rawget(self, "tipText") then SC.Tip.Label(self, self.tipText, "top") end end
local function tipOff(self) if SC.Tip and SC.Tip.Hide then SC.Tip.Hide(self) end end

-- Buttons (ART_DIRECTION sections 5 and 6, chamfer S). kind "primary" (the gold action: one per view), "secondary" (raised ink, K.RaisedState),
-- "quiet" (a stormlight word with no ground). primary and secondary are the Kit's glass button (K.GlassButton: the one paint rule K.Action,
-- K.Secondary, K.Button and UI.Button use, with the outer shadow ART_DIRECTION section 5 asks for); quiet is drawn here.
-- API: b.text, b:SetLabel(t) (sizes the width), b:SetEnabled(on), b:Force("hover"|"pressed"|nil), b.tipText (a Stormcall tooltip on hover),
-- b.sel (selected: gold rim), b.danger, b.colour (quiet: the word's colour).
function SL.Button(parent, kind, label, onClick, height)
  kind = (kind == "primary" or kind == "quiet") and kind or "secondary"
  local h = height or 34
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(h)
  if kind ~= "quiet" then
    K.GlassButton(b, kind, 14, h)
  else
    b.kind = "quiet"
    b.text = K.Text(b, "text", 14, C.storm, "CENTER"); b.text:SetPoint("CENTER", 0, 0)
    b.hv, b.pr = 0, 0
    function b:Repaint()
      local hv, pr = self.hv or 0, self.pr or 0
      if self.forced then hv = (self.forced == "hover" or self.forced == "pressed") and 1 or 0; pr = self.forced == "pressed" and 1 or 0 end
      local ink = K.Mix(rawget(self, "colour") or C.storm, C.stormHi, 0.6 * hv)
      self.text:SetTextColor(ink[1], ink[2], ink[3])
      self.text:ClearAllPoints(); self.text:SetPoint("CENTER", 0, pr > 0.5 and -1 or 0)
      self:SetAlpha(self:IsEnabled() == false and 0.42 or 1)
    end
    local function go(key, to, kind2) K.Motion(b, key, to, kind2, function(v) b[key == "h" and "hv" or "pr"] = v; b:Repaint() end) end
    b:SetScript("OnEnter", function(self) if self:IsEnabled() ~= false then go("h", 1, "hover") end end)
    b:SetScript("OnLeave", function() go("h", 0, "hover"); go("p", 0, "release") end)
    b:SetScript("OnMouseDown", function(self) if self:IsEnabled() ~= false then go("p", 1, "press") end end)
    b:SetScript("OnMouseUp", function() go("p", 0, "release") end)
    local setEnabled = b.SetEnabled
    function b:SetEnabled(on) setEnabled(self, on); self:Repaint() end
    function b:Force(st) self.forced = st; self:Repaint() end
    b:Repaint()
  end
  b:HookScript("OnEnter", tipOn)
  b:HookScript("OnLeave", tipOff)
  function b:SetLabel(t)
    self.text:SetText(t or "")
    local pad = self.kind == "quiet" and 8 or (self.kind == "primary" and 44 or 36)
    self:SetWidth(math.floor((tonumber(self.text:GetStringWidth()) or 60) + pad + 0.5))
  end
  b:SetLabel(label)
  if onClick then b:SetScript("OnClick", onClick) end
  return b
end

-- The switch (one look for UI.Check, the Bars page and every module page; REFINEMENT R3): a slim chamfer-S track 28 x 14 with a flat 8 x 8
-- knob that slides (100 ms, ease-out; at once in combat and with Reduce motion). off = a quiet mist track, a slate hairline and a tx3 knob
-- on the left; on = a deep pos track, a pos hairline and a white knob on the right; hover = a frost hairline; disabled 42 percent.
-- SL.PaintSwitch(box, rim, knob, p, hover, on) paints the parts (p 0..1 is the knob's travel); UI.Check calls it.
SL.SWITCH = { w = 28, h = 14, knob = 8, travel = 14 }
function SL.PaintSwitch(box, rim, knob, p, hover, on)
  -- restraint: "on" is a deep pos track under a pos hairline (a column of switches reads as a quiet list, not a wall of green)
  local track = K.Mix(K.Mix(K.p.lift, K.p.pageLo, 0.35), K.Mix(K.p.pageLo, K.p.emerald, 0.34), p)
  box:SetVertexColor(track[1], track[2], track[3], 1)
  local rc, ra
  if hover then rc, ra = K.p.frost, 0.60 elseif on then rc, ra = K.p.emerald, 0.80 else rc, ra = K.p.steel, 0.34 end
  rim:SetVertexColor(rc[1], rc[2], rc[3], 1); rim:SetAlpha(ra)
  local kc = K.Mix(K.p.tx3, { 1, 1, 1 }, p)
  knob:SetVertexColor(kc[1], kc[2], kc[3], 1)
  knob:SetSize(SL.SWITCH.knob, SL.SWITCH.knob)
  knob:ClearAllPoints(); knob:SetPoint("LEFT", box, "LEFT", 3 + SL.SWITCH.travel * p, 0)
end

-- A bare switch (no label): s:SetOn(on [, instant]), s.on, s:SetEnabled(on), s.tooltip / s.tipText. onToggle(newValue) is called on a click; the
-- caller decides and calls SetOn (so a refused change never shows as made). Size 28 x 20 (UI.SWITCH_W; the track is 28 x 14).
function SL.Switch(parent, onToggle)
  local s = CreateFrame("Button", nil, parent)
  s:SetSize((SC.UI and SC.UI.SWITCH_W) or 28, 20)
  s.box = K.Slice(s, "V9_Plate", 4, "BACKGROUND"); s.box:SetSize(SL.SWITCH.w, SL.SWITCH.h); s.box:SetPoint("LEFT", 0, 0)
  s.rim = K.Slice(s, "V9_PlateRim", 4, "BORDER", K.p.steel); s.rim:SetAllPoints(s.box)
  s.knob = K.Tex(s, nil, "ARTWORK", { 0.60, 0.65, 0.74 }); s.knob:SetSize(8, 8)
  s.track = s.box
  s.on, s.v, s.hover = false, 0, false
  function s:Paint()
    SL.PaintSwitch(self.box, self.rim, self.knob, self.v, self.hover == true and self:IsEnabled() ~= false, self.on)
    self:SetAlpha(self:IsEnabled() == false and 0.42 or 1)
  end
  function s:SetOn(on, instant)
    self.on = on and true or false
    local to = self.on and 1 or 0
    if instant or not K.Motion then
      if K.Settle then K.Settle(self, "v", to, function(v) self.v = v; self:Paint() end) end
      self.v = to; self:Paint()
    else K.Motion(self, "v", to, "knob", function(v) self.v = v; self:Paint() end) end
  end
  function s:GetOn() return self.on end
  local setEnabled = s.SetEnabled
  function s:SetEnabled(on) setEnabled(self, on); self:Paint() end
  s:SetScript("OnClick", function(self) if self:IsEnabled() ~= false and onToggle then onToggle(not self.on) end end)
  s:SetScript("OnEnter", function(self)
    self.hover = true; self:Paint()
    local t = rawget(self, "tooltip") or rawget(self, "tipText")
    if t and SC.Tip then SC.Tip.Label(self, t, "top") end
  end)
  s:SetScript("OnLeave", function(self) self.hover = false; self:Paint(); tipOff(self) end)
  s:Paint()
  return s
end

-- The slider's parts (REFINEMENT R3; UI.Slider and the Settings rows): on f.track (a Button the caller sizes), a 2-unit slate track, a flat
-- gold fill, a 12-unit chamfer knob (tx, a frost hairline; stormlight while dragged). SL.SliderParts(f) creates f.well, f.fill, f.knob,
-- f.knobRim (f.wellEdge is kept hidden); SL.PaintSlider(f, frac, dragging, hover) places and paints them.
function SL.SliderParts(f)
  f.well = K.Tex(f.track, nil, "BACKGROUND", K.p.steel); f.well:SetHeight(2); f.well:SetAlpha(0.30); f.well:SetPoint("LEFT"); f.well:SetPoint("RIGHT")
  f.wellEdge = K.Tex(f.track, nil, "BORDER", K.p.steel); f.wellEdge:SetHeight(1); f.wellEdge:SetPoint("TOPLEFT", f.well, "BOTTOMLEFT", 0, 0); f.wellEdge:SetPoint("TOPRIGHT", f.well, "BOTTOMRIGHT", 0, 0); f.wellEdge:SetAlpha(0); f.wellEdge:Hide()
  f.fill = K.Tex(f.track, nil, "ARTWORK", K.p.gold); f.fill:SetHeight(2); f.fill:SetPoint("LEFT")
  f.knob = K.Slice(f.track, "V9_Plate", 3, "OVERLAY"); f.knob:SetSize(12, 12)
  K.SetGradient(f.knob, K.p.tx2, K.p.tx)
  f.knobRim = K.Slice(f.track, "V9_PlateRim", 3, "OVERLAY", K.p.frost, 1); f.knobRim:SetAllPoints(f.knob); f.knobRim:SetAlpha(0.55)
end
function SL.PaintSlider(f, fr, dragging, hover)
  local w = math.max(1, (tonumber(f.track:GetWidth()) or 100))
  f.fill:SetWidth(math.max(1, w * fr))
  f.knob:ClearAllPoints(); f.knob:SetPoint("CENTER", f.track, "LEFT", math.max(6, math.min(w - 6, w * fr)), 0)
  local c = dragging and K.p.tide or K.p.frost
  f.knobRim:SetVertexColor(c[1], c[2], c[3], 1); f.knobRim:SetAlpha(dragging and 0.9 or (hover and 0.8 or 0.45))
end

-- Segmented controls v2 (REFINEMENT R3): TEXT options on the field (no well, no raised segment). Rest tx2, hover tx, the chosen one goldHi,
-- with a 2-unit gold underline under its word that slides to a new choice in 120 ms (ease-out; at once in combat / Reduce motion). One paint rule for UI.Choice, SL.Segmented and SL.Choice: SL.PaintSegment(button, on, hover).
-- (b.on / b.edge, the M9 raised segment and its rim, are kept as fields and never shown.)
function SL.PaintSegment(b, on, hover)
  if rawget(b, "on") then b.on:Hide() end
  if rawget(b, "edge") then b.edge:Hide() end
  local c = on and K.p.goldHi or (hover and K.c.tx or K.c.tx2)
  b.text:SetTextColor(c[1], c[2], c[3])
end

-- The set's hairline and the sliding underline on a container frame f (once). SL.Underline(f, button | nil [, instant]) moves the underline
-- under button's word (hides it for nil). The button must be anchored TOPLEFT (or LEFT) of f at an x offset (every caller here is).
function SL.UnderlineSet(f)
  if rawget(f, "ul") then return end
  f.base = SL.Hairline(f, 0.10, "BORDER"); f.base:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0); f.base:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 0, 0)
  f.base:Hide()   -- (kept as a field: rows already have their own hairline; the underline alone marks the choice)
  f.ul = f:CreateTexture(nil, "ARTWORK", nil, 2)
  f.ul:SetTexture(WHITE()); f.ul:SetVertexColor(K.p.gold[1], K.p.gold[2], K.p.gold[3], 1); f.ul:SetHeight(2); f.ul:Hide()
end
function SL.Underline(f, b, instant)
  SL.UnderlineSet(f)
  if not b then f.ul:Hide(); f.ulKey = nil; return end
  local _, rel, _, px = b:GetPoint(1)
  local x = (type(px) == "number") and px or 0
  if rel and rel ~= f then
    local fl, bl = tonumber(f:GetLeft()), tonumber(b:GetLeft())
    x = (fl and bl) and (bl - fl) or x
  end
  local bw = tonumber(b:GetWidth()) or 40
  local tw = math.max(8, math.min(bw - 8, math.ceil((tonumber(b.text:GetStringWidth()) or (bw - 16)) + 6)))
  local ux = x + (bw - tw) / 2
  local function place()
    local v = rawget(f, "__v") or {}
    f.ul:ClearAllPoints(); f.ul:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", v.ux or ux, 0); f.ul:SetWidth(math.max(4, v.uw or tw))
  end
  f.ul:Show()
  local was = rawget(f, "ulKey")
  f.ulKey = b
  if instant or was == nil or not K.Motion then
    if K.Settle then K.Settle(f, "ux", ux, function() end); K.Settle(f, "uw", tw, function() end) end
    place()
  else
    K.Motion(f, "ux", ux, "slide", place); K.Motion(f, "uw", tw, "slide", place)
  end
end

-- Segmented control with equal segments: items = { { key, label [, tooltip] }, ... }. f:Select(key), f:Fit() (after a size change; automatic on
-- OnSizeChanged), f:SetEnabledAll(on), f.segs. onPick(key) on a click. (f.bg / f.rim, the M9 well, are kept as hidden fields.)
function SL.Segmented(parent, items, onPick, height, textSize)
  local f = CreateFrame("Frame", nil, parent)
  f:SetHeight(height or 28)
  f.bg = K.Slice(f, "V9_Plate", 6, "BACKGROUND", nil, -4); f.bg:SetAllPoints(); f.bg:Hide()
  f.rim = K.Slice(f, "V9_PlateRim", 6, "BORDER", K.p.steel); f.rim:SetAllPoints(); f.rim:Hide()
  SL.UnderlineSet(f)
  f.segs = {}
  for i, it in ipairs(items) do
    local b = CreateFrame("Button", nil, f)
    b.on = K.Slice(b, "V9_Plate", 6, "ARTWORK"); b.on:SetAllPoints(); b.on:Hide()
    b.edge = K.Slice(b, "V9_PlateRim", 6, "OVERLAY", K.p.gold); b.edge:SetAllPoints(); b.edge:Hide()
    b.text = K.Text(b, "semi", textSize or 13, "tx2", "CENTER"); b.text:SetPoint("LEFT", 6, 1); b.text:SetPoint("RIGHT", -6, 1); b.text:SetText(it[2])
    b.key, b.tooltip, b.sel, b.hover = it[1], it[3], false, false
    b:SetScript("OnClick", function(self) if self:IsEnabled() ~= false and onPick then onPick(self.key) end end)
    b:SetScript("OnEnter", function(self)
      self.hover = self:IsEnabled() ~= false; SL.PaintSegment(self, self.sel, self.hover)
      if self.tooltip and SC.Tip then SC.Tip.Label(self, self.tooltip, "top") end
    end)
    b:SetScript("OnLeave", function(self) self.hover = false; SL.PaintSegment(self, self.sel, false); tipOff(self) end)
    SL.PaintSegment(b, false, false)
    f.segs[i] = b
  end
  function f:Fit()
    local w = tonumber(self:GetWidth()) or 0
    if w < 20 then return end
    local each = w / #self.segs
    local h = (tonumber(self:GetHeight()) or 28) - 2
    -- a label wider than its segment steps down to the 12 floor before it would be cut (a narrow window, a long label); the whole set
    -- takes the size its widest label needs, so one row never mixes text sizes (0.4.5)
    local sz = textSize or 13
    for i, b in ipairs(self.segs) do
      b:ClearAllPoints(); b:SetPoint("TOPLEFT", self, "TOPLEFT", (i - 1) * each, 0); b:SetSize(each, h)
      K.SetFont(b.text, "semi", sz)
      while sz > 12 and (tonumber(b.text:GetStringWidth()) or 0) > each - 12 do sz = sz - 0.5; K.SetFont(b.text, "semi", sz) end
    end
    for _, b in ipairs(self.segs) do K.SetFont(b.text, "semi", sz) end
    local cur
    for _, b in ipairs(self.segs) do if b.sel then cur = b end end
    SL.Underline(self, cur, true)
  end
  function f:Select(key)
    self.value = key
    local cur
    for _, b in ipairs(self.segs) do b.sel = b.key == key; SL.PaintSegment(b, b.sel, b.hover == true); if b.sel then cur = b end end
    SL.Underline(self, cur)
  end
  function f:SetEnabledAll(on) for _, b in ipairs(self.segs) do b:SetEnabled(on) end self:SetAlpha(on and 1 or 0.42) end
  f:SetScript("OnSizeChanged", function(self) self:Fit() end)
  return f
end

-- A segmented choice at natural widths (the Settings rows' control): options = { { value, label [, tooltip] }, ... }, get() -> value,
-- set(value). Each option is as wide as its word (+ 22, at least 46); f.need = the set's width; f:Update([animate]) re-reads get();
-- f:Paint(); f.buttons (b.value, b.x, b.w, b.text). Height 24.
function SL.Choice(parent, options, get, set)
  local f = CreateFrame("Frame", nil, parent)
  f:SetHeight(24)
  SL.UnderlineSet(f)
  f.buttons = {}
  local x = 0
  for i, o in ipairs(options) do
    local b = CreateFrame("Button", nil, f)
    b.value = o[1]
    b.text = K.Text(b, "semi", 12.5, "tx2", "CENTER"); b.text:SetPoint("CENTER", 0, 1); b.text:SetText(o[2])
    local w = math.max(46, math.ceil((tonumber(b.text:GetStringWidth()) or 40) * 1.07) + 22)
    b:SetSize(w, 22); b:SetPoint("TOPLEFT", f, "TOPLEFT", x, 0)
    b.x, b.w = x, w
    x = x + w
    b:SetScript("OnClick", function() set(o[1]); f:Update(true) end)
    b:SetScript("OnEnter", function(self) self.hover = true; f:Paint(); if o[3] and SC.Tip then SC.Tip.Label(self, o[3], "top") end end)
    b:SetScript("OnLeave", function(self) self.hover = false; f:Paint(); if o[3] then tipOff(self) end end)
    f.buttons[i] = b
  end
  f:SetWidth(x)
  f.need = x
  function f:Paint()
    local cur = get()
    for _, b in ipairs(self.buttons) do SL.PaintSegment(b, b.value == cur, b.hover == true) end
  end
  function f:Update(animate)
    local cur, tb = get(), nil
    for _, b in ipairs(self.buttons) do if b.value == cur then tb = b end end
    SL.Underline(self, tb, not animate)
    self:Paint()
  end
  f:Update(false)
  return f
end

---------------------------------------------------------------------------
-- Lists (F3)
---------------------------------------------------------------------------
-- A flat pressable row on the field (the navigation rail's language): a hairline under it, a frost lift on hover, the selected row a 3-unit
-- gold bar on its left edge over a soft gold wash, an optional glyph (idle tx3, hover frost, selected goldHi) and a right-aligned meta string.
-- opts = { height = 38, glyph = name (SL.Glyph), glyphSize = 16, glyphX = 14, meta = true, sep = .08, markH = height of the gold bar
-- (default: the whole row), button = an existing Button to decorate }. Methods: r:SetSelected(on), r:SetHover(on), r:SetOpen(on), r:PaintRow().
-- Hover is wired with HookScript, so a caller's own OnEnter / OnLeave still run (call r:SetHover in them if they replace the scripts).
function SL.Row(parent, opts)
  opts = opts or {}
  local r = opts.button or CreateFrame("Button", nil, parent)
  if opts.height then r:SetHeight(opts.height) end
  r.sep = K.Tex(r, nil, "BORDER", K.p.steel); r.sep:SetHeight(1); r.sep:SetPoint("BOTTOMLEFT", 0, 0); r.sep:SetPoint("BOTTOMRIGHT", 0, 0); r.sep:SetAlpha(opts.sep or 0.08)
  r.bg = K.Tex(r, "V9_WashH", "BACKGROUND", { 1, 1, 1, 0 }, -3); r.bg:SetAllPoints()
  r.mark = K.Tex(r, nil, "ARTWORK", K.p.gold); r.mark:SetWidth(3); r.mark:SetPoint("TOPLEFT", 0, 0)
  if opts.markH then r.mark:SetPoint("BOTTOMLEFT", r, "TOPLEFT", 0, -opts.markH) else r.mark:SetPoint("BOTTOMLEFT", 0, 0) end
  r.mark:Hide()
  if opts.glyph then
    r.icon = SL.Glyph(r, opts.glyph, opts.glyphSize or 16, "idle")
    r.icon:SetPoint("LEFT", opts.glyphX or 14, 0)
  end
  if opts.meta then r.meta = K.Text(r, "semi", 12, "tx3", "RIGHT"); r.meta:SetPoint("RIGHT", -10, 0) end
  r.selected, r.hover, r.open = false, false, false
  function r:PaintRow()
    local sel, hv = rawget(self, "selected") == true, rawget(self, "hover") == true
    if sel then
      self.bg:SetVertexColor(K.p.gold[1], K.p.gold[2], K.p.gold[3], hv and 0.16 or 0.12); self.mark:Show()
    else
      self.mark:Hide(); self.bg:SetVertexColor(K.p.frost[1], K.p.frost[2], K.p.frost[3], hv and 0.05 or (rawget(self, "open") == true and 0.025 or 0))
    end
    local icon = rawget(self, "icon")
    if icon and icon.SetState then icon:SetState(sel and "selected" or (hv and "hover" or "idle")) end
  end
  function r:SetSelected(on) self.selected = on and true or false; self:PaintRow() end
  function r:SetHover(on) self.hover = on and true or false; self:PaintRow() end
  function r:SetOpen(on) self.open = on and true or false; self:PaintRow() end
  r:HookScript("OnEnter", function(self) self.hover = true; self:PaintRow() end)
  r:HookScript("OnLeave", function(self) self.hover = false; self:PaintRow() end)
  r:PaintRow()
  return r
end

-- A pair (or more) of tabs on the field: tracked capitals, the chosen one goldHi over a 3-unit gold foot, the rest tx2 (tx on hover), a slate
-- hairline under the set. items = { { key, label }, ... }; onPick(key). seg:Select(key); seg.buttons (b.key, b.isOn, b.text, b.mark, b.on),
-- seg.rule; width = the tabs' widths. (seg.bg, seg.edge and b.on are the M9 fields, kept hidden for callers that read them.)
function SL.TabPair(parent, items, onPick, opts)
  opts = opts or {}
  local seg = CreateFrame("Frame", nil, parent)
  seg:SetHeight(opts.height or 34)
  seg.bg = K.Slice(seg, "V9_Plate", 10, "BACKGROUND", K.c.field); seg.bg:SetAllPoints(); seg.bg:Hide()
  seg.edge = K.Slice(seg, "V9_PlateRim", 10, "BORDER", K.c.edge2); seg.edge:SetAllPoints(); seg.edge:Hide()
  seg.rule = K.Tex(seg, nil, "BORDER", K.p.steel); seg.rule:SetHeight(1); seg.rule:SetPoint("BOTTOMLEFT", 0, 0); seg.rule:SetAlpha(0.14)
  seg.buttons = {}
  local x = 0
  for i, it in ipairs(items) do
    local b = CreateFrame("Button", nil, seg)
    b.on = K.Slice(b, "V9_Plate", 10, "BACKGROUND", K.c.raised2); b.on:SetAllPoints(); b.on:Hide()
    b.mark = K.Tex(b, nil, "ARTWORK", K.p.gold); b.mark:SetHeight(2); b.mark:SetPoint("BOTTOMLEFT", 6, 0); b.mark:SetPoint("BOTTOMRIGHT", -6, 0); b.mark:Hide()
    b.text = SL.Label(b, it[2], K.c.tx2, 12)
    b.text:SetJustifyH("CENTER"); b.text:SetPoint("CENTER", 0, 1)
    b.key, b.isOn = it[1], false
    b:SetScript("OnEnter", function(self) if not self.isOn then self.text:SetTextColor(K.c.tx[1], K.c.tx[2], K.c.tx[3]) end end)
    b:SetScript("OnLeave", function(self) if not self.isOn then self.text:SetTextColor(K.c.tx2[1], K.c.tx2[2], K.c.tx2[3]) end end)
    local w = math.max(opts.minWidth or 110, math.ceil((tonumber(b.text:GetStringWidth()) or 100) * 1.07) + 28)
    b:SetSize(w, (opts.height or 34) - 2); b:SetPoint("BOTTOMLEFT", x, 0)
    x = x + w + 6
    b:SetScript("OnClick", function(self) if onPick then onPick(self.key) end end)
    seg.buttons[i] = b
  end
  seg:SetWidth(x)
  seg.rule:SetWidth(math.max(1, x - 6))
  function seg:Select(key)
    for _, b in ipairs(self.buttons) do
      local on = b.key == key
      b.isOn = on
      b.on:Hide(); b.mark:SetShown(on)
      local c = on and K.p.goldHi or K.c.tx2
      b.text:SetTextColor(c[1], c[2], c[3])
    end
  end
  return seg
end

---------------------------------------------------------------------------
-- Iconography (ART_DIRECTION section 7)
---------------------------------------------------------------------------
-- The 22 navigation glyphs (Media/Textures/V11_G_<page>) and the 25 utility glyphs (V11_U_<name>), monoline, white, 64 px, tinted by state.
SL.pages = { "account", "addons", "atlas", "bags", "bars", "character", "combat", "encounters", "essentials", "features", "gearsense", "journey",
  "layout", "market", "notices", "overview", "plates", "professions", "pvp", "restore", "settings", "profiles" }
SL.utility = { "check", "close", "chev_down", "chev_up", "chev_left", "chev_right", "search", "gear", "lock", "unlock", "pin", "info", "warning", "map",
  "more", "plus", "minus", "refresh", "filter", "sort", "link", "copy", "eye", "star", "bell_off" }
local isPage = {}
for _, n in ipairs(SL.pages) do isPage[n] = true end
function SL.GlyphFile(name)
  name = tostring(name or "")
  if isPage[name] then return "V11_G_" .. name end
  return "V11_U_" .. name
end

-- A glyph: SL.Glyph(parent, name, size, state). name = a page id (navigation glyph) or a utility name. state = "idle" | "hover" | "selected" |
-- "live" | "off" (SL.glyph colours). t:SetState(state), t:SetGlyph(name).
function SL.Glyph(parent, name, size, state, layer)
  local t = K.Tex(parent, SL.GlyphFile(name), layer or "ARTWORK")
  t:SetSize(size or 16, size or 16)
  function t:SetGlyph(n) self.glyphName = n; self:SetTexture(K.tex(SL.GlyphFile(n))) end
  function t:SetState(st)
    self.state = SL.glyph[st or ""] and st or "idle"
    local c = SL.glyph[self.state]
    self:SetVertexColor(c[1], c[2], c[3], 1)
  end
  t.glyphName = name
  t:SetState(state)
  return t
end

---------------------------------------------------------------------------
-- Slots (F5)
---------------------------------------------------------------------------
-- The slot material of the action-bar skin (Bars.lua `build`: the Precision chamfer V11_AB* set), as a plain non-secure copy for windows,
-- toasts and previews: a void well, the picture cropped (0.07) and masked to the chamfer, a black kerf inside a 1-unit rim, the rarity light
-- (a wash rising from the foot and a rarity rim, ART_DIRECTION section 6) and the action states. Nothing here animates (the proc sweep rests
-- across the picture); nothing is secure. SL.Slot(f, size) decorates the frame f (any plain frame) and returns it.
--   f:SetIcon(path|fileID|nil)         nil = an empty slot
--   f:SetQuality(q)                    0..5 (item quality); 2+ lights the rim and the wash in the rarity colour; nil / 0 / 1 = slate
--   f:SetState(st [, text])            "ready" | "proc" | "checked" | "cooldown" (text = the remaining time) | "oor" | "empty"
--   f:SetMaterial({ well = rgb, rim = rgb, crop = 0..0.2, swipe = alpha })   the Bars page's own colours; f:Resize(size)
SL.slotState = {
  -- rim colour key (nil = the rest colour), rim alpha, wash { r, g, b, a } over the picture
  ready = { nil, 0.50 }, empty = { nil, 0.22 },
  proc = { "storm", 0.92, { 0.56, 0.83, 1.00, 0.06 } }, checked = { "gold", 0.92, { 0.90, 0.71, 0.34, 0.06 } },
  cooldown = { nil, 0.50 }, oor = { nil, 0.50, { 1.00, 0.435, 0.514, 0.26 } },
}
local RARITY = { [0] = K.Hex("#8A94A8"), [1] = K.Hex("#E1E7F0"), [2] = K.Hex("#3FE08E"), [3] = K.Hex("#3E9BFF"), [4] = K.Hex("#B56DFF"), [5] = K.Hex("#FF9B30") }
SL.rarity = RARITY
-- Button shapes (0.4.6, owner: "change the shape of those as well"): the texture suffix of each shape's Well / Rim / Kerf / Edge / Mask
-- (tools/v11_art/build_bar_assets.py). Sliced shapes keep their corner size at any button size; stretched ones (stretch = true) are drawn
-- for the whole button and scale with it. marks = the lit corner marks fit the shape.
SL.SHAPES = {
  chamfer = { tex = "", marks = true }, bevel = { tex = "Bevel", marks = true }, square = { tex = "Square", marks = true },
  rounded = { tex = "Round", marks = false }, circle = { tex = "Circle", stretch = true, marks = false }, hex = { tex = "Hex", stretch = true, marks = false },
}
SL.SHAPE_ORDER = { "chamfer", "bevel", "square", "rounded", "circle", "hex" }
SL.SHAPE_TEXT = { chamfer = "Chamfer", bevel = "Bevel", square = "Square", rounded = "Rounded", circle = "Circle", hex = "Hex" }
function SL.Slot(f, size, noInk)
  size = size or 44
  -- 0.4.15 blackout: a chamfer one border-width larger under the well (the Bags and bar skins register their own over this)
  if not noInk and SC.Blackout and SC.Blackout.Ink then
    -- 0.4.18: the border follows the tile's own shape (SL.SHAPES: chamfer, bevel, square, rounded, circle, hex), read each time it is placed
    SC.Blackout:Ink(f, "slot", { margin = function() return math.max(3, math.min(8, math.floor((f.size or size) * 8 / 44 + 0.5))) end,
      shape = function() return rawget(f, "shape") or "chamfer" end })
  end
  local function T(layer, file, sub) local t = f:CreateTexture(nil, layer, nil, sub); t:SetTexture(file and K.tex(file) or WHITE()); return t end
  f.well = T("BACKGROUND", "V11_ABWell", -6); f.well:SetAllPoints()
  f.icon = T("ARTWORK", nil, 1); f.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
  f.wash = T("ARTWORK", "V11_Wash", 2); f.wash:Hide()                        -- rarity light, from the foot
  f.tint = T("ARTWORK", nil, 3); f.tint:Hide()                               -- the state's wash over the picture
  f.shade = T("ARTWORK", nil, 4); f.shade:Hide()                             -- cooldown: ink over the picture
  f.sweep = T("ARTWORK", "V11_ABSweep", 5); f.sweep:Hide()
  f.sweep:SetVertexColor(C.stormHi[1], C.stormHi[2], C.stormHi[3], 1); f.sweep:SetAlpha(0.42)
  if f.sweep.SetBlendMode then f.sweep:SetBlendMode("ADD") end
  f.kerf = T("OVERLAY", "V11_ABKerf", 1); f.kerf:SetAllPoints(); f.kerf:SetVertexColor(0, 0, 0, 1); f.kerf:SetAlpha(0.6)
  f.rim = T("OVERLAY", "V11_ABRim", 2); f.rim:SetAllPoints()
  f.edge = T("OVERLAY", "V11_ABEdge", 3); f.edge:SetAllPoints(); f.edge:SetVertexColor(C.storm[1], C.storm[2], C.storm[3], 1); f.edge:SetAlpha(0.95); f.edge:Hide()
  f.text = K.Text(f, "bold", 18, "tx", "CENTER"); f.text:SetPoint("CENTER", 0, 0); f.text:SetText("")
  if f.CreateMaskTexture and f.icon.AddMaskTexture then
    f.mask = f:CreateMaskTexture(); f.mask:SetTexture(K.tex("V11_ABMask"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    for _, t in ipairs({ f.icon, f.wash, f.tint, f.shade, f.sweep }) do t:AddMaskTexture(f.mask) end
  end
  f.mat = { well = C.void, rim = K.p.steel, crop = 0.07, swipe = 0.75 }
  f.st, f.q, f.restA = "ready", nil, nil
  f.sliced = { well = f.well, kerf = f.kerf, rim = f.rim, edge = f.edge }
  f.shape = "chamfer"
  -- The slot's shape (SL.SHAPES): a sliced shape re-textures the sliced set; a stretched one uses its own (never sliced) set, made once.
  function f:SetShape(name)
    local sh = SL.SHAPES[name] and name or "chamfer"
    if rawget(self, "shape") == sh then return end
    local d = SL.SHAPES[sh]
    if d.stretch and not rawget(self, "stretched") then
      local st = {}
      st.well = T("BACKGROUND", nil, -6); st.well:SetAllPoints()
      st.kerf = T("OVERLAY", nil, 1); st.kerf:SetAllPoints(); st.kerf:SetVertexColor(0, 0, 0, 1); st.kerf:SetAlpha(0.6)
      st.rim = T("OVERLAY", nil, 2); st.rim:SetAllPoints()
      st.edge = T("OVERLAY", nil, 3); st.edge:SetAllPoints(); st.edge:SetVertexColor(C.storm[1], C.storm[2], C.storm[3], 1); st.edge:SetAlpha(0.95); st.edge:Hide()
      self.stretched = st
    end
    local set = d.stretch and self.stretched or self.sliced
    local other = d.stretch and self.sliced or rawget(self, "stretched")
    if other then for _, t in pairs(other) do t:Hide() end end
    set.well:SetTexture(K.tex("V11_ABWell" .. d.tex)); set.kerf:SetTexture(K.tex("V11_ABKerf" .. d.tex))
    set.rim:SetTexture(K.tex("V11_ABRim" .. d.tex)); set.edge:SetTexture(K.tex("V11_ABEdge" .. d.tex))
    set.well:Show(); set.rim:Show()
    self.well, self.kerf, self.rim, self.edge = set.well, set.kerf, set.rim, set.edge
    if self.mask then self.mask:SetTexture(K.tex("V11_ABMask" .. d.tex), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE") end
    self.shape = sh
    local bb = SC.Blackout and SC.Blackout.borders[self]
    if bb and bb.opts then SC.Blackout:Border(self, bb.opts) end   -- 0.4.18: the black border takes the new shape
    self:Paint()
  end
  function f:Resize(s)
    self.size = s
    self:SetSize(s, s)
    local m = math.max(3, math.min(8, math.floor(s * 8 / 44 + 0.5)))
    for _, t in pairs(self.sliced) do if t.SetTextureSliceMargins then t:SetTextureSliceMargins(m, m, m, m) end end
    local ins = math.max(1, s * 3 / 44)
    for _, t in ipairs({ self.icon, self.tint, self.shade, self.sweep }) do t:ClearAllPoints(); t:SetPoint("TOPLEFT", ins, -ins); t:SetPoint("BOTTOMRIGHT", -ins, ins) end
    self.wash:ClearAllPoints(); self.wash:SetPoint("BOTTOMLEFT", ins, ins); self.wash:SetPoint("BOTTOMRIGHT", -ins, ins); self.wash:SetHeight(math.max(1, s * 0.58))
    if self.mask then self.mask:ClearAllPoints(); self.mask:SetPoint("TOPLEFT", ins, -ins); self.mask:SetPoint("BOTTOMRIGHT", -ins, ins) end
    K.SetFont(self.text, "bold", math.max(10, math.floor(s * 18 / 44 + 0.5)))
  end
  function f:Paint()
    local st, q = self.st, rawget(self, "q")
    local d = SL.slotState[st] or SL.slotState.ready
    local filled = st ~= "empty" and rawget(self, "hasIcon") == true
    self.well:SetVertexColor(self.mat.well[1], self.mat.well[2], self.mat.well[3], 1)
    self.icon:SetShown(filled)
    self.kerf:SetShown(filled)
    local rc, ra = self.mat.rim, filled and (rawget(self, "restA") or d[2]) or SL.slotState.empty[2]
    local qc = q and q >= 2 and RARITY[q]
    if d[1] then rc, ra = C[d[1]], d[2]
    elseif qc then rc, ra = qc, 0.90 end
    self.rim:SetVertexColor(rc[1], rc[2], rc[3], 1); self.rim:SetAlpha(ra)
    if qc and filled then self.wash:SetVertexColor(qc[1], qc[2], qc[3], 1); self.wash:SetAlpha(0.45); self.wash:Show() else self.wash:Hide() end
    local w = filled and d[3]
    if w then self.tint:SetVertexColor(w[1], w[2], w[3], 1); self.tint:SetAlpha(w[4]); self.tint:Show() else self.tint:Hide() end
    local cd = filled and st == "cooldown"
    if cd then self.shade:SetVertexColor(C.void[1], C.void[2], C.void[3], 1); self.shade:SetAlpha(self.mat.swipe); self.shade:Show() else self.shade:Hide() end
    self.text:SetText(cd and (rawget(self, "cdText") or "") or "")
    self.edge:SetShown(st == "proc"); self.sweep:SetShown(filled and st == "proc")
  end
  function f:SetIcon(path)
    self.hasIcon = path ~= nil and path ~= false and path ~= ""
    if self.hasIcon then self.icon:SetTexture(path); local c = self.mat.crop; self.icon:SetTexCoord(c, 1 - c, c, 1 - c) end
    self:Paint()
  end
  function f:SetQuality(q) rawset(self, "q", tonumber(q)); self:Paint() end
  function f:SetState(st, text) self.st = SL.slotState[st or ""] and st or "ready"; self.cdText = text and tostring(text) or nil; self:Paint() end
  function f:SetRestAlpha(a) self.restA = a; self:Paint() end
  function f:SetMaterial(m)
    for k, v in pairs(m or {}) do self.mat[k] = v end
    if rawget(self, "hasIcon") then local c = self.mat.crop; self.icon:SetTexCoord(c, 1 - c, c, 1 - c) end
    self:Paint()
  end
  f:Resize(size)
  f:Paint()
  return f
end

---------------------------------------------------------------------------
-- Instruments
---------------------------------------------------------------------------
-- The compass (Journey's step instrument): a quiet well with a slate ring, a north tick and the stormlight arrow that turns with you (pos
-- when you face the target). Plain textures; the caller turns it from its own OnUpdate (never a protected frame). f:Fit(size [, arrow]),
-- f:Point(radians relative to facing | nil, facing).
function SL.Compass(parent)
  local f = CreateFrame("Frame", nil, parent)
  f.halo = K.Tex(f, "V11_Halo", "BACKGROUND", C.stormLo, 2); f.halo:SetPoint("CENTER")
  if f.halo.SetBlendMode then f.halo:SetBlendMode("ADD") end
  K.DesignAlpha(f.halo, 0.30)
  f.face = K.Tex(f, "Disc", "BORDER", C.void); f.face:SetAllPoints(); K.DesignAlpha(f.face, 0.55)
  f.ring = K.Tex(f, "DiscRing", "ARTWORK", C.slate); f.ring:SetAllPoints(); K.DesignAlpha(f.ring, 0.34)
  f.tick = K.Tex(f, nil, "ARTWORK", C.tx3, 1); f.tick:SetSize(1.5, 8)
  f.glow = K.Tex(f, "V11_Halo", "ARTWORK", C.storm, 2); f.glow:SetPoint("CENTER")
  if f.glow.SetBlendMode then f.glow:SetBlendMode("ADD") end
  K.DesignAlpha(f.glow, 0.22)
  f.arrow = K.Tex(f, "Arrow", "OVERLAY", C.storm); f.arrow:SetPoint("CENTER")
  function f:Fit(sz, arrow)
    if self.fitted == sz then return end
    self.fitted = sz
    self:SetSize(sz, sz)
    local a = arrow or math.floor(sz * 0.38)
    self.arrow:SetSize(a, a); self.glow:SetSize(a * 2.2, a * 2.2)
    self.halo:SetSize(sz * 1.25, sz * 1.25)
    self.tick:ClearAllPoints(); self.tick:SetPoint("TOP", self, "TOP", 0, -math.max(3, sz * 0.05)); self.tick:SetShown(sz >= 48)
    self.face:SetShown(sz >= 48); self.halo:SetShown(sz >= 48)
  end
  function f:Point(rel, facing)
    if not rel then
      self.arrow:SetAlpha(0.30); if self.arrow.SetRotation then self.arrow:SetRotation(0) end
      self.arrow:SetVertexColor(C.tx3[1], C.tx3[2], C.tx3[3], 1); self.glow:Hide()
      return
    end
    if self.arrow.SetRotation then self.arrow:SetRotation(-rel) end
    self.arrow:SetAlpha(1)
    local c = facing and C.pos or C.storm
    self.arrow:SetVertexColor(c[1], c[2], c[3], 1)
    K.Recolour(self.glow, c); self.glow:SetShown((self.fitted or 0) >= 48)
  end
  f:Fit(104)
  return f
end

---------------------------------------------------------------------------
-- Exact chamfers (masks) and chamfered rims
---------------------------------------------------------------------------
-- SL.Chamfer(textures, anchor, c): cut the opposite-corner chamfer (top-left and bottom-right) out of every texture in `textures`, exactly c
-- units at any size: two CLAMPTOWHITE corner masks (V11_CutTL / V11_CutBR: everything outside the c x c corner box stays visible) anchored
-- to `anchor`'s corners. The masks are owned by `anchor` when it is a frame, else by the first texture's frame. Returns m (nil on a client
-- without masks: the textures stay square, nothing else changes): m:Fit(anchor, c), m:Add(texture) (once per texture), m:Remove() (all).
-- (The nameplate bars' cut, Stormcall_Plates/Storm.lua, is this pair; its PlateCut* files are the same art.)
function SL.Chamfer(textures, anchor, c)
  textures = textures or {}
  local owner = (anchor and anchor.CreateMaskTexture) and anchor or (textures[1] and textures[1].GetParent and textures[1]:GetParent())
  if not (owner and owner.CreateMaskTexture) then return nil end
  local ok, tl, br = pcall(function()
    local a = owner:CreateMaskTexture(); a:SetTexture(K.tex("V11_CutTL"), "CLAMPTOWHITE", "CLAMPTOWHITE")
    local b = owner:CreateMaskTexture(); b:SetTexture(K.tex("V11_CutBR"), "CLAMPTOWHITE", "CLAMPTOWHITE")
    return a, b
  end)
  if not ok then return nil end
  local m = { tl = tl, br = br, on = {} }
  function m:Fit(around, cut)
    around = around or self.anchor; cut = cut or self.c or 3
    self.anchor, self.c = around, cut
    self.tl:ClearAllPoints(); self.tl:SetSize(cut, cut); self.tl:SetPoint("TOPLEFT", around, "TOPLEFT", 0, 0)
    self.br:ClearAllPoints(); self.br:SetSize(cut, cut); self.br:SetPoint("BOTTOMRIGHT", around, "BOTTOMRIGHT", 0, 0)
  end
  function m:Add(t)
    if not (t and t.AddMaskTexture) or self.on[t] then return end
    t:AddMaskTexture(self.tl); t:AddMaskTexture(self.br)
    self.on[t] = true
  end
  function m:Remove()
    for t in pairs(self.on) do
      if t.RemoveMaskTexture then pcall(t.RemoveMaskTexture, t, self.tl); pcall(t.RemoveMaskTexture, t, self.br) end
      self.on[t] = nil
    end
  end
  m:Fit(anchor or owner, c or 3)
  for _, t in ipairs(textures) do m:Add(t) end
  return m
end

-- SL.Ring(frame, c [, colour, alpha, out]): a 1-unit chamfered ring round `frame` (V11_Ring, nine-sliced so its corners keep their size;
-- drawn for a 3-unit cut, margins c + 2), `out` units (default 1) outside the frame. A ring, not a shape under the content: a faded owner
-- never shows a filled rim through itself. Returns the texture (tint it with K.Recolour / SetVertexColor; Hide it when it has nothing to say).
function SL.Ring(frame, c, color, alpha, out)
  local t = frame:CreateTexture(nil, "BACKGROUND", nil, -5)
  t:SetTexture(K.tex("V11_Ring"))
  local m = (c or 3) + 2
  if t.SetTextureSliceMargins then
    t:SetTextureSliceMargins(m, m, m, m)
    if t.SetTextureSliceMode and Enum and Enum.UITextureSliceMode then t:SetTextureSliceMode(Enum.UITextureSliceMode.Stretched) end
  end
  local o = out or 1
  t:SetPoint("TOPLEFT", frame, "TOPLEFT", -o, o); t:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", o, -o)
  local col = color or C.storm
  t:SetVertexColor(col[1], col[2], col[3], 1); t:SetAlpha(alpha or 1)
  return t
end
