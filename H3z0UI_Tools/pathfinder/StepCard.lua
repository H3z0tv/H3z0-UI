-- Step card: the next step with its distance, live objective progress, a verdict or suitability tag when it matters, and (Detailed)
-- the description and the next two steps.
--
-- V11 "Stormlight" (docs/v11/ART_DIRECTION.md section 10, target docs/v11/target/hud.png): a HUD plate (SL.Plate, chamfer M, ink at
-- .92) with the stormlight now-edge on its left; a tracked-caps kicker (NOW · kind), the step in Marcellus, the distance as a display
-- figure at the top right, objectives as stormlight bars (green when done), the route's progress as a thin bar along the foot. Sections
-- (tracked, also here, next up) are tracked-caps labels with a hairline, not wells. Compact keeps its controls out of sight until you
-- hover the card (a strip slides in under it); Detailed shows them in its foot. Nothing animates.

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI
local J = SC.Journey
local K = SC.Kit
local SL = SC.Stormlight
local C = SL.c
local Tip = SC.Tip
-- M9: tooltips go through the one owner helper (Stormcall.Tip): placed beside the card, never over it, closed only by their owner.
local function tipShow(owner, title, lines, sides) if Tip then Tip.Show(owner, { title = title, lines = lines, sides = sides or { "left", "right" } }) end end
local function tipHide(owner) if Tip then Tip.Hide(owner) end end

local CW, MED = 300, 0          -- no compass on the card: the one arrow is the on-screen one
local TX = 18                   -- the text column (clear of the now-edge)
local LANE = CW - 2 * TX        -- the width of a text lane
local card = CreateFrame("Frame", "H3z0UISBStepCard", UIParent)
card:SetSize(CW, 104)
-- V11 plate (SL.Plate, chamfer M): ink at .92 so the world shows through a little, a slate rim, an inner top light; a 1-unit void outline
-- outside it keeps the edge on bright ground. card.kit keeps the names Layout's background slider fades (body, shadow); the rim is never faded.
card.sl = SL.Plate(card, "M")
card.fill, card.edge = card.sl.fill, card.sl.rim
-- the rim keeps alpha 1 (Layout never fades it and older readers expect it whole): its .28 slate is mixed into the colour instead
do local r = K.Mix(C.ink1, C.slate, 0.30); card.edge:SetVertexColor(r[1], r[2], r[3], 1); K.DesignAlpha(card.edge, 1) end
K.DesignAlpha(card.fill, 0.92)
card.outline = K.Slice(card, "CutMEdge", 15, "BACKGROUND", C.void, -6)
K.DesignAlpha(card.outline, 0.85)
card.outline:SetPoint("TOPLEFT", -1, 1); card.outline:SetPoint("BOTTOMRIGHT", 1, -1)
card.kit = { body = card.fill, shadow = card.outline, edge = card.edge }
-- the now-edge: stormlight on the left (green for a hand-in you can make)
card.now = SL.NowEdge(card)
-- HUD rule: the edge stays inside the plate (no halo spilling past the frame onto the world or a neighbouring widget)
card.now.halo:SetAlpha(0); card.now.halo:Hide()
function card.now:SetShown(on) self.bar:SetShown(on) end
-- (V9/V10 accent tab, aurora haze and gold top light: retired; the fields stay as empty textures for older readers)
card.haze = K.Tex(card, nil, "BACKGROUND", C.void, 0); card.haze:SetAlpha(0); card.haze:Hide()
card.topLight = K.Tex(card, nil, "ARTWORK", C.void, 0); card.topLight:SetAlpha(0); card.topLight:Hide()
card.accent = K.Tex(card, nil, "ARTWORK", C.void); card.accent:SetAlpha(0); card.accent:Hide()
-- Section grounds (Also here, Tracked, Next up): V11 groups by labels and hairlines, not wells. The textures stay (the layout still places
-- them) but carry no paint.
local function well(sub)
  local f = K.Tex(card, nil, "BACKGROUND", C.void, sub); f:SetAlpha(0)
  local e = K.Tex(card, nil, "BORDER", C.void, sub); e:SetAlpha(0)
  f:Hide(); e:Hide()
  return f, e
end
-- A section's hairline (slate .14), under its tracked-caps label.
local function headRule()
  local r = SL.Hairline(card, 0.14)
  r:Hide()
  return r
end
card.objRule, card.alsoRule, card.nextRule = headRule(), headRule(), headRule()
local function placeRule(rule, y)
  rule:ClearAllPoints()
  rule:SetPoint("TOPLEFT", card, "TOPLEFT", 20, y)
  rule:SetPoint("TOPRIGHT", card, "TOPRIGHT", -20, y)
  rule:Show()
end
card.alsoBox, card.alsoEdge = well(2)
card.objBox, card.objEdge = well(2)
card.objLabel = SL.Label(card, "OBJECTIVES", C.tx3); card.objLabel:Hide()
card.objBar = K.Tex(card, nil, "ARTWORK", C.void); card.objBar:SetSize(3, 10); card.objBar:SetAlpha(0)
card.objBar:SetPoint("RIGHT", card.objLabel, "LEFT", -5, 0)
card.objCount = K.Text(card, "semi", 12, "tx3", "RIGHT"); card.objCount:SetWidth(80)
card.nextBox, card.nextEdge = well(2)
-- The route position: a thin stormlight bar along the card's foot (fill = step / steps in the guide). The V10 gauge textures stay unpainted.
card.gTrack = K.Tex(card, nil, "BACKGROUND", C.void, 1); card.gTrack:SetHeight(3.5); card.gTrack:SetAlpha(0)
card.gFill = K.Tex(card, nil, "ARTWORK", C.void, 2); card.gFill:SetHeight(3.5); card.gFill:SetAlpha(0)
card.gFill:SetPoint("TOPLEFT", card.gTrack, "TOPLEFT"); card.gFill:SetWidth(0.01)
card.gCap = K.Tex(card, nil, "ARTWORK", C.void, 3); card.gCap:SetSize(1, 1); card.gCap:SetAlpha(0)
card.gTrack:Hide(); card.gFill:Hide(); card.gCap:Hide()
card.route = SL.Bar(card, 3, "storm")

-- Compact (the default for normal leveling): the objective, the arrow and
-- distance, your progress, a verdict you must act on and its reason, and
-- only high-priority advice. Detailed adds the step's description, the next
-- two steps and every suggestion. In Compact, hovering the card shows the rest.
function J:CardMode() return SC.settings.stepCardMode == "detailed" and "detailed" or "compact" end
function J:SetCardMode(m)
  SC.settings.stepCardMode = (m == "detailed") and "detailed" or "compact"
  SC:Fire("SC_SETTINGS_CHANGED", "stepCardMode", SC.settings.stepCardMode)
end
local ADVICE_COMPACT = 80   -- advice at or above this priority shows in Compact (resume, recovery, drift)
card:SetFrameStrata("LOW")
card:Hide()

-- The compass medallion: the arrow turns with you and lights green when
-- you face the target.
card.med = K.Medallion(card, 60)
card.med:SetPoint("TOPLEFT", 14, -14)
card.arrow = card.med.arrow
card.arrowBg = card.med

-- Anchors here pin one edge per axis (UI.Span, explicit widths): the card
-- reads the same whichever way the client solves mixed anchors.
-- Hierarchy: the step text first (Barlow semibold 15.8, two measured lines), then where it is and how far, then progress.
-- The kind line is a small caps label with a pip; the route position sits at its right.
card.pip = K.Tex(card, nil, "ARTWORK", C.void); card.pip:SetSize(1, 1); card.pip:SetAlpha(0); card.pip:Hide()
card.meta = SL.Label(card, "", C.storm, 11.5); card.meta:SetWidth(LANE - 70)
-- (the route position "51/220" moved into the foot bar and the tooltip; the string stays, hidden)
card.top = K.Text(card, "semi", 11.5, "tx2", "RIGHT")
card.top:SetWidth(64); card.top:Hide()
card.zone = K.Text(card, "text", 11.5, "tx3", "RIGHT")
card.zone:Hide()
-- The title: card.title is an invisible one-line frame that holds the full text (the quest-item buttons anchor to it and the tooltips
-- read it, as before); what is drawn is card.titleLines, K.Lines (two fixed-width measured lines, "..." when longer).
card.title = CreateFrame("Frame", nil, card); card.title:SetSize(LANE, 19); card.title.full = ""
function card.title:SetText(v) self.full = v or ""; card.titleLines:SetText(self.full) end
function card.title:GetText() return self.full end
card.titleLines = K.Lines(card, "title", 20, C.tx1, LANE, 2, 4, "stepcard.title")
local drawing = false   -- true while render() is mid-way (its state is not yet consistent)
card.titleLines.afterBreak = function() if not drawing and card.Relayout and card:IsShown() then card.Relayout() end end   -- re-flow once the font's real widths are known

-- Objective progress: a stormlight bar (SL.Bar), green when done. Same API as before (:Set(have, need, done), SetWidth/SetPoint).
local function Gauge(parent, w, h)
  local f = SL.Bar(parent, h or 4, "storm")
  f:SetSize(w or 120, h or 4)
  function f:Set(have, need, done)
    have, need = tonumber(have) or 0, tonumber(need) or 0
    self:SetKind(done and "pos" or "storm")
    self:SetFrac(need > 0 and math.min(1, have / need) or (done and 1 or 0))
  end
  return f
end
-- The distance: a display figure at the top right ("130" in Marcellus, "yd" beside it); words ("Other zone", "Done") in the body face.
card.dist = K.Text(card, "title", 19, C.tx1, "RIGHT")
card.distUnit = K.Text(card, "text", 11.5, "tx3", "LEFT")
card.coords = K.Text(card, "text", 12.5, "tx2")

card.chip = K.Tag(card, "small")
card.verify = K.Text(card, "text", 11.5, "cau", "RIGHT")

-- Your progress on the step's quest, from the quest log: two side by side
-- in Compact, one per line in Detailed.
card.obj = {}
for i = 1, 3 do
  local r = CreateFrame("Frame", nil, card)
  r:SetHeight(22)
  r.count = K.Text(r, "semi", 12.5, "tx", "RIGHT"); r.count:SetPoint("TOPRIGHT", 0, 0); r.count:SetWidth(44)
  -- The objective is primary: it wraps (Compact two lines, Detailed four; longer ends in "..." and shows in full when hovered) and the row grows.
  r.text = K.Text(r, "text", 12.5, "tx"); r.text:SetPoint("TOPLEFT", 0, 0); r.text:SetWordWrap(true)
  r.prog = Gauge(r, 100, 5); r.prog:SetPoint("TOPLEFT", 0, -18); r.prog:SetPoint("TOPRIGHT", 0, -18)
  card.obj[i] = r
end

-- Objectives beyond the rows shown.
card.more = K.Text(card, "text", 11.5, "tx3")

