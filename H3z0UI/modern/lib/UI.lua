if H3z0UI_SB.libs["UI"] then return end
H3z0UI_SB.libs["UI"] = true
-- Stormcall UI kit: palette, fonts, panels, buttons, lists, chips.
--
-- Phase 1 of the visual standard (docs/design/VISUAL_STANDARD.md): the
-- same factories and signatures as before, drawn on the kit's materials
-- (Kit.lua) instead of flat backdrops. Graphite surfaces, Barlow type,
-- brass only for selection and focus. Kit.lua loads after this file; every
-- factory reaches it at call time, never at load.

local SC = H3z0UI_SB
local UI = {}
SC.UI = UI

local WHITE = "Interface\\Buttons\\WHITE8X8"
UI.WHITE = WHITE

-- The old keys, retuned to graphite and brass. "storm" was the cyan accent;
-- it is now the brass of selection and focus. Meaning colours follow the
-- standard: ok = better, gold = caution, danger = worse.
UI.color = {   -- Stormglass (M9): the same keys, drawn from the one palette in Kit.lua (K.p); "storm" is the gold of selection and focus
  ink    = { 0.020, 0.027, 0.043 },
  slate  = { 0.059, 0.071, 0.094 },
  slate2 = { 0.114, 0.133, 0.173 },
  line   = { 0.180, 0.212, 0.267 },
  text   = { 0.953, 0.965, 0.980 },   -- V11 tx1 (mirrors Kit K.p.tx)
  muted  = { 0.729, 0.769, 0.827 },   -- V11 tx2
  dim    = { 0.592, 0.639, 0.718 },   -- V11 tx3
  storm  = { 0.902, 0.710, 0.337 },   -- V11 gold (the name is historical: this is the action/selection gold)
  gold   = { 1.000, 0.710, 0.278 },
  ok     = { 0.450, 0.880, 0.640 },
  danger = { 0.980, 0.470, 0.520 },
  void   = { 0.720, 0.600, 1.000 },
  skip   = { 0.300, 0.360, 0.470 },
}
-- Text on a selected control (brass-white), and a brass wash behind it.
UI.color.selText = { 0.141, 0.090, 0.016 }   -- dark ink on a selected control's solid gold (live report 2026-11-15: white on gold was hard to read)

-- Text shadow strength in windows. Compared at native 1440p (docs/preview/
-- v2/shadow_compare_native_1440p.png): 85% thickens strokes on graphite,
-- 30% loses small grey text. HUD and combat text keep a 90% shadow.
UI.shadowAlpha = 0.5
function UI.Soft(fs) if fs and fs.SetShadowColor then fs:SetShadowColor(0, 0, 0, UI.shadowAlpha) end return fs end

UI.hex = {
  storm = "e6b556", gold = "ffbe5c", ok = "5be3a0", danger = "ff6f83",   -- V11 Stormlight
  muted = "bac4d3", text = "f3f6fa", void = "b899ff", dim = "97a3b7",
}

function UI.C(name, text)
  return "|cff" .. (UI.hex[name] or "ffffff") .. tostring(text) .. "|r"
end

-- Font roles. The bundled Barlow replaces Arial Narrow (display) and the
-- game's body font; Kit.lua falls back to Arial Narrow if one fails to load.
local MEDIA = "Interface\\AddOns\\H3z0UI\\assets\\hub\\"
UI.font = {
  display = MEDIA .. "Barlow-SemiBold.ttf",
  body = MEDIA .. "Barlow-Medium.ttf",
  fallback = "Fonts\\ARIALN.TTF",
}

UI.verdicts = {
  turn = { label = "TURN IN NOW", color = "ok" },
  hold = { label = "HOLD",        color = "gold" },
  dont = { label = "DON'T SKIP",  color = "storm" },
  skip = { label = "SAFE TO SKIP", color = "skip" },
}

local function K() return SC.Kit end
local function col(c) return type(c) == "string" and (UI.color[c] or UI.color.text) or c end
local function same(c, r, g, b) return c and r and math.abs(c[1] - r) < 0.002 and math.abs(c[2] - g) < 0.002 and math.abs(c[3] - b) < 0.002 end
local function tint(t, c, a) if t then t:SetVertexColor(c[1], c[2], c[3], a or c[4] or 1) end end

-- Labels arrive in the old uppercase style ("NOT ACCEPTED"); the standard
-- bans uppercase condensed labels, so show them in sentence case.
local KEEP = { XP = true, AH = true, HP = true, NPC = true, PVP = "PvP", AOE = "AoE", CC = true, DPS = true, UI = true, BIS = "BiS", LFG = true, FOREVER = "Forever" }
-- ASCII letters only: string.lower follows the C locale and can rewrite the
-- bytes of UTF-8 characters such as the middle dot.
local function lowerASCII(w) return (w:gsub("[A-Z]", function(c) return string.char(c:byte() + 32) end)) end
function UI.Sentence(s)
  if type(s) ~= "string" or s:find("[a-z]") or not s:find("[A-Z][A-Z]") then return s end
  return (s:gsub("()([A-Z']+)", function(pos, w)
    local k = KEEP[w]
    if k then return k == true and w or k end
    if pos == 1 then return w:sub(1, 1) .. lowerASCII(w:sub(2)) end
    return lowerASCII(w)
  end))
end

---------------------------------------------------------------------------
-- Surfaces
---------------------------------------------------------------------------
-- Materials by the old backdrop keys:
--   slate (window)        kit Panel: shadow, rounded graded body, soft rim
--   ink, opaque (inset)   a rounded field, dark, with a rim
--   ink, translucent      a HUD card: the Panel body, lighter shadow
--   slate2 (raised)       a rounded raised tile
local function surface(f, bg, alpha)
  local k = K()
  alpha = alpha or 0.95
  local s = rawget(f, "sc") or {}
  f.sc = s
  if s.body then s.body:Hide(); s.edge:Hide(); if s.shadow then s.shadow:Hide() end; if s.shade then s.shade:Hide() end end
  if bg == "ink" and alpha >= 0.99 then
    s.kind = "field"   -- a recessed well
    s.body = k.Slice(f, "Round", 10, "BACKGROUND", nil, -7); k.SetGradient(s.body, k.p.abyss, k.p.well)
    s.edge = k.Slice(f, "RoundEdge", 10, "BORDER", k.c.edge2, -6)
    s.shade = k.Slice(f, "V9_CardIn", 12, "BORDER", { 0, 0, 0, 1 }, -7); s.shade:SetAlpha(0.8); s.shade:SetAllPoints()
    s.shadow = nil
  elseif bg == "slate2" then
    s.kind = "raised"   -- a raised card: lighter than the page, a baked top light, a lit rim
    s.body = k.Slice(f, "Round", 10, "BACKGROUND", nil, -7); k.SetGradient(s.body, k.c.cardFoot or k.c.card, k.c.cardTop)
    if alpha < 1 then s.body:SetAlpha(alpha) end
    s.edge = k.Slice(f, "RoundEdge", 10, "BORDER", { k.p.steel[1], k.p.steel[2], k.p.steel[3], 0.44 }, -6)
    s.shade = k.Slice(f, "V9_CardIn", 12, "BORDER", { 0, 0, 0, 1 }, -7); s.shade:SetAlpha(0.45); s.shade:SetAllPoints()
    s.shadow = nil
    if not s.depth and k.CardDepth then s.depth = k.CardDepth(f, { lift = -2, sheen = 34, foot = 14 }) end
  else
    s.kind = bg == "ink" and "card" or "window"
    local top, bot = k.c.winTop, k.c.win
    if s.kind == "card" then top, bot = k.c.card, k.c.win end
    k.Panel(f, { alpha = alpha, top = top, bottom = bot, shadow = s.kind == "card" and 0.45 or 0.62 })
    s.body, s.edge, s.shadow = f.kit.body, f.kit.edge, f.kit.shadow
  end
  s.body:SetAllPoints(); s.edge:SetAllPoints()
  s.bodyColor = col(bg or "slate")
  s.alpha = alpha
  return s
end

-- Callers that tint a backdrop directly keep working: the colour goes to
-- the body or the rim. The old accent on a rim means "selected".
local function adoptBackdropCalls(f)
  function f:SetBackdropColor(r, g, b, a)
    local s = rawget(self, "sc")
    if not s then return end
    if s.kind == "window" or s.kind == "card" then tint(s.body, { r, g, b }, a or 1) else tint(s.body, { r, g, b }, a or 1) end
  end
  function f:SetBackdropBorderColor(r, g, b, a)
    local s = rawget(self, "sc")
    if not s then return end
    if rawget(self, "SetSelected") and (same(UI.color.storm, r, g, b) or same(UI.color.line, r, g, b)) then self:SetSelected(same(UI.color.storm, r, g, b)) return end
    tint(s.edge, { r, g, b }, (a or 1) * 0.85)
  end
