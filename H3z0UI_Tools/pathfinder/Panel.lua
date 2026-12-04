-- Journey page (V11 "Stormlight", docs/v11/ART_DIRECTION.md, target docs/v11/target/window_journey.png). The leveling guide as one route with ONE
-- focal object: the current step sits on the raised Stormlight plate (SL.Focus with the stormlight now-edge): a tracked-caps kicker (NOW · kind),
-- the step in Marcellus, one objective line (giver, zone, coordinates), the gold primary action, quiet secondaries, and a compass instrument
-- (direction and distance) at its right. Below it the route is quiet rows on the field: a type glyph, the step, one meta word, a hairline; the
-- finished steps fold into one row and the steps further ahead dim. A side column (only when it has something) carries NEAR YOU, READY TO
-- TURN IN and PARTY under tracked-caps section labels, progress as SL.Bar. The toolbar: the guide (zone) selector, Find, the guide's progress.
--
-- Nothing here moves the guide on its own. Skip step and forward clicks go through J:RequestJump (preview, explicit confirmation, undo);
-- Continue from where I am is J:FindAndShow; a click on an earlier step is a plain, undoable move. Every frame is a plain (non-secure)
-- frame; the world map is only opened out of combat. Motion (drawers, row actions, the step easing in) runs on K.Tween and stops with
-- K.motion = false; nothing pulses.
--
-- One quest model feeds every part (Quests.lua): availability states, quest levels, elite/group facts and party suitability are drawn
-- the same way here, on the step card and on the map.

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI
local J = SC.Journey

local P = {}
J.Panel = P
P.LAYOUT = "v11-journey-1"   -- read by /h3z0ui layoutcheck: which page implementation and layout version is running
local page
local viewBracket          -- "live" or a bracket id
local viewGuide            -- guide shown in the route

local function K() return SC.Kit end
local function SL() return SC.Stormlight end
-- Tracked-caps labels at 11.5 (the layout checker's floor; ART_DIRECTION's label size is 11)
local function lift(fs) local f, _, fl = fs:GetFont(); if f then fs:SetFont(f, 11.5, fl or "") end; return fs end
local function Section(parent, text) local s = SL().Section(parent, text); lift(s.label); return s end
-- Legacy colour names (verdicts, pass labels, class quest states) in kit tokens.
local TONE = { ok = "pos", gold = "cau", storm = "brass", danger = "neg" }
local function tone(name) return TONE[name] or (K().c[name] and name) or "tx2" end
local VERDICT = { turn = { "Turn in now", "pos" }, hold = { "Hold", "cau" }, dont = { "Don't skip", "brass" }, skip = { "Safe to skip", "tx3" } }

local function bracketForLevel(lvl)
  if lvl >= 60 then return "60" end
  local lo = math.floor(lvl / 10) * 10
  if lo == 0 then return "1-10" end
  return lo .. "-" .. (lo + 10)
end
---------------------------------------------------------------------------
-- Popup for export / import
---------------------------------------------------------------------------
local popup
local function showPopup(title, text, onImport)
  if not popup then
    popup = UI.Panel(UIParent, 560, 380, "slate", 0.98)
    popup:SetFrameStrata("DIALOG")
    popup:SetPoint("CENTER")
    popup:EnableMouse(true)
    popup.title = UI.Text(popup, 15, "text", true)
    popup.title:SetPoint("TOPLEFT", 14, -12)
    popup.hint = UI.Text(popup, 11.5, "muted")
    popup.hint:SetPoint("TOPLEFT", popup.title, "BOTTOMLEFT", 0, -4)
    popup.hint:SetWidth(560 - 28)
    local boxBg = UI.Panel(popup, nil, nil, "ink", 1)
    boxBg:SetPoint("TOPLEFT", 12, -56)
    boxBg:SetPoint("BOTTOMRIGHT", -12, 44)
    popup.box = UI.TextBox(boxBg)
    popup.box:SetPoint("TOPLEFT", 6, -6)
    popup.box:SetPoint("BOTTOMRIGHT", -26, 6)
    popup.close = UI.Button(popup, "Close", 80, 24, function() popup:Hide() end)
    popup.close:SetPoint("BOTTOMRIGHT", -12, 12)
    popup.action = UI.Button(popup, "Import", 90, 24, nil, "primary")
    popup.action:SetPoint("RIGHT", popup.close, "LEFT", -6, 0)
    table.insert(UISpecialFrames, "H3z0UISBGuidePopup")
    _G.H3z0UISBGuidePopup = popup
  end
  popup.title:SetText(title)
  popup.box.edit:SetText(text or "")
  if onImport then
    popup.hint:SetText("Paste guide text below. Guides are read as data only, so they can't run code.")
    popup.action:Show()
    popup.action:SetScript("OnClick", function()
      onImport(popup.box.edit:GetText())
      popup:Hide()
    end)
    popup.box.edit:SetFocus()
  else
    popup.hint:SetText("Press Ctrl+A then Ctrl+C to copy. Share it, or paste it into Import on another account.")
    popup.action:Hide()
    popup.box.edit:SetFocus()
    popup.box.edit:HighlightText()
  end
  popup:Show()
end

SC:Listen("SC_SHOW_EXPORT", function() showPopup("Recorded route", SC.Recorder:ExportText()) end)
SC:Listen("SC_SHOW_IMPORT", function() showPopup("Import a guide", "", function(t) SC.Recorder:Import(t); P:Refresh() end) end)

---------------------------------------------------------------------------

---------------------------------------------------------------------------
-- Menus: the guide chip, the overflow menu
---------------------------------------------------------------------------
local Tip = SC.Tip
local function showTip(owner, title, lines, sides)
  if not Tip then return end
  Tip.Show(owner, { title = title, lines = lines, sides = sides or { "right", "left", "top" } })
end
local function hideTip(owner) if Tip then Tip.Hide(owner) end end

local function cycleProfile()
  local order = { "questrich", "fast", "complete" }
  local cur = SC.settings.routeProfile or "questrich"
  local nextIdx = 1
  for i, id in ipairs(order) do if id == cur then nextIdx = i % #order + 1 end end
  SC.settings.routeProfile = order[nextIdx]
  SC:Print("Route profile: " .. J:Profile().label)
  J:Update()
end
local function cycleShow()
  local order = { "always", "ondemand", "off" }
  local cur = J:JourneyMode()
  local nextIdx = 1
  for i, id in ipairs(order) do if id == cur then nextIdx = i % #order + 1 end end
  J:SetJourneyMode(order[nextIdx])
  SC:Print("Guide: " .. J.journeyModes[J:JourneyMode()])