-- Also here: your other active quests, each with its progress, so the
-- step's quest isn't the only one you can see (live report: only the main
-- quest stood out). Nearby ones first. Off: the card's ... menu.
card.alsoLabel = SL.Label(card, "", C.tx3, 11.5)
card.alsoLabel:SetText("ALSO HERE")
card.alsoCount = K.Text(card, "semi", 12, "tx3", "RIGHT"); card.alsoCount:SetWidth(30)
card.alsoBar = K.Tex(card, nil, "ARTWORK", C.void); card.alsoBar:SetSize(1, 1); card.alsoBar:SetAlpha(0)
card.alsoBar:SetPoint("RIGHT", card.alsoLabel, "LEFT", -5, 0)
card.also = {}
for i = 1, 3 do
  local r = CreateFrame("Frame", nil, card)
  r:SetHeight(28)
  r.title = K.Text(r, "semi", 12, "tx"); r.title:SetPoint("TOPLEFT", 0, 0); r.title:SetWordWrap(false)
  r.count = K.Text(r, "bold", 12, "tx", "RIGHT"); r.count:SetPoint("TOPRIGHT", 0, 0); r.count:SetWidth(40)
  r.text = K.Text(r, "text", 11.5, "tx3"); r.text:SetPoint("TOPLEFT", 0, -14); r.text:SetWordWrap(true)
  r.prog = Gauge(r, 100, 4); r.prog:SetPoint("TOPLEFT", 0, -28); r.prog:SetPoint("TOPRIGHT", 0, -28)
  r:Hide()
  card.also[i] = r
end

-- Tracked quests: the game's tracker list, as blocks (the title, then each
-- objective with its bar). Detailed card, or the guide off ("tracker only").
-- Click one to point the arrow at it; the x stops tracking it; "+ Track" adds
-- any quest in your log. The card grows with them, up to a share of the screen.
card.trkLabel = SL.Label(card, "TRACKED", C.tx3, 11.5)
card.trkBar = K.Tex(card, nil, "ARTWORK", C.void); card.trkBar:SetSize(1, 1); card.trkBar:SetAlpha(0)
card.trkBar:SetPoint("RIGHT", card.trkLabel, "LEFT", -5, 0)
card.trkCount = K.Text(card, "semi", 12, "tx3", "RIGHT"); card.trkCount:SetWidth(40)
card.trkRule = SL.Hairline(card, 0.14); card.trkRule:Hide()
card.trkBox, card.trkEdge = well(2)
card.trkHint = K.Text(card, "text", 11.5, "tx3"); card.trkHint:SetWidth(CW - 44); card.trkHint:SetWordWrap(true)
card.trkMore = K.Text(card, "text", 11.5, "tx3"); card.trkMore:SetWidth(CW - 44); card.trkMore:Hide()
-- Five quests show at a time; the rest scroll (mouse wheel over the list). A slim bar shows where you are.
card.trkTrack = K.Slice(card, "Pill", 2, "ARTWORK", { 1, 1, 1, 0.08 }, 3); card.trkTrack:Hide()
card.trkThumb = K.Slice(card, "Pill", 2, "OVERLAY", { C.storm[1], C.storm[2], C.storm[3], 0.70 }, 4); card.trkThumb:Hide()
card.trkOffset = 0
card.trkExpanded = false
local function trackClick(self)
  local _, all = J:TrackerBlocks()
  local entries = {}
  for _, b in ipairs(all) do
    if not b.tracked then
      local label = ((b.level and b.level > 0) and ("[" .. b.level .. "] ") or "") .. b.title
      table.insert(entries, { label, function() J:SetTracked(b.qid, true) end })
    end
  end
  if #entries == 0 then entries[1] = { "Every quest in your log is tracked", nil, true } end
  table.insert(entries, { "Track all my quests", function() for _, b in ipairs(all) do if not b.tracked then J:SetTracked(b.qid, true) end end end })
  table.insert(entries, { "Stop tracking all", function() for _, b in ipairs(all) do if b.tracked then J:SetTracked(b.qid, false) end end end })
  K.Menu(self, entries, "Track a quest")
end
card.trkAdd = K.Secondary(card, "+ Track", trackClick, 22)
card.trkAdd:HookScript("OnEnter", function(self) tipShow(self, "Track a quest from your quest log") end)
card.trkAdd:HookScript("OnLeave", function(self) tipHide(self) end)
-- M7: a quiet text button (no plate): "+4 more" under the tracked list, "More" / "Less" under the objectives.
local function textButton(label, tip)
  local b = CreateFrame("Button", nil, card)
  b:SetSize(80, 18)
  b.text = K.Text(b, "semi", 11.5, "tx2", "LEFT"); b.text:SetPoint("LEFT", 0, 0); b.text:SetText(label)
  b:SetScript("OnEnter", function(self) self.text:SetTextColor(K.c.tx[1], K.c.tx[2], K.c.tx[3]); if tip and Tip then Tip.Label(self, tip, "right") end end)
  b:SetScript("OnLeave", function(self) self.text:SetTextColor(K.c.tx2[1], K.c.tx2[2], K.c.tx2[3]); tipHide(self) end)
  function b:SetLabel(t) self.text:SetText(t); self:SetWidth(math.ceil((tonumber(self.text:GetStringWidth()) or 40) + 6)) end
  b:Hide()
  return b