end

function UI.Backdrop(f, bg, border, alpha)
  local s = surface(f, bg, alpha)
  adoptBackdropCalls(f)
  if border and border ~= "line" then local c = col(border); tint(s.edge, c, 0.7) end
end

function UI.Panel(parent, w, h, bg, alpha)
  local f = CreateFrame("Frame", nil, parent)
  if w then f:SetSize(w, h) end
  -- A window-level panel ("slate") gets the suite's frame: night body, brass trim.
  local K = SC.Kit
  if bg == "slate" and K and K.Frame then
    K.Frame(f, { alpha = alpha or 0.97, trim = 0.28 })
    adoptBackdropCalls(f)
    return f
  end
  UI.Backdrop(f, bg, "line", alpha)
  return f
end

---------------------------------------------------------------------------
-- Text
---------------------------------------------------------------------------
-- Live finding (V10H /h3z0ui layoutcheck, 2026-11-13): this client refuses EVERY add-on font file while the add-on loads (SetFont returns false) and
-- accepts the same files once the world has loaded. A string created during loading therefore kept the game's Arial Narrow fallback for the whole
-- session. UI.FontLater records such a string with the font it asked for; after PLAYER_ENTERING_WORLD (at once, then 1 s and 4 s later) every
-- recorded string is set again, and SC_FONTS_READY fires so a module that sized itself from text can lay out again. Weak keys: a string that
-- goes away is dropped. A file the client still refuses after login stays on the fallback (it is reported by /h3z0ui layoutcheck).
UI.fontPending = setmetatable({}, { __mode = "k" })
function UI.FontLater(fs, file, size, flags)
  UI.fontPending[fs] = { file, size, flags or "" }
end
function UI.RetryFonts()
  local done, left = 0, 0
  for fs, want in pairs(UI.fontPending) do
    local ok = fs:SetFont(want[1], want[2], want[3])
    if ok == false or (fs.GetFont and fs:GetFont() == nil) then
      fs:SetFont(UI.font.fallback, want[2], want[3]); left = left + 1
    else
      UI.fontPending[fs] = nil; done = done + 1
    end
  end
  UI.fontRetry = { done = (UI.fontRetry and UI.fontRetry.done or 0) + done, left = left }
  if done > 0 and SC.Fire then SC:Fire("SC_FONTS_READY", done) end
  return done, left
end
SC:On("PLAYER_ENTERING_WORLD", function()
  UI.RetryFonts()
  if C_Timer and C_Timer.After then C_Timer.After(1, UI.RetryFonts); C_Timer.After(4, UI.RetryFonts) end
end)

local function setFont(fs, file, size)
  if rawget(fs, "scSnap") and SC.Design and SC.Design.Snap then size = SC.Design.Snap(size) end   -- the window type scale (R1)
  local ok = fs:SetFont(file, size, "")
  if ok == false or (fs.GetFont and fs:GetFont() == nil) then fs:SetFont(UI.font.fallback, size, ""); UI.FontLater(fs, file, size, "")
  else UI.fontPending[fs] = nil end
end

function UI.Text(parent, size, color, display, justify)
  local fs = parent:CreateFontString(nil, "OVERLAY")
  if SC.Design and SC.Design.InScale and SC.Design.InScale(parent) then fs.scSnap = true end
  setFont(fs, display and UI.font.display or UI.font.body, size or 12)
  local c = col(color or "text")
  fs:SetTextColor(c[1], c[2], c[3])
  fs:SetShadowOffset(1, -1)
  if fs.SetShadowColor then fs:SetShadowColor(0, 0, 0, UI.shadowAlpha) end
  fs:SetJustifyH(justify or "LEFT")
  fs:SetWordWrap(true)
  if SC.Kit and SC.Kit.WatchTruncation then SC.Kit.WatchTruncation(fs) end
  return fs
end

-- A section heading: sentence case, SemiBold, full tone. Hierarchy comes
-- from size and space, not capitals and boxes.
function UI.Label(parent, text, size)
  local fs = UI.Text(parent, (size or 11) + 2.5, "text", true)
  fs:SetText(text or "")
  return fs
end

function UI.Rect(parent, color, alpha, layer)
  local t = parent:CreateTexture(nil, layer or "BACKGROUND")
  t:SetTexture(WHITE)
  local c = UI.color[color] or color
  t:SetVertexColor(c[1], c[2], c[3], alpha or 1)
  return t
end

-- Put the game tooltip beside a row, never over it and never off the screen: SetOwner(row, "ANCHOR_NONE"), add the lines, Show(), then
-- UI.TipPlace(row [, "left"]). It goes to the right of the row (or to its left when asked, or when the right has no room), with its top at the
-- row's top, moved up or down to stay on screen; when neither side has room it goes under the row, else above it.
function UI.TipPlace(owner, prefer)
  local tt = GameTooltip
  if not (tt and tt.GetWidth and tt.SetPoint and owner and owner.GetLeft) then return end
  pcall(function()
    local us = UIParent:GetEffectiveScale() or 1
    local f = (owner:GetEffectiveScale() or 1) / us
    local l, r, b, t = owner:GetLeft(), owner:GetRight(), owner:GetBottom(), owner:GetTop()
    if not (l and r and b and t) then return end
    l, r, b, t = l * f, r * f, b * f, t * f
    local sw, sh = UIParent:GetWidth(), UIParent:GetHeight()
    local ts = (tt:GetEffectiveScale() or us) / us
    if ts <= 0 then ts = 1 end
    local tw, th = (tt:GetWidth() or 0) * ts, (tt:GetHeight() or 0) * ts
    local gap, m = 8, 8
    local x, top
    local roomR, roomL = r + gap + tw <= sw - m, l - gap - tw >= m
    if prefer == "left" and roomL then x = l - gap - tw
    elseif roomR then x = r + gap
    elseif roomL then x = l - gap - tw end
    if x then
      top = math.max(th + m, math.min(sh - m, t))
    else
      x = math.max(m, math.min(sw - m - tw, l))
      if b - gap - th >= m then top = b - gap
      elseif t + gap + th <= sh - m then top = t + gap + th
      else top = math.max(th + m, sh - m) end
    end
    tt:ClearAllPoints()
    tt:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x / ts, (top - 0) / ts)
  end)
end

-- Shared widgets show and hide their tooltips through Stormcall.Tip (one owner; a leave handler only closes its own tooltip).
local function tip(self, text, anchor)
  if text and SC.Tip then SC.Tip.Label(self, text, anchor or "ANCHOR_TOP") end
end
local function untip(self)
  if SC.Tip then SC.Tip.Hide(self) end
end

---------------------------------------------------------------------------
-- Buttons
---------------------------------------------------------------------------
-- States: normal (raised), hover (one tone lighter, brass-tinted rim),
-- selected (brass wash, brass rim, brass-white text), primary (brass fill,
-- dark text), disabled (45% and no hover). Selection is set with
-- b:SetSelected(on); the old idiom of colouring b.text with the accent
-- (or the rim with SetBackdropBorderColor) still selects it.
function UI.Button(parent, text, w, h, onClick, style)
  local k = K()
  local b = CreateFrame("Button", nil, parent)
  b:SetSize(w or 90, h or 22)
  local primary = style == "primary"
  k.GlassLayers(b, h or 22, primary and k.p.gold or k.p.tide)
  b.text = UI.Text(b, (h or 22) >= 26 and 13 or 12.5, primary and { 0.169, 0.110, 0.024 } or "text", true, "CENTER")
  b.text:SetPoint("LEFT", 6, 0); b.text:SetPoint("RIGHT", -6, 0)
  b.text:SetWordWrap(false)
  if primary then b.text:SetShadowOffset(0, 0) end
  b.text:SetText(text or "")
  b.isPrimary = primary
  b.danger = style == "danger"   -- a destructive action: red rim and label, never gold
  b.tone = "text"
  b.hover, b.selected = false, false
  b.hv, b.pr = 0, 0

  local function paint(self)
    local hv, pr = self.hv, self.pr
    self.sel = self.selected == true
    local en = self:IsEnabled() ~= false
    k.GlassPaint(self, self.isPrimary == true and "primary" or "secondary", en and hv or 0, en and pr or 0, en)
    if self.isPrimary ~= true then
      local c = self.selected == true and UI.color.selText or (self.tone == "muted" and hv < 0.5 and UI.color.muted or UI.color.text)
      if self.danger == true then c = UI.color.danger end
      self.text:OrigSetTextColor(c[1], c[2], c[3])
      if self.text.SetShadowOffset then self.text:SetShadowOffset(self.selected == true and 0 or 1, self.selected == true and 0 or -1) end
    end
  end
  b.Paint = paint

  -- The old selection idiom: colour the label with the accent or muted.
  b.text.OrigSetTextColor = b.text.SetTextColor
  b.text.SetTextColor = function(fs, r, g, bl, a)
    if same(UI.color.storm, r, g, bl) then b.selected = true; b.tone = "text"
    elseif same(UI.color.muted, r, g, bl) then b.selected = false; b.tone = "muted"
    elseif same(UI.color.text, r, g, bl) then b.tone = "text"
    else fs:OrigSetTextColor(r, g, bl, a); return end
    paint(b)
  end

  function b:SetSelected(on) self.selected = on and true or false; paint(self) end
  function b:SetLabel(t) self.text:SetText(t) end
  -- The label is b.text; Button:SetText alone would draw nothing.
  function b:SetText(t) self.text:SetText(t) end
  function b:GetText() return self.text:GetText() end
  b.SetBackdropBorderColor = function(self, r, g, bl)
    if same(UI.color.storm, r, g, bl) then self:SetSelected(true) elseif same(UI.color.line, r, g, bl) then self:SetSelected(false) end
  end
  b.SetBackdropColor = function() end
  local enable = b.SetEnabled
  function b:SetEnabled(on) enable(self, on); paint(self) end
  function b:Enable() self:SetEnabled(true) end
  function b:Disable() self:SetEnabled(false) end

  local function go(key, to, kind) k.Motion(b, key, to, kind, function(v) b[key == "h" and "hv" or "pr"] = v; paint(b) end) end
  b:SetScript("OnEnter", function(self)
    self.hover = true; if self:IsEnabled() ~= false then go("h", 1, "hover") else paint(self) end
    tip(self, self.tooltip)
  end)
  b:SetScript("OnLeave", function(self)
    self.hover = false; go("h", 0, "hover"); go("p", 0, "release")
    untip(self)
  end)
  b:SetScript("OnMouseDown", function(self) if self:IsEnabled() ~= false then go("p", 1, "press") end end)
  b:SetScript("OnMouseUp", function() go("p", 0, "release") end)
  if onClick then b:SetScript("OnClick", onClick) end
  paint(b)
  return b