end
local function moreEntries()
  local live = J:Mode() == "live"
  -- The page is the route; the views that used to be tabs (level ranges and guides, skipped steps) and the route tools live here.
  local items = {
    { "Continue from where I am", function() J:FindAndShow(); P:Refresh() end },
    { "Guides and level ranges", function() P:SetTab("zones") end },
    { "Skipped steps and class quests", function() P:SetTab("skips") end },
    { "Route: " .. J:Profile().label .. " (click to change)", function() cycleProfile(); P:Refresh() end },
    { "Guide on screen: " .. J.journeyModes[J:JourneyMode()] .. " (click to change)", function() cycleShow(); P:Refresh() end },
    { live and "Switch to guide mode" or "Switch to live mode", function() SC:Fire("SC_TOGGLE_MODE"); P:Refresh() end },
    { SC.cdb.recording and "Stop recording" or "Record my route", function() SC.Recorder:Toggle(); P:Refresh() end },
    { "Save recording as a guide", function() SC.Recorder:SaveAsGuide(); P:Refresh() end },
    { "Import a guide", function() SC:Fire("SC_SHOW_IMPORT") end },
    { "Export recorded route", function() SC:Fire("SC_SHOW_EXPORT") end },
    { (SC.settings.journeyMap and "Hide" or "Show") .. " quests on the world map (prototype)", function() SC.settings.journeyMap = not SC.settings.journeyMap; if J.Map then J.Map:Update() end end },
  }
  -- WoW: Forever: the trip printed in chat (off by default)
  if J.Trip then
    items[#items + 1] = { "Trip in chat: " .. (SC.settings.tripChatShow and "on" or "off") .. " (click to change)", function() SC.settings.tripChatShow = not SC.settings.tripChatShow; P:Refresh() end }
  end
  return items
end

local function guideItems()
  local fit, other = J:GuidesInBracket(viewBracket)
  return fit, other
end

-- The guide chip's menu: this range's guides, then other start zones, live mode, and every level range.
local guideMenu
function guideMenu(owner)
  local fit, other = guideItems()
  local e = {}
  local active = J:Active()
  local function add(g)
    local conf = J:Confidence(g)
    local word = conf[1]:sub(1, 1) .. conf[1]:sub(2):lower()
    table.insert(e, { (g == active and "• " or "") .. (g.title or g.id) .. "  " .. K().col(K().c.tx3, (g.levels or "") .. " · " .. word),
      function() viewGuide = g; P:SetTab("now") end })
  end
  for _, g in ipairs(fit) do add(g) end
  -- Starts for other races and factions are out of the way until asked for.
  if #other > 0 then
    if P.showOthers then
      table.insert(e, { "Other start zones", nil, true })
      for _, g in ipairs(other) do add(g) end
    else
      table.insert(e, { "Show other start zones (" .. #other .. ")", function() P.showOthers = true; guideMenu(owner) end })
    end
  end
  if #e == 0 then table.insert(e, { "No guides for levels " .. tostring(viewBracket), nil, true }) end
  table.insert(e, { "Live mode: quests in your log by distance", function() viewBracket = "live"; P:SetTab("now") end })
  table.insert(e, { "All level ranges and guides", function() P:SetTab("zones") end })
  K().Menu(owner, e, "Guides for levels " .. tostring(viewBracket))
end

---------------------------------------------------------------------------
-- Small pieces
---------------------------------------------------------------------------
-- One line of text that ends in "..." instead of being cut: the full text is kept for the row's tooltip.
local function ellipsize(fs, text, w)
  fs:SetText(text or "")
  if not text or text == "" or w < 20 then return end
  if (tonumber(fs:GetStringWidth()) or 0) <= w * 0.97 then return end
  local plain = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
  local lo, hi = 1, #plain
  while lo < hi do
    local mid = math.ceil((lo + hi) / 2)
    fs:SetText(plain:sub(1, mid) .. "...")
    if (tonumber(fs:GetStringWidth()) or 0) <= w * 0.97 then lo = mid else hi = mid - 1 end
  end
  fs:SetText(plain:sub(1, lo):gsub("%s+$", "") .. "...")
end

-- Objective progress as K.Cells (2 to 12 things to get, one cell each) or a thin gold gauge; gold while you work on it, green when done.
local function Gauge(parent, w, h)
  local k = K()
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(w or 120, h or 4)
  f.sets = {}
  f.track = k.Tex(f, nil, "BACKGROUND", { 1, 1, 1, 0.09 }); f.track:SetAllPoints()
  f.fill = k.Tex(f, nil, "ARTWORK", k.c.brass); f.fill:SetPoint("TOPLEFT"); f.fill:SetPoint("BOTTOMLEFT"); f.fill:SetWidth(0.01)
  function f:Set(have, need, done)
    have, need = tonumber(have) or 0, tonumber(need) or 0
    local W, H = tonumber(self:GetWidth()) or 120, tonumber(self:GetHeight()) or 4
    local tn = done and k.c.pos or k.c.brass
    local cells = need >= 2 and need <= 12 and (W - 2.5 * (need - 1)) / need >= 5
    for _, c in pairs(self.sets) do c:Hide() end
    self.track:SetShown(not cells); self.fill:SetShown(not cells and need > 0 and have > 0)
    if cells then
      local key = need .. "/" .. math.floor(W + 0.5) .. "/" .. H
      local c = self.sets[key]
      if not c then c = k.Cells(self, W, H, need, 2.5); c:SetPoint("TOPLEFT", 0, 0); self.sets[key] = c end
      c:Show(); c:Set(math.min(have, need), nil, tn)
    else
      self.fill:SetVertexColor(tn[1], tn[2], tn[3], 1)
      self.fill:SetWidth(math.max(0.01, W * (need > 0 and math.min(1, have / need) or 0)))
    end
  end
  return f
end

-- Tracked small capitals (the kicker face), or bold capitals when the tracked font is not loaded.
local function caps(parent, size, color, justify)
  local CS = SC.CharStyle
  local fs = (CS and CS.Text) and CS.Text(parent, "caps", size, color, justify or "LEFT") or K().Text(parent, "bold", size, color, justify or "LEFT")
  return UI.Soft(fs)
end

local COMPASS = { "north", "north-east", "east", "south-east", "south", "south-west", "west", "north-west" }
local function direction(pm, x, y)
  local d, b = U.DistanceTo(pm, x, y)
  if not d then return nil end
  if d < 60 then return "around you" end
  local i = math.floor(((b or 0) % (2 * math.pi)) / (math.pi / 4) + 0.5) % 8 + 1
  return string.format("%d yd %s", math.floor(d / 10 + 0.5) * 10, COMPASS[i])
end

-- The kinds of step, as the route draws them: the game's own quest marks for quests (gold ! and ?), Stormcall glyphs for the rest.
local KIND = {
  accept = { mark = "!", label = "Accept quest" }, turnin = { mark = "?", label = "Turn in" },
  complete = { tex = "I_ring", label = "Objective" }, train = { tex = "N_combat", label = "Train" },
  fly = { tex = "Arrow", rot = -math.pi / 4, label = "Flight" }, hearth = { tex = "I_keep", label = "Hearthstone" },
  home = { tex = "I_pin", label = "Set hearthstone" }, dungeon = { tex = "N_encounters", label = "Dungeon" },
  level = { tex = "I_up", label = "Level up" }, zone = { tex = "N_atlas", label = "Travel" }, ["goto"] = { tex = "N_atlas", label = "Travel" },
  wait = { tex = "I_dot", label = "Wait" },
}
local KIND_DEFAULT = { tex = "I_dot", label = "Step" }
local function kindOf(kind) return KIND[kind or ""] or KIND_DEFAULT end

---------------------------------------------------------------------------
-- The step's type glyph (V11: no discs, no line). One glyph per kind, tinted by state: the game's own quest marks for quests (gold ! and ?),
-- a kill / objective cross (neg), a travel arrow (stormlight), Stormcall glyphs for the rest; a finished step is a green check, a skipped one
-- a dash. Looks: cur, done, summary (the folded finished steps), soon / later (ahead), skip, attention (blocked), stop (end of the guide).
---------------------------------------------------------------------------
local RAIL_X, TEXT_X = 20, 46     -- the glyph's centre and the text column of a route row
local GLYPH = {
  complete = { tex = "I_close", col = "neg", size = 11 }, ["goto"] = { tex = "Arrow", rot = -math.pi / 2, col = "storm", size = 13 },
  zone = { tex = "Arrow", rot = -math.pi / 2, col = "storm", size = 13 }, fly = { tex = "Arrow", rot = -math.pi / 4, col = "storm", size = 13 },
}
local function Node(parent)
  local k = K()
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(22, 22)
  n.icon = k.Tex(n, nil, "OVERLAY"); n.icon:SetPoint("CENTER")
  n.mark = k.Text(n, "bold", 15, "tx", "CENTER"); n.mark:SetPoint("CENTER", 0, 0.5); n.mark:SetShadowOffset(1, -1)
  function n:Paint(look, kind)
    local C = SL().c
    self.icon:Hide(); self.mark:SetText("")
    if self.icon.SetRotation then self.icon:SetRotation(0) end
    local dim = look == "later" or look == "skip" or look == "stop"
    local function glyph(tex, col, size, rot)
      self.icon:SetTexture(k.tex(tex)); self.icon:SetSize(size, size)
      if rot and self.icon.SetRotation then self.icon:SetRotation(rot) end
      self.icon:SetVertexColor(col[1], col[2], col[3], 1); self.icon:Show()
    end
    if look == "done" or look == "summary" then glyph("I_check", C.pos, 12)
    elseif look == "skip" then glyph("I_dash", C.tx3, 11)
    elseif look == "stop" then glyph("I_dot", C.tx3, 8)
    elseif look == "attention" then k.SetFont(self.mark, "bold", 15); self.mark:SetText("!"); self.mark:SetTextColor(C.warn[1], C.warn[2], C.warn[3])
    else
      local kd = kindOf(kind)
      if kd.mark then
        local c = dim and k.Mix(C.gold, C.ink1, 0.15) or C.goldHi
        k.SetFont(self.mark, "bold", 15); self.mark:SetText(kd.mark); self.mark:SetTextColor(c[1], c[2], c[3])
      else
        local g = GLYPH[kind or ""]
        if g then glyph(g.tex, C[g.col] or C.tx2, g.size, g.rot)
        else glyph(kd.tex, dim and C.tx3 or C.tx2, 14, kd.rot) end
      end
    end
  end
  return n
end

-- A quiet icon button (the row actions): the kit's IconButton on a chamfer-S raised ground that only appears on hover, with a tooltip.
local function IconBtn(parent, glyph, tip, fn, size)
  local k = K()
  local b = k.IconButton(parent, glyph, size or 30, fn)
  b.tipText = tip
  b:HookScript("OnEnter", function(self) if Tip and self.tipText then Tip.Label(self, self.tipText, "top") end end)
  b:HookScript("OnLeave", function(self) hideTip(self) end)
  return b
end

-- A text link (stormlight by default), optionally with a chevron that turns when its drawer opens.
local function Link(parent, text, color, fn, chev, size)
  local k = K()
  local c = color or SL().c.storm
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(24)
  b.text = UI.Soft(k.Text(b, "text", size or 14, c, "LEFT")); b.text:SetPoint("LEFT", 0, 0)
  if chev then b.chev = k.Tex(b, "I_expand", "ARTWORK", c); b.chev:SetSize(10, 10); b.chev:SetPoint("LEFT", b.text, "RIGHT", 6, -0.5) end
  local function paint(hv)
    local t = hv and k.Mix(c, { 1, 1, 1 }, 0.35) or c
    b.text:SetTextColor(t[1], t[2], t[3])
    if b.chev then b.chev:SetVertexColor(t[1], t[2], t[3], 1) end
  end
  function b:SetLabel(t) self.text:SetText(t); self:SetWidth(math.floor((tonumber(self.text:GetStringWidth()) or 60) + (self.chev and 18 or 2) + 0.5)) end
  function b:SetOpen(on) self.isOpen = on and true or false; if self.chev then self.chev:SetTexture(k.tex(on and "I_collapse" or "I_expand")) end end
  b:SetScript("OnEnter", function(self) paint(true); if Tip and self.tipText then Tip.Label(self, self.tipText, "top") end end)
  b:SetScript("OnLeave", function(self) paint(false); hideTip(self) end)
  b:SetScript("OnClick", fn)
  b:SetLabel(text or "")
  return b
end

-- Buttons (ART_DIRECTION section 5, chamfer S): the shared Stormlight button (SL.Button: primary gold / secondary ink / quiet word; same API as
-- the local copy it replaced: b.text, b:SetLabel, b:SetEnabled, b:Force, b.tipText).
local function Btn(parent, kind, label, fn, h) return SL().Button(parent, kind, label, fn, h) end

-- A chip (chamfer S): an ink ground and a hairline rim that warms on hover (the guide selector, the toolbar chips, the hand-in and recovery
-- lines on a narrow route). b.quiet: no ground, rim only; b.strong: the accent carries more weight; b.on: open.
local function Pill(parent, h, accent)
  local k = K()
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(h or 30)
  b.bg = k.Slice(b, "CutS", 9, "BACKGROUND", nil, -2); b.bg:SetAllPoints()
  b.rim = k.Slice(b, "CutSEdge", 9, "BORDER", nil, -1); b.rim:SetAllPoints()
  b.accent = accent or k.p.steel
  b.hv = 0
  function b:Paint()
    local C = SL().c
    local a, hv = self.accent, self.hv or 0
    local lo, hi = k.Mix(C.ink3, C.ink4, 0.2 * hv), k.Mix(C.ink4, C.mist, 0.5 * hv)
    if self.on or self.strong then lo, hi = k.Mix(lo, a, 0.10), k.Mix(hi, a, 0.12) end
    k.SetGradient(self.bg, lo, hi)
    self.bg:SetAlpha(self.quiet and 0.0 or 1)
    local rc = (self.on or self.strong) and a or k.Mix(C.slate, C.frost, hv)
    self.rim:SetVertexColor(rc[1], rc[2], rc[3], 1)
    self.rim:SetAlpha(self.on and 0.80 or (self.strong and 0.55 or (0.22 + 0.25 * hv)))
  end
  b:SetScript("OnEnter", function(self)
    k.Tween(self, "h", 1, 0.08, function(v) self.hv = v; self:Paint() end)
    if self.OnTip then self:OnTip() elseif Tip and self.tipText then Tip.Label(self, self.tipText, "bottom") end
  end)
  b:SetScript("OnLeave", function(self) k.Tween(self, "h", 0, 0.12, function(v) self.hv = v; self:Paint() end); hideTip(self) end)
  b:Paint()
  return b
end

-- A drawer: a clipping frame whose height eases open and shut (K.Tween); the route lays itself out again on every step of the ease.
local function Drawer(parent)
  local d = CreateFrame("Frame", nil, parent)
  d.scClip = true
  if d.SetClipsChildren then d:SetClipsChildren(true) end
  d.body = CreateFrame("Frame", nil, d); d.body:SetPoint("TOPLEFT", 0, 0); d.body:SetPoint("TOPRIGHT", 0, 0)
  d.full, d.cur, d.open = 0, 0, false
  d:Hide()
  function d:SetOpen(on, instant)
    self.open = on and true or false
    local to = self.open and self.full or 0
    if instant then K().Settle(self, "h", to, function(v) self.cur = v end); if P.Relayout then P.Relayout() end
    else K().Tween(self, "h", to, 0.18, function(v) self.cur = v; if P.Relayout then P.Relayout() end end) end
  end
  function d:SetFull(h)
    self.full = h
    self.body:SetHeight(math.max(1, h))
    if self.open then K().Settle(self, "h", h, function(v) self.cur = v end) end
  end
  return d
end

---------------------------------------------------------------------------
-- State shared by the views
---------------------------------------------------------------------------
local bar, R, hero, near, party, plan, hand = {}, { rows = {}, doneRows = {} }, {}, {}, {}, {}, {}
local frames = {}
local zones, skips = {}, {}
P.tab = "now"
local MORE_STEP = 12          -- rows "+ N more" adds per click
local SIDE_W, SIDE_GAP, ROUTE_MAX = 280, 32, 760
local PAD = 24               -- the page's left and right margin (the toolbar and the content share it)

---------------------------------------------------------------------------
-- The toolbar: the guide (zone) selector, Find, then from the right: overflow, the guide's progress, and the chips (skipped, recording, and
-- Near you / Party when the side column has no room).
---------------------------------------------------------------------------
local function buildBar(p)
  local k = K()
  local C = SL().c
  local f = CreateFrame("Frame", nil, p)
  f:SetPoint("TOPLEFT", PAD, -10); f:SetPoint("TOPRIGHT", -PAD, -10); f:SetHeight(34)
  local b = Pill(f, 34)
  b:SetPoint("LEFT", 0, 0)
  b.title = UI.Soft(k.Text(b, "semi", 14.5, "tx", "LEFT")); b.title:SetPoint("LEFT", 14, 0)
  b.meta = UI.Soft(k.Text(b, "text", 13, "tx3", "LEFT")); b.meta:SetPoint("LEFT", b.title, "RIGHT", 8, -0.5)
  b.chev = k.Tex(b, "I_expand", "OVERLAY", C.tx3); b.chev:SetSize(10, 10); b.chev:SetPoint("RIGHT", -12, 0)
  b.text = b.title   -- the old field name: tests and the renderer read the guide's name from it
  b:SetScript("OnClick", function(self) guideMenu(self) end)
  b.OnTip = function(self) showTip(self, self.title:GetText() or "", { { self.full or "", nil, 0.8, 0.85, 0.9 }, { "Click to choose another guide, a level range or live mode.", nil, 0.60, 0.66, 0.76 } }, { "bottom", "top" }) end
  bar.route = b
  bar.find = k.Field(f, "Find a step or quest", function(t) P.find = (t or ""):lower():gsub("^%s+", ""):gsub("%s+$", ""); if P.find == "" then P.find = nil end; P:RefreshRoute() end)
  bar.find:SetHeight(34)
  do
    -- V11 well (chamfer S, void, inner shadow at the top) in place of the kit's rounded field; the kit's focus / text rim logic still tints .edge
    local e = bar.find
    e.bg:SetTexture(k.tex("CutS")); if e.bg.SetTextureSliceMargins then e.bg:SetTextureSliceMargins(9, 9, 9, 9) end
    k.SetGradient(e.bg, C.void, k.Mix(C.void, C.ink1, 0.5))
    e.edge:SetTexture(k.tex("CutSEdge")); if e.edge.SetTextureSliceMargins then e.edge:SetTextureSliceMargins(9, 9, 9, 9) end
    e.shade:Hide()
    e.inner = SL().Hairline(e, 0.55, "BORDER"); e.inner:SetVertexColor(0, 0, 0, 1); e.inner:SetPoint("TOPLEFT", 6, -1); e.inner:SetPoint("TOPRIGHT", -1, -1)
  end
  bar.more = UI.MoreButton(f, moreEntries, "Route tools: guides, skipped steps, record, import, export, live mode"); bar.more:SetPoint("RIGHT", 0, 0)
  -- the guide's progress: its name, the percentage, a stormlight bar
  bar.prog = CreateFrame("Frame", nil, f); bar.prog:SetHeight(20)
  bar.prog.zone = UI.Soft(k.Text(bar.prog, "text", 13.5, "tx3", "LEFT")); bar.prog.zone:SetPoint("LEFT", 0, 0)
  bar.prog.pct = UI.Soft(k.Text(bar.prog, "semi", 13.5, "tx", "LEFT")); bar.prog.pct:SetPoint("LEFT", bar.prog.zone, "RIGHT", 8, 0)
  bar.prog.bar = SL().Bar(bar.prog, 5, "storm"); bar.prog.bar:SetPoint("RIGHT", 0, 0); bar.prog.bar:SetWidth(150)
  bar.prog:EnableMouse(true)
  bar.prog:SetScript("OnEnter", function(self) if self.tipLines then showTip(self, self.tipTitle or "", self.tipLines, { "bottom", "left" }) end end)
  bar.prog:SetScript("OnLeave", function(self) hideTip(self) end)
  bar.prog:Hide()
  bar.rec = k.Tag(f, "small"); bar.rec:Hide()
  bar.skipped = Pill(f, 30, C.slate)
  bar.skipped.text = UI.Soft(k.Text(bar.skipped, "semi", 13, "tx2", "CENTER")); bar.skipped.text:SetPoint("CENTER", 0, 0)
  bar.skipped:SetScript("OnClick", function() P:SetTab("skips") end)
  bar.skipped.tipText = "Skipped and passed steps, and the class quests the guide never skips. Click to review or put them back."
  bar.skipped:Hide()
  -- When the side column has no room: Near you and Party become chips here (their lists in the tooltip).
  bar.near = Pill(f, 30, C.storm); bar.near.text = UI.Soft(k.Text(bar.near, "semi", 13, "tx2", "CENTER")); bar.near.text:SetPoint("CENTER", 0, 0); bar.near:Hide()
  bar.near:SetScript("OnClick", function() if near.mapFn then near.mapFn() end end)
  bar.near.OnTip = function(self) if near.tipLines then showTip(self, "Near you", near.tipLines, { "bottom", "left" }) end end
  bar.party = Pill(f, 30, C.slate); bar.party.text = UI.Soft(k.Text(bar.party, "semi", 13, "tx2", "CENTER")); bar.party.text:SetPoint("CENTER", 0, 0); bar.party:Hide()
  bar.party.OnTip = function(self) if party.tipLines then showTip(self, "Party", party.tipLines, { "bottom", "left" }) end end
  bar.frame = f
end

local function sizePill(pill, w) pill:SetWidth(math.floor((tonumber(pill.text:GetStringWidth()) or 60) + (w or 28) + 0.5)) end

-- Right to left: overflow, the progress (when there is room for it), the chips; the guide selector and Find share what is left (Find never
-- under 150). Every width here is measured from the FULL texts, so repeated passes give the same result (V10 hotfix).
local function fitBar()
  local k = K()
  local pw = tonumber(bar.frame:GetWidth()) or 0
  if pw < 300 then pw = 860 end
  local x = 26 + 14
  -- the progress sits over the side column when there is one (its right edge on the column's), else just left of the overflow
  local pr = bar.prog
  if pr.want then
    local zw = (tonumber(pr.zone:GetStringWidth()) or 60) + 8 + (tonumber(pr.pct:GetStringWidth()) or 30) + 14
    local bw = math.max(80, math.min(150, pw * 0.14))
    local need = zw + bw
    if pw - x - need >= 520 then
      pr:SetWidth(need); pr.bar:SetWidth(bw)
      pr:ClearAllPoints(); pr:SetPoint("RIGHT", bar.frame, "RIGHT", -x, 0); pr:Show()
      x = x + need + 20
    else pr:Hide() end
  else pr:Hide() end
  local right = {}
  for _, c in ipairs({ bar.party, bar.near, bar.rec, bar.skipped }) do if c:IsShown() then right[#right + 1] = c end end
  for _, c in ipairs(right) do
    c:ClearAllPoints(); c:SetPoint("RIGHT", bar.frame, "RIGHT", -x, 0)
    x = x + (tonumber(c:GetWidth()) or 80) + 8
  end
  local b = bar.route
  -- Measure the FULL title, never the shortened one left by the previous pass: measuring the "..." text made every other pass
  -- size for a shorter title, so the level and Find flipped back and forth each time the page laid out (seen live in V10).
  b.titleFull = b.titleFull or b.title:GetText() or ""
  b.title:SetWidth(0); b.title:SetText(b.titleFull); b.meta:SetShown(true)
  local nat = tonumber(b.title:GetStringWidth()) or 80
  local metaW = tonumber(b.meta:GetStringWidth()) or 60
  local want = 14 + nat + 8 + metaW + 32
  local avail = pw - x - 12
  local findW = math.max(150, math.min(350, avail - math.min(want, 300) - 14))
  local w = math.max(120, math.min(want, avail - findW - 14))
  b:SetWidth(w)
  local showMeta = w >= 14 + math.min(nat, 60) + 8 + metaW + 32
  b.meta:SetShown(showMeta)
  local tw = math.max(40, w - 14 - 32 - (showMeta and (metaW + 8) or 0))
  b.title:SetWidth(tw + 4)
  if nat > tw + 1 then ellipsize(b.title, b.titleFull, tw + 4) end
  bar.find:ClearAllPoints(); bar.find:SetPoint("LEFT", b, "RIGHT", 12, 0); bar.find:SetWidth(math.max(120, math.min(findW, avail - w - 12)))
end

---------------------------------------------------------------------------
-- The current step: the ONE focal object of the page (SL.Focus: the raised ink plate, a quiet atmosphere, the stormlight rim and now-edge).
-- Kicker (NOW · kind), the title in Marcellus, the objective line (giver, zone, coordinates), the quest's objectives, the gold primary
-- action, quiet secondaries and links, and at the right the compass instrument (direction and distance). Why this step opens inside the
-- plate. Under the plate: the recovery line (ahead of the guide, missed steps) and, when the side column has no room, the hand-in line
-- and its list.
---------------------------------------------------------------------------
local TITLE_SIZE, TITLE_LH = 38, 44
local DIST_BIG = 28
local HX = 30          -- the plate's text column
-- The compass and the figure under it scale with the room the route has, never past their full size. med = the arrow glyph, big = the
-- distance figure, lane = the figure's lane, ring = the compass ring.
function J.HeroMetrics(W)
  local w = tonumber(W) or 640
  local arrow = math.max(28, math.min(42, math.floor(w * 0.055)))
  local ring = math.max(72, math.min(120, math.floor(w * 0.155)))
  return { med = arrow, big = math.max(20, math.min(DIST_BIG, math.floor(arrow * 0.70 + 0.5))), lane = math.max(110, math.min(150, math.floor(w * 0.2))), ring = ring }
end

-- The distance: the figure in the display face with its unit beside it ("51" "yd"); words ("Other zone") in the body face. The figure steps
-- down until it fits its lane.
local function setDist(text)
  local k = K()
  local fs, unit = hero.dist, hero.distUnit
  text = text or ""
  local n = text:match("^(%d+) yd$")
  local big = hero.distBig or DIST_BIG
  if n then
    unit:SetText("yd")
    if hero.distRole ~= "title" or hero.distSize ~= big then hero.distRole, hero.distSize = "title", big; k.SetFont(fs, "title", big) end
    fs:SetText(n)
  else
    unit:SetText("")
    if hero.distRole ~= "text" then hero.distRole, hero.distSize = "text", 14; k.SetFont(fs, "text", 14) end
    fs:SetText(text)
  end
  local lane = (tonumber(hero.distLane) or 140) - (n and ((tonumber(unit:GetStringWidth()) or 14) + 4) or 0)
  local sz = hero.distSize
  while sz > 14 and (tonumber(fs:GetStringWidth()) or 0) > lane do
    sz = sz - 4; hero.distSize = sz; k.SetFont(fs, n and "title" or "text", sz); fs:SetText(n or text)
  end
  -- centre the figure and its unit as one group under the compass
  local fw, uw = tonumber(fs:GetStringWidth()) or 0, n and ((tonumber(unit:GetStringWidth()) or 0) + 4) or 0
  fs:ClearAllPoints(); fs:SetPoint("BOTTOMLEFT", hero.distAnchor, "BOTTOM", -(fw + uw) / 2, 0); fs:SetWidth(fw + 2)
  unit:ClearAllPoints(); unit:SetPoint("BOTTOMLEFT", fs, "BOTTOMRIGHT", 3, 3.5)   -- on the figure's baseline (checked by render, 2026-11-15)
end

-- The compass instrument: the shared Stormlight compass (SL.Compass); the rotation runs on the page's OnUpdate (not a protected frame).
local function Compass(parent) return SL().Compass(parent) end
local Pointer = Compass

-- One objective of the quest you are on: the objective, a stormlight bar (green when done), the count.
local function objRow(parent)
  local k = K()
  local o = CreateFrame("Frame", nil, parent)
  o:SetHeight(24)
  o.count = UI.Soft(k.Text(o, "semi", 13.5, "tx2", "RIGHT")); o.count:SetPoint("RIGHT", 0, 1); o.count:SetWidth(44)
  o.prog = SL().Bar(o, 4, "storm"); o.prog:SetPoint("RIGHT", o, "RIGHT", -52, 0); o.prog:SetWidth(120)
  o.text = UI.Soft(k.Text(o, "text", 14, "tx", "LEFT")); o.text:SetPoint("LEFT", 0, 1)
  return o
end

-- One ready hand-in: the turn-in mark in a void slot, the quest, what it is worth (or Held); click to hold it.
local function handinRow(parent)
  local k = K()
  local C = SL().c
  local r = CreateFrame("Button", nil, parent)
  r:SetHeight(36)
  r.wash = k.Tex(r, nil, "BACKGROUND", C.ink4, -4); r.wash:SetAllPoints(); r.wash:SetAlpha(0)
  r.slot = k.Slice(r, "CutS", 9, "BORDER", C.void, -2); r.slot:SetSize(28, 28); r.slot:SetPoint("LEFT", 0, 0)
  r.slotRim = k.Slice(r, "CutSEdge", 9, "BORDER", C.slate, -1); r.slotRim:SetAllPoints(r.slot); k.DesignAlpha(r.slotRim, 0.30)
  r.qmark = { glyph = k.Text(r, "bold", 15, C.goldHi, "CENTER") }
  r.qmark.glyph:SetPoint("CENTER", r.slot, "CENTER", 0, 0.5)
  function r.qmark:Set(g, dim)
    self.glyph:SetText(g or "?")
    local c = dim and C.tx3 or C.goldHi
    self.glyph:SetTextColor(c[1], c[2], c[3])
    K().Recolour(r.slotRim, dim and C.mist or C.slate)
  end
  r.title = UI.Soft(k.Text(r, "semi", 14, "tx", "LEFT")); r.title:SetPoint("LEFT", 40, 0)
  r.value = UI.Soft(k.Text(r, "text", 13, "tx3", "RIGHT")); r.value:SetPoint("RIGHT", -6, 0)
  r:SetScript("OnEnter", function(self)
    k.Tween(self, "w", 0.35, 0.08, function(v) self.wash:SetAlpha(v) end)
    local it = self.item
    if not it then return end
    local how = it.kind == "quest" and (J:IsHeld(it.title, it.qid) and "Held: never turned in automatically. Click to release it." or "Click to hold it: held quests are never turned in automatically.") or nil
    showTip(self, it.title, { it.detail and { it.detail, nil, 0.8, 0.85, 0.9 } or nil, how and { how, nil, 0.60, 0.66, 0.76 } or nil }, { "right", "left" })
  end)
  r:SetScript("OnLeave", function(self) k.Tween(self, "w", 0, 0.12, function(v) self.wash:SetAlpha(v) end); hideTip(self) end)
  r:SetScript("OnClick", function(self)
    local it = self.item
    if it and it.kind == "quest" then
      if J:IsHeld(it.title, it.qid) then J:SetHold(it.title, nil, it.qid) else J:SetHold(it.title, "Held by you", it.qid) end
      P:Refresh()
    end
  end)
  return r
end

local function heroRelayout() if P.Relayout then P.Relayout() end end

-- A status line under the plate (hand-ins on a narrow route, the recovery line): a glyph, the words, an optional chevron. No ground until hovered.
local function StatusLine(parent, glyphCol)
  local k = K()
  local C = SL().c
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(28)
  b.wash = k.Tex(b, nil, "BACKGROUND", C.ink4, -4); b.wash:SetAllPoints(); b.wash:SetAlpha(0)
  b.glyph = k.Text(b, "bold", 15, glyphCol or C.warn, "CENTER"); b.glyph:SetPoint("CENTER", b, "LEFT", 14, 0.5)
  b.text = UI.Soft(k.Text(b, "text", 14, "tx2", "LEFT")); b.text:SetPoint("LEFT", 40, 0)
  b.chev = k.Tex(b, "I_expand", "OVERLAY", C.tx3); b.chev:SetSize(10, 10); b.chev:SetPoint("LEFT", b.text, "RIGHT", 8, -0.5); b.chev:Hide()
  b:SetScript("OnEnter", function(self) k.Tween(self, "w", 0.30, 0.08, function(v) self.wash:SetAlpha(v) end); if self.OnTip then self:OnTip() end end)
  b:SetScript("OnLeave", function(self) k.Tween(self, "w", 0, 0.12, function(v) self.wash:SetAlpha(v) end); hideTip(self) end)
  function b:Paint() end
  function b:Fit() self:SetWidth(math.floor(40 + (tonumber(self.text:GetStringWidth()) or 120) + (self.chev:IsShown() and 26 or 12) + 0.5)) end
  return b
end

local function buildHero(c)
  local k = K()
  local C = SL().c
  local f = CreateFrame("Frame", nil, c)
  f:SetSize(600, 200)
  hero.f = f
  -- the plate: the one raised object on the page
  local pl = CreateFrame("Frame", nil, f)
  pl:SetPoint("TOPLEFT", 0, 0); pl:SetPoint("TOPRIGHT", 0, 0); pl:SetHeight(200)
  hero.plate = pl
  hero.sl = SL().Focus(pl, { atmosphere = 0.26, rim = 0.30 })
  hero.node = Node(pl); hero.node:Hide()   -- (V10's node on the line; the now-edge carries "current" now)
  hero.kick = SL().Label(pl, "", C.storm, 11.5); hero.kick:SetWordWrap(false)
  hero.title = k.Lines(pl, "title", TITLE_SIZE, C.tx1, 420, 2, 2, "journey.hero.title")
  hero.title.afterBreak = heroRelayout
  hero.place = UI.Soft(k.Text(pl, "text", 15, "tx2", "LEFT")); hero.place:SetWordWrap(false)
  hero.note = UI.Soft(k.Text(pl, "text", 14, "tx3", "LEFT")); hero.note:SetWordWrap(true); hero.note:SetJustifyV("TOP")
  hero.objs = {}
  for i = 1, 3 do hero.objs[i] = objRow(pl) end
  -- the compass and the distance under it
  hero.ptr = Pointer(pl)
  hero.distAnchor = CreateFrame("Frame", nil, pl); hero.distAnchor:SetSize(2, 2)
  hero.dist = UI.Soft(k.Text(pl, "title", DIST_BIG, C.tx1, "LEFT")); hero.dist:SetHeight(34); hero.distSize = DIST_BIG; hero.distRole = "title"
  hero.distUnit = UI.Soft(k.Text(pl, "text", 13, "tx3", "LEFT"))
  hero.distSmall = UI.Soft(k.Text(pl, "semi", 13.5, C.tx1, "RIGHT"))
  -- the one primary action (its label and job change with the step) and the quiet secondaries
  hero.action = Btn(pl, "primary", "Continue from where I am")
  hero.icons = {
    map = Btn(pl, "secondary", "Map", function() P.ShowOnMap() end),
    skip = Btn(pl, "secondary", "Skip", function() P:SkipStep() end),
    resume = Btn(pl, "secondary", "Catch up", function() J:FindAndShow(); P:Refresh() end),
    -- (preview of another guide) back to the guide you are following
    back = Btn(pl, "secondary", "Back to my route", function() P:BackToRoute() end),
  }
  hero.icons.back.tipText = "Leave this preview and show the guide you are following, at your step."
  hero.icons.map.tipText = "Show on map: pins this step and starts the in-world marker. Shift-click also opens the world map."
  hero.icons.skip.tipText = "Skip step: moves the guide past this step. Anything you would leave behind (class quests, hand-ins, the trainer) is shown first and nothing moves until you confirm. One click undoes it."
  hero.icons.resume.tipText = "Continue from where I am: reads your level, zone, quest log and every quest you have turned in, then moves to the first step you still need. Nothing is marked done that you have not done; your skips and holds are kept."
  hero.iconLbl = {}   -- (V10: words beside the glyphs; the V11 secondaries carry their word)
  hero.why = Link(pl, "Why this step?", C.storm, function(self)
    hero.whyD:SetOpen(not hero.whyD.open); self:SetOpen(hero.whyD.open)
    P.whyOpen = hero.whyD.open
  end, true)
  hero.undo = Link(pl, "Undo skip-ahead", C.tx3, function() if not J:UndoJump() then SC:Print("No skip-ahead to undo.") end; P:Refresh() end)
  hero.undo.tipText = "Put the guide back where it was before the last skip-ahead."
  -- why this step: inside the plate
  hero.whyD = Drawer(pl)
  hero.whyD.lines = {}
  hero.whyD.rule = k.Tex(hero.whyD.body, nil, "ARTWORK", C.storm); hero.whyD.rule:SetWidth(2); hero.whyD.rule:SetAlpha(0.55)
  hero.whyD.adv = Link(hero.whyD.body, "Advanced details", C.tx3, function(self) P.advOpen = not P.advOpen; self:SetOpen(P.advOpen); P.FillWhy(); heroRelayout() end, true, 13)
  -- under the plate: hand-ins (narrow route only; the side column has them otherwise) and the recovery line
  hero.handin = StatusLine(f, C.goldHi)
  hero.handin.glyph:SetText("?")
  hero.handin.marks = {}
  hero.handin.chev:Show()
  hero.handin:SetScript("OnClick", function(self)
    hero.handD:SetOpen(not hero.handD.open); P.handOpen = hero.handD.open
    self.on = hero.handD.open; self.chev:SetTexture(k.tex(self.on and "I_collapse" or "I_expand"))
  end)
  hero.handin.OnTip = function(self)
    if not plan.xpLines then return end
    local ls = {}
    for _, l in ipairs(plan.xpLines) do ls[#ls + 1] = { l, nil, 0.8, 0.85, 0.9 } end
    showTip(self, "Quest XP ready (estimate)", ls, { "bottom", "top" })
  end
  -- Route recovery (ahead of the guide, missed steps) is status, not the next action: a quiet line under the plate.
  hero.alert = StatusLine(f, C.warn)
  hero.alert.glyph:SetText("!")
  hero.alert:SetScript("OnClick", function(self) if self.fn then self.fn(); P:Refresh() end end)
  hero.alert.OnTip = function(self) if self.why then showTip(self, self.text:GetText() or "", { { self.why, nil, 0.8, 0.85, 0.9 } }, { "bottom", "top" }) end end
  hero.handD = Drawer(f)
  hero.handD.rows = {}
  -- the distance and the arrow follow you
  local acc = 0
  f:SetScript("OnUpdate", function(_, dt)
    acc = acc + dt
    if acc < 0.1 then return end
    acc = 0
    local tg = hero.target or J.target
    if not (hero.live and tg and tg.map) then hero.ptr:Point(nil); return end
    local d, bearing = U.DistanceTo(tg.map, tg.x, tg.y)
    if not d then hero.ptr:Point(nil); setDist("Other zone"); hero.distSmall:SetText("other zone"); return end
    setDist(string.format("%d yd", d)); hero.distSmall:SetText(string.format("%d yd", d))
    local facing = U.Facing()
    if not facing then hero.ptr:Point(nil); return end
    local rel = bearing + facing
    local diff = math.abs(((rel + math.pi) % (2 * math.pi)) - math.pi)
    hero.ptr:Point(rel, diff < 0.3)
  end)
end

-- Why this step: the reasons as short lines beside a stormlight rule; "Advanced details" adds the route's confidence, profile, source and the step id.
function P.FillWhy()
  local k = K()
  local d = hero.whyD
  local W = math.max(200, (tonumber(hero.whyW) or 520))
  local lines = {}
  for _, l in ipairs(hero.whyLines or {}) do lines[#lines + 1] = { l[1], l[2] and { l[2], l[3], l[4] } or nil } end
  local nBasic = #lines
  if P.advOpen then for _, l in ipairs(hero.advLines or {}) do lines[#lines + 1] = { l, k.c.tx3, true } end end
  local y = 4
  for i, l in ipairs(lines) do
    local fs = d.lines[i]
    if not fs then fs = UI.Soft(k.Text(d.body, "text", 14, "tx2", "LEFT")); fs:SetWordWrap(true); fs:SetJustifyV("TOP"); d.lines[i] = fs end
    k.SetFont(fs, "text", l[3] and 13 or 14)
    local c = l[2] or k.c.tx2
    fs:SetTextColor(c[1], c[2], c[3])
    fs:SetWidth(W - 16)
    fs:SetText(l[1] or "")
    fs:ClearAllPoints(); fs:SetPoint("TOPLEFT", d.body, "TOPLEFT", 14, -y)
    local h = math.max(17, tonumber(fs:GetStringHeight()) or 17)
    fs:SetHeight(h)
    fs:Show()
    y = y + h + 4
    if i == nBasic then y = y + 2 end
  end
  for i = #lines + 1, #d.lines do d.lines[i]:Hide() end
  d.adv:SetShown(hero.advLines ~= nil and #hero.advLines > 0)
  if d.adv:IsShown() then d.adv:ClearAllPoints(); d.adv:SetPoint("TOPLEFT", d.body, "TOPLEFT", 14, -y); d.adv:SetOpen(P.advOpen); y = y + 26 end
  d.rule:ClearAllPoints(); d.rule:SetPoint("TOPLEFT", d.body, "TOPLEFT", 0, -4); d.rule:SetHeight(math.max(8, y - 8))
  d:SetFull(y + 2)
end

-- The hand-in rows at width W, at most `max` of them; returns the height used and how many did not fit.
local function placeHand(W, max)
  local k = K()
  local d = hero.handD
  local items = hero.handItems or {}
  local y = 0
  local n = math.min(#items, max or #items)
  for i = 1, n do
    local it = items[i]
    local r = d.rows[i]
    if not r then r = handinRow(d.body); d.rows[i] = r end
    r.item = it
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", d.body, "TOPLEFT", 0, -y); r:SetWidth(W)
    local held = J:IsHeld(it.title, it.qid)
    r.qmark:Set("?", held)
    -- An unknown reward shows nothing (the tooltip explains the minimum total) rather than repeating "XP not read yet" on every row.
    local xp = it.xp
    if type(xp) == "string" and xp:find("not read", 1, true) then xp = nil end
    local val = held and "Held" or (xp or "")
    if it.verdict == "dont" then val = "Class quest" end
    r.value:SetText(val)
    local vc = held and k.c.cau or (it.verdict == "dont" and k.c.gold or k.c.tx3)
    r.value:SetTextColor(vc[1], vc[2], vc[3])
    local tw = W - 40 - 14 - (tonumber(r.value:GetStringWidth()) or 60)
    r.title:SetWidth(math.max(60, tw)); ellipsize(r.title, it.title or "", math.max(60, tw))
    r:Show()
    y = y + 38
  end
  for i = n + 1, #d.rows do d.rows[i]:Hide() end
  d:SetFull(y + 2)
  return y + 2, #items - n
end

local function fillHandin(items) hero.handItems = items end

-- Lays the step out at width W; returns its height (the plate, then the lines and the hand-in list under it).
local function layoutHero(W)
  local k = K()
  local f, pl = hero.f, hero.plate
  f:SetWidth(W)
  local X = HX
  local narrow = W < 560
  local hm = J.HeroMetrics(W)
  local hasDist = hero.distOn == true
  local compW = (hasDist and not narrow) and (hm.ring + 2 * 30) or 0   -- no position, no instrument: the text takes the room
  local LW = math.max(150, W - X - compW - 10)
  -- kicker
  hero.kick:ClearAllPoints(); hero.kick:SetPoint("TOPLEFT", pl, "TOPLEFT", X, -28)
  local kickW = (hasDist and narrow) and (W - X - 100) or LW
  hero.kick:SetWidth(math.max(60, kickW)); ellipsize(hero.kick, hero.kickFull or "", math.max(60, kickW))
  if hero.laneW ~= LW then hero.laneW = LW; hero.title:SetWidth(LW); hero.title:Break() end
  hero.title:SetPoint("TOPLEFT", pl, "TOPLEFT", X - 2, -46)
  local nl = 0
  for _, l in ipairs(hero.title.lines or {}) do if l ~= "" then nl = nl + 1 end end
  nl = math.max(1, nl)
  hero.nodeY = 46 + TITLE_LH / 2
  local y = 46 + nl * TITLE_LH + 2
  -- the objective line: whole, then without the coordinates, then the giver alone, then "..."
  local placeW = LW
  local alts = hero.placeAlts
  hero.place:SetWidth(math.max(60, placeW))
  if alts and #alts > 0 then
    local fit
    for _, t in ipairs(alts) do hero.place:SetText(t); if (tonumber(hero.place:GetStringWidth()) or 0) <= placeW * 0.97 then fit = true break end end
    if not fit then ellipsize(hero.place, alts[#alts], placeW) end
    hero.place:ClearAllPoints(); hero.place:SetPoint("TOPLEFT", pl, "TOPLEFT", X, -(y + 4)); hero.place:Show()
    y = y + 26
  else hero.place:Hide() end
  -- a short note (preview, no guide) wraps under it
  if (hero.noteText or "") ~= "" then
    hero.note:SetWidth(math.min(LW, 540)); hero.note:SetText(hero.noteText)
    local h = math.max(17, tonumber(hero.note:GetStringHeight()) or 17); hero.note:SetHeight(h)
    hero.note:ClearAllPoints(); hero.note:SetPoint("TOPLEFT", pl, "TOPLEFT", X, -(y + 4)); hero.note:Show()
    y = y + h + 8
  else hero.note:Hide() end
  -- objectives of the quest you are on
  local objs = hero.objData or {}
  local ow = math.min(LW, 460)
  for i, o in ipairs(hero.objs) do
    local od = objs[i]
    if od then
      y = y + (i == 1 and 10 or 2)
      o:ClearAllPoints(); o:SetPoint("TOPLEFT", pl, "TOPLEFT", X, -y); o:SetWidth(ow)
      local bw = math.max(60, math.min(140, ow * 0.3))
      local tw = ow - 52 - bw - 14
      o.text:SetWidth(math.max(40, tw)); ellipsize(o.text, od.text or "", math.max(40, tw))
      o.count:SetText((od.need or 0) > 0 and ((od.have or 0) .. " / " .. od.need) or "")
      o.prog:SetWidth(bw); o.prog:SetKind(od.done and "pos" or "storm")
      o.prog:SetFrac((od.need or 0) > 0 and math.min(1, (od.have or 0) / od.need) or (od.done and 1 or 0))
      local tc = od.done and k.c.tx3 or k.c.tx
      o.text:SetTextColor(tc[1], tc[2], tc[3])
      o:Show()
      y = y + 24
    else o:Hide() end
  end
  -- actions: the primary, the secondaries, then Why and Undo as words (on their own line when the row is full)
  y = y + 22
  local ax = X
  hero.action:ClearAllPoints(); hero.action:SetPoint("TOPLEFT", pl, "TOPLEFT", ax, -y); hero.action:SetShown(hero.actionOn ~= false)
  if hero.action:IsShown() then ax = ax + (tonumber(hero.action:GetWidth()) or 120) + 10 end
  for _, key in ipairs({ "map", "skip", "resume", "back" }) do
    local b = hero.icons[key]
    if hero.iconOn and hero.iconOn[key] then
      b:ClearAllPoints(); b:SetPoint("TOPLEFT", pl, "TOPLEFT", ax, -y); b:Show(); ax = ax + (tonumber(b:GetWidth()) or 60) + 8
    else b:Hide() end
  end
  local linksW = (hero.whyOn and (tonumber(hero.why:GetWidth()) or 110) + 18 or 0) + (hero.undoOn and (tonumber(hero.undo:GetWidth()) or 110) + 18 or 0)
  local ly, lx = y + 17, ax + 10
  if lx + linksW > X + LW + (narrow and 0 or 20) then ly, lx = y + 34 + 18, X; y = y + 30 end
  hero.why:ClearAllPoints(); hero.why:SetPoint("LEFT", pl, "TOPLEFT", lx, -ly); hero.why:SetShown(hero.whyOn == true)
  if hero.whyOn then lx = lx + (tonumber(hero.why:GetWidth()) or 110) + 18 end
  hero.undo:ClearAllPoints(); hero.undo:SetPoint("LEFT", pl, "TOPLEFT", lx, -ly); hero.undo:SetShown(hero.undoOn == true)
  y = y + 34
  -- why this step (eased), inside the plate under the actions
  local d = hero.whyD
  hero.whyW = W - X - 30
  if (d.cur or 0) > 0.5 then
    y = y + 14
    d:ClearAllPoints(); d:SetPoint("TOPLEFT", pl, "TOPLEFT", X, -y); d:SetWidth(math.max(100, W - X - 30)); d:SetHeight(d.cur); d:Show()
    y = y + d.cur
  else d:Hide() end
  y = y + 30
  -- the compass: right of the text, its figure under it; on a narrow route a small arrow and the distance on the kicker's line
  hero.ptr:ClearAllPoints()
  hero.distBig = hm.big
  if hasDist and not narrow then
    hero.ptr:Fit(hm.ring, hm.med)
    hero.ptr:SetPoint("TOP", pl, "TOPRIGHT", -(compW / 2), -30); hero.ptr:Show()
    hero.distLane = hm.lane
    hero.distAnchor:ClearAllPoints(); hero.distAnchor:SetPoint("TOP", hero.ptr, "BOTTOM", 0, -(hm.big + 10))
    hero.dist:Show(); hero.distUnit:Show()
    setDist(hero.distText or "")
    hero.distSmall:Hide()
    y = math.max(y, 30 + hm.ring + hm.big + 24 + 22)
  elseif hasDist then
    hero.ptr:Fit(20, 14); hero.ptr:SetPoint("TOPRIGHT", pl, "TOPRIGHT", -16, -19); hero.ptr:Show()
    hero.distSmall:ClearAllPoints(); hero.distSmall:SetPoint("RIGHT", hero.ptr, "LEFT", -6, 0); hero.distSmall:Show()
    hero.dist:Hide(); hero.distUnit:Hide()
  else hero.ptr:Hide(); hero.dist:Hide(); hero.distUnit:Hide(); hero.distSmall:Hide() end
  pl:SetHeight(y)
  -- under the plate: the recovery line, then (narrow route) the hand-ins and their list
  local sideHand = P.sideHand == true
  local sy = y
  for _, ch in ipairs({ hero.alert, hero.handin }) do
    local on = ch.want and not (ch == hero.handin and sideHand)
    if on then
      sy = sy + (sy == y and 12 or 2)
      ch:Fit()
      ch:ClearAllPoints(); ch:SetPoint("TOPLEFT", f, "TOPLEFT", RAIL_X - 14, -sy); ch:Show()
      sy = sy + 28
    else ch:Hide() end
  end
  local hd = hero.handD
  if not sideHand then
    if hd:GetParent() ~= f then hd:SetParent(f); hd.open = P.handOpen == true; hd.cur = hd.open and hd.full or 0 end
    placeHand(math.min(W - HX, 560))
    if hero.handin.want and (hd.cur or 0) > 0.5 then
      sy = sy + 6
      hd:ClearAllPoints(); hd:SetPoint("TOPLEFT", f, "TOPLEFT", HX, -sy); hd:SetWidth(math.min(W - HX, 560)); hd:SetHeight(hd.cur); hd:Show()
      sy = sy + hd.cur
    else hd:Hide() end
  end
  f:SetHeight(sy)
  return sy
end

-- h = { kind, kicker, title, placeAlts = { whole, shorter, ... }, note, objs, live, dist, why = { { text, r, g, b } }, adv = { text },
--       action = { label, fn, tip } | false, icons = { map, skip, resume }, undo, handin = { items, text, xp }, alert = { text, why, fn },
--       edge = the now-edge's colour (the kicker's by default) }
local function setHero(h)
  local k = K()
  local C = SL().c
  hero.kickFull = string.upper(h.kicker or "")
  local col = h.kickColour or C.storm
  hero.kick:SetTextColor(col[1], col[2], col[3])
  local edge = h.edge or col
  if hero.sl.now then hero.sl.now:SetColor(edge) end
  hero.sl:SetRim(edge, edge == C.storm and 0.30 or 0.20)
  -- A preview is not your route (owner review 2026-11-14: "distinction between current guides and previewed guides"): no now-edge, no
  -- atmosphere, a recessed fill and a dimmer rim - the page's one lit object stays the step you are on, so a preview never looks live.
  local pv = h.preview == true
  hero.preview = pv
  if hero.sl.now then
    if hero.sl.now.bar then hero.sl.now.bar:SetShown(not pv) end
    if hero.sl.now.halo and not hero.sl.now.noHalo then hero.sl.now.halo:SetShown(not pv) end
  end
  if hero.sl.atmo then k.DesignAlpha(hero.sl.atmo, pv and 0 or 0.26) end
  if hero.sl.fill then hero.sl.fill:SetAlpha(pv and 0.55 or 1) end
  if pv then hero.sl:SetRim(C.slate or edge, 0.35) end
  hero.live = h.live and true or false
  hero.target = h.target
  hero.distOn = h.live == true
  hero.ptr:Point(nil)
  hero.distText = h.dist or ""
  setDist(hero.distText)
  hero.placeAlts = h.placeAlts
  hero.noteText = h.note
  hero.objData = h.objs
  hero.whyLines, hero.advLines = h.why, h.adv
  hero.whyOn = (h.why ~= nil and #h.why > 0) or (h.adv ~= nil and #h.adv > 0)
  hero.undoOn = h.undo == true
  hero.iconOn = h.icons or {}
  hero.actionOn = h.action ~= false
  local a = h.action or {}
  hero.action:SetLabel(a.label or "Continue from where I am")
  hero.action:SetScript("OnClick", a.fn or function() J:FindAndShow(); P:Refresh() end)
  hero.action.tipText = a.tip or "Catches the guide up to you: reads your level, zone, quest log and every quest you have turned in, then moves to the first step you still need. Use it after turning the guide off, going to another zone, or doing quests your own way. Nothing is marked done that you have not done, and your skips and holds are kept."
  hero.action.tooltip = hero.action.tipText
  -- the hand-ins (the side column's READY TO TURN IN, or the line under the plate)
  local hi = h.handin
  hero.handin.want = hi ~= nil and #(hi.items or {}) > 0
  hero.handXP = hi and hi.xp or nil
  if hero.handin.want then
    local n = #hi.items
    hero.handin.text:SetText(n .. " ready to turn in" .. (hi.xp and ("  " .. k.col(C.goldHi, hi.xp)) or ""))
    fillHandin(hi.items)
  else
    fillHandin({})
    hero.handD.open = false; hero.handD.cur = 0
  end
  if not P.sideHand then hero.handD:SetOpen(hero.handin.want and P.handOpen == true, true) end
  hero.handin.on = hero.handD.open; hero.handin.chev:SetTexture(k.tex(hero.handin.on and "I_collapse" or "I_expand"))
  -- the recovery line (ahead of the guide, missed steps)
  local al = h.alert
  hero.alert.want = al ~= nil
  if al then hero.alert.text:SetText(al.text); hero.alert.why = al.why; hero.alert.fn = al.fn end
  P.FillWhy()
  hero.whyD:SetOpen(hero.whyOn and P.whyOpen == true, true)
  hero.why:SetOpen(hero.whyD.open)
  hero.title:SetText(h.title or "")
end

---------------------------------------------------------------------------
-- The route view: a scroll frame (wheel; a thin thumb) holding the step's plate, then the route as quiet rows on the field under a section
-- label: the folded finished steps, the last one, the steps ahead (dimmer further on), "+ N more".
---------------------------------------------------------------------------
local ROW_H, QUIET_H = 38, 32
-- A row of the route (finished, ahead, a Find result): the type glyph, the step, one meta word, a hairline under it. Hover lifts it to the
-- ink4 ground and slides in its two actions (go there, skip or restore).
local function stepRow(c, quiet)
  local k = K()
  local C = SL().c
  local r = CreateFrame("Button", nil, c)
  r:SetHeight(quiet and QUIET_H or ROW_H)
  r.quiet = quiet
  r.wash = k.Tex(r, nil, "BACKGROUND", C.ink4, -4); r.wash:SetPoint("TOPLEFT", 4, 0); r.wash:SetPoint("BOTTOMRIGHT", 0, 1); r.wash:SetAlpha(0)
  r.rule = SL().Hairline(r, 0.08); r.rule:SetPoint("BOTTOMLEFT", 4, 0); r.rule:SetPoint("BOTTOMRIGHT", 0, 0)
  r.node = Node(r); r.node:SetPoint("CENTER", r, "LEFT", RAIL_X, 0)
  r.text = UI.Soft(k.Text(r, "text", quiet and 13.5 or 14.5, quiet and "tx3" or "tx2", "LEFT")); r.text:SetPoint("LEFT", TEXT_X, 0)
  r.meta = UI.Soft(k.Text(r, "text", 13, "tx3", "RIGHT")); r.meta:SetPoint("RIGHT", -10, 0)
  r.tag = k.Tag(r, "small"); r.tag:Hide()
  r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  r.acts = CreateFrame("Frame", nil, r); r.acts:SetSize(64, 26); r.acts:SetPoint("RIGHT", -4, 0); r.acts:SetAlpha(0)
  local function reveal(on)
    if quiet then return end
    k.Tween(r, "act", on and 1 or 0, on and 0.08 or 0.12, function(v) r.acts:SetAlpha(v); r.meta:SetAlpha(1 - v); r.tag:SetAlpha(1 - v) end)
  end
  local function over() return r.IsMouseOver and r:IsMouseOver() end
  r.go = k.IconButton(r.acts, "right", 26, function() local it = rawget(r, "item"); if it and it.index and J:Active() == viewGuide then J:GoToStep(it.index); P:Refresh() end end)
  r.go:SetPoint("RIGHT", r.acts, "RIGHT", 0, 0)
  r.sk = k.IconButton(r.acts, "dash", 26, function() local it = rawget(r, "item"); if it and it.index and J:Active() == viewGuide then J:ToggleSkip(it.index); P:Refresh() end end)
  r.sk:SetPoint("RIGHT", r.go, "LEFT", -4, 0)
  for _, b in ipairs({ r.go, r.sk }) do
    b:HookScript("OnEnter", function(self) reveal(true); if Tip then Tip.Label(self, self == r.go and "Make this the current step (moving ahead shows what you would leave behind first)" or (r.item and r.item.look == "skip" and "Put this step back on the route" or "Skip this step"), "top") end end)
    b:HookScript("OnLeave", function(self) hideTip(self); if not over() then reveal(false) end end)
  end
  r:SetScript("OnEnter", function(self)
    k.Tween(self, "w", self.quiet and 0.22 or 0.40, 0.08, function(v) self.wash:SetAlpha(v) end)
    if self.item and self.item.index and not self.item.live and J:Active() == viewGuide then reveal(true) end
    if self.OnEnterRow then self:OnEnterRow() end
  end)
  r:SetScript("OnLeave", function(self)
    k.Tween(self, "w", 0, 0.12, function(v) self.wash:SetAlpha(v) end)
    hideTip(self)
    if not over() then reveal(false) end
  end)
  r:SetScript("OnClick", function(self, btn)
    local it = rawget(self, "item")   -- (a row not filled yet has no item)
    -- live mode: clicking a quest points the arrow at it (and on WoW: Forever plans the trip there)
    if it and it.live and it.questID and btn ~= "RightButton" and J.Arrow and J.Arrow.Choose then
      J.Arrow:Choose(it.questID)
      if J.Trip and J.Trip.Dirty then J.Trip:Dirty() end
      P:Refresh()
      return
    end
    if not it or it.live or it.summary or it.logOnly then return end
    if J:Active() ~= viewGuide then return end
    if btn == "RightButton" and IsShiftKeyDown() and (it.qid or it.quest) then
      -- Shift + right-click: skip or restore the whole quest.
      if J:IsQuestSkipped(it.qid, not it.qid and it.quest or nil) then J:RestoreQuest(it.qid, not it.qid and it.quest or nil)
      else
        local _, msg = J:SkipQuest(it.qid, "quest", not it.qid and it.quest or nil)
        if msg then SC:Print(msg) end
      end
    elseif btn == "RightButton" then J:ToggleSkip(it.index) else J:GoToStep(it.index) end
    P:Refresh()
  end)
  r.OnEnterRow = function(self)
    local it = self.item
    if not it then return end
    local ls = {}
    local function add(t, cr, cg, cb) if t and t ~= "" then ls[#ls + 1] = { t, nil, cr or 0.8, cg or 0.85, cb or 0.9 } end end
    if it.sub and it.sub ~= "" then add(it.sub) end
    if it.qid then
      local fa = J:Facts(it.qid)
      local _, why = J:Availability(it.qid)
      if fa.level then add("Quest level " .. fa.level .. (fa.minLevel and (", from level " .. fa.minLevel) or "")) end
      add(why)
      local fit, fwhy, conf = J:Suitability(it.qid)
      if fit then
        add(J.FITS[fit][1], 0.94, 0.72, 0.38)
        for _, l in ipairs(fwhy or {}) do add(l) end
        if conf then add(conf, 0.60, 0.66, 0.76) end
      end
    end
    if it.why and it.why ~= "" then add(it.why, 0.9, 0.73, 0.37) end
    if it.passLabel and it.passLabel[1] == "BLOCKED" and it.qid then add(J:ExplainBlocked(it.qid), 1, 0.42, 0.3) end
    if it.qid and J.PrereqSource then add(J.prereqSourceText[J:PrereqSource(it.qid)], 0.60, 0.66, 0.76) end
    if it.passLabel and it.passLabel[1] == "OUTLEVELED" then add("Grey quest the route planned for a lower level. Passed, not completed.", 0.60, 0.66, 0.76) end
    if it.logOnly then add("In your quest log; not a step of this route.", 0.60, 0.66, 0.76)
    elseif it.live and it.questID then add(J.Trip and "Click: point the arrow at this quest and plan the trip there (flights, boats, zeppelins)." or "Click: point the arrow at this quest.", 0.60, 0.66, 0.76)
    elseif not it.live then add("Click: make this the current step. Right-click: skip the step. Shift + right-click: skip or restore the whole quest.", 0.60, 0.66, 0.76) end
    showTip(self, it.text, ls, { "right", "left" })
  end
  return r
end

-- Paint a row for an item at row width W; `fade` 0..1 dims the steps further ahead.
local function paintRow(r, it, W, fade)
  local k = K()
  local look = it.look or "later"
  r.item = it
  r.node:Paint(look, it.kind)
  r.node:ClearAllPoints(); r.node:SetPoint("CENTER", r, "LEFT", RAIL_X, 0)
  local right = 10
  r.tag:Hide(); r.meta:SetText("")
  if it.passLabel and it.passLabel[1] == "BLOCKED" then r.tag:Set("Blocked", "neg")
  elseif it.fit and (it.fit == "group" or it.fit == "later") then r.tag:Set(J.FITS[it.fit][1], J.FITS[it.fit][2]) end
  if look == "skip" then r.meta:SetText(it.passLabel and UI.Sentence(it.passLabel[1]):lower() or "skipped")
  elseif look == "done" and not it.summary then r.meta:SetText(it.findWhere or "done")
  elseif it.level then r.meta:SetText("lvl " .. it.level)
  elseif it.findWhere then r.meta:SetText(it.findWhere) end
  if (r.meta:GetText() or "") ~= "" then right = right + (tonumber(r.meta:GetStringWidth()) or 30) + 12 end
  if r.tag:IsShown() then r.tag:ClearAllPoints(); r.tag:SetPoint("RIGHT", r, "RIGHT", -right, 0); right = right + (tonumber(r.tag:GetWidth()) or 70) + 8 end
  if not r.quiet then right = math.max(right, 72) end
  local tw = math.max(60, W - TEXT_X - right - 6)
  r.text:SetWidth(tw); ellipsize(r.text, it.text or "", tw)
  local tc
  if r.quiet or look == "done" or look == "skip" then tc = k.c.tx3
  elseif look == "attention" or look == "soon" then tc = k.c.tx
  else tc = k.c.tx2 end
  r.text:SetTextColor(tc[1], tc[2], tc[3])
  r:SetAlpha(1 - 0.40 * math.max(0, math.min(1, fade or 0)))
  r.go:SetShown(not it.live and not it.logOnly and it.index ~= nil)
  r.sk:SetShown(not it.live and not it.logOnly and it.index ~= nil)
  r:SetWidth(W)
end

local function buildRouteView(col)
  local k = K()
  local C = SL().c
  R.col = col
  local s = CreateFrame("ScrollFrame", nil, col)
  s.scClip = true
  if s.SetClipsChildren then s:SetClipsChildren(true) end
  s:SetPoint("TOPLEFT", 0, 0); s:SetPoint("BOTTOMRIGHT", 0, 0)
  local c = CreateFrame("Frame", nil, s); c:SetSize(600, 400)
  s:SetScrollChild(c)
  R.scroll, R.canvas = s, c
  R.offset, R.range = 0, 0
  s:EnableMouseWheel(true)
  s:SetScript("OnMouseWheel", function(_, delta) P.ScrollTo(R.offset - delta * 44) end)
  R.thumb = k.Tex(col, nil, "ARTWORK", C.slate); R.thumb:SetWidth(2); R.thumb:SetAlpha(0.22); R.thumb:Hide()
  -- (V10's gold line along the route; V11 organises the route by alignment and hairlines. Kept, never shown, for older readers.)
  R.railDone = k.Tex(c, nil, "BORDER"); R.railDone:SetWidth(2); R.railDone:Hide()
  R.railAhead = k.Tex(c, nil, "BORDER"); R.railAhead:SetWidth(2); R.railAhead:Hide()
  R.railTail = k.Tex(c, nil, "BORDER"); R.railTail:SetWidth(2); R.railTail:Hide()
  -- the section label over the route ("NEXT IN DUROTAR")
  R.sec = Section(c, "")
  -- the folded finished steps: one quiet row ("50 steps done"); the guide's progress is in the toolbar
  local sm = CreateFrame("Button", nil, c)
  sm:SetHeight(QUIET_H)
  sm.wash = k.Tex(sm, nil, "BACKGROUND", C.ink4, -4); sm.wash:SetPoint("TOPLEFT", 4, 0); sm.wash:SetPoint("BOTTOMRIGHT", 0, 1); sm.wash:SetAlpha(0)
  sm.rule = SL().Hairline(sm, 0.08); sm.rule:SetPoint("BOTTOMLEFT", 4, 0); sm.rule:SetPoint("BOTTOMRIGHT", 0, 0)
  sm.node = Node(sm); sm.node:SetPoint("CENTER", sm, "LEFT", RAIL_X, 0)
  sm.text = UI.Soft(k.Text(sm, "text", 13.5, "tx3", "LEFT")); sm.text:SetPoint("LEFT", TEXT_X, 0)
  sm.chev = k.Tex(sm, "I_expand", "ARTWORK", C.tx3); sm.chev:SetSize(10, 10); sm.chev:SetPoint("LEFT", sm.text, "RIGHT", 8, -0.5)
  -- (V10 drew the progress here; the fields stay for older readers, the toolbar shows it now)
  sm.pct = UI.Soft(k.Text(sm, "semi", 13, C.goldHi, "RIGHT")); sm.pct:SetPoint("RIGHT", -10, 0); sm.pct:Hide()
  sm.zone = UI.Soft(k.Text(sm, "text", 12, "tx3", "RIGHT")); sm.zone:SetPoint("RIGHT", sm.pct, "LEFT", -6, 0); sm.zone:Hide()
  sm.track = k.Tex(sm, nil, "ARTWORK", { 1, 1, 1, 1 }); sm.track:SetHeight(2); sm.track:Hide()
  sm.fill = k.Tex(sm, nil, "OVERLAY", C.gold); sm.fill:SetHeight(2); sm.fill:Hide()
  sm:SetScript("OnClick", function()
    P.doneOpen = not P.doneOpen
    R.doneD:SetOpen(P.doneOpen)
    sm.chev:SetTexture(k.tex(P.doneOpen and "I_collapse" or "I_expand"))
  end)
  sm:SetScript("OnEnter", function(self)
    self.text:SetTextColor(k.c.tx2[1], k.c.tx2[2], k.c.tx2[3])
    k.Tween(self, "w", 0.22, 0.08, function(v) self.wash:SetAlpha(v) end)
    if self.tipLines then showTip(self, self.tipTitle or "", self.tipLines, { "right", "top" }) end
  end)
  sm:SetScript("OnLeave", function(self)
    self.text:SetTextColor(k.c.tx3[1], k.c.tx3[2], k.c.tx3[3])
    k.Tween(self, "w", 0, 0.12, function(v) self.wash:SetAlpha(v) end)
    hideTip(self)
  end)
  R.sum = sm
  R.doneD = Drawer(c)
  R.last = stepRow(c, true)
  buildHero(c)
  R.more = Link(c, "", k.c.tx3, function() R.userShown = (R.shownN or 6) + MORE_STEP; P.Relayout() end, true)
  R.endRow = CreateFrame("Frame", nil, c); R.endRow:SetHeight(QUIET_H)
  R.endRow.node = Node(R.endRow); R.endRow.node:SetPoint("CENTER", R.endRow, "LEFT", RAIL_X, 0); R.endRow.node:Paint("stop")
  R.endRow.text = UI.Soft(k.Text(R.endRow, "text", 13.5, "tx3", "LEFT")); R.endRow.text:SetPoint("LEFT", TEXT_X, 0)
  R.findHead = UI.Soft(k.Text(c, "semi", 13.5, "tx3", "LEFT"))
  -- (V10 said what a row does under the route; V11 keeps that in the row's tooltip. Kept hidden for /h3z0ui layoutcheck.)
  R.hint = UI.Soft(k.Text(c, "text", 12, "tx3", "LEFT")); R.hint:Hide()
  R.hint:SetText("Click a step to make it current  ·  right-click to skip it")
  R.empty = UI.Soft(k.Text(c, "text", 14, "tx3", "LEFT")); R.empty:SetWordWrap(true)
end

function P.ScrollTo(v)
  if not R.scroll then return end
  R.offset = math.max(0, math.min(R.range or 0, tonumber(v) or 0))
  R.scroll:SetVerticalScroll(R.offset)
  local viewH = R.viewH or 0
  local show = (R.range or 0) > 24 and viewH > 0
  R.thumb:SetShown(show)
  if show then
    local total = viewH + R.range
    local th = math.max(28, viewH * viewH / total)
    R.thumb:ClearAllPoints(); R.thumb:SetPoint("TOPRIGHT", R.col, "TOPRIGHT", 0, -((viewH - th) * R.offset / R.range)); R.thumb:SetHeight(th)
  end
end

-- Lays the route out in its column; cheap enough to run on every step of a drawer's ease.
function P.Relayout()
  if not R.canvas or R.laying then return end
  R.laying = true
  local W = R.colW or 600
  local c = R.canvas
  c:SetWidth(W)
  local m = R.model or {}
  local y = 2
  local rowsUsed = 0
  local function placeRow(r, it, fade, h)
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y)
    paintRow(r, it, W, fade)
    r:Show()
    return y + (h or (r.quiet and QUIET_H or ROW_H)) / 2
  end
  local function row(i) local r = R.rows[i]; if not r then r = stepRow(c); R.rows[i] = r end return r end
  R.railDone:Hide(); R.railAhead:Hide(); R.railTail:Hide(); R.hint:Hide()
  if m.find then
    -- Find: the matches replace the route (all of them, finished and ahead), click to go there
    R.sum:Hide(); R.doneD:Hide(); R.last:Hide(); hero.f:Hide(); R.more:Hide(); R.endRow:Hide(); R.sec:Hide()
    R.findHead:ClearAllPoints(); R.findHead:SetPoint("TOPLEFT", c, "TOPLEFT", 4, -(y + 6)); R.findHead:Show()
    R.findHead:SetText(#m.find == 0 and "" or (#m.find .. (#m.find == 1 and " match" or " matches") .. (m.findCapped and " (first 40)" or "")))
    y = y + 30
    for i, it in ipairs(m.find) do
      rowsUsed = i
      placeRow(row(i), it, 0)
      y = y + ROW_H
    end
    R.empty:SetShown(#m.find == 0)
    if #m.find == 0 then
      R.empty:ClearAllPoints(); R.empty:SetPoint("TOPLEFT", c, "TOPLEFT", 4, -y); R.empty:SetWidth(math.max(120, W - 14))
      R.empty:SetText("Nothing on this route or in your quest log matches \"" .. tostring(P.find) .. "\". Escape clears the search.")
      y = y + 44
    end
  else
    R.findHead:Hide(); R.empty:Hide()
    -- the step: the focal plate
    hero.f:ClearAllPoints(); hero.f:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y); hero.f:Show()
    local hh = layoutHero(W)
    y = y + hh + 30
    -- the route under its label
    local up = m.upcoming or {}
    local hasRows = (m.doneCount or 0) > 0 or #up > 0 or m.endText
    R.sec:SetShown(hasRows and true or false)
    if hasRows then
      R.sec:SetLabel(m.section or "")
      R.sec:ClearAllPoints(); R.sec:SetPoint("TOPLEFT", c, "TOPLEFT", 4, -y); R.sec:SetPoint("TOPRIGHT", c, "TOPRIGHT", 0, -y)
      y = y + 24
    end
    -- the finished steps, folded
    if (m.doneCount or 0) > 0 then
      R.sum:ClearAllPoints(); R.sum:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y); R.sum:SetWidth(W); R.sum:Show()
      y = y + QUIET_H
      local d = R.doneD
      if (d.cur or 0) > 0.5 then
        d:ClearAllPoints(); d:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y); d:SetWidth(W); d:SetHeight(d.cur); d:Show()
        y = y + d.cur
      else d:Hide() end
      if m.lastDone and not P.doneOpen then
        placeRow(R.last, m.lastDone, 0, QUIET_H); y = y + QUIET_H
        if hero.arriving then R.last:SetAlpha(rawget(hero, "__v") and hero.__v.arrive or 1) end
      else R.last:Hide() end
    else R.sum:Hide(); R.doneD:Hide(); R.last:Hide() end
    -- the steps ahead: the first three at full strength, then each a little dimmer
    local viewH = tonumber(R.scroll:GetHeight()) or 0
    local fill = math.max(2, math.min(14, math.floor((viewH - y - 36) / ROW_H)))
    local n = math.min(#up, R.userShown or fill)
    R.shownN = n
    for i = 1, n do
      rowsUsed = i
      local fade = i <= 4 and 0 or math.min(1, (i - 4) / 3)
      placeRow(row(i), up[i], fade)
      y = y + ROW_H
    end
    local rest = #up - n + (m.beyond or 0)
    if rest > 0 then
      R.more:SetLabel("+ " .. rest .. " more" .. ((m.zone and m.zone ~= "") and (" in " .. m.zone) or ""))
      R.more:ClearAllPoints(); R.more:SetPoint("LEFT", c, "TOPLEFT", TEXT_X, -(y + 18)); R.more:Show()
      R.more:SetEnabled(#up - n > 0)
      y = y + 36
    else R.more:Hide() end
    if m.endText and rest == 0 then
      R.endRow:ClearAllPoints(); R.endRow:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y); R.endRow:SetWidth(W); R.endRow:Show()
      R.endRow.text:SetWidth(math.max(60, W - TEXT_X - 8)); ellipsize(R.endRow.text, m.endText, math.max(60, W - TEXT_X - 8))
      y = y + QUIET_H
    else R.endRow:Hide() end
  end
  for i = rowsUsed + 1, #R.rows do R.rows[i]:Hide() end
  local total = y + 14
  c:SetHeight(total)
  local viewH = tonumber(R.scroll:GetHeight()) or 0
  R.viewH = viewH
  R.range = math.max(0, total - viewH)
  P.ScrollTo(R.offset or 0)
  R.laying = false
end

-- Fill the drawer of finished steps (the most recent first, up to twelve).
local function fillDone(list)
  local d = R.doneD
  local y = 0
  for i, it in ipairs(list) do
    local r = R.doneRows[i]
    if not r then r = stepRow(d.body, true); R.doneRows[i] = r end
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", d.body, "TOPLEFT", 0, -y)
    paintRow(r, it, R.colW or 600, 0)
    r:Show()
    y = y + QUIET_H
  end
  for i = #list + 1, #R.doneRows do R.doneRows[i]:Hide() end
  d:SetFull(y)
end

---------------------------------------------------------------------------
-- The side column (only what has something to show): NEAR YOU (objectives of your quests close by, each with a bar), READY TO TURN IN
-- (the hand-ins and what they are worth; click one to hold it), PARTY (when grouped). Tracked-caps section labels with a hairline, no cards.
---------------------------------------------------------------------------
local NEAR_ROWS = 3
local function nearRow(parent)
  local k = K()
  local r = CreateFrame("Frame", nil, parent)
  r:SetHeight(52)
  r.count = UI.Soft(k.Text(r, "semi", 14, "tx2", "RIGHT")); r.count:SetPoint("TOPRIGHT", 0, 0)
  r.text = UI.Soft(k.Text(r, "semi", 14.5, "tx", "LEFT")); r.text:SetPoint("TOPLEFT", 0, 0)
  r.quest = UI.Soft(k.Text(r, "text", 13, "tx3", "LEFT")); r.quest:SetPoint("TOPLEFT", 0, -20)
  r.prog = SL().Bar(r, 4, "storm"); r.prog:SetPoint("TOPLEFT", 0, -42); r.prog:SetPoint("TOPRIGHT", 0, -42)
  return r
end

local function buildSide(col)
  local k = K()
  local C = SL().c
  near.col = col
  near.sec = Section(col, "Near you")
  near.label = near.sec.label            -- (the V10 name; layoutcheck and older readers find the label here)
  near.info = CreateFrame("Frame", nil, near.sec); near.info:SetSize(16, 16); near.info:EnableMouse(true)
  near.info.icon = k.Tex(near.info, "I_info", "ARTWORK", C.tx3); near.info.icon:SetSize(11, 11); near.info.icon:SetPoint("CENTER")
  near.info:SetScript("OnEnter", function(self) showTip(self, "Near you", { { "Objectives of the quests in your log, from recorded spawn areas (Classic-era); progress from your quest log.", nil, 0.8, 0.85, 0.9 } }, { "left", "top" }) end)
  near.info:SetScript("OnLeave", function(self) hideTip(self) end)
  near.sec.rule:ClearAllPoints(); near.sec.rule:SetPoint("LEFT", near.info, "RIGHT", 8, 0); near.sec.rule:SetPoint("RIGHT", near.sec, "RIGHT", 0, 0)
  near.info:SetPoint("LEFT", near.sec.label, "RIGHT", 4, 0)
  near.heads, near.rows = {}, {}
  for i = 1, NEAR_ROWS do near.rows[i] = nearRow(col) end
  near.mapFn = function()
    SC.settings.journeyMap = true
    if not (InCombatLockdown and InCombatLockdown()) and ToggleWorldMap and not (WorldMapFrame and WorldMapFrame:IsShown()) then pcall(ToggleWorldMap) end
    if J.Map then J.Map:Update() end
  end
  near.map = Link(col, "Show on map", C.storm, function() near.mapFn() end, nil, 13.5)
  near.map.tipText = "Turns on Pathfinder's map layer for these areas (opt-in, not yet checked in the live client)."
  -- ready to turn in: the label, the total reward at its right, the list (hero.handD, moved here), "+ N more"
  hand.sec = Section(col, "Ready to turn in")
  hand.xp = UI.Soft(k.Text(col, "semi", 13.5, C.goldHi, "RIGHT"))
  hand.xp:EnableMouse(true)
  hand.more = Link(col, "", C.tx3, function(self)
    -- the hand-ins that did not fit: a menu, each one holds or releases (the same as clicking its row)
    local e = {}
    for i = (hand.shown or 0) + 1, #(hero.handItems or {}) do
      local it = hero.handItems[i]
      local held = J:IsHeld(it.title, it.qid)
      e[#e + 1] = { (held and "Release " or "Hold ") .. (it.title or "?") .. (it.xp and ("  " .. K().col(SL().c.tx3, it.xp)) or ""), function()
        if held then J:SetHold(it.title, nil, it.qid) else J:SetHold(it.title, "Held by you", it.qid) end; P:Refresh() end }
    end
    if #e > 0 then K().Menu(self, e, "Also ready to turn in") end
  end, true, 13.5)
  party.sec = Section(col, "Party")
  party.label = party.sec.label
  party.meta = UI.Soft(k.Text(col, "text", 13, "tx3", "RIGHT"))
  party.rows = {}
  for i = 1, 5 do
    local r = CreateFrame("Frame", nil, col); r:SetHeight(36)
    r.crest = k.Crest(r, 26); r.crest:SetPoint("LEFT", 0, 0)
    r.name = UI.Soft(k.Text(r, "semi", 14, "tx")); r.name:SetPoint("TOPLEFT", 36, -1)
    r.lvl = UI.Soft(k.Text(r, "text", 13, "tx3")); r.lvl:SetPoint("LEFT", r.name, "RIGHT", 8, 0)
    r.caps = UI.Soft(k.Text(r, "text", 12.5, "tx3")); r.caps:SetPoint("TOPLEFT", 36, -19)
    party.rows[i] = r
  end
  -- what you share with your partner: quiet lines (a coloured lead word, the rest tx3), no pills
  party.chips = {}
  for i = 1, 8 do
    local l = UI.Soft(k.Text(col, "text", 13, "tx3", "LEFT")); l:Hide()
    function l:Set(text, tone) self.raw, self.tone = text, tone end
    party.chips[i] = l
  end
end

-- Gather what is near you (each objective once, under the nearest place that has it).
local function nearData()
  local groups = J:HereNow(450)
  local pm = U.PlayerMap()
  local shown, out, quests = {}, {}, {}
  for _, g in ipairs(groups) do
    local fresh = {}
    for _, it in ipairs(g.items) do
      local key = it.qid .. ":" .. tostring(it.text)
      if not shown[key] then shown[key] = true; table.insert(fresh, it) end
    end
    if #fresh > 0 then
      local nq, seen = 0, {}
      for _, it in ipairs(fresh) do if not seen[it.qid] then seen[it.qid] = true; nq = nq + 1 end; quests[it.qid] = true end
      out[#out + 1] = { where = direction(pm, g.x, g.y) or "nearby", items = fresh, nq = nq }
    end
  end
  local nq = 0 for _ in pairs(quests) do nq = nq + 1 end
  return out, nq
end

-- Is there anything for the side column?
local function sideWanted()
  local nearOn = (near.nq or 0) > 0
  local partyOn = party.data ~= nil and (party.data.size > 1 or (J.partner and J.partner.name)) and true or false
  local handOn = hero.handin and hero.handin.want == true
  return nearOn or partyOn or handOn, nearOn, partyOn, handOn
end

-- Lays the side column out (only what has something to show); returns whether anything is shown.
local function layoutSide(on)
  local k = K()
  local col = near.col
  local W = tonumber(col:GetWidth()) or SIDE_W
  if W < 100 then W = SIDE_W end
  local H = tonumber(col:GetHeight()) or 500
  local y = 0
  local groups = near.groups or {}
  local _, wantNear, wantParty, wantHand = sideWanted()
  for _, r in ipairs(near.rows) do r:Hide() end
  local nearOn = on and wantNear
  near.sec:SetShown(nearOn); near.map:SetShown(nearOn and J.Map ~= nil)
  local function section(s)
    s:ClearAllPoints(); s:SetPoint("TOPLEFT", col, "TOPLEFT", 0, -y); s:SetPoint("TOPRIGHT", col, "TOPRIGHT", 0, -y); s:Show()
    y = y + 28
  end
  if nearOn then
    section(near.sec)
    local n = 0
    for _, g in ipairs(groups) do
      for _, it in ipairs(g.items) do
        if n >= NEAR_ROWS then break end
        n = n + 1
        local r = near.rows[n]
        r:ClearAllPoints(); r:SetPoint("TOPLEFT", col, "TOPLEFT", 0, -y); r:SetWidth(W)
        local name = (type(it.text) == "string" and it.text or ""):gsub(":%s*%d+/%d+$", ""):gsub(" slain$", "")
        local have, need = it.have or 0, it.need or 0
        r.count:SetText(need > 0 and (have .. " / " .. need) or "")
        local cw = (tonumber(r.count:GetStringWidth()) or 30) + 10
        r.text:SetWidth(math.max(40, W - cw)); ellipsize(r.text, name, W - cw)
        local where = (g.where == "around you") and "here" or g.where
        r.quest:SetWidth(W); ellipsize(r.quest, (it.title or "") .. "  ·  " .. where, W)
        r.prog:SetKind(it.done and "pos" or "storm")
        r.prog:SetFrac(need > 0 and math.min(1, have / need) or (it.done and 1 or 0))
        local tc = it.done and k.c.tx3 or k.c.tx
        r.text:SetTextColor(tc[1], tc[2], tc[3])
        r:Show()
        y = y + 60
      end
    end
    if near.map:IsShown() then near.map:ClearAllPoints(); near.map:SetPoint("TOPLEFT", col, "TOPLEFT", 0, -(y - 4)); y = y + 26 end
    y = y + 18
  end
  -- ready to turn in: the list itself (hero.handD) lives here while the column is shown
  local handOn = on and wantHand
  P.sideHand = handOn and true or false
  hand.sec:SetShown(handOn); hand.xp:SetShown(handOn and (hero.handXP or "") ~= "")
  local hd = hero.handD
  if handOn then
    section(hand.sec)
    if hand.xp:IsShown() then
      hand.xp:SetText(hero.handXP)
      hand.xp:ClearAllPoints(); hand.xp:SetPoint("RIGHT", hand.sec, "RIGHT", 0, 0)
      hand.sec.rule:ClearAllPoints(); hand.sec.rule:SetPoint("LEFT", hand.sec.label, "RIGHT", 12, 0); hand.sec.rule:SetPoint("RIGHT", hand.xp, "LEFT", -12, 0)
    else
      hand.sec.rule:ClearAllPoints(); hand.sec.rule:SetPoint("LEFT", hand.sec.label, "RIGHT", 12, 0); hand.sec.rule:SetPoint("RIGHT", hand.sec, "RIGHT", 0, 0)
    end
    if hd:GetParent() ~= col then hd:SetParent(col) end
    -- as many rows as the column has room for (party below keeps its own room), the rest behind "+ N more"
    local partyRoom = (on and wantParty) and (28 + 38 * math.min(5, #((party.data or {}).members or {})) + 30) or 0
    local maxRows = math.max(1, math.floor((H - y - partyRoom - 30) / 38))
    local items = hero.handItems or {}
    if #items > maxRows then maxRows = math.max(1, maxRows) end
    local h, rest = placeHand(W, maxRows)
    hand.shown = #items - rest
    hd.open = true; hd.cur = hd.full
    hd:ClearAllPoints(); hd:SetPoint("TOPLEFT", col, "TOPLEFT", 0, -y); hd:SetWidth(W); hd:SetHeight(h); hd:Show()
    y = y + h
    if rest > 0 then
      hand.more:SetLabel("+ " .. rest .. " more ready")
      hand.more:ClearAllPoints(); hand.more:SetPoint("TOPLEFT", col, "TOPLEFT", 40, -y); hand.more:Show()
      y = y + 28
    else hand.more:Hide() end
    y = y + 18
  else
    hand.more:Hide()
    if hd:GetParent() == col then hd:Hide() end
  end
  -- party, only when grouped
  local pt = party.data
  local partyOn = on and wantParty
  party.sec:SetShown(partyOn); party.meta:SetShown(partyOn)
  for _, r in ipairs(party.rows) do r:Hide() end
  for _, t in ipairs(party.chips) do t:Hide() end
  if partyOn then
    section(party.sec)
    party.meta:ClearAllPoints(); party.meta:SetPoint("RIGHT", party.sec, "RIGHT", 0, 0)
    party.sec.rule:ClearAllPoints(); party.sec.rule:SetPoint("LEFT", party.sec.label, "RIGHT", 12, 0); party.sec.rule:SetPoint("RIGHT", party.meta, "LEFT", -12, 0)
    for i, m in ipairs(pt.members) do
      local r = party.rows[i]
      if not r then break end
      r:ClearAllPoints(); r:SetPoint("TOPLEFT", col, "TOPLEFT", 0, -y); r:SetWidth(W)
      if m.class then local cr, cg, cb = U.ClassColor(m.class); r.name:SetTextColor(cr, cg, cb) else r.name:SetTextColor(k.c.tx[1], k.c.tx[2], k.c.tx[3]) end
      r.lvl:SetText(m.level and ("level " .. m.level) or "")
      -- A long name is shortened so the level beside it stays inside the column (live gate: a 40-character name left it by 157 units).
      local lw = (tonumber(r.lvl:GetStringWidth()) or 50) + 8
      local nw = math.max(40, W - 36 - lw)
      r.name:SetWidth(0); r.name:SetText(m.name or "?")
      if (tonumber(r.name:GetStringWidth()) or 0) > nw then r.name:SetWidth(nw); ellipsize(r.name, m.name or "?", nw) end
      r.crest:SetClass(m.class)
      r.caps:SetWidth(W - 36); ellipsize(r.caps, m.capsText or "", W - 36)
      r:Show()
      y = y + 40
    end
    if party.list and #party.list > 0 then y = y + 4 end
    -- (2026-11-13 gate) only the lines that fit the column: when one more would leave it, the last line that fits says how many
    -- more there are (the Party heading's tooltip lists everyone)
    local list = party.list or {}
    local fits = math.max(0, math.floor((H - y + 3) / 20))
    if #list > fits and fits >= 1 then
      local cut = {}
      for i = 1, fits - 1 do cut[i] = list[i] end
      cut[fits] = { "+" .. (#list - fits + 1) .. " more: hover the Party heading", "tx3" }
      list = cut
    elseif fits < 1 then list = {} end
    for i, t in ipairs(party.chips) do
      local d = list[i]
      if d then
        local lead, rest = tostring(d[1]):match("^(.-:)%s*(.*)$")
        local tc = k.c[d[2]] or k.c.tx2
        local txt = lead and (k.col(tc, lead) .. " " .. rest) or k.col(tc, d[1])
        t:SetWidth(W); ellipsize(t, txt, W)
        t:ClearAllPoints(); t:SetPoint("TOPLEFT", col, "TOPLEFT", 0, -y); t:Show()
        y = y + 20
      end
    end
  end
  return nearOn or partyOn or handOn
end

local function refreshSide()
  local groups, nq = nearData()
  near.groups, near.nq = groups, nq
  -- the chip form's tooltip
  local tl = {}
  for _, g in ipairs(groups) do
    for _, it in ipairs(g.items) do
      if #tl >= 6 then break end
      local name = (type(it.text) == "string" and it.text or ""):gsub(":%s*%d+/%d+$", ""):gsub(" slain$", "")
      tl[#tl + 1] = { name .. ((it.need or 0) > 0 and ("  " .. (it.have or 0) .. "/" .. it.need) or "") .. "  ·  " .. g.where, nil, 0.8, 0.85, 0.9 }
    end
  end
  if #tl > 0 then tl[#tl + 1] = { "Click to show these areas on the world map.", nil, 0.60, 0.66, 0.76 } end
  near.tipLines = #tl > 0 and tl or nil
  -- party
  local pt = J:Party()
  party.data = pt
  party.meta:SetText(pt.size == 2 and "Duo" or ("Party of " .. pt.size))
  for _, m in ipairs(pt.members) do
    local c = {}
    if m.me then
      local roleText = m.role and SC.ClassInfo.roles[m.role] or nil
      if roleText then c[#c + 1] = roleText .. (m.roleSource == "manual" and " (your choice)" or " (from your spec)") else c[#c + 1] = "Role not set (/h3z0ui role)" end
      if m.interrupt then c[#c + 1] = "Interrupt: " .. m.interrupt end
      if m.heal then c[#c + 1] = "Heals" end
    else
      c[#c + 1] = (m.className and (m.className .. " · ") or "") .. "role and abilities not shared"
    end
    m.capsText = table.concat(c, "  ·  ")
  end
  local chips = {}
  local partner = J.partner
  if partner and partner.name then
    local onlyMe, onlyThem = J:QuestDiff()
    local both = {}
    if partner.quests then
      for qid, q in pairs(J.logByID) do if partner.quests[qid] then table.insert(both, q.title) end end
      table.sort(both)
    end
    local function add(prefix, list, tn)
      if #list > 2 then table.insert(chips, { prefix .. #list .. " quests", tn })
      else for _, t in ipairs(list) do table.insert(chips, { prefix .. t, tn }) end end
    end
    add("Both: ", both, "pos")
    add("You only: ", onlyMe, "cau")
    add(partner.name .. " only: ", onlyThem, "cau")
    if partner.step then table.insert(chips, { partner.name .. ": step " .. partner.step, "tx2" }) end
    if not partner.quests then table.insert(chips, { partner.name .. "'s quests: not shared", "tx3" }) end
  end
  party.list = chips
  local pl = {}
  for _, m in ipairs(pt.members) do pl[#pl + 1] = { (m.name or "?") .. (m.level and ("  level " .. m.level) or ""), nil, 0.8, 0.85, 0.9 } end
  party.tipLines = #pl > 0 and pl or nil
end

-- Route statuses that need you get a tag; the rest are a quiet word.
local ACT_PASS = { BLOCKED = true }
local SOON = 3

---------------------------------------------------------------------------
-- Refresh
---------------------------------------------------------------------------
local function stepItems(g)
  local items = {}
  local isActive = J:Active() == g
  local ptr = isActive and J:Pointer(g) or 0
  local skipped = SC.cdb.skipped[g.id] or {}
  for i, s in ipairs(g.steps) do
    if J:Applies(s) then
      local done = isActive and J:StepDone(g, i)
      local pass = isActive and not done and J:Passable(g, i)
      local passLabel = pass and J.passLabels[pass]
      local status = "todo"
      if skipped[i] then status = "skip" elseif pass then status = (passLabel and ACT_PASS[passLabel[1]]) and "attention" or "pass" elseif done then status = "done" end
      if i == ptr then status = "cur" end
      local qid = J:StepID(s)
      local f = qid and J:Facts(qid)
      local fit = qid and not done and s.type == "accept" and J:Suitability(qid) or nil
      table.insert(items, {
        index = i, num = tostring(i), status = status, text = J:StepText(s), sub = done and "" or J:SubText(s), kind = s.type,
        why = J:Why(s), verdict = (not passLabel) and J:Verdict(s) or nil, fit = fit,
        level = not done and (s.type == "accept" or s.type == "complete") and f and f.level or nil,
        passLabel = passLabel, dim = (done or pass) and i ~= ptr, current = i == ptr, qid = qid, quest = s.quest,
      })
    end
  end
  -- What the trail shows: steps that were passed over without being needed
  -- (a turn-in for a quest you never took, a grey quest) are left out, and the
  -- finished steps before the last one fold into a single line, so the list
  -- starts at where you are.
  do
    local cur
    for i, it in ipairs(items) do if it.status == "cur" then cur = i end end
    local kept, folded = {}, 0
    for i, it in ipairs(items) do
      if it.status == "pass" and i ~= cur then
        -- left out
      elseif it.status == "done" and cur and i < cur - 1 then
        folded = folded + 1
      else
        table.insert(kept, it)
      end
    end
    if folded > 0 then
      table.insert(kept, 1, { summary = true, index = 0, num = "", status = "done", text = folded .. (folded == 1 and " step done" or " steps done"), sub = "", look = "done" })
    end
    items = kept
  end
  -- How each step reads on the trail: done, the current step, the next
  -- few (soon), and later; skipped and passed steps step back.
  local soon = 0
  for _, it in ipairs(items) do
    if it.status == "cur" then it.look = "cur"
    elseif it.status == "done" then it.look = "done"
    elseif it.status == "skip" or it.status == "pass" then it.look = "skip"
    elseif it.status == "attention" then it.look = "attention"
    elseif (ptr > 0 and it.index > ptr or ptr == 0) and soon < SOON then it.look = "soon"; soon = soon + 1
    else it.look = "later" end
  end
  for i, it in ipairs(items) do
    local walked = it.look == "done" or it.look == "cur" or it.look == "skip"
    local nextWalked = items[i + 1] and (items[i + 1].look == "done" or items[i + 1].look == "cur" or items[i + 1].look == "skip")
    it.railUp = walked and "done" or "ahead"
    it.railDn = (walked and nextWalked) and "done" or "ahead"
    it.first, it.last = i == 1, i == #items
  end
  return items, ptr
end

local function liveItems()
  local out = {}
  for i, it in ipairs(J:LiveItems()) do
    table.insert(out, {
      live = true, num = tostring(i), status = i == 1 and "cur" or "todo", look = i == 1 and "cur" or (i <= 1 + SOON and "soon" or "later"),
      railUp = "ahead", railDn = "ahead", first = i == 1, last = i == #J:LiveItems(),
      text = it.text, sub = it.dist and (string.format("%d yd", it.dist)) or (it.map and U.MapName(it.map) or "location unknown"),
      verdict = it.verdict, current = i == 1, kind = it.complete and "turnin" or "complete",
      map = it.map, x = it.x, y = it.y, questID = it.quest and it.quest.questID,
    })
  end
  return out
end

local function planItems()
  local items = {}
  for _, q in pairs(J.logByID) do
    if q.complete then
      local held = J:IsHeld(q.title, q.questID)
      local verdict = held and "hold" or "turn"
      local why = held and tostring(held) or "Ready to hand in"   -- (M7: shown as just the reward when there is one: the tag already says "Turn in now")
      local detail = held and nil or "Ready. Hand it in when you pass the quest giver."
      -- What it is worth (an estimate read at your level). Read only: Hold and the verdict are untouched.
      local qx = SC.Essentials and SC.Essentials.QuestXP
      local xpText = qx and J:XPHintsOn() and qx:QuestText(q.questID)
      if xpText then
        xpText = xpText:gsub(", counts toward Lv %d+", "")
        local short = xpText:match("^(.-),%s") or xpText
        if not held then why = "est. " .. short else why = why .. " · est. " .. short end
        detail = (detail and (detail .. " ") or "") .. "Estimated reward: " .. xpText .. "."
      end
      if J:IsClassQuest(q.title, q.questID) then verdict, why, detail = "dont", "Class quest: hand in now", nil end
      table.insert(items, { kind = "quest", title = q.title, qid = q.questID, verdict = verdict, why = why, detail = detail })
    end
  end
  table.sort(items, function(a, b) return (a.title or "") < (b.title or "") end)
  for _, m in ipairs(J:Missed()) do
    table.insert(items, { kind = "missed", index = m.index, title = J:StepText(m.step), chipText = "MISSED", chipColor = "danger",
      why = "Passed, not finished", detail = "Step " .. m.index .. " was passed but never finished." })
  end
  for i, sk in ipairs(J:SkippedList()) do
    if i > 6 then break end
    table.insert(items, { kind = "skippedq", qid = sk.qid, title = sk.title, chipText = "SKIPPED", chipColor = "slate2",
      why = (sk.done and "Turned in anyway" or (sk.blocks > 0 and ("Blocks " .. sk.blocks) or "Click to restore")),
      detail = (sk.done and "Turned in anyway. " or "") .. (sk.blocks > 0 and ("Skipping it blocks " .. sk.blocks .. " later steps.") or "") })
  end
  for _, cq in ipairs(J:ClassQuestOverview()) do
    if cq.state ~= "done" and cq.state ~= "later" then
      local st = J.classQuestStates[cq.display or cq.state]
      table.insert(items, { kind = "class", title = cq.q.title .. "  " .. UI.C("muted", "lvl " .. (cq.q.level or "?")), chipText = st[1], chipColor = st[2], why = cq.why, detail = cq.why })
    end
  end
  return items
end

local function coordsText(t)
  if not (t and t.map and t.x and t.y) then return nil end
  return U.FormatCoords(t.x, t.y)
end

-- The hero's tags and reasons for a quest step.
local QUIET = { active = true, ready = true, done = true }
local function questTags(qid, stepType)
  if not qid then return nil, nil end
  local tags, why = {}, {}
  local key, reason = J:Availability(qid)
  local st = J.STATES[key]
  -- On a hand-in or objective step the title already says the quest is in
  -- progress or ready; the state is shown when it adds something.
  if st and not (stepType ~= "accept" and QUIET[key]) then table.insert(tags, { st[1], st[2] }) end
  local f = J:Facts(qid)
  if f.type == "group" then table.insert(tags, { "Group quest", "cau" }) elseif f.elite then table.insert(tags, { "Elite", "cau" }) end
  table.insert(why, { reason, 1, 1, 1 })
  local fit, fwhy, conf = J:Suitability(qid)
  if fit then
    table.insert(tags, { J.FITS[fit][1], J.FITS[fit][2] })
    for _, l in ipairs(fwhy or {}) do table.insert(why, { l }) end
    if conf then table.insert(why, { conf, 0.53, 0.59, 0.67 }) end
  end
  if not f.known then table.insert(why, { "Not in H3z0 UI's quest data: level and prerequisites unknown.", 0.53, 0.59, 0.67 }) end
  return tags, why
end
local function buildZones(f)
  local k = K()
  zones.chips = {}
  local x = 0
  local entries = {}
  for _, b in ipairs(J.brackets) do entries[#entries + 1] = { b.id, b.label } end
  entries[#entries + 1] = { "live", "Live" }
  for i, e in ipairs(entries) do
    local ch = k.Chip(f, e[2], e[1] == "live" and k.p.tide or k.p.gold, function() viewBracket, viewGuide = e[1], nil; P:Refresh() end)
    ch.bid = e[1]
    zones.chips[i] = ch
  end
  zones.note = UI.Soft(k.Text(f, "text", 12, "tx3", "LEFT")); zones.note:SetWordWrap(false)
  zones.list = UI.List(f, 62, function(row)
    row.title = UI.Soft(k.Text(row, "title", 18, "tx", "LEFT")); row.title:SetWordWrap(false)
    row.meta = UI.Soft(k.Text(row, "text", 12.5, "tx3", "LEFT")); row.meta:SetWordWrap(false)
    row.tag = k.Tag(row, "small"); row.tag:Hide()
    row.head = UI.Soft(k.Text(row, "bold", 11.5, "tx3", "LEFT"))
    row:SetScript("OnClick", function(r)
      local it = r.item
      if it.header then
        if it.others then P.showOthers = not P.showOthers; P:Refresh() end
        return
      end
      if it.live then viewBracket, viewGuide = "live", nil
      else viewGuide = it.guide end
      P:SetTab("now")
    end)
    row.OnEnterRow = function(r)
      local it = r.item
      if it.guide then showTip(r, it.guide.title or it.guide.id, { { (it.guide.levels or "") .. " · " .. #it.guide.steps .. " steps", nil, 0.8, 0.85, 0.9 }, { it.confidence or "", nil, 0.60, 0.66, 0.76 }, { "Click to open this guide on the route.", nil, 0.60, 0.66, 0.76 } }, { "right", "left" })
      elseif it.live then showTip(r, "Live mode", { { "Ranks the quests in your log by distance, using the game's own quest markers.", nil, 0.8, 0.85, 0.9 } }, { "right", "left" }) end
    end
  end, function(row, item)
    local k2 = K()
    row.head:Hide(); row.title:Hide(); row.meta:Hide(); row.tag:Hide()
    if item.header then
      row.head:SetText(item.text); row.head:ClearAllPoints(); row.head:SetPoint("LEFT", 16, 0); row.head:Show()
      row.rowH = 36
      row.selected = false
      return
    end
    row.rowH = 62
    row.title:ClearAllPoints(); row.title:SetPoint("TOPLEFT", 16, -11); row.title:SetText(item.title or ""); row.title:Show()
    row.meta:ClearAllPoints(); row.meta:SetPoint("TOPLEFT", 16, -36); row.meta:SetText(item.meta or ""); row.meta:Show()
    local right = 14
    if item.tag then row.tag:Set(item.tag[1], item.tag[2]); row.tag:ClearAllPoints(); row.tag:SetPoint("RIGHT", -14, 0); right = 14 + (tonumber(row.tag:GetWidth()) or 70) + 10 end
    local rw = tonumber(row:GetWidth()) or 600
    row.title:SetWidth(math.max(60, rw - 16 - right)); row.meta:SetWidth(math.max(60, rw - 16 - right))
    row.selected = item.active == true
  end)
  zones.list:SetEmpty("No guides for this level range yet. Use Live mode, or record your own route from the More menu.")
  zones.f = f
end

local function layoutZones()
  local W = tonumber(zones.f:GetWidth()) or 800
  local x, y = 0, 0
  for _, ch in ipairs(zones.chips) do
    local w = tonumber(ch:GetWidth()) or 70
    if x > 0 and x + w > W then x, y = 0, y + 32 end
    ch:ClearAllPoints(); ch:SetPoint("TOPLEFT", zones.f, "TOPLEFT", x, -y)
    x = x + w + 8
  end
  zones.note:ClearAllPoints(); zones.note:SetPoint("TOPLEFT", zones.f, "TOPLEFT", 2, -(y + 40))
  zones.list:ClearAllPoints()
  zones.list:SetPoint("TOPLEFT", zones.f, "TOPLEFT", 0, -(y + 62)); zones.list:SetPoint("TOPRIGHT", zones.f, "TOPRIGHT", 0, -(y + 62))
  local room = (tonumber(zones.f:GetHeight()) or 400) - (y + 62) - 6
  zones.list:SetHeight(math.max(60, room))
end

local function zoneItems()
  local items = {}
  local active = J:Active()
  local fit, other = {}, {}
  if viewBracket ~= "live" then fit, other = J:GuidesInBracket(viewBracket) end
  items[#items + 1] = { live = true, title = "Live mode", meta = "The quests in your log, nearest first", tag = viewBracket == "live" and { "Showing", "brass" } or nil, active = viewBracket == "live" }
  local function add(g)
    local conf = J:Confidence(g)
    local word = conf[1]:sub(1, 1) .. conf[1]:sub(2):lower()
    local isActive = g == active
    local shown = viewGuide == g or (viewGuide == nil and isActive)
    items[#items + 1] = { guide = g, title = g.title or g.id, active = isActive, confidence = word,
      meta = (g.levels or "") .. "  ·  " .. #g.steps .. " steps  ·  " .. word,
      tag = isActive and { "Your guide", "brass" } or (shown and { "Previewing", "tide" } or nil) }
  end
  if #fit > 0 or viewBracket == "live" then
    if viewBracket ~= "live" then items[#items + 1] = { header = true, text = "GUIDES FOR LEVELS " .. tostring(viewBracket):gsub("-", "–") } end
  end
  for _, g in ipairs(fit) do add(g) end
  if #other > 0 then
    items[#items + 1] = { header = true, others = true, text = (P.showOthers and "OTHER START ZONES" or ("SHOW OTHER START ZONES (" .. #other .. ")")) }
    if P.showOthers then for _, g in ipairs(other) do add(g) end end
  end
  return items
end

---------------------------------------------------------------------------
-- SKIPS tab: what was skipped or passed (click to put it back), and the class quests Journey will not skip.
---------------------------------------------------------------------------
local function buildSkips(f)
  local k = K()
  skips.note = UI.Soft(k.Text(f, "text", 12.5, "tx2", "LEFT")); skips.note:SetWordWrap(true)
  skips.undo = k.Secondary(f, "Undo skip-ahead", function() if not J:UndoJump() then SC:Print("No skip-ahead to undo.") end; P:Refresh() end, 28)
  skips.restore = k.Secondary(f, "Restore all skipped", function() J:RestoreAll(); P:Refresh() end, 28)
  skips.list = UI.List(f, 52, function(row)
    row.qmark = k.QuestMark(row, 22); row.qmark:SetPoint("LEFT", 12, 0)
    row.title = UI.Soft(k.Text(row, "semi", 14, "tx", "LEFT")); row.title:SetWordWrap(false)
    row.sub = UI.Soft(k.Text(row, "text", 12, "tx3", "LEFT")); row.sub:SetWordWrap(false)
    row.tag = k.Tag(row, "small")
    row.head = UI.Soft(k.Text(row, "bold", 11.5, "tx3", "LEFT"))
    row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    row:SetScript("OnClick", function(r, btn)
      local it = r.item
      if it.kind == "missed" and btn == "RightButton" then J:ToggleSkip(it.index)
      elseif it.kind == "missed" then J:GoToStep(it.index)
      elseif it.kind == "skippedq" then J:RestoreQuest(it.qid) end
      P:Refresh()
    end)
    row.OnEnterRow = function(r)
      local it = r.item
      if it.header then return end
      local how = { missed = "Click to go back to this step. Right-click to skip it for good.", skippedq = "Click to restore the quest to your route.",
        class = "Class quests are never skipped by the guide." }
      showTip(r, it.title, { it.detail and { it.detail, nil, 0.8, 0.85, 0.9 } or nil, how[it.kind] and { how[it.kind], nil, 0.60, 0.66, 0.76 } or nil }, { "right", "left" })
    end
  end, function(row, item)
    local k2 = K()
    row.head:Hide(); row.title:Hide(); row.sub:Hide(); row.tag:Hide(); row.qmark:Hide()
    if item.header then
      row.head:SetText(item.text); row.head:ClearAllPoints(); row.head:SetPoint("LEFT", 16, 0); row.head:Show(); row.rowH = 34; return
    end
    row.rowH = 52
    row.qmark:Show(); row.qmark:Set(item.kind == "class" and "!" or "?", item.kind ~= "class")
    row.title:ClearAllPoints(); row.title:SetPoint("TOPLEFT", 46, -9); row.title:SetText(item.title or ""); row.title:Show()
    row.sub:ClearAllPoints(); row.sub:SetPoint("TOPLEFT", 46, -29); row.sub:SetText(item.why or ""); row.sub:Show()
    row.tag:Set(UI.Sentence(item.chipText or ""), tone(item.chipColor or "tx3")); row.tag:ClearAllPoints(); row.tag:SetPoint("RIGHT", -12, 0)
    local rw = tonumber(row:GetWidth()) or 600
    local right = 12 + (tonumber(row.tag:GetWidth()) or 60) + 12
    row.title:SetWidth(math.max(60, rw - 46 - right)); row.sub:SetWidth(math.max(60, rw - 46 - right))
  end)
  skips.list:SetEmpty("Nothing skipped. Steps you skip or pass without finishing appear here, and one click puts them back.")
  skips.f = f
end

local function layoutSkips()
  local W = tonumber(skips.f:GetWidth()) or 800
  skips.restore:ClearAllPoints(); skips.restore:SetPoint("TOPRIGHT", skips.f, "TOPRIGHT", 0, 0)
  skips.undo:ClearAllPoints(); skips.undo:SetPoint("RIGHT", skips.restore, "LEFT", -8, 0)
  skips.undo:SetShown(J:LastJump() ~= nil)
  skips.note:ClearAllPoints(); skips.note:SetPoint("TOPLEFT", skips.f, "TOPLEFT", 2, -6)
  skips.note:SetWidth(math.max(120, W - (J:LastJump() and 340 or 200)))
  skips.list:ClearAllPoints()
  skips.list:SetPoint("TOPLEFT", skips.f, "TOPLEFT", 0, -44); skips.list:SetPoint("TOPRIGHT", skips.f, "TOPRIGHT", 0, -44)
  skips.list:SetHeight(math.max(60, (tonumber(skips.f:GetHeight()) or 400) - 50))
end

---------------------------------------------------------------------------
-- Build
---------------------------------------------------------------------------
-- A back link at the top of the secondary views (guides, skipped steps): the route is the page.
local function backLink(f)
  local k = K()
  local b = Link(f, "Back to the route", k.p.tide, function() P:SetTab("now") end)
  b.icon = k.Tex(b, "I_left", "ARTWORK", k.p.tide); b.icon:SetSize(10, 10); b.icon:SetPoint("LEFT", 0, 0)
  b.text:ClearAllPoints(); b.text:SetPoint("LEFT", 16, 0)
  b:SetWidth((tonumber(b.text:GetStringWidth()) or 100) + 18)
  b:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
  return b
end

local function build(p)
  page = p
  buildBar(p)
  local function content()
    local f = CreateFrame("Frame", nil, p)
    f:SetPoint("TOPLEFT", PAD, -66); f:SetPoint("BOTTOMRIGHT", -PAD, 8)
    return f
  end
  -- the route (Now; Route is the same view with more steps open)
  local fn = content(); frames.now = fn; frames.route = fn
  local colL = CreateFrame("Frame", nil, fn)
  local colR = CreateFrame("Frame", nil, fn)
  page.colL, page.colR = colL, colR
  buildRouteView(colL)
  buildSide(colR)
  fn:HookScript("OnSizeChanged", function() if P.LayoutPage then P.LayoutPage() end end)
  -- guides and level ranges; skipped steps
  local fz = content(); frames.zones = fz
  zones.back = backLink(fz)
  local zi = CreateFrame("Frame", nil, fz); zi:SetPoint("TOPLEFT", 0, -34); zi:SetPoint("BOTTOMRIGHT", 0, 0)
  buildZones(zi)
  local fs = content(); frames.skips = fs
  skips.back = backLink(fs)
  local si = CreateFrame("Frame", nil, fs); si:SetPoint("TOPLEFT", 0, -34); si:SetPoint("BOTTOMRIGHT", 0, 0)
  buildSkips(si)
  P:SetTab(P.tab or "now", true)
end

-- Tabs are views now: "now" (the route), "route" (the route with more steps open), "zones" and "skips" (reached from the guide chip,
-- the skipped chip and the overflow menu). Unknown names fall back to the route.
function P:SetTab(key, quiet)
  if key ~= "now" and key ~= "route" and key ~= "zones" and key ~= "skips" then key = "now" end
  P.tab = key
  if key == "route" then R.userShown = math.max(R.userShown or 0, 40) end
  local shown = (key == "route") and "now" or key
  for id, f in pairs(frames) do if id ~= "route" then f:SetShown(id == shown) end end
  if P.LayoutPage then P.LayoutPage() end   -- the toolbar follows the route's box only on the route
  if not quiet then P:Refresh() end
end

---------------------------------------------------------------------------
-- Page layout: the route column (up to ROUTE_MAX wide) and the side column beside it when there is room and something to show
---------------------------------------------------------------------------
function P.LayoutPage()
  if not page or not page.colL then return end
  local fn = frames.now
  local W = tonumber(fn:GetWidth()) or 0
  if W < 200 then W = 860 end
  local H = tonumber(fn:GetHeight()) or 0
  if H < 100 then H = 500 end
  local wantSide = sideWanted() and true or false
  local sideRoom = W - SIDE_W - SIDE_GAP >= 520
  local sideOn = wantSide and sideRoom and not P.find
  local routeW = math.min(ROUTE_MAX, sideOn and (W - SIDE_W - SIDE_GAP) or W)
  -- Wide windows: the route and its side column are one composition centred in the page, and the toolbar shares its edges,
  -- instead of hugging the left and leaving the right empty. Below a clear surplus it stays left-aligned. The box is sized
  -- from whether the column is wanted (not whether Find hides it), so typing in Find never shifts the page.
  local boxSide = wantSide and sideRoom
  local contentW = math.min(ROUTE_MAX, boxSide and (W - SIDE_W - SIDE_GAP) or W) + (boxSide and (SIDE_GAP + SIDE_W) or 0)
  local ox = (W - contentW >= 160) and math.floor((W - contentW) / 2) or 0
  P.contentX, P.contentW = ox, (ox > 0) and contentW or W
  page.colL:ClearAllPoints(); page.colL:SetPoint("TOPLEFT", fn, "TOPLEFT", ox, 0); page.colL:SetSize(routeW, H)
  if bar.frame then
    local bx = (P.tab == "zones" or P.tab == "skips") and 0 or ox
    bar.frame:ClearAllPoints(); bar.frame:SetPoint("TOPLEFT", page, "TOPLEFT", PAD + bx, -14); bar.frame:SetPoint("TOPRIGHT", page, "TOPRIGHT", -PAD - bx, -14)
  end
  page.colR:ClearAllPoints(); page.colR:SetPoint("TOPLEFT", page.colL, "TOPRIGHT", SIDE_GAP, 0); page.colR:SetSize(SIDE_W, H)
  page.colR:SetShown(sideOn)
  R.colW = routeW - 10    -- room for the thumb
  R.scroll:ClearAllPoints(); R.scroll:SetPoint("TOPLEFT", page.colL, "TOPLEFT", 0, 0); R.scroll:SetSize(routeW - 6, H)
  layoutSide(sideOn)
  -- no room for the column: Near you and Party ride in the toolbar as chips (the hand-ins go under the step's plate)
  local nearChip = wantSide and not sideOn and (near.nq or 0) > 0
  local partyChip = wantSide and not sideOn and party.data and party.data.size > 1
  bar.near:SetShown(nearChip and true or false)
  if nearChip then bar.near.text:SetText((near.nq == 1 and "1 quest" or (near.nq .. " quests")) .. " near you"); sizePill(bar.near) end
  bar.party:SetShown(partyChip and true or false)
  if partyChip then bar.party.text:SetText(party.data.size == 2 and "Duo" or ("Party of " .. party.data.size)); sizePill(bar.party) end
  fitBar()
  P.Relayout()
end

---------------------------------------------------------------------------
-- The model: what the route shows for the guide in view (active, preview), live mode or no guide
---------------------------------------------------------------------------
local function shortXP(qid)
  local qx = SC.Essentials and SC.Essentials.QuestXP
  if not (qx and J:XPHintsOn()) then return nil end
  local t = qx:QuestText(qid)
  if not t then return nil end
  return (t:gsub(", counts toward Lv %d+", ""):gsub(", recheck after levelling", ""):gsub(" %(last read%)", ""))
end

local function handinData(items)
  if #items == 0 then return nil end
  local out = {}
  for _, it in ipairs(items) do it.xp = shortXP(it.qid); out[#out + 1] = it end
  local xp
  local H = J.XPH
  local s, qx
  if H and H.Snap then s, qx = H.Snap() end
  if s and qx and (s.totalFree or 0) > 0 then
    xp = qx.XPText(s.totalFree, s.unknownFree) .. " XP"
    local p = s.projFree
    if p and not p.unavailable and (p.levelsGained or 0) > 0 then xp = xp .. "  ·  Lv " .. p.level .. ((s.unknownFree > 0 or p.partial) and "+" or "") end
  end
  return { items = out, xp = xp }
end

-- The ahead-of-guide line (the drift advice: Resume or Review), or missed steps.
local function alertData()
  local A = SC.Advisor
  local fn = A and A.providers and A.providers.drift
  local ok, a = false, nil
  if fn then ok, a = pcall(fn) end
  if not ok or not a then return nil end
  if a.action then
    return { text = "Ahead of the guide  ·  " .. (a.chip == "REVIEW" and "Review" or "Resume"), why = a.why, fn = a.action }
  end
  if a.chip == "MISSED" then return { text = a.text, why = a.why or "", fn = function() P:SetTab("skips") end } end
  return nil
end

-- The finished steps of the active guide before `ptr`: count, and the most recent twelve (oldest first).
local function doneData(g, ptr)
  local n, list = 0, {}
  for i = 1, (ptr or 1) - 1 do
    local s = g.steps[i]
    if J:Applies(s) and J:StepDone(g, i) then
      n = n + 1
      list[#list + 1] = { index = i, text = J:StepText(s), kind = s.type, look = "done", qid = J:StepID(s), quest = s.quest }
      if #list > 12 then table.remove(list, 1) end
    end
  end
  return n, list
end

local SRC = { recorded = "recorded by a player", quest = "the game's quest marker", guide = "the guide's coordinates", approx = "the guide's coordinates (approximate)" }

local function guideHero(g, ptr, items, curIdx)
  local k = K()
  local s = g.steps[ptr]
  local t = J.target
  local total = #g.steps
  local qid = s and J:StepID(s)
  local quest = s and J:IsQuestStep(s)
  local atStep = t and t.index == ptr and t.map
  local kd = kindOf(s and s.type)
  local zoneName = atStep and (U.MapName(t.map) or t.zone) or nil
  if not zoneName or zoneName == "" then zoneName = g.zone or g.title end
  -- the place line: the giver or place, the zone, the coordinates (dropped in that order when it is too long)
  local who = s and s.npc and s.type ~= "complete" and s.npc or nil
  local coords = atStep and coordsText(t) or nil
  local placeAlts
  local bits = {}
  if who then bits[#bits + 1] = who end
  if atStep and zoneName then bits[#bits + 1] = zoneName end
  if coords then bits[#bits + 1] = coords end
  if #bits > 0 then
    placeAlts = { table.concat(bits, "  ·  ") }
    if coords and #bits > 1 then table.remove(bits); placeAlts[#placeAlts + 1] = table.concat(bits, "  ·  ") end
    if who and #bits > 1 then placeAlts[#placeAlts + 1] = who end
  elseif not atStep then
    placeAlts = { "No location recorded for this step" }
  end
  -- objectives of the quest you are on
  local q = s and s.type == "complete" and J:InLog(s)
  local objs = {}
  for _, ob in ipairs((q and q.objectives) or {}) do
    table.insert(objs, { text = ((type(ob.text) == "string" and ob.text or ""):gsub(":%s*%d+/%d+$", ""):gsub(" slain$", "")), have = U.Num(ob.numFulfilled) or 0, need = U.Num(ob.numRequired) or 0, done = ob.finished })
  end
  -- why this step: the guide's note, the reasons, the quest's state and fit
  local why = {}
  if s and s.note and s.note ~= s.text then why[#why + 1] = { s.note } end
  local reason = s and J:Why(s) or ""
  if reason ~= "" and reason ~= s.note then why[#why + 1] = { reason, 0.92, 0.76, 0.42 } end
  local tags, qwhy = questTags(qid, s and s.type)
  for _, l in ipairs(qwhy or {}) do why[#why + 1] = { l[1], l[2] ~= 1 and l[2] or nil, l[3], l[4] } end
  local facts = {}
  for _, tg in ipairs(tags or {}) do facts[#facts + 1] = tg[1] end
  local v = s and J:Verdict(s)
  if v and v ~= "skip" and VERDICT[v] then table.insert(facts, 1, VERDICT[v][1]) end
  do
    local others, n = {}, 0
    for _, grp in ipairs(J:HereNow(300)) do
      for _, it in ipairs(grp.items) do if it.qid and it.qid ~= qid and not others[it.qid] then others[it.qid] = true; n = n + 1 end end
    end
    if n > 0 then facts[#facts + 1] = n .. (n == 1 and " more quest" or " more quests") .. " to do here" end
  end
  if #facts > 0 then table.insert(why, 1, { table.concat(facts, "  ·  "), 0.85, 0.88, 0.94 }) end
  if t and t.earlier then why[#why + 1] = { "An earlier quest is still open; your place in the guide (step " .. tostring(t.saved) .. ") is kept.", 0.92, 0.76, 0.42 } end
  local conf = J:Confidence(g)
  local adv = {
    "Guide: " .. (g.title or g.id) .. (g.levels and (" (" .. g.levels .. ")") or "") .. "  ·  " .. conf[1]:sub(1, 1) .. conf[1]:sub(2):lower(),
    "Route profile: " .. J:Profile().label,
    "Step " .. ptr .. " of " .. total .. (qid and ("  ·  quest " .. tostring(qid)) or ""),
  }
  if atStep and t.src and SRC[t.src] then adv[#adv + 1] = "Position from " .. SRC[t.src] .. (t.verify and " (not yet checked in the live client)" or "") end
  -- the one primary action, and the small ones
  local alert = alertData()
  local manual = s and not quest and s.type ~= "level"
  local action, icons = nil, {}
  local canSkip = ptr < total
  if manual then
    action = { label = "Mark done", fn = function() J:CompleteCurrent(); P:Refresh() end, tip = "This step has no quest to watch: mark it done when you have done it (the step card's key binding does the same). Undo: click the step in the finished list." }
    if atStep then icons.map = true end
  elseif atStep then
    action = { label = "Show on map", fn = function() P.ShowOnMap() end, tip = "Pins this step on your map and starts the in-world marker. Shift-click also opens the world map." }
  end
  if action then icons.resume = true end
  icons.skip = canSkip
  local title = (s and quest and J:QuestLabel(s)) or (s and J:StepText(s)) or (t and t.text) or ""
  return {
    kind = s and s.type, kicker = "Now  ·  " .. kd.label,
    title = title, placeAlts = placeAlts, objs = objs, live = atStep and true or false,
    why = why, adv = adv, action = action or nil, icons = icons, undo = J:LastJump() ~= nil, alert = alert,
  }
end

local function findModel(g, items)
  local q = P.find
  local out, capped = {}, false
  local seen = {}
  local function hit(s) return type(s) == "string" and s:lower():find(q, 1, true) ~= nil end
  if g then
    local all = stepItems(g)
    for _, it in ipairs(all) do
      if not it.summary and (hit(it.text) or hit(it.quest)) then
        if #out >= 40 then capped = true break end
        out[#out + 1] = it
        if it.qid then seen[it.qid] = true end
      end
    end
    -- the folded finished steps are searched too
    local ptr = J:Active() == g and J:Pointer(g) or 0
    for i = 1, ptr - 1 do
      local s = g.steps[i]
      if not capped and J:Applies(s) and J:StepDone(g, i) and (hit(J:StepText(s)) or hit(s.quest)) then
        local dup = false
        for _, it in ipairs(out) do if it.index == i then dup = true end end
        if not dup then
          if #out >= 40 then capped = true break end
          table.insert(out, { index = i, text = J:StepText(s), kind = s.type, look = "done", qid = J:StepID(s), quest = s.quest, findWhere = "done" })
          if J:StepID(s) then seen[J:StepID(s)] = true end
        end
      end
    end
    table.sort(out, function(a, b) return (a.index or 0) < (b.index or 0) end)
  end
  -- quests in your log that are not on this route
  for qid, lq in pairs(J.logByID or {}) do
    if not seen[qid] and hit(lq.title) and #out < 40 then
      out[#out + 1] = { text = lq.title, look = "soon", kind = lq.complete and "turnin" or "complete", logOnly = true, findWhere = "in your log", qid = qid }
    end
  end
  return out, capped
end

local function liveModel()
  local items = liveItems()
  local m = { upcoming = {}, zone = nil, section = "Also in your log" }
  for i = 2, #items do m.upcoming[#m.upcoming + 1] = items[i] end
  local first = items[1]
  local located = first ~= nil and first.map ~= nil
  local tgt = located and { map = first.map, x = first.x, y = first.y, questID = first.questID, src = "quest" } or nil
  local h = {
    kind = first and (first.verdict == "turn" and "turnin" or "complete") or nil, kickColour = SL().c.storm,
    kicker = "Live mode  ·  nearest quest" .. (#items > 1 and ("  ·  " .. #items .. " in your log") or ""),
    title = first and first.text or "No quests in your log",
    placeAlts = first and (located and { U.MapName(first.map) .. "  ·  " .. (coordsText(first) or "") } or { "No position from the game's quest markers" }) or nil,
    live = located, target = tgt, icons = {},
  }
  if not first then h.note = "Accept quests and live mode ranks them by distance, using the game's own quest markers." end
  if located then
    h.action = { label = "Show on map", fn = function() P.ShowOnMap(tgt) end, tip = "Pins this quest on your map and starts the in-world marker. Shift-click also opens the world map." }
  else
    h.action = { label = "Back to the guide", fn = function() viewBracket = bracketForLevel(UnitLevel("player")); if J:Mode() == "live" then SC:Fire("SC_TOGGLE_MODE") end; P:Refresh() end,
      tip = "Shows the guide for your level range again." }
  end
  return m, h
end

-- Build the model for the view and paint it.
function P:RefreshRoute()
  if not page or not R.canvas then return end
  local k = K()
  local m, h = { upcoming = {} }, nil
  P.doneOpen = P.doneOpen and true or false
  if viewBracket == "live" then
    m, h = liveModel()
    if P.find then m.find, m.findCapped = findModel(nil) end
  elseif viewGuide then
    local g = viewGuide
    local active = J:Active() == g
    local items, ptr = stepItems(g)
    local curIdx
    for i, it in ipairs(items) do if it.look == "cur" then curIdx = i end end
    m.zone = g.zone or g.title
    m.section = ((active and "Next in ") or "Steps in ") .. (g.zone or g.title or "this guide")
    if P.find then m.find, m.findCapped = findModel(g, items) end
    if active and J.target and J.target.done then
      -- the guide is finished
      local nextG = g.next and J.guides[g.next]
      local n, list = doneData(g, #g.steps + 1)
      m.doneCount, m.lastDone, m.progress = n, list[#list], 1
      fillDone(list)
      h = { look = "summary", kicker = "Route complete  ·  " .. (g.title or g.id), kickColour = SL().c.pos, title = J.target.text or "Guide complete",
        note = (J.target.sub or ""):gsub("%s*Open Pathfinder to load it%.", ""), icons = {},
        action = nextG and { label = "Load " .. (nextG.title or nextG.id), fn = function() J:SetActive(nextG.id); viewGuide = nil; P:Refresh() end, tip = "Make the next guide your current guide." }
          or { label = "Choose the next guide", fn = function() P:SetTab("zones") end, tip = "Every level range and its guides." } }
    elseif active and curIdx then
      local n, list = doneData(g, ptr)
      m.doneCount = n
      m.lastDone = list[#list]
      fillDone(list)
      m.progress = #g.steps > 0 and math.max(0, ptr - 1) / #g.steps or 0
      for i = curIdx + 1, #items do m.upcoming[#m.upcoming + 1] = items[i] end
      h = guideHero(g, ptr, items, curIdx)
      local last = items[#items]
      if last and last.index == #g.steps or #m.upcoming == 0 then
        local nextG = g.next and J.guides[g.next]
        m.endText = "End of " .. (g.title or g.id) .. (nextG and ("  ·  next: " .. (nextG.title or nextG.id)) or "")
      end
    else
      -- a preview of another guide (or the active guide without a current step)
      local conf = J:Confidence(g)
      for i, it in ipairs(items) do if not it.summary then m.upcoming[#m.upcoming + 1] = it end end
      local total = #g.steps
      local cur = J:Active()
      local curNote = cur and cur ~= g and ("You are following " .. (cur.title or cur.id) .. ". ") or ""
      h = { look = "soon", kind = "zone", kickColour = SL().c.warn or SL().c.gold, edge = SL().c.slate, noHandin = true, preview = true,
        kicker = "Preview  ·  " .. (g.levels or "") .. "  ·  " .. total .. " steps  ·  " .. conf[1]:sub(1, 1) .. conf[1]:sub(2):lower(),
        title = g.title or g.id, note = curNote .. "Load " .. (g.title or "this guide") .. " to follow it instead; your progress in other guides is kept.",
        icons = { back = (cur ~= nil and cur ~= g) or nil },
        action = { label = "Load this guide", fn = function() J:SetActive(g.id); P:Refresh() end, tip = "Make this your current guide. The step card and waypoint follow it." } }
      m.endText = "End of " .. (g.title or g.id)
    end
    -- route progress on the folded node
    if (m.doneCount or 0) > 0 then
      local n, pct = m.doneCount, math.floor(100 * (m.progress or 0))
      R.sum.text:SetText(n .. (n == 1 and " step done" or " steps done"))
      R.sum.pct:SetText(pct .. "%")
      R.sum.zone:SetText(g.zone or g.title or "")
      R.sum.node:Paint("summary")
      R.sum.chev:SetTexture(k.tex(P.doneOpen and "I_collapse" or "I_expand"))
      R.sum.tipTitle = (g.title or g.id)
      R.sum.tipLines = { { string.format("%d of %d steps of this guide behind you (%d%%).", math.max(0, (J:Pointer(g) or 1) - 1), #g.steps, pct), nil, 0.8, 0.85, 0.9 },
        { "Click to show or fold the last steps you finished; click one to go back to it (undoable).", nil, 0.60, 0.66, 0.76 } }
    end
  else
    h = { look = "stop", noHandin = true, kicker = "No guide  ·  levels " .. tostring(viewBracket), kickColour = SL().c.tx3, edge = SL().c.slate, title = "No guides in this level range yet",
      note = "Use live mode for any quest in your log, or record your route (overflow menu, top right) and save it as a guide.", icons = {},
      action = { label = "Use live mode", fn = function() viewBracket = "live"; P:Refresh() end, tip = "Ranks the quests in your log by distance." } }
  end
  -- hand-ins: the chip under the objective (guide and live modes)
  local hand = {}
  for _, it in ipairs(planItems()) do if it.kind == "quest" then hand[#hand + 1] = it end end
  plan.items = hand
  if h and not h.noHandin then h.handin = handinData(hand) end
  -- the steps-ahead count resets when the step or the guide changes
  local key = tostring(viewGuide and viewGuide.id) .. ":" .. tostring(viewGuide and J:Pointer(viewGuide)) .. ":" .. tostring(viewBracket)
  local advanced = false
  if R.key ~= key then
    -- the guide moved on along the same route: the finished step folds away and the next objective eases in (below)
    local pg, pp = (R.key or ""):match("^(.-):(%d+):")
    advanced = viewGuide ~= nil and pg == tostring(viewGuide.id) and tonumber(pp) ~= nil and (J:Pointer(viewGuide) or 0) > tonumber(pp)
    R.key = key
    if P.tab ~= "route" then R.userShown = nil end
    R.offset = 0
  end
  R.model = m
  setHero(h or { title = "" })
  P.LayoutPage()
  if advanced and page:IsVisible() then
    -- motion only (plain frames, so it is safe in combat): the objective fades up, the last finished row and the line's new gold follow
    local function apply(v) hero.f:SetAlpha(0.25 + 0.75 * v); R.last:SetAlpha(v); hero.arriving = v < 1 end
    K().Settle(hero, "arrive", 0, apply)
    K().Tween(hero, "arrive", 1, 0.32, apply)
  elseif not hero.arriving then
    hero.f:SetAlpha(1); R.last:SetAlpha(1)
  end
end

function P:SkipStep()
  local g = J:Active()
  if not g then return end
  local p = J:Pointer(g)
  if not p or p >= #g.steps then SC:Print("Nothing to skip: this is the last step."); return end
  local how, plan2 = J:RequestJump(p + 1, "hero")
  if how == "none" then SC:Print("Nothing to skip here.") end
  P:Refresh()
end

-- Show on map: the waypoint (and the in-world marker); shift-click also opens the world map, never in combat.
function P.ShowOnMap(t)
  t = t or J.target
  if not (t and t.map and t.x) then SC:Print("No location for this step."); return end
  local ok = J:PlaceWaypoint(t, true)
  if IsShiftKeyDown and IsShiftKeyDown() and not (InCombatLockdown and InCombatLockdown()) and ToggleWorldMap and not (WorldMapFrame and WorldMapFrame:IsShown()) then pcall(ToggleWorldMap) end
  if ok and hero.action and hero.action:IsShown() and (hero.action.text:GetText() or "") == "Show on map" then
    hero.action:SetLabel("On your map")
    if C_Timer and C_Timer.After then C_Timer.After(2.5, function() if (hero.action.text:GetText() or "") == "On your map" then hero.action:SetLabel("Show on map") end end) end
  end
end

function P:Refresh()
  if not page or not page:IsShown() then return end
  local k = K()
  if not viewBracket then
    viewBracket = J:Mode() == "live" and "live" or bracketForLevel(UnitLevel("player"))
  end
  if SC.cdb.recording then bar.rec:Set("Recording", "neg") else bar.rec:Hide() end
  local qx = SC.Essentials and SC.Essentials.QuestXP
  plan.xpLines = (qx and J:XPHintsOn() and qx:Summary()) or nil
  if plan.xpLines and J.XPH then
    local ff = J.XPH.FinishFirst()
    if ff then plan.xpLines[#plan.xpLines + 1] = ff.text .. ". " .. ff.why end
  end
  -- the guide in view
  if viewBracket ~= "live" and not viewGuide then
    local fit = guideItems()
    local active = J:Active()
    local fitA, other = J:GuidesInBracket(viewBracket)
    for _, g in ipairs(fitA) do if g == active then viewGuide = active end end
    for _, g in ipairs(other) do if g == active then viewGuide = active end end
    viewGuide = viewGuide or fit[1]
  end
  local b = bar.route
  if viewBracket == "live" then
    b.titleFull = "Live mode"; b.title:SetText("Live mode"); b.meta:SetText("by distance")
  elseif viewGuide then
    local conf = J:Confidence(viewGuide)
    b.titleFull = viewGuide.title or viewGuide.id
    b.title:SetText(b.titleFull)
    b.meta:SetText((viewGuide.levels or "") .. (J:Active() == viewGuide and "" or " · preview"))
    b.full = (viewGuide.levels or "") .. " · " .. conf[1]:sub(1, 1) .. conf[1]:sub(2):lower() .. (J:Active() == viewGuide and "" or " · preview")
  else
    b.titleFull = "No guide"; b.title:SetText("No guide"); b.meta:SetText("levels " .. tostring(viewBracket))
  end
  b.full = b.full or (b.meta:GetText() or "")
  -- the guide's progress in the toolbar (the active guide only)
  local pr = bar.prog
  pr.want = false
  if viewBracket ~= "live" and viewGuide and J:Active() == viewGuide and #viewGuide.steps > 0 then
    local done = math.max(0, (J:Pointer(viewGuide) or 1) - 1)
    if J.target and J.target.done then done = #viewGuide.steps end
    local frac = math.min(1, done / #viewGuide.steps)
    pr.want = true
    pr.zone:SetText(viewGuide.zone or viewGuide.title or "")
    pr.pct:SetText(math.floor(100 * frac) .. "%")
    pr.bar:SetFrac(frac)
    pr.tipTitle = viewGuide.title or viewGuide.id
    pr.tipLines = { { string.format("%d of %d steps of this guide behind you.", done, #viewGuide.steps), nil, 0.8, 0.85, 0.9 } }
  end
  -- skipped and class quests (the chip opens the view)
  local items = planItems()
  local skipItems, classItems = {}, {}
  for _, it in ipairs(items) do
    if it.kind == "class" then classItems[#classItems + 1] = it
    elseif it.kind ~= "quest" then skipItems[#skipItems + 1] = it end
  end
  local nSkip = #skipItems
  bar.skipped:SetShown(nSkip > 0)
  if nSkip > 0 then bar.skipped.text:SetText(nSkip .. " skipped"); sizePill(bar.skipped) end
  refreshSide()
  P:RefreshRoute()
  -- ZONES
  zones.list:SetItems(zoneItems())
  for _, ch in ipairs(zones.chips) do
    local n = 0
    if ch.bid == "live" then n = #J:LiveItems() else local a, b2 = J:GuidesInBracket(ch.bid); n = #a + #b2 end
    ch:SetCount(n); ch:SetActive(ch.bid == viewBracket)
  end
  zones.note:SetText(viewBracket == "live" and "Live mode ranks the quests in your log by distance." or ("Guides for levels " .. tostring(viewBracket):gsub("-", "–") .. ". Click one to open it."))
  layoutZones()
  -- SKIPS
  local sitems = {}
  if #skipItems > 0 then
    sitems[#sitems + 1] = { header = true, text = "SKIPPED OR PASSED" }
    for _, it in ipairs(skipItems) do sitems[#sitems + 1] = it end
  end
  if #classItems > 0 then
    sitems[#sitems + 1] = { header = true, text = "CLASS QUESTS (NEVER SKIPPED)" }
    for _, it in ipairs(classItems) do sitems[#sitems + 1] = it end
  end
  skips.list:SetItems(sitems)
  skips.note:SetText("Steps you skip or pass without finishing appear here. Click one to put it back. Skipping ahead always shows what it leaves behind first.")
  layoutSkips()
end

-- Bring the current step to the top of the route.
function P:ScrollToCurrent() R.offset = 0; if P.Relayout then P.Relayout() end end

-- For the renderer and tests: show a level range or another guide.
function P:ShowBracket(id) viewBracket, viewGuide = id, nil; P:Refresh() end
function P:ShowGuide(g) viewGuide = g; P:Refresh() end
-- Leave a preview: back to the guide you are following (the preview hero's "Back to my route").
function P:BackToRoute() viewGuide = J:Active(); P:Refresh() end
-- For the renderer and tests: open a drawer ("why", "handin", "done", "more"), hover a row ahead, type into Find. They press the same
-- controls a player would.
function P.TestOpen(what)
  local b = (what == "why" and hero.why) or (what == "handin" and hero.handin) or (what == "done" and R.sum) or (what == "more" and R.more)
  if b and b:IsShown() then local fn = b:GetScript("OnClick"); if fn then fn(b, "LeftButton") end end
end
function P.TestHover(i)
  local r = R.rows[i]
  if r and r:IsShown() then local fn = r:GetScript("OnEnter"); if fn then fn(r) end end
end
function P.TestFind(text)
  bar.find:SetText(text or "")
  local fn = bar.find:GetScript("OnTextChanged"); if fn then fn(bar.find) end
end
P.R, P.hero, P.bar = R, hero, bar
P.frames = frames   -- read-only, for /h3z0ui layoutcheck
function P.Page() return page end

SC:RegisterTab({ id = "journey", title = "Pathfinder", order = 10, build = function(p) build(p); p:HookScript("OnShow", function() R.offset = 0 end) end,
  refresh = function() P:Refresh() end, size = { 1100, 660 }, minSize = { 900, 560 } })
SC:Listen("SC_PARTNER_UPDATE", function() SC:RefreshTab("journey") end)
SC:Listen("SC_RECORDER_UPDATE", function() SC:RefreshTab("journey") end)
SC:Listen("SC_SKIPS_CHANGED", function() SC:RefreshTab("journey") end)
SC:Listen("SC_JOURNEY_UPDATE", function() SC:RefreshTab("journey") end)