end
card.trkMoreBtn = textButton("+ more", "Show every tracked quest (or fewer).")
card.trkMoreBtn:SetScript("OnClick", function() card.trkExpanded = not card.trkExpanded; card.trkOffset = 0; if card.Relayout then card.Relayout() end end)
card.moreBtn = textButton("More", "The step's description and the details.")
local function moreOpen() local ui = SC.db and SC.db.ui; return ui and type(ui.disclosure) == "table" and ui.disclosure["stepcard.more"] == true or false end
card.moreBtn:SetScript("OnClick", function()
  SC.db.ui = type(SC.db.ui) == "table" and SC.db.ui or {}
  SC.db.ui.disclosure = type(SC.db.ui.disclosure) == "table" and SC.db.ui.disclosure or {}
  SC.db.ui.disclosure["stepcard.more"] = not moreOpen()
  if card.Relayout then card.Relayout() end
end)
-- The XP tag's hover frame (the explanation lives here, not on the card).
card.xpHit = CreateFrame("Frame", nil, card)
card.xpHit:EnableMouse(true)
card.xpHit:SetScript("OnEnter", function(self)
  local ls = {}
  local line = J.XPH and J.XPH.Line()
  if line then ls[#ls + 1] = { line, nil, 0.8, 0.85, 0.9 } end
  for _, l in ipairs(J.XPH and J.XPH.Detail() or {}) do ls[#ls + 1] = { l, nil, 0.62, 0.68, 0.74 } end
  local ff = J.XPH and J.XPH.FinishFirst()
  if ff then ls[#ls + 1] = { ff.text, nil, 0.85, 0.72, 0.45 }; ls[#ls + 1] = { ff.why, nil, 0.62, 0.68, 0.74 } end
  tipShow(self, "Quest XP ready (estimate)", ls)
end)
card.xpHit:SetScript("OnLeave", function(self) tipHide(self) end)
card.xpHit:Hide()
card.trk = {}
local TRK_OBJ = 1          -- one objective per tracked quest on the card (the first you have not finished); the rest are in its tooltip
for i = 1, 8 do
  local b = CreateFrame("Button", nil, card)
  b:SetSize(CW - 40, 24)
  b:RegisterForClicks("LeftButtonUp")
  b.hl = K.Tex(b, nil, "BACKGROUND", C.ink4); b.hl:SetAlpha(0.45); b.hl:SetPoint("TOPLEFT", -6, 2); b.hl:SetPoint("BOTTOMRIGHT", 6, -2); b.hl:Hide()
  b.mark = K.Tex(b, nil, "ARTWORK", C.storm); b.mark:SetWidth(2); b.mark:SetPoint("TOPLEFT", -8, 0); b.mark:SetPoint("BOTTOMLEFT", -8, 0); b.mark:Hide()
  b.title = K.Text(b, "semi", 12.5, "tx"); b.title:SetPoint("TOPLEFT", 0, 0); b.title:SetWordWrap(true); b.title:SetWidth(CW - 40 - 76)
  b.count = K.Text(b, "bold", 11.5, "tx2", "RIGHT"); b.count:SetPoint("TOPRIGHT", -22, -1); b.count:SetWidth(54)
  b.x = K.IconButton(b, "close", 16, function() J:SetTracked(b.qid, false) end)
  b.x:SetPoint("TOPRIGHT", 2, 2); b.x.icon:SetSize(10, 10); b.x:SetAlpha(0.55)
  b.x:HookScript("OnEnter", function(self) self:SetAlpha(1); if Tip then Tip.Label(self, "Stop tracking this quest", "left") end end)
  b.x:HookScript("OnLeave", function(self) self:SetAlpha(0.55); tipHide(self) end)
  b.objs = {}
  for k = 1, TRK_OBJ do
    local o = CreateFrame("Frame", nil, b)
    o:SetSize(CW - 40, 24)
    o.text = K.Text(o, "text", 11.5, "tx2"); o.text:SetPoint("TOPLEFT", 0, 0); o.text:SetWordWrap(true); o.text:SetWidth(CW - 40 - 50)
    o.count = K.Text(o, "bold", 11.5, "tx", "RIGHT"); o.count:SetPoint("TOPRIGHT", 0, 0); o.count:SetWidth(46)
    o.prog = Gauge(o, CW - 40, 4); o.prog:SetPoint("TOPLEFT", 0, -15)
    b.objs[k] = o
  end
  b.ready = K.Text(b, "semi", 11.5, "pos"); b.ready:SetPoint("TOPLEFT", 0, -18); b.ready:SetText("Ready to turn in")
  b:SetScript("OnEnter", function(self)
    self.hl:Show()
    local ls = {}
    for _, o in ipairs(self.allObjs or {}) do
      ls[#ls + 1] = { o.text or "", (o.need or 0) > 0 and ((o.have or 0) .. "/" .. o.need) or (o.done and "done" or ""), 0.8, 0.85, 0.9 }
    end
    ls[#ls + 1] = { "Click: point the arrow at it.", nil, 0.53, 0.75, 1 }
    ls[#ls + 1] = { "x: stop tracking it.", nil, 0.6, 0.63, 0.68 }
    tipShow(self, self.fullTitle or "", ls)
  end)
  b:SetScript("OnLeave", function(self) self.hl:Hide(); tipHide(self) end)
  b:SetScript("OnClick", function(self)
    if self.qid and J.Arrow and J.Arrow.Pick then J.Arrow:Pick(self.qid); J:Update() end
  end)
  b:Hide()
  card.trk[i] = b
end
local function blockHeight(d)
  if d.complete then return 40 end
  return 22 + math.max(0, math.min(#d.objs, TRK_OBJ)) * 25 + 4
end

-- Your other quests to show: not the step's own, not finished, nearby
-- ones (objectives within 400 yd) first, then the rest of your log.
-- -> { { qid, title, text, have, need, done }, ... }
function J:OtherQuests(max, except)
  local out, seen = {}, {}
  if except then seen[except] = true end
  local function add(q, ob)
    if #out >= max or not q or seen[q.questID] or q.complete then return end
    seen[q.questID] = true
    local pick
    for _, o in ipairs((ob and { ob }) or q.objectives or {}) do if not o.finished then pick = o break end end
    pick = pick or (q.objectives or {})[1]
    local text = pick and type(pick.text) == "string" and pick.text:gsub(":%s*%d+/%d+$", "") or ""
    table.insert(out, { qid = q.questID, title = q.title or "", text = text, have = pick and U.Num(pick.numFulfilled) or 0,
      need = pick and U.Num(pick.numRequired) or 0, done = pick and pick.finished })
  end
  for _, g in ipairs(J.HereNow and J:HereNow(400) or {}) do
    for _, it in ipairs(g.items) do add(J.logByID[it.qid]) end
  end
  local ids = {}
  for qid in pairs(J.logByID or {}) do table.insert(ids, qid) end
  table.sort(ids)
  for _, qid in ipairs(ids) do add(J.logByID[qid]) end
  return out
end
card.why = K.Text(card, "text", 12, "tx2")
card.why:SetWordWrap(true); card.why:SetWidth(CW - 28)
-- One quiet line under the step: what the finished quests are worth (XPHints.lua). Only when it is meaningful.
card.xpq = K.Text(card, "semi", 11.5, "cau")
card.xpq:SetWordWrap(true); card.xpq:SetWidth(CW - 28)
if card.xpq.SetMaxLines then card.xpq:SetMaxLines(2) end
card.xpq:Hide()

card.moreFS = K.Text(card, "text", 12, "tx2"); card.moreFS:SetWordWrap(true); card.moreFS:SetWidth(CW - 28); card.moreFS:Hide()
if card.moreFS.SetMaxLines then card.moreFS:SetMaxLines(8) end
card.sep = K.Rule(card, K.c.edge)
card.nextLabel = SL.Label(card, "", C.tx3, 11.5)
card.nextLabel:SetText("NEXT UP")
card.nextCount = K.Text(card, "semi", 12, "tx3", "RIGHT"); card.nextCount:SetWidth(30)
card.nextBar = K.Tex(card, nil, "ARTWORK", C.void); card.nextBar:SetSize(1, 1); card.nextBar:SetAlpha(0)
card.nextBar:SetPoint("RIGHT", card.nextLabel, "LEFT", -5, 0)
-- Detailed: the next steps as a small trail.
card.next = K.Text(card, "text", 12, "tx3")
card.next:SetWordWrap(true); card.next:SetWidth(CW - 28)
card.next:Hide()
card.trail = {}
for i = 1, 3 do
  local r = CreateFrame("Frame", nil, card)
  r:SetSize(CW - 40, 20)
  r.dot = K.Tex(r, "I_dot", "ARTWORK", C.tx3); r.dot:SetSize(7, 7); r.dot:SetPoint("LEFT", 5, 0)
  -- Filled green when it's a hand-in you can do now (the quest is complete).
  r.fill = K.Tex(r, "I_check", "BORDER", C.pos); r.fill:SetSize(11, 11); r.fill:SetPoint("CENTER", r.dot, "CENTER", 0, 0); r.fill:Hide()
  r.mark = K.Text(r, "bold", 13, C.goldHi, "CENTER"); r.mark:SetPoint("CENTER", r.dot, "CENTER", 0, 0.5)
  r.text = K.Text(r, "text", 12.5, "tx"); r.text:SetPoint("LEFT", 22, 0); r.text:SetWidth(CW - 40 - 24)
  r.line = K.Tex(r, nil, "BORDER", C.void); r.line:SetWidth(1); r.line:SetAlpha(0)
  r.line:SetPoint("TOP", r.dot, "BOTTOM", 0, -1); r.line:SetPoint("BOTTOM", r, "BOTTOMLEFT", 8, -4)
  card.trail[i] = r
end
card.extra = K.Text(card, "semi", 12, "pos")

-- Advisor line: one recommendation from all modules.
card.tip = CreateFrame("Button", nil, card)
card.tip:SetSize(CW - 28, 34)
card.tip.bg = K.Slice(card.tip, "CutS", 9, "BACKGROUND", C.ink3)
-- 0.4.81 (owner 2026-11-22, the step card's "overhang"): the line's backing ends with the rows above it, not 8 units nearer the card's rim
card.tip.bg:SetPoint("TOPLEFT", -8, 6); card.tip.bg:SetPoint("BOTTOMRIGHT", 0, -7)
card.tip.edge = K.Slice(card.tip, "CutSEdge", 9, "BORDER", { 1, 1, 1, 0.15 })
card.tip.edge:SetPoint("TOPLEFT", -8, 6); card.tip.edge:SetPoint("BOTTOMRIGHT", 0, -7)
card.tip.bar = K.Tex(card.tip, nil, "ARTWORK", { 1, 1, 1, 0.9 }); card.tip.bar:SetWidth(2)
card.tip.bar:SetPoint("TOPLEFT", -8, 1); card.tip.bar:SetPoint("BOTTOMLEFT", -8, -2)
card.tip.chip = K.Tag(card.tip, "small")
card.tip.chip:SetPoint("TOPLEFT", 0, -2)
card.tip.text = K.Text(card.tip, "semi", 12.5, "tx")
card.tip.text:SetPoint("TOPLEFT", card.tip.chip, "TOPRIGHT", 6, -2)
card.tip.text:SetWordWrap(true)
if card.tip.text.SetMaxLines then card.tip.text:SetMaxLines(2) end
card.tip.why = K.Text(card.tip, "text", 11.5, "tx3")
card.tip.why:SetWordWrap(true); card.tip.why:SetWidth(CW - 28)
if card.tip.why.SetMaxLines then card.tip.why:SetMaxLines(2) end
card.tip:RegisterForClicks("LeftButtonUp", "RightButtonUp")
card.tip:SetScript("OnClick", function(_, btn)
  local a = SC.Advisor.top
  if not a then return end
  if btn == "RightButton" then SC.Advisor:Dismiss() elseif a.action then a.action() end
end)
card.tip:SetScript("OnEnter", function(self)
  local a = SC.Advisor.top
  if not a then return end
  local ls = {}
  if a.why then ls[#ls + 1] = { a.why, nil, 0.8, 0.85, 0.9 } end
  ls[#ls + 1] = { (a.action and "Click to act. " or "") .. "Right-click to dismiss for this session.", nil, 0.53, 0.59, 0.67 }
  tipShow(self, a.text, ls)
end)
card.tip:SetScript("OnLeave", function(self) tipHide(self) end)
card.tip:Hide()

-- The controls: one strip of the kit's glyph buttons. Compact shows it
-- under the card while you hover (nothing on the card itself); Detailed
-- keeps it in the card's foot.
card.ctl = CreateFrame("Frame", nil, card)
card.ctl:SetSize(5 * 24 + 4 * 2 + 12, 30)
-- Compact: the strip is its own small plate (graphite, small chamfer, 1-unit dark line); Detailed draws it flat in the card's foot.
card.ctl.plate = { }
do
  local pl = SL.Plate(card.ctl, "S", nil, false)   -- (a control inside the card: the card's own border covers it)
  K.DesignAlpha(pl.fill, 0.94)
  card.ctl.plate.fill, card.ctl.plate.edge = pl.fill, pl.rim
end
card.ctl.bg, card.ctl.edge = card.ctl.plate.fill, card.ctl.plate.edge

-- Small glyph buttons (the kit's), each on its own small plate: hover = steel hairline and a lift of the fill, pressed = brass hairline,
-- disabled = dim. The primary one (mark the step done) is brass: brass glyph on a brass wash.
local function paintButton(b)
  local h, p = b.hv or 0, b.pr or 0
  local base = b.primary and K.Mix(C.ink3, C.gold, 0.16) or C.ink3
  b.chip:SetFill(K.Mix(K.Mix(base, b.primary and K.Mix(C.ink4, C.gold, 0.24) or C.ink4, h), C.void, 0.5 * p), nil)
  b.chip:SetEdge(K.Mix(K.Mix(b.primary and K.Mix(C.slate, C.gold, 0.6) or K.Mix(C.ink4, C.slate, 0.5), b.primary and C.goldHi or C.frost, h), C.gold, p), 1)
  local ic = b.primary and C.goldHi or K.c.tx2
  b.icon:SetVertexColor(ic[1] + (1 - ic[1]) * 0.35 * h, ic[2] + (1 - ic[2]) * 0.35 * h, ic[3] + (1 - ic[3]) * 0.35 * h, 1)
  b:SetAlpha(b.IsEnabled and b:IsEnabled() == false and 0.42 or 1)
end
local function smallButton(glyph, tip, fn, primary)
  local b = SC.Kit.IconButton(card.ctl, glyph, 24, fn)
  b.primary = primary and true or false
  -- the plate is drawn with the button's own textures (below its glyph), not a child frame that could cover it
  local fill = K.Slice(b, "CutS", 9, "BACKGROUND", nil, -2); fill:SetAllPoints()
  local edge = K.Slice(b, "CutSEdge", 9, "BORDER", nil, -1); edge:SetAllPoints()
  -- b.chip, not b.plate: the kit's own hover/press code keeps driving b.plate (a texture), so it must stay one. Its plate is kept invisible here.
  b.chip = { SetFill = function(_, c) fill:SetVertexColor(c[1], c[2], c[3], c[4] or 1) end, SetEdge = function(_, c, a) edge:SetVertexColor(c[1], c[2], c[3], a or c[4] or 1) end }
  b.plate:SetAlpha(0); b.plateRim:SetAlpha(0)
  b.hv, b.pr = 0, 0
  local function go(key, to, dur) K.Tween(b, key, to, dur, function(v) b[key == "h" and "hv" or "pr"] = v; paintButton(b) end) end
  paintButton(b)
  b:HookScript("OnEnter", function(self) if Tip then Tip.Label(self, tip, "top") end; go("h", 1, 0.12) end)
  b:HookScript("OnLeave", function(self) tipHide(self); go("h", 0, 0.16); go("p", 0, 0.08) end)
  b:HookScript("OnMouseDown", function() go("p", 1, 0.04) end)
  b:HookScript("OnMouseUp", function() go("p", 0, 0.10) end)
  function b:Force(state) b.hv = (state == "hover" or state == "pressed") and 1 or 0; b.pr = state == "pressed" and 1 or 0; paintButton(b) end
  return b
end
card.btnNext = smallButton("right", "Mark step done (key binding available)", function() J:CompleteCurrent() end, true)
card.btnNext:SetPoint("RIGHT", card.ctl, "RIGHT", -6, 0)
card.btnBack = smallButton("left", "Back one step", function() J:Back() end)
card.btnBack:SetPoint("RIGHT", card.btnNext, "LEFT", -2, 0)
card.btnOpen = smallButton("list", "Open Pathfinder", function() SC:ShowTab("journey") end)
card.btnOpen:SetPoint("RIGHT", card.btnBack, "LEFT", -2, 0)

-- Less common actions live in a small menu, not on the card: the suite's menu (K.Menu, the V11 rows on a cut surface; 0.4.4 - it was a
-- column of plain buttons). card.menu answers IsShown/Hide/Show for the code that keeps the control strip up while it is open.
local menu = { buttons = {} }
local function say(result, msg)
  if msg then SC.HUD:Toast({ category = "journey", chipText = result == "confirm" and "CONFIRM" or "SKIP", color = result == "confirm" and "danger" or "slate2", title = J.target and J.target.text or "", body = msg, duration = 8 }) end
end
local menuItems = {
  { "Guide on / off (off: only my tracked quests)", function() J:SetTrackerOnly(not J:TrackerOnly()) end },
  { "Skip this step", function() local _, p = J:Current(); if p then J:ToggleSkip(p) end end },
  { "Skip this quest", function()
      local s = J:Current()
      if s and J:IsQuestStep(s) then say(J:SkipQuest(J:StepID(s), "quest", not s.qidSet and s.quest or nil)) end
    end },
  { "Skip this quest chain", function()
      local s = J:Current()
      if s and J:IsQuestStep(s) then say(J:SkipChain(J:StepID(s), not s.qidSet and s.quest or nil)) end
    end },
  { "Skip this circuit", function()
      local _, p = J:Current()
      if p then local _, msg = J:SkipCircuit(p); say("skipped", msg) end
    end },
  { "Resume recommended route", function()
      local a = SC.Advisor.providers.recovery and SC.Advisor.providers.recovery()
      a = a or (SC.Advisor.providers.drift and SC.Advisor.providers.drift())
      if a and a.action then a.action() else local g = J:Active(); if g then J:CatchUp(g); J:Update() end end
    end },
  { "Undo last skip-ahead", function() if not J:UndoJump() then SC:Print("No skip-ahead to undo.") end end },
  { "Recovery: cycle mode", function()
      local order = { "questrich", "fastest", "stay", "switch" }
      local cur = SC.settings.recoveryMode or "questrich"
      local nextIdx = 1
      for i, id in ipairs(order) do if id == cur then nextIdx = i % #order + 1 end end
      SC.settings.recoveryMode = order[nextIdx]
      SC:Print("Recovery: " .. J:RecoveryMode().label)
      J:Update()
    end },
  { "Restore all skipped quests", function() J:RestoreAll(); SC:Print("All skipped quests restored.") end },
  { "Continue from where I am", function() J:FindAndShow() end },
  { "Switch or import a guide (Pathfinder page)", function() SC:ShowTab("journey") end },
  { "Detailed card / compact card", function() J:SetCardMode(J:CardMode() == "detailed" and "compact" or "detailed") end },
  { "Show / hide my other quests (Detailed card)", function() SC.settings.cardOtherQuests = SC.settings.cardOtherQuests == false; J:Update() end },
  { "Show / hide XP hints (finished quests)", function() SC.settings.journeyXPHints = SC.settings.journeyXPHints == false; SC:Fire("SC_SETTINGS_CHANGED", "journeyXPHints", SC.settings.journeyXPHints) ; J:Update() end },
  { "Show / hide quest item buttons beside the card", function() SC.settings.cardQuestItems = SC.settings.cardQuestItems == false; if J.QuestItems then J.QuestItems:Update() end end },
  { "Hide guide (/h3z0ui find brings it back)", function() J:HideGuide() end },
}
local entries = {}
for i, item in ipairs(menuItems) do entries[i] = { item[1], function() item[2]() end } end
local open
function menu:IsShown() return open ~= nil and open:IsShown() and open.entries == entries end
function menu:Hide() if self:IsShown() and K.CloseMenu then K.CloseMenu() end end
function menu:Show() open = K.Menu(card.btnMenu, entries, "Guide") end
function menu:SetShown(v) if v then self:Show() else self:Hide() end end
menu.items = menuItems
card.menu = menu
card.btnMenu = smallButton("more", "More: skip a quest, chain or circuit, recover the route", function() menu:SetShown(not menu:IsShown()) end)
card.btnMenu:SetPoint("RIGHT", card.btnOpen, "LEFT", -2, 0)
card.btnMode = smallButton("expand", "Show more: the step's description and the next steps (Detailed card)", function()
  J:SetCardMode(J:CardMode() == "detailed" and "compact" or "detailed")
end)
card.btnMode:SetPoint("RIGHT", card.btnMenu, "LEFT", -2, 0)

UI.Movable(card, "stepcard", { "TOPRIGHT", UIParent, "TOPRIGHT", -20, -220 }, { group = "guide" })
SC.HUD:Register(card, { dim = true })
-- Dimmed in combat to stay out of the way, but readable the moment you
-- look: hovering it, or opening the guide on purpose, lifts the dimming.
card:HookScript("OnEnter", function() SC.HUD:Focus(card, "hover") end)
card:HookScript("OnLeave", function() SC.HUD:Focus(card, nil) end)
-- Compact: the control strip follows the pointer (the card or the strip).
local function ctlHover()
  if J:CardMode() ~= "compact" then return end
  local over = (card.IsMouseOver and card:IsMouseOver()) or (card.ctl.IsMouseOver and card.ctl:IsMouseOver()) or card.menu:IsShown()
  card.ctl:SetShown(over and true or false)
end
card:HookScript("OnEnter", function() if J:CardMode() == "compact" then card.ctl:Show() end end)
card:HookScript("OnLeave", function() C_Timer.After(0.25, ctlHover) end)
card.ctl:SetScript("OnLeave", function() C_Timer.After(0.25, ctlHover) end)
card.ctl:EnableMouse(true)
SC:Listen("SC_SETTINGS_CHANGED", function(k)
  if k == "journey" and InCombatLockdown() and J:Visible() then SC.HUD:Focus(card, "open") end
end)
J.card = card
card:HookScript("OnMouseWheel", function(self, delta)   -- hooked: Layout's Ctrl/Shift-wheel keeps working
  if not (self.blocksMode and self.blocks and self.trkShown and #self.blocks > self.trkShown) then return end
  local maxOff = #self.blocks - self.trkShown
  self.trkOffset = math.max(0, math.min(maxOff, (self.trkOffset or 0) - (delta > 0 and 1 or -1)))
  if self.Relayout then self.Relayout() end
end)
card:SetScript("OnMouseUp", function(_, btn)
  if btn == "RightButton" then SC:Fire("SC_TOGGLE_MODE") end
end)

local COMPACT_MAX = 175   -- the compact card's tallest, so it stays above the boss frames
-- M9: when the card changes height (Detailed, a longer step) elements docked beside it (the XP tracker) look for their clear place again; a position
-- the player saved is never touched.
local lastCardH
local function heightChanged()
  local h = tonumber(card:GetHeight())
  if not h or (lastCardH and math.abs(h - lastCardH) < 2) then return end
  lastCardH = h
  if SC.Layout and SC.Layout.Redock and C_Timer and C_Timer.After then C_Timer.After(0, function() SC.Layout:Redock() end) end
end
local layout
function layout()
  -- The medallion and the title beside it; the distance; then the tag row,
  -- progress, the reason, the next steps and the advisor line, each only
  -- when it has something.
  local detailed = J:CardMode() == "detailed"
  -- Kicker (NOW · kind), the distance figure at the top right, the title (Marcellus, up to two measured lines), then place and tag.
  card.pip:ClearAllPoints(); card.pip:SetPoint("TOPLEFT", card, "TOPLEFT", TX, -14)
  card.meta:ClearAllPoints(); card.meta:SetPoint("TOPLEFT", card, "TOPLEFT", TX, -13)
  card.top:ClearAllPoints(); card.top:SetPoint("TOPRIGHT", card, "TOPRIGHT", -TX, -11)
  card.gTrack:ClearAllPoints(); card.gTrack:SetPoint("TOPLEFT", card, "TOPLEFT", TX, -27); card.gTrack:SetWidth(LANE)
  card.gFill:SetWidth(math.max(0.01, LANE * (rawget(card, "routeFrac") or 0)))
  card.titleLines:SetPoint("TOPLEFT", card, "TOPLEFT", TX - 1, -31)
  card.title:ClearAllPoints(); card.title:SetPoint("TOPLEFT", card, "TOPLEFT", TX, -31); card.title:SetHeight(24)
  local nlines = 1
  for _, l in ipairs(card.titleLines.lines or {}) do if l ~= "" then nlines = math.max(nlines, _) end end
  local y = -31 - nlines * 24 - (nlines - 1) * 2 - 2
  -- the distance: figure and unit right-aligned on the kicker / first title line
  local uw = (card.distUnit:IsShown() and (card.distUnit:GetText() or "") ~= "") and (math.ceil(tonumber(card.distUnit:GetStringWidth()) or 0) + 3) or 0
  card.distUnit:ClearAllPoints(); card.distUnit:SetPoint("TOPRIGHT", card, "TOPRIGHT", -TX + 1, -15)
  card.dist:ClearAllPoints(); card.dist:SetPoint("TOPRIGHT", card, "TOPRIGHT", -TX - uw, -8); card.dist:SetWidth(90)
  -- The place row, measured: the distance (its own width), the coordinates in the lane that is left, and the tag (verdict or
  -- suitability) at the right. "Unverified step" goes between them when there is room, else on a line of its own, so the four
  -- never meet. The coordinates take their shorter form ("No location") before they are ever cut.
  card.distW = math.ceil(tonumber(card.dist:GetStringWidth()) or 0)
  local dw = -8      -- (the distance is not on this row any more: the place starts at the text column)
  card.coords:ClearAllPoints(); card.coords:SetPoint("TOPLEFT", card, "TOPLEFT", TX, y - 1)
  card.chip:ClearAllPoints(); card.chip:SetPoint("TOPRIGHT", card, "TOPRIGHT", -TX, y + 1)
  local chipW = card.chip:IsShown() and math.ceil(tonumber(card.chip:GetWidth()) or 80) or 0
  local tail = chipW > 0 and (chipW + 8) or 0
  local full = rawget(card, "coordsFull") or card.coords:GetText() or ""
  card.coords:SetWidth(4000); card.coords:SetText(full)
  local room = LANE - dw - 8 - tail
  local cwid = math.ceil(tonumber(card.coords:GetStringWidth()) or 0)
  if cwid > room and rawget(card, "coordsShort") then card.coords:SetText(card.coordsShort); cwid = math.ceil(tonumber(card.coords:GetStringWidth()) or 0) end
  card.coords:SetWidth(math.max(24, math.min(cwid + 2, room)))
  if cwid > room and room >= 24 then
    -- Still too long (a long place name, a narrow card): shortened with "...", never cut by the edge.
    local plain = card.coords:GetText() or ""
    local lo, hi = 1, #plain
    while lo < hi do
      local mid = math.ceil((lo + hi) / 2)
      card.coords:SetText(plain:sub(1, mid) .. "...")
      if (tonumber(card.coords:GetStringWidth()) or 0) <= room then lo = mid else hi = mid - 1 end
    end
    card.coords:SetText(plain:sub(1, lo):gsub("%s+$", "") .. "...")
    card.coords:SetWidth(room)
  end
  card.verify:ClearAllPoints()
  local vt = card.verify:GetText() or ""
  local vw = vt ~= "" and math.ceil(tonumber(card.verify:GetStringWidth()) or 0) or 0
  local extraRow = 0
  if vw > 0 and (dw + 8 + cwid + 10 + vw + tail) > LANE then
    card.verify:SetJustifyH("LEFT"); card.verify:SetPoint("TOPLEFT", card, "TOPLEFT", TX, y - 18); extraRow = 17
  else
    card.verify:SetJustifyH("RIGHT")
    if chipW > 0 then card.verify:SetPoint("RIGHT", card.chip, "LEFT", -6, 0) else card.verify:SetPoint("TOPRIGHT", card, "TOPRIGHT", -TX, y - 1) end
  end
  y = y - extraRow
  y = y - 21
  -- Compact: two objectives side by side under the title; Detailed: one per line.
  local shown = {}
  for _, r in ipairs(card.obj) do if r:IsShown() then table.insert(shown, r) end end
  -- Compact: one line per objective under the title: name, a short
  -- segmented bar, the count.
  if not detailed and #shown > 0 then
    local w = CW - TX - 14
    for _, r in ipairs(shown) do
      r:ClearAllPoints(); r:SetPoint("TOPLEFT", card, "TOPLEFT", TX, y); r:SetWidth(w)
      r.text:ClearAllPoints(); r.text:SetPoint("TOPLEFT", r, "TOPLEFT", 0, -1); r.text:SetWidth(w - 76 - 40 - 8)
      if r.text.SetMaxLines then r.text:SetMaxLines(2) end
      local hT = math.max(15, tonumber(r.text:GetStringHeight()) or 15)
      local rh = math.max(18, math.ceil(hT + 3))
      r:SetHeight(rh)
      r.prog:ClearAllPoints(); r.prog:SetPoint("TOPRIGHT", r, "TOPRIGHT", -40, -6.5); r.prog:SetWidth(76)
      r.count:ClearAllPoints(); r.count:SetPoint("TOPRIGHT", r, "TOPRIGHT", 0, -1); r.count:SetWidth(34)
      r.prog:Set(r.have, r.need, r.done)
      y = y - (rh + 1)
    end
    if card.more:IsShown() then card.more:ClearAllPoints(); card.more:SetPoint("TOPLEFT", card, "TOPLEFT", TX, y - 1); y = y - 17 end
    y = y - 4
  end
  y = math.min(y, -14 - MED - 10)   -- clear of the medallion
  local objOn = detailed and #shown > 0
  if objOn then
    local y0 = y - 2
    local done = 0
    for _, r in ipairs(shown) do if r.done then done = done + 1 end end
    -- M7: the objectives are the headline's body: no "OBJECTIVES" caption or count, just the rows on a well.
    y = y0 - 8
    for _, r in ipairs(shown) do
      r:ClearAllPoints(); r:SetPoint("TOPLEFT", card, "TOPLEFT", 20, y); r:SetWidth(CW - 40)
      r.count:ClearAllPoints(); r.count:SetPoint("TOPRIGHT", 0, 0)
      r.text:ClearAllPoints(); r.text:SetPoint("TOPLEFT", 0, 0); r.text:SetWidth(CW - 40 - 48)
      if r.text.SetMaxLines then r.text:SetMaxLines(4) end
      local hT = math.max(16, tonumber(r.text:GetStringHeight()) or 16)
      r:SetHeight(math.ceil(hT + 10))
      r.prog:ClearAllPoints(); r.prog:SetPoint("TOPLEFT", 0, -(hT + 3)); r.prog:SetWidth(CW - 40); r.prog:Set(r.have, r.need, r.done)
      y = y - (math.ceil(hT) + 18)
    end
    if card.more:IsShown() then card.more:ClearAllPoints(); card.more:SetPoint("TOPLEFT", card, "TOPLEFT", 22, y + 2); y = y - 16 end
    y = y - 2
    card.objBox:ClearAllPoints(); card.objBox:SetPoint("TOPLEFT", card, "TOPLEFT", 9, y0); card.objBox:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", CW - 9, y)
    card.objEdge:ClearAllPoints(); card.objEdge:SetPoint("TOPLEFT", card, "TOPLEFT", 9, y0); card.objEdge:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", CW - 9, y)
    y = y - 4
  end
  if not objOn then card.objRule:Hide() end
  card.objBox:SetShown(objOn); card.objEdge:SetShown(objOn); card.objLabel:Hide(); card.objBar:Hide(); card.objCount:Hide(); card.objRule:Hide()
  if card.why:IsShown() then
    card.why:ClearAllPoints(); card.why:SetPoint("TOPLEFT", card, "TOPLEFT", 14, y - 3)
    y = y - 3 - (tonumber(card.why:GetStringHeight()) or 14) - 4
  end
  -- M7: the XP tag (one short line, the explanation on hover), then "More": the description, closed by default.
  if card.xpq:IsShown() then
    card.xpq:ClearAllPoints(); card.xpq:SetPoint("TOPLEFT", card, "TOPLEFT", 14, y - 1)
    card.xpq:SetWidth(LANE)
    card.xpHit:ClearAllPoints(); card.xpHit:SetPoint("TOPLEFT", card, "TOPLEFT", 10, y); card.xpHit:SetSize(math.min(LANE, math.ceil((tonumber(card.xpq:GetStringWidth()) or 100) + 8)), 16); card.xpHit:Show()
    y = y - 1 - 14 - 4
  else card.xpHit:Hide() end
  local hasMore = detailed and rawget(card, "moreText") and card.moreText ~= ""
  if hasMore then
    card.moreBtn:ClearAllPoints(); card.moreBtn:SetPoint("TOPLEFT", card, "TOPLEFT", 14, y - 1)
    card.moreBtn:SetLabel(moreOpen() and "Less" or "More"); card.moreBtn:Show()
    y = y - 1 - 18
  else card.moreBtn:Hide() end
  if hasMore and moreOpen() then
    card.moreFS:SetText(card.moreText); card.moreFS:Show()
    card.moreFS:ClearAllPoints(); card.moreFS:SetPoint("TOPLEFT", card, "TOPLEFT", 14, y - 1)
    y = y - 1 - (tonumber(card.moreFS:GetStringHeight()) or 14) - 4
  else card.moreFS:Hide() end
  -- Compact keeps under COMPACT_MAX tall (the boss frames sit below its
  -- default place): rows that don't fit wait for Detailed.
  local room = detailed and 999 or math.floor((COMPACT_MAX - (-y) - 6 - 14 - 10 - 14) / 38)
  if room <= 0 and card.alsoLabel:IsShown() then
    card.alsoLabel:Hide()
    for _, r in ipairs(card.also) do r:Hide() end
  end
  local blocksMode = card.blocksMode and true or false
  local alsoOn, alsoN = card.alsoLabel:IsShown() and not blocksMode, 0
  if alsoOn then
    local y0 = y - 4
    card.alsoLabel:ClearAllPoints(); card.alsoLabel:SetPoint("TOPLEFT", card, "TOPLEFT", 22, y0 - 8)
    card.alsoCount:ClearAllPoints(); card.alsoCount:SetPoint("TOPRIGHT", card, "TOPRIGHT", -20, y0 - 8)
    placeRule(card.alsoRule, y0 - 8 - 15)
    y = y0 - 8 - 19
    for _, r in ipairs(card.also) do
      if r:IsShown() and room <= 0 then r:Hide() end
      if r:IsShown() then
        room = room - 1; alsoN = alsoN + 1
        r:ClearAllPoints(); r:SetPoint("TOPLEFT", card, "TOPLEFT", 20, y); r:SetWidth(CW - 40)
        r.title:SetWidth(CW - 40 - 46); r.text:SetWidth(CW - 40)
        if r.text.SetMaxLines then r.text:SetMaxLines(detailed and 2 or 1) end
        local hT = math.max(13, tonumber(r.text:GetStringHeight()) or 13)
        r.prog:ClearAllPoints(); r.prog:SetPoint("TOPLEFT", 0, -(14 + hT + 1))
        r:SetHeight(math.ceil(14 + hT + 1 + 4))
        r.prog:SetWidth(CW - 40)
        r.prog:Set(r.have, r.need, r.done)
        y = y - (math.ceil(hT) + 25)
      end
    end
    y = y - 2
    card.alsoBox:ClearAllPoints(); card.alsoBox:SetPoint("TOPLEFT", card, "TOPLEFT", 9, y0); card.alsoBox:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", CW - 9, y)
    card.alsoEdge:ClearAllPoints(); card.alsoEdge:SetPoint("TOPLEFT", card, "TOPLEFT", 9, y0); card.alsoEdge:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", CW - 9, y)
    card.alsoCount:SetText(tostring(alsoN))
    y = y - 4
  end
  if not alsoOn then card.alsoRule:Hide() end
  card.alsoBox:SetShown(alsoOn); card.alsoEdge:SetShown(alsoOn); card.alsoCount:SetShown(alsoOn)
  -- The tracked quests, as blocks: as many as fit under the screen share.
  for _, b in ipairs(card.trk) do b:Hide() end
  if blocksMode then
    local list = card.blocks or {}
    local y0 = y - 4
    card.trkLabel:SetText(card.trkTitle or "TRACKED")
    card.trkLabel:ClearAllPoints(); card.trkLabel:SetPoint("TOPLEFT", card, "TOPLEFT", 22, y0 - 8)
    card.trkAdd:ClearAllPoints(); card.trkAdd:SetPoint("TOPRIGHT", card, "TOPRIGHT", -16, y0 - 5)
    card.trkCount:ClearAllPoints(); card.trkCount:SetPoint("TOPRIGHT", card.trkAdd, "TOPLEFT", -6, -4)
    placeRule(card.trkRule, y0 - 8 - 22)   -- under the + Track button (22 tall, from y0 - 5), not through it
    y = y0 - 8 - 26
    local maxH = math.floor((tonumber(UIParent:GetHeight()) or 900) * 0.66)
    local MAXQ = card.trkExpanded and 8 or math.max(1, math.min(8, tonumber(SC.settings.cardTrackedMax) or 3))
    local off = math.max(0, math.min(card.trkOffset or 0, card.trkExpanded and (#list - 1) or math.max(0, #list - MAXQ)))
    card.trkOffset = off
    local listTop = y
    local shownN = 0
    for i = 1, math.min(MAXQ, #list - off) do
      local d = list[off + i]
      local b = card.trk[i]
      if not b then break end
      -- Measure first: the quest's title and each objective wrap (title two lines, objective three; longer ends in "..." and shows in full on hover),
      -- so a block is as tall as its text.
      b.title:SetWidth(CW - 40 - 76); b.title:SetText(d.title)
      if b.title.SetMaxLines then b.title:SetMaxLines(1) end
      local hTitle = math.max(15, tonumber(b.title:GetStringHeight()) or 15)
      -- M7: one objective per quest (the first you have not finished); the others are in the row's tooltip
      local pick
      for _, ob in ipairs(d.objs) do if not ob.done then pick = ob break end end
      pick = pick or d.objs[1]
      local shownObjs = { pick }
      local objH, sumObj = {}, 0
      for k, o in ipairs(b.objs) do
        local od = (not d.complete) and shownObjs[k] or nil
        if od then
          o.text:SetWidth(CW - 40 - 50); o.text:SetText(od.text)
          if o.text.SetMaxLines then o.text:SetMaxLines(1) end
          objH[k] = math.ceil(math.max(14, tonumber(o.text:GetStringHeight()) or 14))
          sumObj = sumObj + objH[k] + 11
        end
      end
      local hgt = d.complete and (math.ceil(hTitle) + 25) or (math.ceil(hTitle) + 5 + sumObj + 6)
      if shownN > 0 and (-y + hgt + 70) > maxH then break end
      shownN = shownN + 1
      b.qid, b.fullTitle = d.qid, d.title
      b:ClearAllPoints(); b:SetPoint("TOPLEFT", card, "TOPLEFT", 20, y); b:SetSize(CW - 40, hgt - 2)
      b.ready:ClearAllPoints(); b.ready:SetPoint("TOPLEFT", 0, -(math.ceil(hTitle) + 3))
      local doneN = 0
      for _, o in ipairs(d.objs) do if o.done then doneN = doneN + 1 end end
      b.title:SetTextColor(d.complete and K.c.pos[1] or K.c.tx[1], d.complete and K.c.pos[2] or K.c.tx[2], d.complete and K.c.pos[3] or K.c.tx[3])
      b.count:SetText(d.complete and "" or (#d.objs > 1 and (doneN .. "/" .. #d.objs) or ""))
      b.allObjs = d.objs
      b.x:SetShown(d.tracked)
      b.mark:SetShown(J.Arrow and J.Arrow.Quest and J.Arrow:Quest() == d.qid or false)
      b.ready:SetText(d.complete and d.xp and ("Ready to turn in  ·  " .. d.xp) or "Ready to turn in")
      b.ready:SetShown(d.complete)
      local oy = math.ceil(hTitle) + 5
      for k, o in ipairs(b.objs) do
        local od = (not d.complete) and shownObjs[k] or nil
        o:SetShown(od ~= nil)
        if od then
          o:ClearAllPoints(); o:SetPoint("TOPLEFT", b, "TOPLEFT", 0, -oy)
          o:SetHeight(objH[k] + 8)
          o.prog:ClearAllPoints(); o.prog:SetPoint("TOPLEFT", 0, -(objH[k] + 1))
          oy = oy + objH[k] + 11
          o.count:SetText(od.need > 0 and (od.have .. "/" .. od.need) or (od.done and "done" or ""))
          local tc = od.done and K.c.tx3 or K.c.tx2
          o.text:SetTextColor(tc[1], tc[2], tc[3])
          local cc = od.done and K.c.pos or K.c.tx
          o.count:SetTextColor(cc[1], cc[2], cc[3])
          o.prog:SetWidth(CW - 40)
          o.prog:Set(od.have, od.need, od.done)
        end
      end
      b:Show()
      y = y - hgt - 2
    end
    card.trkCount:SetText(tostring(#list))
    card.trkShown = shownN
    card.trkHint:SetShown(#list == 0)
    card.trkMore:Hide()
    -- Scrollable only when there are more than show: then the wheel is ours over the card.
    local scrolls = card.trkExpanded and #list > shownN
    if card.EnableMouseWheel and not (SC.Layout and SC.Layout.editing) then card:EnableMouseWheel(scrolls) end
    card.trkTrack:SetShown(scrolls); card.trkThumb:SetShown(scrolls)
    if scrolls then
      local th = math.max(10, (listTop - y))
      card.trkTrack:ClearAllPoints(); card.trkTrack:SetPoint("TOPLEFT", card, "TOPLEFT", CW - 15, listTop); card.trkTrack:SetSize(3, th)
      local frac = shownN / #list
      local ph = math.max(14, th * frac)
      local maxOff = math.max(1, #list - shownN)
      card.trkThumb:ClearAllPoints()
      card.trkThumb:SetPoint("TOPLEFT", card, "TOPLEFT", CW - 15, listTop - (th - ph) * (off / maxOff)); card.trkThumb:SetSize(3, ph)
    end
    if #list == 0 then
      card.trkHint:SetText(card.trkEmpty or "No quests tracked. Track them in your quest log, or press + Track.")
      card.trkHint:ClearAllPoints(); card.trkHint:SetPoint("TOPLEFT", card, "TOPLEFT", 22, y)
      y = y - (tonumber(card.trkHint:GetStringHeight()) or 28) - 4
    end
    if #list > shownN or card.trkExpanded then
      card.trkMoreBtn:SetLabel(card.trkExpanded and "Show fewer" or ("+" .. (#list - shownN) .. " more"))
      card.trkMoreBtn:ClearAllPoints(); card.trkMoreBtn:SetPoint("TOPLEFT", card, "TOPLEFT", 22, y)
      card.trkMoreBtn:Show()
      y = y - 20
    else card.trkMoreBtn:Hide() end
    y = y - 2
    card.trkBox:ClearAllPoints(); card.trkBox:SetPoint("TOPLEFT", card, "TOPLEFT", 9, y0); card.trkBox:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", CW - 9, y)
    card.trkEdge:ClearAllPoints(); card.trkEdge:SetPoint("TOPLEFT", card, "TOPLEFT", 9, y0); card.trkEdge:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", CW - 9, y)
    y = y - 4
  else
    card.trkHint:Hide(); card.trkMore:Hide(); card.trkMoreBtn:Hide(); card.trkTrack:Hide(); card.trkThumb:Hide()
    if card.EnableMouseWheel and not (SC.Layout and SC.Layout.editing) then card:EnableMouseWheel(false) end
  end
  for _, w in ipairs({ card.trkBox, card.trkEdge, card.trkLabel, card.trkBar, card.trkCount, card.trkAdd }) do w:SetShown(blocksMode) end
  if not blocksMode then card.trkRule:Hide() end
  local trail = 0
  for _, r in ipairs(card.trail) do if r:IsShown() then trail = trail + 1 end end
  local hasExtra = (card.extra:GetText() or "") ~= ""
  card.sep:SetShown(false)
  local nextOn = trail > 0 or hasExtra
  if nextOn then
    local y0 = y - 2
    y = y0 - 8
    if trail > 0 then
      card.nextLabel:ClearAllPoints(); card.nextLabel:SetPoint("TOPLEFT", card, "TOPLEFT", 22, y)
      card.nextCount:ClearAllPoints(); card.nextCount:SetPoint("TOPRIGHT", card, "TOPRIGHT", -20, y)
      card.nextCount:SetText(tostring(trail))
      card.nextLabel:Show()
      placeRule(card.nextRule, y - 15)
      y = y - 21
    else card.nextLabel:Hide() end
    local n = 0
    for _, r in ipairs(card.trail) do
      if r:IsShown() then
        n = n + 1
        r:ClearAllPoints(); r:SetPoint("TOPLEFT", card, "TOPLEFT", 20, y)
        r.line:SetShown(n < trail)
        y = y - 21
      end
    end
    if hasExtra then card.extra:ClearAllPoints(); card.extra:SetPoint("TOPLEFT", card, "TOPLEFT", 22, y - 2); y = y - 20 end
    y = y - 2
    card.nextBox:ClearAllPoints(); card.nextBox:SetPoint("TOPLEFT", card, "TOPLEFT", 9, y0); card.nextBox:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", CW - 9, y)
    card.nextEdge:ClearAllPoints(); card.nextEdge:SetPoint("TOPLEFT", card, "TOPLEFT", 9, y0); card.nextEdge:SetPoint("BOTTOMRIGHT", card, "TOPLEFT", CW - 9, y)
    y = y - 4
  end
  if not (nextOn and trail > 0) then card.nextRule:Hide() end
  card.nextBox:SetShown(nextOn); card.nextEdge:SetShown(nextOn); card.nextCount:SetShown(trail > 0)
  card.extra:SetShown(hasExtra)
  if trail == 0 then card.nextLabel:Hide() end
  card.nextBar:SetShown(card.nextLabel:IsShown()); card.alsoBar:SetShown(card.alsoLabel:IsShown())
  if card.tip:IsShown() then
    -- The chip and its words (one or two lines), then the reason (up to two).
    local th = tonumber(card.tip.text:GetStringHeight()) or 15
    local head = card.tip.vertical and (20 + 3 + math.max(14, math.min(th, 32))) or 22
    local why = (card.tip.why:GetText() or "") ~= "" and (tonumber(card.tip.why:GetStringHeight()) or 14) or 0
    card.tip.why:ClearAllPoints(); card.tip.why:SetPoint("TOPLEFT", card.tip, "TOPLEFT", 0, -head - 1)
    card.tip:SetHeight(head + why + 2)
    card.tip:ClearAllPoints(); card.tip:SetPoint("TOPLEFT", card, "TOPLEFT", TX, y - 12)
    card.tipTopY = y - 6          -- the top of its plate (it reaches 6 units above the box)
    y = y - 12 - head - why - 6
  end
  -- (the V10 accent tab is retired; the now-edge runs the full height of the plate)
  card.accent:ClearAllPoints(); card.accent:SetPoint("TOPLEFT", card, "TOPLEFT", 3, -14); card.accent:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", 3, 18)
  -- Compact over its height (it sits above the boss frames): drop, in
  -- turn, the other quests, the suggestion's reason, then the suggestion
  -- (hover the card, or Detailed, for all of it), and lay out again.
  if not detailed and not blocksMode and (-y + 10) > COMPACT_MAX + (card.xpq:IsShown() and 16 or 0) then   -- the XP line may overshoot by its own height
    if card.alsoLabel:IsShown() then
      card.alsoLabel:Hide()
      for _, r in ipairs(card.also) do r:Hide() end
      return layout()
    elseif card.tip:IsShown() and (card.tip.why:GetText() or "") ~= "" then
      card.tipWhyHidden = card.tip.why:GetText()
      card.tip.why:SetText("")
      return layout()
    elseif card.xpq:IsShown() then
      card.xpq:Hide()          -- the quiet XP line goes before the suggestion itself (it stays in the tooltip)
      return layout()
    elseif card.tip:IsShown() then
      card.tip:Hide()
      return layout()
    end
  end
  -- The controls: in the foot (Detailed), or under the card on hover (Compact).
  card.ctl:ClearAllPoints()
  -- the route bar along the foot (Detailed: beside the controls)
  card.route:ClearAllPoints()
  card.route:SetShown((rawget(card, "routeFrac") or 0) > 0)
  if detailed then
    card.ctl:SetPoint("BOTTOMRIGHT", card, "BOTTOMRIGHT", -8, 8); card.ctl.bg:Hide(); card.ctl.edge:Hide(); card.ctl:Show()
    card.route:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", TX, 21); card.route:SetPoint("BOTTOMRIGHT", card.ctl, "BOTTOMLEFT", -10, 13)
    card:SetHeight(-y + 40); heightChanged()
  else
    card.ctl:SetPoint("TOPRIGHT", card, "BOTTOMRIGHT", 0, -3); card.ctl.bg:Show(); card.ctl.edge:Show()
    if not ((card.IsMouseOver and card:IsMouseOver()) or card.menu:IsShown()) then card.ctl:Hide() end
    card.route:SetPoint("BOTTOMLEFT", card, "BOTTOMLEFT", TX, 11); card.route:SetPoint("BOTTOMRIGHT", card, "BOTTOMRIGHT", -TX, 11)
    card:SetHeight(-y + (card.route:IsShown() and 22 or 10)); heightChanged()
  end
  card.route:SetFrac(rawget(card, "routeFrac") or 0)
end

card.Relayout = layout
local function applyAdvice(a)
  card.tipWhyHidden = nil
  if a and SC.settings.advisor and not J:TrackerOnly() and (J:CardMode() == "detailed" or (tonumber(a.priority) or 0) >= ADVICE_COMPACT) then
    local TONE = { ok = "pos", gold = "cau", storm = "brass", danger = "neg" }
    card.tip.chip:Set(UI.Sentence(a.chip or "Tip"), TONE[a.color] or "tx2")
    local tc = K.c[TONE[a.color] or "tx2"] or K.c.tx2
    -- V11: a quiet raised line (ink3, slate rim); only the 2-unit bar at its left carries the suggestion's colour
    local bgc = K.Mix(C.ink3, tc, 0.06)
    card.tip.bg:SetVertexColor(bgc[1], bgc[2], bgc[3], 0.90)
    card.tip.edge:SetVertexColor(C.slate[1], C.slate[2], C.slate[3], 0.24)
    card.tip.bar:SetVertexColor(tc[1], tc[2], tc[3], 1)
    -- One row when the chip and the words fit side by side; otherwise the chip, and the
    -- words under it at the full width (a long chip left a narrow column of words and a tall box).
    local cw = tonumber(card.tip.chip:GetWidth()) or 60
    local avail = CW - 44
    if card.tip.text.SetWordWrap then card.tip.text:SetWordWrap(false) end
    card.tip.text:SetWidth(2000)
    card.tip.text:SetText(a.text or "")
    local nat = tonumber(card.tip.text:GetStringWidth()) or 0
    -- M7: always one line (the chip and its words; "..." and the tooltip when long). The reason is in the tooltip, not on the card.
    card.tip.vertical = false
    card.tip.text:ClearAllPoints()
    card.tip.text:SetPoint("TOPLEFT", card.tip.chip, "TOPRIGHT", 6, -2)
    card.tip.text:SetWidth(math.max(40, avail - cw - 6))
    card.tip.why:SetText("")
    card.tip:Show()
  else
    card.tip:Hide()
  end
end
SC:Listen("SC_ADVICE", function(a)
  card.advice = a or false
  applyAdvice(a)
  if card:IsShown() then layout() end
end)

local VERDICT = { turn = { "Turn in now", "pos" }, hold = { "Hold", "cau" }, dont = { "Don't skip", "brass" } }
local CONF = { ok = "pos", gold = "cau" }

local function render(t)
  if not SC.settings.stepCard or not t or not J:Visible() then card:Hide() return end
  card:Show()
  drawing = true
  -- A suggestion the compact card dropped for room comes back on each draw.
  if type(rawget(card, "advice")) == "table" and not InCombatLockdown() then applyAdvice(rawget(card, "advice")) end
  if t.live then
    card.top:SetText("Tracker · " .. (t.total or 0))
    card.zone:SetText("right-click: guide")
  else
    local conf = J:Confidence(t.guide)
    card.top:SetText(string.format("Step %d of %d", t.index or 0, t.total or 0))
    card.zone:SetText(t.zone or "")
  end
  local detailed = J:CardMode() == "detailed"
  -- One tag at most: a verdict you act on, else the quest's suitability
  -- when it isn't ordinary (elite, group, or well above you).
  local s = t.step
  local qid = s and J:StepID(s)
  local fit = qid and (s.type == "accept" or s.type == "complete") and J:Suitability(qid) or nil
  if t.verdict and VERDICT[t.verdict] then card.chip:Set(VERDICT[t.verdict][1], VERDICT[t.verdict][2])
  elseif fit then card.chip:Set(J.FITS[fit][1], J.FITS[fit][2])
  else card.chip:Hide() end
  card.verify:SetText(t.verify and "Unverified step" or "")
  -- Progress on this step's quest.
  local q = s and s.type == "complete" and J:InLog(s)
  -- With its progress shown below, an objective step's title is the quest.
  local titleText = (q and q.objectives and #q.objectives > 0 and s.quest) or t.text or ""
  if t.live and t.questID and J.logByID and J.logByID[t.questID] and J.logByID[t.questID].title then titleText = J.logByID[t.questID].title end
  card.title:SetText(titleText)
  -- The step's quest, if it's in your log (QuestItems.lua puts its usable item beside the card).
  card.questID = (q and q.questID) or (qid and J.IsInLogByID and J:IsInLogByID(qid) and qid) or nil
  local n = 0
  local all = (q and q.objectives) or {}
  for _, ob in ipairs(all) do
    if n >= (detailed and 3 or 2) then break end
    n = n + 1
    local r = card.obj[n]
    local have, need = U.Num(ob.numFulfilled) or 0, U.Num(ob.numRequired) or 0
    local name = ((type(ob.text) == "string" and ob.text or ""):gsub(":%s*%d+/%d+$", ""))
    if not detailed then name = name:gsub(" slain$", "") end
    r.text:SetText(name)
    r.count:SetText(need > 0 and (have .. "/" .. need) or "")
    r.have, r.need, r.done = have, need, ob.finished
    local c = ob.finished and K.c.tx3 or K.c.tx
    r.text:SetTextColor(c[1], c[2], c[3])
    local cc = ob.finished and K.c.pos or K.c.tx
    r.count:SetTextColor(cc[1], cc[2], cc[3])
    r:Show()
  end
  -- Also here.
  -- Inside dungeons and raids the card stays short: boss frames and
  -- encounter bars sit under it there.
  local _, instKind = IsInInstance and IsInInstance()
  local inInstance = instKind == "party" or instKind == "raid"
  -- Tracked quests (the game's list) are what "your quests" means; with none
  -- tracked, the nearest quests in your log stand in.
  local trackerOnly = J:TrackerOnly()
  local tracked, allq = J:TrackerBlocks()
  local exceptQ = (q and q.questID) or qid
  local showQuests = SC.settings.cardOtherQuests ~= false
  card.blocksMode = (detailed or trackerOnly) and showQuests
  local list = {}
  for _, b in ipairs(tracked) do if trackerOnly or b.qid ~= exceptQ then table.insert(list, b) end end
  card.trkTitle, card.trkEmpty = "TRACKED", nil
  if #list == 0 and trackerOnly then
    for _, b in ipairs(allq) do if #list < 5 then table.insert(list, b) end end
    if #list > 0 then card.trkTitle = "IN YOUR LOG"; card.trkEmpty = nil end
  end
  if #list == 0 then card.trkEmpty = trackerOnly and "No quests in your log. Pick some up and they appear here." or "No quests tracked. Track them in your quest log, or press + Track." end
  card.blocks = list
  local others
  if card.blocksMode or not showQuests then others = {}
  elseif #list > 0 and #tracked > 0 then
    others = {}
    for _, b in ipairs(list) do
      if #others < (detailed and 3 or 2) then
        local pick
        for _, o in ipairs(b.objs) do if not o.done then pick = o break end end
        pick = pick or b.objs[1]
        table.insert(others, { qid = b.qid, title = b.title, text = pick and pick.text or "", have = pick and pick.have or 0, need = pick and pick.need or 0, done = b.complete or (pick and pick.done) })
      end
    end
  else
    others = (not inInstance) and J:OtherQuests(detailed and 3 or 2, q and q.questID or qid) or {}
  end
  card.alsoLabel:SetText((#list > 0 and #tracked > 0) and "TRACKED" or "ALSO HERE")
  for i, r in ipairs(card.also) do
    local o = others[i]
    r:SetShown(o ~= nil)
    if o then
      r.title:SetText(o.title)
      r.text:SetText(o.text)
      r.count:SetText((o.need or 0) > 0 and (o.have .. "/" .. o.need) or (o.done and "done" or ""))
      r.have, r.need, r.done = o.have or 0, o.need or 0, o.done
    end
    r.qid = o and o.qid or nil
  end
  card.alsoLabel:SetShown(#others > 0)
  local rest = #all - n
  card.more:SetText(rest > 0 and ("+" .. rest .. (rest == 1 and " more objective" or " more objectives")) or "")
  card.more:SetShown(rest > 0)
  for i = n + 1, #card.obj do card.obj[i]:Hide() end
  -- M7: only a reason you must act on (a verdict) stays on the card; the step's description is behind "More" (collapsed by default),
  -- and the "n/m objective" sub line is never repeated when the objectives are listed above it.
  local verdictWhy = (t.verdict and t.verdict ~= "skip" and t.why and t.why ~= "") and t.why or nil
  local moreText
  if detailed and not trackerOnly then
    local parts = {}
    local sub = t.sub
    if sub and sub ~= "" and #all > 0 and sub:find("%d+/%d+") then sub = nil end   -- the count is already in the objectives
    if sub and sub ~= "" and sub ~= t.why then parts[#parts + 1] = sub end
    if t.why and t.why ~= "" and t.why ~= verdictWhy then parts[#parts + 1] = t.why end
    if #parts > 0 then moreText = table.concat(parts, "\n") end
  end
  card.moreText = moreText
  local whyText = verdictWhy
  card.why:SetText(whyText or "")
  card.why:SetShown(whyText ~= nil and whyText ~= "")
  -- The XP line: not when the step's own text already carries this quest's estimate (Detailed), never while tracker-only is hiding the guide.
  local xline = (not trackerOnly) and J.XPH and J.XPH.Tag() or nil
  if xline and detailed and t.sub and t.sub:find("est%. ") then xline = nil end
  if card.xpq.SetMaxLines then card.xpq:SetMaxLines(1) end
  card.xpq:SetText(xline or "")
  card.xpq:SetShown(xline ~= nil)
  -- Long descriptions stop at five lines (Detailed); the card's tooltip has the rest.
  if card.why.SetMaxLines then card.why:SetMaxLines(detailed and 5 or 2) end
  card.btnMode:SetGlyph(detailed and "collapse" or "expand")
  local lines, kinds = {}, {}
  if detailed and not t.live then
    for _, st in ipairs(J:Upcoming(4)) do
      -- M7: the quest on the card is not listed again as the next step ("Turn in" of the same quest).
      local sq = J:StepID(st)
      if #lines < 2 and not (qid and sq and sq == qid) then
        table.insert(lines, J:StepText(st))
        local inlog = st.type == "turnin" and J:InLog(st)
        table.insert(kinds, (inlog and inlog.complete) and "ready" or st.type)
      end
    end
    -- Other quests with objectives right here.
    local extra, seen = 0, {}
    for _, g in ipairs(J.HereNow and J:HereNow(250) or {}) do
      for _, it in ipairs(g.items) do if it.qid ~= qid and not seen[it.qid] and not it.done then seen[it.qid] = true; extra = extra + 1 end end
    end
    card.extra:SetText((extra > 3 and SC.settings.cardOtherQuests ~= false) and ("+" .. (extra - 3) .. " more quests with objectives here") or "")
  elseif detailed and not trackerOnly then
    card.extra:SetText("")
    local items = J:LiveItems()
    for i = 2, math.min(3, #items) do table.insert(lines, items[i].text); table.insert(kinds, items[i].complete and "ready" or "") end
  else
    card.extra:SetText("")
  end
  for i, r in ipairs(card.trail) do
    local l = lines[i]
    r:SetShown(l ~= nil)
    if l then
      r.text:SetText(l)
      local ready = kinds[i] == "ready"
      r.mark:SetText(kinds[i] == "accept" and "!" or ((kinds[i] == "turnin") and "?" or ""))
      r.fill:SetShown(ready)
      r.dot:SetShown(not ready and r.mark:GetText() == "")
      local tc = ready and K.c.pos or K.c.tx2
      r.text:SetTextColor(tc[1], tc[2], tc[3])
    end
  end
  card.next:SetText("")
  card.coordsFull, card.coordsShort = t.map and U.FormatCoords(t.x, t.y) or "No location for this step", (not t.map) and "No location" or nil
  card.coords:SetText(card.coordsFull)
  card.med:Hide()
  card.top:SetText(t.live and ("Tracker · " .. (t.total or 0)) or string.format("%d/%d", t.index or 0, t.total or 0))
  -- The kind line, the route gauge and the tab colour.
  local KIND = { accept = "ACCEPT QUEST", complete = "OBJECTIVE", turnin = "TURN IN" }
  local kindText = t.live and "TRACKED QUEST" or (s and ("NOW · " .. (KIND[s.type] or tostring(s.type or "step"):upper()))) or (t.done and "ROUTE" or "STEP")
  -- V11: the zone is no longer on the kicker (less text; it is the world around you). The fitting below still guards a long kind.
  local place = ""
  -- Whole, or the zone shortened ("Mts."), or the kind alone: never cut by the card's edge.
  do
    local avail = LANE - 70
    local function fits(txt) card.meta:SetWidth(4000); card.meta:SetText(txt); local w = tonumber(card.meta:GetStringWidth()) or 0; card.meta:SetWidth(avail); return w <= avail end
    local full = kindText .. place
    local short = kindText .. place:gsub("MOUNTAINS", "MTS."):gsub("MOUNTAIN", "MT."):gsub("FOOTHILLS", "HILLS"):gsub("HIGHLANDS", "HLDS")
    local pick = kindText
    if fits(full) then pick = full elseif fits(short) then pick = short end
    card.meta:SetText(pick)
  end
  -- stormlight = now; a hand-in you can make is green
  local ready = s and s.type == "turnin" and J:InLog(s) and J:InLog(s).complete
  local tone = ready and C.pos or (t.done and C.slate or C.storm)
  card.now:SetColor(tone)
  card.meta:SetTextColor(tone[1], tone[2], tone[3])
  card.routeFrac = (not t.live and (t.total or 0) > 0) and math.max(0, math.min(1, (t.index or 0) / t.total)) or 0
  -- The route's confidence ("Researched route") lives in the card's
  -- tooltip now, not on its own line: the card was too bulky.
  card.confText = (not t.live and t.guide) and (function() local conf = J:Confidence(t.guide) return UI.Sentence(conf[1]) .. " route  ·  step " .. (t.index or 0) .. " of " .. (t.total or 0) end)() or nil
  drawing = false
  layout()
  SC:Fire("SC_CARD_DRAWN")
end

SC:Listen("SC_JOURNEY_UPDATE", render)

-- Quest XP changed (a reward read, a quest finished or handed in): redraw only the XP line, and only on a card that is showing.
-- (Never shows a card the player hid, and never runs the route.)
function J:RefreshXPLine()
  if not card:IsShown() or InCombatLockdown() then return end
  local t = J.target
  if not t then return end
  render(t)
end

-- Live bug: after a login or /reload the card's text could stay blank (the
-- next-step lines, the objective text) until your next kill. The text was
-- set before the game had finished loading Stormcall's fonts, and the
-- client doesn't draw it until it's set again. So clear and set it again a
-- moment after you enter the world, and when the quest log first arrives.
local function texts()
  local out = { card.title, card.dist, card.coords, card.why, card.xpq, card.top, card.verify, card.extra, card.meta }
  for _, fs in ipairs(card.titleLines.fs) do table.insert(out, fs) end
  for _, r in ipairs(card.obj) do table.insert(out, r.text); table.insert(out, r.count) end
  for _, r in ipairs(card.trail) do table.insert(out, r.text); table.insert(out, r.mark) end
  for _, r in ipairs(card.also) do table.insert(out, r.title); table.insert(out, r.text); table.insert(out, r.count) end
  for _, b in ipairs(card.trk) do
    table.insert(out, b.title); table.insert(out, b.count)
    for _, o in ipairs(b.objs) do table.insert(out, o.text); table.insert(out, o.count) end
  end
  return out
end
function J:RedrawCard()
  for _, fs in ipairs(texts()) do if fs and fs.SetText then fs:SetText("") end end
  if J.Update then J:Update() end
end
local logSeen = false
SC:On("PLAYER_ENTERING_WORLD", function()
  logSeen = false
  for _, d in ipairs({ 0.5, 2, 5 }) do C_Timer.After(d, function() J:RedrawCard() end) end
end)
SC:On("QUEST_LOG_UPDATE", function()
  if logSeen then return end
  logSeen = true
  C_Timer.After(0.3, function() J:RedrawCard() end)
end)
SC:Listen("SC_SETTINGS_CHANGED", function(k)
  render(J.target)
  if k == "stepCardMode" then SC:Fire("SC_ADVICE", card.advice or nil) end
end)

-- Compact: the rest on demand, in a tooltip.
card:HookScript("OnEnter", function(self)
  if J:CardMode() ~= "compact" then return end
  local t = J.target
  if not t then return end
  local ls = {}
  if t.sub and t.sub ~= "" then ls[#ls + 1] = { t.sub, nil, 0.8, 0.85, 0.9 } end
  if t.why and t.why ~= "" and t.why ~= t.sub then ls[#ls + 1] = { t.why, nil, 0.9, 0.73, 0.37 } end
  if J.XPH and J.XPH.CardLine() then
    for _, l in ipairs(J.XPH.Detail() or {}) do ls[#ls + 1] = { l, nil, 0.62, 0.68, 0.74 } end
    local ff = J.XPH.FinishFirst()
    if ff then ls[#ls + 1] = { ff.text, nil, 0.85, 0.72, 0.45 }; ls[#ls + 1] = { ff.why, nil, 0.62, 0.68, 0.74 } end
  end
  local nxt = t.live and {} or J:Upcoming(2)
  for _, s2 in ipairs(nxt) do ls[#ls + 1] = { "Then: " .. J:StepText(s2), nil, 0.67, 0.7, 0.73 } end
  local a = card.advice
  if a and SC.settings.advisor and (tonumber(a.priority) or 0) < ADVICE_COMPACT then ls[#ls + 1] = { "Tip: " .. (a.text or ""), nil, 0.55, 0.83, 0.62 } end
  ls[#ls + 1] = { "Detailed card: the chevron button, or Settings > Guide.", nil, 0.45, 0.48, 0.52 }
  tipShow(self, t.text or "", ls)
end)
-- Detailed: a description cut at five lines shows whole on hover.
card:HookScript("OnEnter", function(self)
  local tl = card.titleLines and card.titleLines.lines
  local titleCut = tl and #tl > 0 and tostring(tl[#tl]):sub(-3) == "..."
  if J:CardMode() ~= "detailed" or not (titleCut or (card.why.IsTruncated and card.why:IsTruncated())) then return end
  local ls = {}
  if (card.why:GetText() or "") ~= "" then ls[#ls + 1] = { card.why:GetText(), nil, 0.8, 0.85, 0.9 } end
  if card.confText then ls[#ls + 1] = { card.confText, nil, 0.85, 0.72, 0.45 } end
  if card.tip and not card.tip:IsShown() and SC.Advisor and SC.Advisor.top and SC.Advisor.top.text then
    ls[#ls + 1] = { SC.Advisor.top.text .. (SC.Advisor.top.why and (": " .. SC.Advisor.top.why) or ""), nil, 0.55, 0.75, 1 }
  elseif card.tipWhyHidden and card.tipWhyHidden ~= "" then
    ls[#ls + 1] = { card.tipWhyHidden, nil, 0.55, 0.75, 1 }
  end
  ls[#ls + 1] = { "Hide or show the guide: the card's ... menu, /h3z0ui journey hide|show, or the minimap button.", nil, 0.67, 0.7, 0.73 }
  tipShow(self, card.title:GetText() or "", ls)
end)
card:HookScript("OnLeave", function(self) tipHide(self) end)

-- Arrow and distance, updated often.
local acc = 0
local function setDist(txt)
  txt = txt or ""
  local n = txt:match("^(%d+) yd$")
  if n then
    if card.distFace ~= "title" then card.distFace = "title"; K.SetFont(card.dist, "title", 19) end
    card.distUnit:SetText("yd"); card.distUnit:Show()
    txt = n
  else
    if card.distFace ~= "text" then card.distFace = "text"; K.SetFont(card.dist, "semi", 13) end
    card.distUnit:SetText(""); card.distUnit:Hide()
  end
  card.dist:SetText(txt)
  if rawget(card, "distW") and math.abs((tonumber(card.dist:GetStringWidth()) or 0) - card.distW) > 1.5 and card:IsShown() and card.Relayout then card.Relayout() end
end
card:SetScript("OnUpdate", function(_, dt)
  acc = acc + dt
  if acc < 0.1 then return end
  acc = 0
  local t = J.target
  -- The same place the arrow uses (J:LivePoint, Arrow.lua): the game's place for the step's quest worked out now, the guide's
  -- coordinates only when the game has nothing, the way to the boat or portal when the target is on another continent.
  local p = t and J.LivePoint and J:LivePoint(t)
  if not p then
    setDist(t and t.done and "Done" or "")
    card.med:Point(nil)
    return
  end
  local d, bearing, why = U.DistanceTo(p.map, p.x, p.y)
  if not d then
    setDist(why == "continent" and "Other continent" or why == "hidden" and "" or "Other zone")
    card.med:Point(nil)
    return
  end
  setDist(string.format("%d yd", math.floor(d + 0.5)))
  local facing = U.Facing()
  if facing then
    local rel = J.Arrow and J.Arrow.Relative and J.Arrow.Relative(bearing, facing) or (bearing + facing)
    -- Green when roughly facing it.
    local diff = math.abs(((rel + math.pi) % (2 * math.pi)) - math.pi)
    card.med:Point(rel, diff < 0.3)
  else
    card.med:Point(nil)
  end
end)

-- Step-change toast for important verdicts.
SC:Listen("SC_STEP_CHANGED", function(t)
  if not t or t.live or not t.step or not J:Visible() then return end
  if t.verdict == "dont" then
    SC.HUD:Toast({ category = "journey", verdict = "dont", title = t.text, body = t.why ~= "" and t.why or "Important step. Don't skip it." })
  end
end)

-- Combat is quiet: hide the advisor line until combat ends.
SC:On("PLAYER_REGEN_DISABLED", function() card.tip:Hide(); if card:IsShown() then layout() end end)
SC:On("PLAYER_REGEN_ENABLED", function() SC:Fire("SC_ADVICE", SC.Advisor.top) end)