end

-- A switch (the kit replaces Blizzard's gold checkbox): a 26 x 14 pill track
-- with a sliding knob. Off: a dark well, a grey knob on the left. On: a brass
-- track, a light knob on the right. Hover and focus draw the rim in storm
-- blue; disabled is 42%. Same API as the checkbox it replaced (SetChecked,
-- GetChecked, SetEnabled, Paint, label, desc, labelMax): callers are unchanged.
-- The label is part of the hit area. desc (optional): a short line under the
-- label, for options whose label alone is ambiguous. The tooltip keeps the
-- full explanation.
local SWITCH_W = 28
UI.SWITCH_W = SWITCH_W
-- opts (optional, V10): { bare = true } draws the switch alone: the label is kept (hidden) for callers that read it, the hit area is the
-- switch, and no tooltip of its own (a list row that owns the label and the tooltip, Settings).
function UI.Check(parent, label, getter, setter, tooltip, desc, opts)
  local k = K()
  local bare = type(opts) == "table" and opts.bare == true
  local cb = CreateFrame("CheckButton", nil, parent)
  cb:SetSize(SWITCH_W, 20)
  -- V11 (F4): the chamfer-S switch. Off: the mist ground with a slate rim and a quiet knob on the left; on: the pos ground, a pos rim and a
  -- white knob on the right; hover = frost rim; disabled 42 percent. No pill, no gloss.
  -- REFINEMENT R3: the slim track (28 x 14, SL.SWITCH) and a flat 8 x 8 knob that slides in 100 ms (K.Motion)
  cb.box = k.Slice(cb, "V9_Plate", 4, "BACKGROUND")
  cb.box:SetSize(28, 14); cb.box:SetPoint("LEFT", 0, 0)
  cb.rim = k.Slice(cb, "V9_PlateRim", 4, "BORDER", k.p.steel)
  cb.rim:SetAllPoints(cb.box)
  cb.knob = k.Tex(cb, nil, "ARTWORK", { 0.60, 0.65, 0.74 })
  cb.knob:SetSize(8, 8)
  cb.knob:SetPoint("LEFT", cb.box, "LEFT", 2, 0)
  cb.mark = cb.knob   -- (the old check mark: kept as a field for callers that read it)
  cb.label = UI.Text(cb, 13, "text")
  cb.label:SetPoint("LEFT", cb, "RIGHT", 6, 0)
  cb.label:SetWordWrap(false)
  cb.label:SetText(label)
  cb.bare = bare
  if bare then cb.label:Hide() end
  local function paint(self)
    local on = self:GetChecked() and true or false
    local hover = self.hover == true and self:IsEnabled() ~= false
    local p = (rawget(self, "__v") and self.__v.sw) or (on and 1 or 0)
    if rawget(self, "swSettled") ~= false then p = on and 1 or 0 end
    SC.Stormlight.PaintSwitch(self.box, self.rim, self.knob, p, hover, on)   -- the one switch look (SL.Switch draws the same)
    local c = hover and UI.color.text or (on and UI.color.text or UI.color.muted)
    self.label:SetTextColor(c[1], c[2], c[3])
    self:SetAlpha(self:IsEnabled() == false and 0.42 or 1)
  end
  cb.Paint = paint
  cb.hover = false
  local setChecked = cb.SetChecked
  function cb:SetChecked(v)
    setChecked(self, v)
    self.swSettled = true
    if rawget(self, "__v") then self.__v.sw = self:GetChecked() and 1 or 0 end
    paint(self)
  end
  -- A click slides the knob; everything else sets it where it belongs.
  local function slide(self)
    local to = self:GetChecked() and 1 or 0
    if not (k.Motion and k.motion) or (InCombatLockdown and InCombatLockdown()) then self.swSettled = true; paint(self) return end
    if not rawget(self, "__v") then self.__v = {} end
    if self.__v.sw == nil then self.__v.sw = 1 - to end
    self.swSettled = false
    k.Motion(self, "sw", to, "knob", function() paint(self) end)
    if C_Timer and C_Timer.After then C_Timer.After(0.2, function() self.swSettled = true; paint(self) end) end
  end
  local enable = cb.SetEnabled
  function cb:SetEnabled(on) enable(self, on); paint(self) end
  -- The label ends 12 units inside its parent (the page column), so a long
  -- one is cut with an ellipsis instead of crossing into the next column;
  -- the tooltip then carries the whole label. The width is set when shown,
  -- once the column has its size (a second anchor would move it vertically).
  local full = label
  if desc then
    -- The description breaks itself into up to two measured lines (K.Lines re-breaks once the font has loaded); the row grows to hold them
    -- (cb:RowExtra, read by UI.Flow), and only a third line's worth of text is ended with an ellipsis (the tooltip carries all of it).
    cb.desc = k.Lines(cb, "text", 11.5, "tx3", 200, 2, 1)
    cb.desc:SetPoint("TOPLEFT", cb.label, "BOTTOMLEFT", 0, -1)
    cb.desc:SetText(desc)
  end
  local function descTruncated(self)
    local l = rawget(self, "desc") and self.desc.lines
    return l ~= nil and #l > 0 and tostring(l[#l]):sub(-3) == "..."
  end
  local function descLines(self)
    local l = rawget(self, "desc") and self.desc.lines
    return l and math.max(1, #l) or 1
  end
  -- The widest this row needs (label at 1.07x of its measured width, switch, gaps): UI.Flow sizes its columns from it.
  function cb:NeedWidth() return math.ceil((tonumber(self.label:GetStringWidth()) or 0) * 1.07) + SWITCH_W + 6 + 18 end
  -- Extra height for a wrapped description at the room w (the row's width as UI.Flow passes it).
  function cb:RowExtra(w)
    if not rawget(self, "desc") then return 0 end
    local avail = math.max(40, w - SWITCH_W)
    if type(rawget(self, "labelMax")) == "number" then avail = math.min(avail, self.labelMax) end
    self.desc:SetWidth(avail); self.desc:Break()
    return (descLines(self) - 1) * 13.5
  end
  local function fit(self)
    local p, rel, rp, x = self:GetPoint(1)
    local pw = tonumber(parent:GetWidth()) or 0
    if p == "TOPLEFT" and rp == "TOPLEFT" and (rel == nil or rel == parent) and type(x) == "number" and pw > 0 then
      local avail = math.max(40, pw - x - SWITCH_W - 6 - 12)
      if type(rawget(self, "labelMax")) == "number" then avail = math.min(avail, self.labelMax) end
      self.label:SetWidth(math.min(avail, (tonumber(self.label:GetStringWidth()) or avail) + 8))
      if rawget(self, "desc") then self.desc:SetWidth(avail); self.desc:Break() end
    end
    local w = math.min(tonumber(self.label:GetStringWidth()) or 0, tonumber(self.label:GetWidth()) or 9999)
    if self.SetHitRectInsets then self:SetHitRectInsets(0, bare and 0 or -(w + 8), 0, 0) end
  end
  local function tipText(self)
    local t = tooltip
    -- A description cut short with an ellipsis shows in full here (secondary text: the tooltip carries all of it).
    if descTruncated(self) then t = desc .. (t and ("\n\n" .. t) or "") end
    if self.label.IsTruncated and self.label:IsTruncated() == true then return full .. (t and ("\n\n" .. t) or "") end
    return t
  end
  cb:SetScript("OnShow", function(self) self:SetChecked(getter() and true or false); fit(self) end)
  cb:SetScript("OnClick", function(self) setter(self:GetChecked() and true or false); slide(self) end)
  cb:SetScript("OnEnter", function(self) self.hover = true; paint(self); if not bare then tip(self, tipText(self), "ANCHOR_RIGHT") end end)
  cb:SetScript("OnLeave", function(self) self.hover = false; paint(self); if not bare then untip(self) end end)
  cb:SetChecked(getter() and true or false)
  fit(cb)
  -- The caller places the box after this returns, and the column may get
  -- its width later still: fit again then (live report: a long Bags label
  -- ran into the next column because the fit never ran after placement).
  if C_Timer and C_Timer.After then C_Timer.After(0, function() fit(cb) end) end
  if parent.HookScript then parent:HookScript("OnSizeChanged", function() fit(cb) end) end
  return cb
end

function UI.Input(parent, w, h)
  local k = K()
  local e = CreateFrame("EditBox", nil, parent)
  e:SetSize(w or 160, h or 22)
  -- V11 well: void, an inner shadow under the top edge, chamfer S, slate rim; focus = stormlight rim
  e.bg = k.Slice(e, "V9_Plate", 6, "BACKGROUND", nil, -4); e.bg:SetAllPoints(); k.SetGradient(e.bg, k.p.abyss, k.p.abyss); k.DesignAlpha(e.bg, 0.94)
  e.shade = k.Tex(e, "V9_Gloss", "BORDER", { 0, 0, 0, 1 }, -2); e.shade:SetPoint("TOPLEFT", 4, -1); e.shade:SetPoint("TOPRIGHT", -1, -1); e.shade:SetHeight(6); e.shade:SetAlpha(0); e.shade:Hide()
  e.rim = k.Slice(e, "V9_PlateRim", 6, "BORDER", k.p.steel, -1); e.rim:SetAllPoints(); e.rim:SetAlpha(0.24)
  -- focus: a 2-unit stormlight underline along the foot (REFINEMENT R3), the rim stays quiet
  e.focusLine = k.Tex(e, nil, "OVERLAY", k.p.tide, 2); e.focusLine:SetHeight(2); e.focusLine:SetPoint("BOTTOMLEFT", 2, 0); e.focusLine:SetPoint("BOTTOMRIGHT", -6, 0); e.focusLine:Hide()
  setFont(e, UI.font.body, 12.5)
  e:SetTextColor(unpack(UI.color.text))
  e:SetTextInsets(8, 8, 0, 0)
  e:SetAutoFocus(false)
  e:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
  e:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
  e:SetScript("OnEditFocusGained", function(self) tint(self.rim, k.p.frost); self.rim:SetAlpha(0.34); self.focusLine:Show() end)
  e:SetScript("OnEditFocusLost", function(self) tint(self.rim, k.p.steel); self.rim:SetAlpha(0.24); self.focusLine:Hide() end)
  return e
end

-- A status chip: verdicts and states. A pill washed in the meaning colour,
-- the words in that colour; neutral states (skip, slate2) in grey.
function UI.Chip(parent)
  local k = K()
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(60, 16)
  f.bg = k.Slice(f, "V9_Plate", 4, "ARTWORK", UI.color.slate2)   -- V11: chamfer S, not a pill
  f.bg:SetAllPoints()
  f.rim = k.Slice(f, "V9_PlateRim", 4, "OVERLAY", k.c.edge2)
  f.rim:SetAllPoints()
  f.text = UI.Text(f, 11.5, "text", true, "CENTER")
  f.text:SetPoint("CENTER", 0, 0)
  f.text:SetWordWrap(false)
  function f:SetVerdict(key)
    local v = UI.verdicts[key]
    if not v then self:Hide() return end
    self:SetStyle(v.label, v.color)
  end
  function f:SetStyle(label, color, textColor, alpha)
    local c = UI.color[color] or UI.color.storm
    local neutral = color == "skip" or color == "slate2" or color == "slate" or color == "muted"
    if neutral then
      tint(self.bg, UI.color.slate2, alpha or 1)
      tint(self.rim, k.c.edge2)
      local t = UI.color.muted
      self.text:SetTextColor(t[1], t[2], t[3])
    else
      tint(self.bg, { c[1] * 0.22 + 0.03, c[2] * 0.22 + 0.03, c[3] * 0.22 + 0.03 }, alpha or 0.96)
      tint(self.rim, c, 0.42)
      self.text:SetTextColor(math.min(1, c[1] * 1.08 + 0.04), math.min(1, c[2] * 1.08 + 0.04), math.min(1, c[3] * 1.08 + 0.04))
    end
    self.text:SetText(UI.Sentence(label))
    self:SetWidth(math.max(34, (tonumber(self.text:GetStringWidth()) or 30) + 14))
    self:Show()
  end
  return f
end

-- Horizontal progress bar on the shaded bar fill.
function UI.Bar(parent, w, h, color)
  local k = K()
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(w, h)
  f.bg = k.Slice(f, "Pill", 2, "BACKGROUND", { k.p.well[1], k.p.well[2], k.p.well[3], 1 })
  f.bg:SetAllPoints()
  f.bgRim = k.Slice(f, "PillEdge", 2, "BORDER", { k.p.steel[1], k.p.steel[2], k.p.steel[3], 0.28 }); f.bgRim:SetAllPoints()
  local c = UI.color[color or "storm"] or UI.color.storm
  -- The fill lives in a clipping layer: whatever width it is given, it can
  -- never be drawn outside its own bar (it once ran off the page).
  f.clip = CreateFrame("Frame", nil, f)
  f.clip:SetAllPoints()
  if f.clip.SetClipsChildren then f.clip:SetClipsChildren(true) end
  f.fill = k.Slice(f.clip, "Pill", 2, "ARTWORK", c)
  f.fill:SetPoint("TOPLEFT")
  f.fill:SetPoint("BOTTOMLEFT")
  f.gloss = k.Tex(f.clip, "V9_Gloss", "ARTWORK", { 1, 1, 1, 1 }, 2)
  f.gloss:SetPoint("TOPLEFT", f.fill, "TOPLEFT", 0, 0); f.gloss:SetPoint("TOPRIGHT", f.fill, "TOPRIGHT", 0, 0); f.gloss:SetHeight(math.max(2, (h or 8) * 0.5)); f.gloss:SetAlpha(0.30)
  f.extra = k.Slice(f.clip, "Pill", 2, "ARTWORK", { c[1], c[2], c[3], 0.35 })
  f.extra:SetPoint("TOPLEFT", f.fill, "TOPRIGHT")
  f.extra:SetPoint("BOTTOMLEFT", f.fill, "BOTTOMRIGHT")
  -- the leading edge (ADD): a bright core with a bloom behind it, shown while the bar is neither empty nor full
  f.cap = k.Tex(f.clip, "V9_BarCap", "ARTWORK", k.Mix(c, { 1, 1, 1 }, 0.55), 3)
  f.cap:SetSize(math.max(10, (h or 8) * 1.4), (h or 8) + 2); f.cap:SetPoint("RIGHT", f.fill, "RIGHT", 1, 0)
  if f.cap.SetBlendMode then f.cap:SetBlendMode("ADD") end
  f.cap:SetAlpha(0.8); f.cap:Hide()
  -- bar:SetGlow(true): a soft halo of the bar's colour under it (ADD), for the one bar that is the point of a view
  f.halo = k.Slice(f, "Shadow", 32, "BACKGROUND", { c[1], c[2], c[3], 1 }, -8)
  f.halo:SetPoint("TOPLEFT", -7, 6); f.halo:SetPoint("BOTTOMRIGHT", 7, -9); f.halo:SetAlpha(0); f.halo:Hide()
  if f.halo.SetBlendMode then f.halo:SetBlendMode("ADD") end
  function f:SetGlow(on) self.glowOn = on and true or false; self.halo:SetShown(self.glowOn); self.halo:SetAlpha(self.glowOn and 0.30 or 0) end
  function f:SetValue(v, extra)
    v = math.max(0, math.min(1, v or 0))
    self.v, self.ex = v, extra
    self.cap:SetShown(v > 0.02 and v < 0.985)
    local width = self:GetWidth()
    self.fill:SetWidth(math.max(0.01, v > 0 and math.max(4, width * v) or 0))
    extra = math.max(0, math.min(1 - v, extra or 0))
    self.extra:SetWidth(math.max(0.01, width * extra))
    self.extra:SetShown(extra > 0)
  end
  if f.HookScript then f:HookScript("OnSizeChanged", function(self) if self.v then self:SetValue(self.v, self.ex) end end) end
  function f:SetColor(name)
    local cc = UI.color[name]
    self.fill:SetVertexColor(cc[1], cc[2], cc[3], 1)
    self.extra:SetVertexColor(cc[1], cc[2], cc[3], 0.35)
    local lc = K().Mix(cc, { 1, 1, 1 }, 0.55); self.cap:SetVertexColor(lc[1], lc[2], lc[3], 1); self.cap:SetAlpha(0.8)
    self.halo:SetVertexColor(cc[1], cc[2], cc[3], 1); self.halo:SetAlpha(self.glowOn and 0.30 or 0)
  end
  return f
end

-- The template's scroll bar, quietened: a thin rounded thumb, no arrow
-- buttons. Only parts that exist are touched (templates differ by client).
local function quietScrollBar(scroll)
  local k = K()
  scroll.scQuiet = true
  local bar = rawget(scroll, "ScrollBar")
  if not bar then return end
  pcall(function()
    for _, key in ipairs({ "ScrollUpButton", "ScrollDownButton" }) do
      local btn = bar[key]
      if btn then btn:SetAlpha(0); btn:SetSize(1, 1) end
    end
    if bar.SetThumbTexture then
      bar:SetThumbTexture(k.tex("Pill"))
      local t = bar.GetThumbTexture and bar:GetThumbTexture()
      -- REFINEMENT R3: a 3-unit slate thumb, barely there at rest (.22), clear while the pointer is on the bar or the list has just scrolled
      -- (frost .80 / slate .55); no track groove, no gold, no lit gradient
      local function paint(level)
        if not t then return end
        t:SetSize(3, 40)
        local c = level == 2 and k.p.frost or k.p.steel
        t:SetVertexColor(c[1], c[2], c[3], 1)
        t:SetAlpha(level == 2 and 0.80 or (level == 1 and 0.55 or 0.22))
      end
      paint(0)
      local stamp = 0
      if bar.HookScript then
        bar:HookScript("OnEnter", function() paint(2) end)
        bar:HookScript("OnLeave", function() paint(0) end)
        bar:HookScript("OnValueChanged", function()
          paint(1); stamp = stamp + 1; local mine = stamp
          if C_Timer and C_Timer.After then C_Timer.After(1.0, function() if mine == stamp then paint(0) end end) end
        end)
      end
    end
    if bar.SetWidth then bar:SetWidth(8) end
    if bar.CreateTexture and not rawget(bar, "scTrack") then
      bar.scTrack = bar:CreateTexture(nil, "BACKGROUND")
      bar.scTrack:SetTexture(UI.WHITE); bar.scTrack:SetVertexColor(0, 0, 0, 1); bar.scTrack:SetAlpha(0)
      bar.scTrack:SetPoint("TOPLEFT", bar, "TOPLEFT", 1, 0); bar.scTrack:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT", -1, 0)
      bar.scTrack:Hide()
    end
  end)
end
UI.QuietScrollBar = quietScrollBar

-- Scrolling list. buildRow(row) once per row frame; updateRow(row, item, index).
-- scroll:SetEmpty(text) names what would appear and how to get it.
function UI.List(parent, rowHeight, buildRow, updateRow)
  local k = K()
  local scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
  quietScrollBar(scroll)
  local child = CreateFrame("Frame", nil, scroll)
  child:SetSize(10, 10)
  scroll:SetScrollChild(child)
  scroll.rows = {}
  scroll.items = {}
  scroll.rowHeight = rowHeight
  scroll:SetScript("OnSizeChanged", function(self, w) child:SetWidth(w) end)
  -- the empty state (REFINEMENT R6, SL.Empty's pattern): a 32-unit glyph and one centred line of tx2 (scroll.empty is that line)
  scroll.emptyIcon = SC.Stormlight and SC.Stormlight.Glyph(scroll, "info", 32, "idle") or k.Tex(scroll, nil, "ARTWORK")
  scroll.emptyIcon:SetSize(32, 32); scroll.emptyIcon:SetPoint("TOP", scroll, "TOP", 0, -40); scroll.emptyIcon:SetAlpha(0.75); scroll.emptyIcon:Hide()
  scroll.empty = UI.Text(scroll, 13.5, "muted", false, "CENTER")
  scroll.empty:SetPoint("TOPLEFT", scroll, "TOPLEFT", 24, -84); scroll.empty:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", -24, -84)
  if scroll.empty.SetMaxLines then scroll.empty:SetMaxLines(3) end
  scroll.empty:Hide()
  local function showEmpty(self, on)
    self.empty:SetShown(on)
    if on and self.emptyIcon.SetGlyph then
      local t = tostring(self.emptyText or ""):lower()
      self.emptyIcon:SetGlyph((t:find("match") or t:find("search") or t:find("filter")) and "search" or "info")
      self.emptyIcon:SetState("idle")
    end
    self.emptyIcon:SetShown(on)
  end

  -- One row language with SL.Row (REFINEMENT R3/R5): hover = a frost lift (.05) across the row, selected = a 3-unit gold bar on the left
  -- edge over a soft gold wash (.12, .16 under the pointer). No rounded card highlight.
  local function paintRow(r)
    if r.selected == true then
      -- Gold by default; a row can ask for its own (rawget: optional field).
      local c = rawget(r, "selColor") or k.p.gold
      r.hl:SetVertexColor(c[1], c[2], c[3], 1); r.hl:SetAlpha(r.hover == true and 0.16 or 0.12); r.hl:Show(); r.mark:Show()
      r.mark:SetVertexColor(c[1], c[2], c[3], 1)
    else
      r.hl:SetVertexColor(k.p.frost[1], k.p.frost[2], k.p.frost[3], 1); r.hl:SetAlpha(0.05); r.hl:SetShown(r.hover == true); r.mark:Hide()
    end
  end

  scroll.emptyText = false
  function scroll:SetEmpty(text) self.emptyText = text or false; self.empty:SetText(text or ""); showEmpty(self, type(text) == "string" and text ~= "" and #self.items == 0) end

  function scroll:SetItems(items)
    self.items = items or {}
    local w = self:GetWidth()
    child:SetWidth(w > 0 and w or 300)
    local y = 0
    self.tops = {}
    for i, item in ipairs(self.items) do
      local row = self.rows[i]
      if not row then
        row = CreateFrame("Button", nil, child)
        row:SetHeight(rowHeight)
        -- Top-left and top-right: both anchors fix the top, so the row's
        -- height is its own (a RIGHT anchor would also pull its centre).
        row:SetPoint("TOPLEFT", 0, -(i - 1) * rowHeight)
        row:SetPoint("TOPRIGHT", child, "TOPRIGHT", 0, -(i - 1) * rowHeight)
        row.hl = k.Tex(row, "V9_WashH", "BACKGROUND", k.p.frost, -3)
        row.hl:SetAllPoints()
        row.hl:Hide()
        row.mark = k.Tex(row, nil, "BORDER", k.p.gold)
        row.mark:SetWidth(3); row.mark:SetPoint("TOPLEFT", 0, 0); row.mark:SetPoint("BOTTOMLEFT", 0, 0)
        row.mark:Hide()
        row.hover = false
        row:SetScript("OnEnter", function(r)
          r.hover = true; paintRow(r)
          if r.OnEnterRow then r:OnEnterRow() end
        end)
        row:SetScript("OnLeave", function(r)
          r.hover = false; paintRow(r)
          untip(r)
        end)
        buildRow(row)
        self.rows[i] = row
      end
      row.item = item
      row.index = i
      row:Show()
      row.rowH = nil
      updateRow(row, item, i)
      -- A row that wraps its text sets row.rowH (its own height); every row below it moves down by the difference.
      -- Lists whose rows never set it keep the fixed pitch exactly as before.
      local h = tonumber(rawget(row, "rowH"))
      h = (h and h > 0) and h or rowHeight
      self.tops[i] = y
      if h ~= rowHeight or self.variable then
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", child, "TOPLEFT", 0, -y)
        row:SetPoint("TOPRIGHT", child, "TOPRIGHT", 0, -y)
        row:SetHeight(h)
        self.variable = true
      end
      y = y + h
      paintRow(row)
    end
    for i = #self.items + 1, #self.rows do self.rows[i]:Hide() end
    child:SetHeight(math.max(1, y))
    showEmpty(self, type(self.emptyText) == "string" and self.emptyText ~= "" and #self.items == 0)
  end

  function scroll:Refresh() self:SetItems(self.items) end

  function scroll:ScrollToIndex(i)
    local top = self.tops and self.tops[math.max(1, i - 2)]
    local target = math.max(0, top or ((i - 3) * rowHeight))
    local max = self:GetVerticalScrollRange() or 0
    self:SetVerticalScroll(math.min(target, max))
  end

  return scroll
end

-- Read-only multi-line text box for exports.
function UI.TextBox(parent)
  local scroll = CreateFrame("ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
  quietScrollBar(scroll)
  local edit = CreateFrame("EditBox", nil, scroll)
  edit:SetMultiLine(true)
  edit:SetAutoFocus(false)
  setFont(edit, UI.font.body, 11.5)
  edit:SetTextColor(unpack(UI.color.text))
  edit:SetWidth(400)
  edit:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
  scroll:SetScrollChild(edit)
  scroll:SetScript("OnSizeChanged", function(_, w) edit:SetWidth(w) end)
  scroll.edit = edit
  return scroll
end

-- Make a frame draggable with a saved position.
-- Movable HUD widget. With the shared layout loaded (Layout.lua), it owns
-- position, scale, opacity, locking and context visibility.
-- opts = { group = "guide"|"combat"|"alerts"|"economy"|"pvp"|"encounter"|"tools", contextual = false }
function UI.Movable(frame, key, defaultPoint, opts)
  if SC.Layout then return SC.Layout:Register(frame, key, defaultPoint, opts) end
  frame:SetMovable(true)
  frame:EnableMouse(true)
  frame:RegisterForDrag("LeftButton")
  frame:SetClampedToScreen(true)
  frame:SetScript("OnDragStart", function(self)
    if SC.settings.lockFrames and not IsAltKeyDown() then return end
    self:StartMoving()
  end)
  frame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local p, _, rp, x, y = self:GetPoint()
    SC.db.positions[key] = { p, rp, x, y }
  end)
  local function place()
    frame:ClearAllPoints()
    local pos = SC.db.positions[key]
    if pos then
      frame:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
    else
      frame:SetPoint(unpack(defaultPoint))
    end
  end
  SC:OnReady(place)
  SC:Listen("SC_POSITIONS_RESET", place)
end

-- An ability icon: Blizzard's art cropped and rounded, on a dark backing
-- with a 1-unit rim you can tint (SetBackdropBorderColor still works).
function UI.Icon(parent, size)
  local k = K()
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(size, size)
  f.back = k.Slice(f, "IconBack", 6, "BACKGROUND", k.c.field)
  f.back:SetAllPoints()
  f.mask = f.CreateMaskTexture and f:CreateMaskTexture() or nil
  if f.mask then
    f.mask:SetTexture(k.tex("IconMask"), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    f.mask:SetPoint("TOPLEFT", 1, -1); f.mask:SetPoint("BOTTOMRIGHT", -1, 1)
  end
  f.tex = f:CreateTexture(nil, "ARTWORK")
  f.tex:SetPoint("TOPLEFT", 1, -1)
  f.tex:SetPoint("BOTTOMRIGHT", -1, 1)
  f.tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
  if f.mask and f.tex.AddMaskTexture then f.tex:AddMaskTexture(f.mask) end
  f.rim = k.Slice(f, "BoxEdge", 6, "OVERLAY", k.c.edge2)
  f.rim:SetAllPoints()
  f.cd = CreateFrame("Cooldown", nil, f, "CooldownFrameTemplate")
  f.cd:SetAllPoints(f.tex)
  if f.cd.SetSwipeTexture then f.cd:SetSwipeTexture(k.tex("IconMask")) end
  if f.cd.SetHideCountdownNumbers then f.cd:SetHideCountdownNumbers(false) end
  f.label = UI.Text(f, 10, "text", true, "CENTER")
  f.label:SetPoint("BOTTOM", f, "TOP", 0, 2)
  function f:SetBackdropBorderColor(r, g, b, a) tint(self.rim, { r, g, b }, (a or 1) * 0.9) end
  function f:SetBackdropColor(r, g, b, a) tint(self.back, { r, g, b }, a or 1) end
  return f
end

---------------------------------------------------------------------------
-- Composition pieces (docs/design/PHASE1B_COMPOSITIONS.md)
---------------------------------------------------------------------------
-- A status glyph (I_check, I_ring, I_dot, I_dash, I_bang, I_info, I_pin).
function UI.Glyph(parent, name, size, color, layer)
  local k = K()
  local t = k.Tex(parent, "I_" .. name, layer or "ARTWORK", col(color or "muted"))
  t:SetSize(size or 12, size or 12)
  function t:SetGlyph(g, c) self:SetTexture(k.tex("I_" .. g)); if c then local cc = col(c); self:SetVertexColor(cc[1], cc[2], cc[3], cc[4] or 1) end end
  return t
end

-- A raised card (hero cards, stat tiles, callouts).
function UI.Card(parent, w, h)
  return UI.Panel(parent, w, h, "slate2", 1)
end

-- A stat tile: label, value, sub-line. tile:Set(value, sub, color).
function UI.Tile(parent, label, w, h, plain)
  -- plain: no card, for a row of figures separated by rules, not boxes.
  local f
  -- (tall enough for its three lines: 8 + 13.5 + 3 + 18 + 2 + 13; a caller's smaller height left the third line below the tile)
  h = math.max(h or 58, 59)
  if plain then f = CreateFrame("Frame", nil, parent); f:SetSize(w or 140, h) else f = UI.Card(parent, w or 140, h) end
  f.label = UI.Text(f, 11.5, "dim"); f.label:SetPoint("TOPLEFT", 10, -8); f.label:SetText(label or "")
  f.label:SetWordWrap(false)
  f.value = UI.Text(f, 16, "text", true); f.value:SetPoint("TOPLEFT", f.label, "BOTTOMLEFT", 0, -3)
  f.value:SetWordWrap(false)
  f.sub = UI.Text(f, 11, "muted"); f.sub:SetPoint("TOPLEFT", f.value, "BOTTOMLEFT", 0, -2)
  f.sub:SetWordWrap(false)
  local function fit(self) local w2 = (tonumber(self:GetWidth()) or 140) - 20; self.label:SetWidth(w2); self.value:SetWidth(w2); self.sub:SetWidth(w2) end
  function f:Set(value, sub, color)
    fit(self)
    self.value:SetText(value or "")
    local c = col(color or "text"); self.value:SetTextColor(c[1], c[2], c[3])
    self.sub:SetText(sub or "")
  end
  return f
end

-- The game's class icon (character-creation art) on a texture, when the
-- client provides the coordinates. Returns false if it can't.
function UI.ClassIcon(tex, class)
  local c = CLASS_ICON_TCOORDS and class and CLASS_ICON_TCOORDS[class]
  if not c then return false end
  tex:SetTexture("Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES")
  tex:SetTexCoord(c[1] + 0.012, c[2] - 0.012, c[3] + 0.012, c[4] - 0.012)
  return true
end

-- The page bar's "More" button: a glyph that opens Stormcall's own menu.
-- entries() returns { { text, func, disabled } }, built when opened.
function UI.MoreButton(parent, entries, title)
  local k = K()
  local b = k.IconButton(parent, "more", 26, nil)
  b:SetScript("OnClick", function(self) k.Menu(self, entries(), title) end)
  b:HookScript("OnEnter", function(self) tip(self, title or "More") end)
  b:HookScript("OnLeave", function(self) untip(self) end)
  return b
end

-- Anchors with one meaning. A region anchored by an edge and a centre on
-- the same axis (TOPLEFT + RIGHT) may be sized from the centre point by the
-- client; these helpers pin both ends at the same height instead.
-- UI.Span(fs, rel, left, top, right): from rel's top-left (+left, top) to
-- its top-right (-right, top).
function UI.Span(fs, rel, left, top, right)
  fs:ClearAllPoints()
  fs:SetPoint("TOPLEFT", rel, "TOPLEFT", left or 0, top or 0)
  fs:SetPoint("TOPRIGHT", rel, "TOPRIGHT", -(right or 0), top or 0)
  return fs
end
-- UI.Below(fs, above, gap, rightOf): directly under another region, the
-- same width (or ending rightOf units further right).
function UI.Below(fs, above, gap, rightOf)
  fs:ClearAllPoints()
  fs:SetPoint("TOPLEFT", above, "BOTTOMLEFT", 0, -(gap or 0))
  fs:SetPoint("TOPRIGHT", above, "BOTTOMRIGHT", rightOf or 0, -(gap or 0))
  return fs
end
-- UI.Fill(fs, container, used, right): a single-anchored string's width is
-- what's left of its container after `used` units and a right inset.
function UI.Fill(fs, container, used, right)
  local w = tonumber(container:GetWidth()) or 0
  if w > 0 then fs:SetWidth(math.max(10, w - (used or 0) - (right or 0))) end
  return fs
end


---------------------------------------------------------------------------
-- Option controls and the responsive group flow (V5 options package)
---------------------------------------------------------------------------
-- UI.Choice: a segmented control. options = { { value, label [, tooltip] }, ... };
-- the current one is a brass-washed segment; the segments share the width in
-- proportion to their labels, so a long label is not cut. c:Update() re-reads
-- the getter (call it when the value changes elsewhere).
function UI.Choice(parent, options, width, getter, setter)
  local k = K()
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(width or 260, 26)
  -- REFINEMENT R3 segmented: text options on the field, the chosen one goldHi over a 2-unit gold underline that slides (SL.Underline);
  -- (f.bg / f.rim, the V11 well, are kept as hidden fields)
  f.bg = k.Slice(f, "V9_Plate", 6, "BACKGROUND", nil, -4); f.bg:SetAllPoints(); f.bg:Hide()
  f.rim = k.Slice(f, "V9_PlateRim", 6, "BORDER", k.p.steel); f.rim:SetAllPoints(); f.rim:Hide()
  SC.Stormlight.UnderlineSet(f)
  f.buttons = {}
  local function paintSeg(b)
    SC.Stormlight.PaintSegment(b, b.value == getter(), b.hover == true)   -- the one segment rule (SL.Segmented draws the same)
  end
  for i, o in ipairs(options) do
    local b = CreateFrame("Button", nil, f)
    b.value = o[1]
    b.on = k.Slice(b, "V9_Plate", 6, "ARTWORK"); b.on:SetAllPoints(); b.on:Hide()
    b.edge = k.Slice(b, "V9_PlateRim", 6, "OVERLAY", k.p.gold); b.edge:SetAllPoints(); b.edge:Hide()
    b.text = UI.Text(b, 12.5, "muted", true, "CENTER")
    b.text:SetPoint("LEFT", 4, 1); b.text:SetPoint("RIGHT", -4, 1)
    b.text:SetWordWrap(false)
    b.text:SetText(o[2])
    b.need = (tonumber(b.text:GetStringWidth()) or 40) + 18
    b:SetScript("OnClick", function() setter(o[1]); f:Update(true) end)
    b:SetScript("OnEnter", function(self) self.hover = true; paintSeg(self); if o[3] then tip(self, o[3]) end end)
    b:SetScript("OnLeave", function(self) self.hover = false; paintSeg(self); untip(self) end)
    f.buttons[i] = b
  end
  function f:Layout(w)
    w = w or tonumber(self:GetWidth()) or width
    self:SetWidth(w)
    local total = 0
    for _, b in ipairs(self.buttons) do total = total + b.need end
    local inner = w - 4
    local x = 2
    for i, b in ipairs(self.buttons) do
      local bw = (i == #self.buttons) and (w - 2 - x) or math.floor(inner * b.need / total + 0.5)
      b:ClearAllPoints(); b:SetPoint("TOPLEFT", self, "TOPLEFT", x, -1); b:SetSize(bw, 23)
      x = x + bw
    end
    self:Update()
  end
  function f:Update(animate)
    local cur, tb = getter(), nil
    for _, b in ipairs(self.buttons) do paintSeg(b); if b.value == cur then tb = b end end
    SC.Stormlight.Underline(self, tb, not animate)
  end
  f:Layout(width or 260)
  f:Update()
  return f
end

-- UI.Slider: a labelled slider with a value readout, a track you can click or
-- drag, and a - / + pair for exact steps. get() -> number, set(number) is
-- called with a value on the step grid inside min..max; fmt(value) -> string.
function UI.Slider(parent, width, label, min, max, step, get, set, fmt, tooltip)
  local k = K()
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(width or 240, 40)
  f.dragging, f.hover = false, false
  fmt = fmt or function(v) return string.format("%.0f%%", v * 100) end
  f.label = UI.Text(f, 12.5, "text"); f.label:SetPoint("TOPLEFT", 0, 0); f.label:SetWordWrap(false); f.label:SetText(label)
  f.read = k.Text(f, "semi", 13, "tx", "RIGHT"); f.read:SetPoint("TOPRIGHT", 0, 0)
  local function snap(v) v = min + math.floor((v - min) / step + 0.5) * step; return math.max(min, math.min(max, math.floor(v * 1000 + 0.5) / 1000)) end
  local function frac() local v = tonumber(get()) or min; return math.max(0, math.min(1, (v - min) / (max - min))) end
  f.minus = UI.Button(f, "-", 22, 18, function() set(snap((tonumber(get()) or min) - step)); f:Update() end)
  f.minus:SetPoint("BOTTOMLEFT", 0, 0)
  f.minus.tooltip = tooltip
  f.plus = UI.Button(f, "+", 22, 18, function() set(snap((tonumber(get()) or min) + step)); f:Update() end)
  f.plus:SetPoint("BOTTOMRIGHT", 0, 0)
  f.plus.tooltip = tooltip
  f.track = CreateFrame("Button", nil, f)
  f.track:SetHeight(18)
  f.track:SetPoint("BOTTOMLEFT", f.minus, "BOTTOMRIGHT", 8, 0)
  f.track:SetPoint("BOTTOMRIGHT", f.plus, "BOTTOMLEFT", -8, 0)
  -- REFINEMENT R3: a 2-unit slate track, a flat gold fill, a 12-unit knob (SL.SliderParts / SL.PaintSlider, shared with the Settings rows)
  SC.Stormlight.SliderParts(f)
  function f:Update()
    SC.Stormlight.PaintSlider(self, frac(), self.dragging == true, self.hover == true)
    self.read:SetText(fmt(tonumber(get()) or min))
  end
  local function fromCursor()
    local x = GetCursorPosition and GetCursorPosition() or 0
    local sc = f.track:GetEffectiveScale() or 1
    local l, w = f.track:GetLeft() or 0, f.track:GetWidth() or 1
    if w <= 0 then return end
    local v = snap(min + math.max(0, math.min(1, (x / sc - l) / w)) * (max - min))
    if v ~= tonumber(get()) then set(v) end
    f:Update()
  end
  f.track:SetScript("OnMouseDown", function() f.dragging = true; fromCursor() end)
  f.track:SetScript("OnMouseUp", function() f.dragging = false; f:Update() end)
  f.track:SetScript("OnUpdate", function() if f.dragging then fromCursor() end end)
  f.track:SetScript("OnEnter", function() f.hover = true; f:Update(); tip(f.track, tooltip) end)
  f.track:SetScript("OnLeave", function(self) f.hover = false; f.dragging = false; f:Update(); untip(self) end)
  f:SetScript("OnShow", function(self) self:Update() end)
  f.track:SetScript("OnSizeChanged", function() f:Update() end)
  f:Update()
  return f
end

-- UI.Flow: a page of group plates in a responsive 1 to 3 column flow, with a
-- search field and a changed-from-default mark. Nothing here owns a setting:
-- items carry the same getters and setters they always had.
--   flow = UI.Flow(page)
--   g = flow:Group(title, description [, "danger"])
--   g:Add(frame, height, label, { indent = n, changed = function() return bool end, keywords = "...", layout = function(width) end })
-- The search matches label, keywords and the group title; non-matches are
-- hidden and the flow closes up. Matches get a brass wash.
local MINCOL, GAP, PAD = 268, 14, 14
function UI.Flow(page, opts)
  opts = opts or {}
  local k = K()
  local flow = { groups = {}, query = "" }
  local top = opts.top or 50
  flow.bar = CreateFrame("Frame", nil, page)
  flow.bar:SetPoint("TOPLEFT", 16, -12); flow.bar:SetPoint("TOPRIGHT", -16, -12); flow.bar:SetHeight(28)
  flow.search = k.Field(flow.bar, "Search settings", function(t) flow:Filter(t) end)
  flow.search:SetHeight(28)
  flow.search:SetPoint("TOPLEFT", 0, 0); flow.search:SetWidth(300)
  flow.legend = CreateFrame("Frame", nil, flow.bar)
  flow.legend:SetSize(170, 28); flow.legend:SetPoint("TOPRIGHT", 0, 0)
  flow.legendDot = k.Slice(flow.legend, "Pill", 3, "ARTWORK", k.c.brass); flow.legendDot:SetSize(7, 7); flow.legendDot:SetPoint("LEFT", 0, 0)
  flow.legendText = UI.Text(flow.legend, 11.5, "dim", false, "LEFT"); flow.legendText:SetPoint("LEFT", flow.legendDot, "RIGHT", 5, 0)
  flow.legendText:SetWordWrap(false)
  flow.legendText:SetText("Changed from default")
  flow.inner = CreateFrame("Frame", nil, page)
  flow.inner:SetPoint("TOPLEFT", 0, -top); flow.inner:SetPoint("BOTTOMRIGHT", 0, 0)
  if flow.inner.SetClipsChildren then flow.inner:SetClipsChildren(true) end
  flow.inner.scClip = true   -- (read by the render checks: what scrolls out of view is clipped)
  flow.scroll = 0
  flow.track = UI.Rect(flow.inner, { 0, 0, 0 }, 0.30, "OVERLAY")
  flow.track:SetWidth(4); flow.track:Hide()
  flow.thumb = UI.Rect(flow.inner, { 0.84, 0.89, 0.93 }, 0.50, "OVERLAY")
  flow.thumb:SetWidth(4); flow.thumb:Hide()
  local function wheel(_, d) flow.scroll = flow.scroll - d * 56; flow:Relayout() end
  flow.wheel = wheel
  flow.inner:EnableMouseWheel(true); flow.inner:SetScript("OnMouseWheel", wheel)

  function flow:Group(title, desc, kind)
    local g = { items = {}, title = title, kind = kind }
    g.plate = k.Plate(self.inner, "M", nil, { shadow = true })
    -- a card, not a button: the card colours, a lit rim, the top sheen / inner highlight / foot shadow, and a gold marker at the heading
    g.plate:SetFill(k.c.cardTop, k.c.cardFoot or k.c.card); g.plate:SetEdge(k.p.steel, 0.44)
    if k.CardDepth then g.depth = k.CardDepth(g.plate, { lift = 3, sheen = 46 }) end
    if k.SectionMark then g.mark = k.SectionMark(g.plate, 0.5, -15, 20) end
    if k.CardCorners and kind ~= "danger" then g.corners = k.CardCorners(g.plate, {}) end
    g.plate:EnableMouseWheel(true); g.plate:SetScript("OnMouseWheel", wheel)
    g.head = k.Text(g.plate, "title", 18, kind == "danger" and "neg" or "tx")
    g.head:SetPoint("TOPLEFT", PAD, -12); g.head:SetText(title)
    g.desc = k.Text(g.plate, "text", 11.5, "tx3")
    g.desc:SetPoint("TOPLEFT", PAD, -33); g.desc:SetText(desc or "")
    g.rule = UI.Rect(g.plate, { 0.84, 0.89, 0.93 }, 0.08, "BORDER")
    g.rule:SetHeight(1); g.rule:SetPoint("TOPLEFT", PAD, -51); g.rule:SetPoint("TOPRIGHT", -PAD, -51)
    if kind == "danger" then g.plate:SetEdge({ 0.925, 0.541, 0.463 }, 0.42) end
    function g:Add(frame, h, label, o)
      o = o or {}
      local it = { frame = frame, h = h, h0 = h, label = label or "", indent = o.indent or 0, changed = o.changed, keywords = o.keywords or "", layout = o.layout }
      it.hl = UI.Rect(self.plate, k.c.brass, 0.10, "BACKGROUND"); it.hl:Hide()
      it.dot = k.Slice(self.plate, "Pill", 3, "ARTWORK", k.c.brass); it.dot:SetSize(7, 7); it.dot:Hide()
      if frame.EnableMouseWheel then frame:EnableMouseWheel(true); frame:SetScript("OnMouseWheel", wheel) end
      table.insert(self.items, it)
      return it
    end
    table.insert(self.groups, g)
    return g
  end

  local function matches(it, g, q)
    if q == "" then return true end
    local hay = (it.label .. " " .. it.keywords):lower()
    return hay:find(q, 1, true) ~= nil or g.title:lower():find(q, 1, true) ~= nil
  end

  function flow:Relayout()
    local W = tonumber(self.inner:GetWidth()) or 0
    if W <= 0 then W = 1000 end
    local avail = tonumber(self.inner:GetHeight()) or 0
    local side = 16
    local usable = W - side * 2
    -- A column is at least as wide as its widest row needs (a switch label shows whole), else the MINCOL a plate was designed at.
    local need = MINCOL
    for _, g in ipairs(self.groups) do
      for _, it in ipairs(g.items) do
        local nw = rawget(it.frame, "NeedWidth") and it.frame:NeedWidth()
        if nw then need = math.max(need, nw + PAD * 2 + 8 + it.indent) end
      end
    end
    need = math.min(need, usable)
    local ncol = math.max(1, math.min(3, math.floor((usable + GAP) / (need + GAP))))
    local colW = math.floor((usable - GAP * (ncol - 1)) / ncol)
    local q = self.query
    local shown, nShown, nAll = {}, 0, 0
    for _, g in ipairs(self.groups) do
      local h, any = 58, false
      g.visible = {}
      for _, it in ipairs(g.items) do
        nAll = nAll + 1
        if rawget(it.frame, "RowExtra") then it.h = it.h0 + it.frame:RowExtra(colW - PAD * 2 - 8 - it.indent) end
        if matches(it, g, q) then h = h + it.h; any = true; table.insert(g.visible, it); nShown = nShown + 1 end
      end
      g.h = h + 8
      if any then table.insert(shown, g) end
    end
    local cols = {}
    for i = 1, ncol do cols[i] = { h = 0, items = {} } end
    for _, g in ipairs(shown) do
      local c = cols[1]
      for i = 2, ncol do if cols[i].h < c.h - 1 then c = cols[i] end end
      table.insert(c.items, g); c.h = c.h + g.h + GAP
    end
    local content = 0
    for _, c in ipairs(cols) do content = math.max(content, c.h) end
    content = content + 6
    local maxScroll = (avail > 0) and math.max(0, content - avail) or 0
    self.scroll = math.max(0, math.min(self.scroll, maxScroll))
    for _, g in ipairs(self.groups) do g.plate:Hide(); for _, it in ipairs(g.items) do it.frame:Hide(); it.hl:Hide(); it.dot:Hide() end end
    for ci, c in ipairs(cols) do
      local y = 0
      local x = side + (ci - 1) * (colW + GAP)
      for _, g in ipairs(c.items) do
        g.plate:ClearAllPoints()
        g.plate:SetPoint("TOPLEFT", self.inner, "TOPLEFT", x, -(y + 4) + self.scroll)
        g.plate:SetSize(colW, g.h)
        g.plate:Show()
        g.desc:SetWidth(colW - PAD * 2); g.head:SetWidth(colW - PAD * 2)
        local iy = 56
        for _, it in ipairs(g.visible) do
          it.frame:ClearAllPoints()
          it.frame:SetPoint("TOPLEFT", g.plate, "TOPLEFT", PAD + 4 + it.indent, -iy)
          if it.layout then it.layout(colW - PAD * 2 - 8 - it.indent) end
          it.frame:Show()
          local show = it.frame.GetScript and it.frame:GetScript("OnShow")
          if show and it.frame.SetChecked then show(it.frame) end
          if q ~= "" then
            it.hl:ClearAllPoints(); it.hl:SetPoint("TOPLEFT", g.plate, "TOPLEFT", 6, -iy + 2); it.hl:SetPoint("TOPRIGHT", g.plate, "TOPRIGHT", -6, -iy + 2); it.hl:SetHeight(it.h - 2); it.hl:Show()
          end
          it.dotY = -iy - 6
          iy = iy + it.h
        end
        y = y + g.h + GAP
      end
    end
    self:Marks()
    if maxScroll > 0 and avail > 0 then
      local th = math.max(24, avail * avail / content)
      self.thumb:ClearAllPoints()
      self.thumb:SetHeight(th)
      self.thumb:SetPoint("TOPRIGHT", self.inner, "TOPRIGHT", -3, -((avail - th) * self.scroll / maxScroll))
      self.thumb:Show()
      self.track:ClearAllPoints(); self.track:SetPoint("TOPRIGHT", self.inner, "TOPRIGHT", -3, 0); self.track:SetPoint("BOTTOMRIGHT", self.inner, "BOTTOMRIGHT", -3, 0); self.track:Show()
    else self.thumb:Hide(); self.track:Hide() end
    self.search.result:SetText(q ~= "" and string.format("%d of %d", nShown, nAll) or "")
    self.info = { columns = ncol, colW = colW, content = content, avail = avail, scroll = self.scroll, maxScroll = maxScroll, shown = nShown, total = nAll }
  end

  -- The changed-from-default dots alone (a read-only comparison): cheap enough to run after every click.
  function flow:Marks()
    for _, g in ipairs(self.groups) do
      for _, it in ipairs(g.visible or {}) do
        local ch = it.changed and it.changed()
        if ch and it.dotY then it.dot:ClearAllPoints(); it.dot:SetPoint("TOPLEFT", g.plate, "TOPLEFT", 4, it.dotY); it.dot:Show() else it.dot:Hide() end
      end
    end
  end

  function flow:Filter(text)
    local t = (text or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    self.query = t
    self.scroll = 0
    self:Relayout()
  end

  function flow:Refresh() self:Relayout() end
  flow.inner:SetScript("OnSizeChanged", function() flow:Relayout() end)
  if page.HookScript then
    page:HookScript("OnSizeChanged", function() flow:Relayout() end)
    page:HookScript("OnShow", function() flow:Relayout() end)
  end
  if C_Timer and C_Timer.After then C_Timer.After(0, function() flow:Relayout() end) end
  return flow
end
