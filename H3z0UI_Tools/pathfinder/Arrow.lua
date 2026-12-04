-- The arrow: a pointer you can put anywhere on screen (Edit layout: drag,
-- Ctrl+wheel to size), pointing at what you choose:
--   quest   a quest from your log: the one you click in the quest tracker
--           (the game's own super-tracked quest), or one picked from the
--           arrow's right-click menu
--   marker  the map marker you placed (or Stormcall placed: trainers,
--           gathering spots)
--   step    Journey's current step
--   auto    what you chose yourself since the step changed (a quest you
--           clicked, a marker you placed), else the step, else the quest
--           the game super-tracks, else a map marker
-- For a step: its quest's next objective as the game shows it while the
-- quest is open, the hand-in once it is complete, the guide's coordinates
-- only when the game has nothing (see A:Resolve).
-- It only reads positions the game shows you (your map position and facing,
-- quest map points, your own map marker). It never moves, targets or casts.
--
-- /h3z0ui arrow on|off|auto|quest|step|marker|clear

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI
local K = SC.Kit
local J = SC.Journey

local A = {}
J.Arrow = A
local SIZE = 64
local ARRIVED = 8   -- yards

local f = CreateFrame("Frame", "H3z0UISBArrow", UIParent)
f:SetSize(SIZE + 120, SIZE + 36)
f:SetFrameStrata("MEDIUM")
f.med = K.Medallion(f, SIZE, true)   -- just the arrow (live: the compass ring made it harder to follow)
f.med:SetPoint("TOP", 0, 0)
-- A small night plate under it with the distance and what it points at.
f.plate = CreateFrame("Frame", nil, f)
f.plate:SetSize(120, 40)
f.plate:SetPoint("TOP", f.med, "BOTTOM", 0, 10)   -- the medallion has an empty margin around the glyph: the plate sits against the arrow, not 20 units under it
-- V11 HUD plate (SL.Plate, chamfer S, the step card's family): ink at .90, slate rim, inner top light, a 1-unit void line outside it.
local SL = SC.Stormlight
f.plate.ring = K.Slice(f.plate, "CutSEdge", 9, "BACKGROUND", SL.c.void, -6); K.DesignAlpha(f.plate.ring, 0.85)
f.plate.ring:SetPoint("TOPLEFT", -1, 1); f.plate.ring:SetPoint("BOTTOMRIGHT", 1, -1)
f.plate.sl = SL.Plate(f.plate, "S")
f.plate.body, f.plate.edge = f.plate.sl.fill, f.plate.sl.rim
K.DesignAlpha(f.plate.body, 0.90)
-- the distance: the display face (Marcellus), like the step card's figure
f.dist = K.Text(f.plate, "title", 17, SL.c.tx1, "CENTER")
f.dist:SetPoint("TOP", f.plate, "TOP", 0, -5)
f.dist:SetWidth(SIZE + 100)
f.label = K.Text(f.plate, "text", 11, "tx3", "CENTER")
f.label:SetPoint("TOP", f.dist, "BOTTOM", 0, -1)
f.label:SetWidth(SIZE + 100)
f.label:SetWordWrap(false)
-- Sized to what it says.
local function fitPlate()
  local w = math.max(tonumber(f.dist:GetStringWidth()) or 0, math.min(tonumber(f.label:GetStringWidth()) or 0, SIZE + 100))
  f.plate:SetWidth(math.max(70, math.min(SIZE + 120, w + 26)))
  f.plate:SetShown(((f.dist:GetText() or "") ~= "") or ((f.label:GetText() or "") ~= ""))
end
f:Hide()
A.frame = f

local function settings()
  SC.settings.arrowFloat = SC.settings.arrowFloat ~= false
  SC.settings.arrowSource = SC.settings.arrowSource or "auto"
  if SC.settings.arrowRecorder == nil then SC.settings.arrowRecorder = true end
  return SC.settings
end

---------------------------------------------------------------------------
-- What it points at
---------------------------------------------------------------------------
-- Every target is { map, x (0-1), y, label, src, rule, questID }. rule says
-- which rule chose the place (the live recorder below counts them):
--   objective        the step's quest is in your log and not complete: the
--                    game's own place for its next objective (its waypoint,
--                    else its map point)
--   turnin-game      complete: the game's place for the hand-in
--   turnin-recorded  complete, and you recorded the hand-in NPC before
--   guide / turnin-guide  the game has nothing: the guide's coordinates
--   cached           the game's place from the last step update (the game
--                    has nothing now and the guide gives no coordinates)
--   travel           a travel step (goto, fly, zone...): the guide's place
--   recorded         an accept step: where you picked the quest up before
--   bridge           the target is on another continent: the guide's last
--                    travel step on this continent (the boat, the portal)
--   chosen-* / tracked-*  a quest you picked or the game super-tracks
--                    (-waypoint or -poi: which of the game's places)
--   marker           your map marker
-- Distances and directions always come from world yards (U.Between), never
-- from map fractions: a map is not square, and a cave map is another map.

-- The quest: the one picked from the arrow's menu, else the one the game
-- super-tracks (clicking a quest in Blizzard's tracker does that).
function A:Quest()
  local pick = SC.cdb and SC.cdb.arrowQuest
  if pick and C_QuestLog and C_QuestLog.GetLogIndexForQuestID and not U.Safe(C_QuestLog.GetLogIndexForQuestID, pick) then
    SC.cdb.arrowQuest = nil; pick = nil          -- handed in or abandoned
  end
  if pick then return pick end
  local st = C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID and U.Num(U.Safe(C_SuperTrack.GetSuperTrackedQuestID))
  if st and st > 0 then return st end
  return nil
end

local function questTitle(id)
  local t = C_QuestLog and C_QuestLog.GetTitleForQuestID and U.Safe(C_QuestLog.GetTitleForQuestID, id)
  return t or ("Quest " .. id)
end

-- Where the game points for a quest (U.QuestLocation: its waypoint first,
-- as the game's own navigation does, then its map point).
function A:QuestPoint(id)
  local m, x, y, how = U.QuestLocationAny(id)
  if not m then return nil end
  return { map = m, x = x, y = y, how = how }
end

function A:QuestTarget(id, why)
  local p = A:QuestPoint(id)
  if not p then return nil end
  p.label = questTitle(id); p.src = "quest"; p.questID = id; p.rule = why .. "-" .. p.how
  return p
end

function A:Marker()
  local pt = C_Map and C_Map.GetUserWaypoint and U.Safe(C_Map.GetUserWaypoint)
  if type(pt) ~= "table" then return nil end
  local x, y
  if pt.position then
    if pt.position.GetXY then x, y = U.Safe(pt.position.GetXY, pt.position) else x, y = pt.position.x, pt.position.y end
  end
  local map = U.Num(pt.uiMapID)
  x, y = U.Num(x), U.Num(y)
  if not (map and x and y) then return nil end
  local label = (SC.Professions and SC.Professions.lastMark and SC.Professions.lastMark.label) or "Map marker"
  -- the place the Atlas (or another Stormcall page) put this pin on, when it is still that pin
  local lm = SC.lastMark
  if lm and lm.label and lm.map == map and math.abs((lm.x or -1) - x) < 0.002 and math.abs((lm.y or -1) - y) < 0.002 then label = lm.label end
  return { map = map, x = x, y = y, label = label, src = "marker", rule = "marker" }
end

local TRAVEL = { ["goto"] = true, fly = true, zone = true, hearth = true, home = true, dungeon = true }

-- The target on another continent: the guide's most recent travel step that
-- is on your continent (the boat, the zeppelin, the portal), so the arrow
-- shows the way there instead of nothing.
function A:Bridge(t, dest)
  local g, i = t and t.guide, t and t.index
  if not (g and g.steps and i) then return nil end
  local pm, px, py = U.PlayerPos()
  local pc = pm and U.World(pm, px, py)
  if not pc then return nil end
  local dc = U.World(dest.map, dest.x, dest.y)
  for k = i - 1, math.max(1, i - 25), -1 do
    local s = g.steps[k]
    if s and TRAVEL[s.type] and s.x and s.y and (not J.Applies or J:Applies(s)) then
      local m = U.MapByName(s.mapid or s.map or g.zone)
      local c = m and U.World(m, s.x, s.y)
      if c and c == pc and c ~= dc then
        return { map = m, x = s.x, y = s.y, rule = "bridge", questID = dest.questID, dest = dest,
          label = "On the way: " .. tostring(s.text or s.arg or U.MapName(m)) }
      end
    end
  end
  return nil
end

-- The step's place, worked out now (not when the step was last rebuilt):
-- the game's places move as objectives finish and as you walk its route.
function A:Resolve(t)
  if not t or t.done then return nil end
  local function pt(m, x, y, rule, qid) return { map = m, x = x, y = y, rule = rule, questID = qid } end
  if t.live then
    local qid = U.Num(t.questID)
    local m, x, y = U.QuestLocationAny(qid)
    local q = qid and J.logByID and J.logByID[qid]
    if m then return pt(m, x, y, (q and q.complete) and "turnin-game" or "objective", qid) end
    if t.map and t.x then return pt(t.map, t.x, t.y, "cached", qid) end
    return nil
  end
  local s = t.step
  local q = s and (s.type == "complete" or s.type == "turnin") and J:InLog(s) or nil
  if q then
    local qid = U.Num(q.questID)
    local done = q.complete and true or false
    if done and t.src == "recorded" and t.map and t.x then return pt(t.map, t.x, t.y, "turnin-recorded", qid) end
    local m, x, y = U.QuestLocation(qid)
    if m then return pt(m, x, y, done and "turnin-game" or "objective", qid) end
    if s.x and s.y then
      local gm = U.MapByName(s.mapid or s.map or (t.guide and t.guide.zone))
      if gm then return pt(gm, s.x, s.y, done and "turnin-guide" or "guide", qid) end
    end
    if t.map and t.x then return pt(t.map, t.x, t.y, "cached", qid) end
    return nil
  end
  if t.map and t.x then
    local rule = t.src == "recorded" and "recorded" or (s and TRAVEL[s.type]) and "travel" or "guide"
    return pt(t.map, t.x, t.y, rule, U.Num(t.questID))
  end
  return nil
end

-- The step card and the arrow share this, so they never disagree. Worked
-- out at most twice a second per target.
local LIVE_EVERY = 0.5
function J:LivePoint(t)
  if not t then return nil end
  local now = GetTime()
  if t._lpAt and now - t._lpAt < LIVE_EVERY then return t._lp or nil end
  local p = A:Resolve(t)
  if p then
    local _, _, why = U.DistanceTo(p.map, p.x, p.y)
    if why == "continent" then
      -- on WoW: Forever the trip planner (Trip.lua) takes you there leg by leg instead of the guide's last travel step
      if not (J.Trip and J.Trip:On()) then p = A:Bridge(t, p) or p end
      p.far = p.rule ~= "bridge" and "continent" or nil
    end
  end
  t._lp, t._lpAt = p or false, now
  return p
end

function A:Step(any)
  local t = J.target
  if not t then return nil end
  if not any and J.Tracking and not J:Tracking() then return nil end   -- the step is not kept current then
  local p = J:LivePoint(t)
  if not p then return nil end
  local label = p.label or t.text or "Next step"
  if p.rule == "objective" and t.step and t.step.type == "turnin" then label = "Finish first: " .. tostring(t.step.quest or t.text) end
  return { map = p.map, x = p.x, y = p.y, label = label, src = "step", rule = p.rule, questID = p.questID, far = p.far,
    step = t.index, guide = t.guide and t.guide.id }
end

-- What you asked the game to point at yourself (a quest clicked in the
-- tracker, a map marker you placed) since the guide's step last changed.
-- Journey's own pin and super-tracked quest (Find my next step) are not
-- yours, and the game's own super-track on accepting a quest is ignored.
local seen = {}
local function ownQuest(id) local p = J.ownPoint; return p and p.quest == id or false end
local function ownMarker(m)
  local p = J.ownPoint
  return p and not p.quest and p.map == m.map and math.abs((p.x or -1) - m.x) < 0.002 and math.abs((p.y or -1) - m.y) < 0.002 or false
end
function A:Watch(baseline)
  local st = C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID and U.Num(U.Safe(C_SuperTrack.GetSuperTrackedQuestID))
  if st and st <= 0 then st = nil end
  local m = A:Marker()
  local mk = m and string.format("%d:%.3f:%.3f", m.map, m.x, m.y) or nil
  if not baseline and seen.init then
    if st and st ~= seen.st and not ownQuest(st) and GetTime() - (A.acceptedAt or -99) > 1.5 then A.intent = { kind = "quest", id = st } end
    if mk and mk ~= seen.mk and not ownMarker(m) then A.intent = { kind = "marker", key = mk } end
    local it = A.intent
    -- a quest clicked in the quest log or in Pathfinder's live list (A:Choose) stays until you click another, place a marker
    -- or the quest leaves your log; the game's super-track may not follow it (Classic and Forever have none)
    if it and not it.click and ((it.kind == "quest" and it.id ~= st) or (it.kind == "marker" and it.key ~= mk)) then A.intent = nil end
  end
  seen.st, seen.mk, seen.init = st, mk, true
end
SC:Listen("SC_STEP_CHANGED", function() if not (A.intent and A.intent.click) then A.intent = nil end; A:Watch(true) end)

-- A quest you clicked: the arrow points at it (and on WoW: Forever plans the trip there) until you choose something else.
function A:Choose(id)
  id = U.Num(id)
  if not id or id <= 0 then return end
  if settings().arrowSource ~= "auto" then A:Pick(id); return end
  A.intent = { kind = "quest", id = id, click = true }
  if C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then
    U.Safe(C_SuperTrack.SetSuperTrackedQuestID, id)
    seen.st = id
  end
  settings().arrowFloat = true
  A:Refresh()
end
SC:On("QUEST_REMOVED", function(_, id) if A.intent and A.intent.click and A.intent.id == id then A.intent = nil end end)

-- Clicking a quest in the game's quest log (Classic, TBC, Forever) chooses it. Shift- and Ctrl-clicks keep their own jobs.
local function hookQuestLog()
  if A.logHooked or type(_G.QuestLogTitleButton_OnClick) ~= "function" then return end
  A.logHooked = true
  hooksecurefunc("QuestLogTitleButton_OnClick", function(_, button)
    if button and button ~= "LeftButton" then return end
    if (IsShiftKeyDown and IsShiftKeyDown()) or (IsControlKeyDown and IsControlKeyDown()) then return end
    local idx = GetQuestLogSelection and GetQuestLogSelection()
    if not idx or idx <= 0 then return end
    local id
    if C_QuestLog and C_QuestLog.GetQuestIDForLogIndex then id = U.Safe(C_QuestLog.GetQuestIDForLogIndex, idx) end
    if not id and GetQuestLogTitle then
      local r = { U.Safe(GetQuestLogTitle, idx) }
      if r[5] then return end                      -- a header
      id = r[8]
    end
    A:Choose(id)
  end)
end
SC:OnReady(hookQuestLog)
SC:On("ADDON_LOADED", hookQuestLog)
SC:On("QUEST_ACCEPTED", function() A.acceptedAt = GetTime() end)

-- -> { map, x (0-1), y, label, src, rule } or nil
-- auto: what you chose yourself since the step changed, else Journey's
-- step, else the quest the game super-tracks, else your map marker.
function A:Target()
  local src = settings().arrowSource
  if src == "auto" then
    A:Watch()
    local it = A.intent
    if it and it.kind == "quest" then
      local p = A:QuestTarget(it.id, "chosen")
      if p then return p end
    elseif it and it.kind == "marker" then
      local m = A:Marker()
      if m then return m end
    end
    local s = A:Step()
    if s then return s end
    local id = A:Quest()
    if id then
      local p = A:QuestTarget(id, "tracked")
      if p then return p end
    end
    return A:Marker()
  end
  if src == "quest" then
    local id = A:Quest()
    if not id then return nil end
    return A:QuestTarget(id, "chosen") or { label = questTitle(id) .. " (no map point here)", src = "quest", questID = id, rule = "none" }
  end
  if src == "marker" then return A:Marker() end
  return A:Step(true)
end

-- What the plate says when there is no direction to give (never a guess).
local WHY = { continent = "Other continent", hidden = "Position hidden", nomap = "Other zone" }

---------------------------------------------------------------------------
-- Drawing
---------------------------------------------------------------------------
local acc = 0
-- 0.4.48 (owner: the arrow's tooltip came up over an empty spot): with nothing drawn the arrow takes no mouse, so no tooltip and no click
-- there; it takes the mouse again as soon as it points at something (or in Edit layout). Our own plain frame: allowed in combat too.
local function takeMouse(on)
  local cur = f.IsMouseEnabled and f:IsMouseEnabled()
  if cur ~= on then f:EnableMouse(on) end
end
A.TakeMouse = takeMouse
f:SetScript("OnUpdate", function(_, dt)
  acc = acc + dt
  if acc < 0.08 then return end
  acc = 0
  local t = A:Target()
  if J.Trip then t = J.Trip:Steer(t) end     -- WoW: Forever: the leg of the trip you are on
  A.current = t
  local function glow() end      -- no light behind the arrow (live request)
  -- 0.4.45 (owner: a "No target" box sat under the character all the time): with nothing to point at, nothing is drawn. Edit layout
  -- still shows it (so it can be placed), with its old words.
  local editing = SC.Layout and SC.Layout.editing
  if not t then
    f.dist:SetText(""); f.med:Point(nil)
    if editing then f.label:SetText(UI.C("muted", "No target")); f.med:Show(); fitPlate() else f.label:SetText(""); f.med:Hide(); f.plate:Hide() end
    A.idle = not editing
    takeMouse(not A.idle)
    return
  end
  A.idle = false
  takeMouse(true)
  f.med:Show()
  f.label:SetText(t.label or "")
  if not t.map then f.dist:SetText(""); f.med:Point(nil); glow(K.c.tx3, 0.12); fitPlate() return end
  local d, bearing, why = U.DistanceTo(t.map, t.x, t.y)
  if not d then f.dist:SetText(UI.C("muted", WHY[why] or "Other zone")); f.med:Point(nil); glow(K.c.tx3, 0.12); fitPlate() return end
  if d <= ARRIVED then f.dist:SetText(UI.C("ok", "Here")); f.med:Point(nil); glow(K.c.pos, 0.34); fitPlate() return end
  f.dist:SetText(string.format("%d yd", math.floor(d + 0.5)))
  local facing = U.Facing()
  if not facing then f.med:Point(nil); glow(K.c.blue, 0.22); fitPlate() return end
  -- bearing is clockwise from north; GetPlayerFacing is counter-clockwise
  -- from north, so the target's angle from where you face, clockwise, is
  -- bearing + facing (the medallion turns its arrow by -rel).
  local rel = A.Relative(bearing, facing)
  local diff = math.abs(((rel + math.pi) % (2 * math.pi)) - math.pi)
  f.med:Point(rel, diff < 0.3)
  if diff < 0.3 then glow(K.c.pos, 0.36) else glow(K.c.blue, 0.26) end
  fitPlate()
end)

-- The target's angle from where you face, clockwise, in [0, 2 pi).
function A.Relative(bearing, facing)
  return (bearing + facing) % (2 * math.pi)
end

---------------------------------------------------------------------------
-- Live evidence: when the arrow points somewhere other than the game's own
-- place for the same quest (over MISMATCH_YARDS apart), note it. Out of
-- combat only, every 2 s, a ring of LOG_MAX entries kept in
-- StormcallDB.journeyArrowLog; /h3z0ui probe and /h3z0ui arrow log summarise it.
-- Read-only: it never changes what the arrow does.
---------------------------------------------------------------------------
local LOG_MAX, MISMATCH_YARDS = 200, 25
A.LOG_MAX, A.MISMATCH_YARDS = LOG_MAX, MISMATCH_YARDS

function A:Log()
  local db = SC.db
  if type(db) ~= "table" then return nil end
  local l = db.journeyArrowLog
  if type(l) ~= "table" or l.v ~= 1 or type(l.entries) ~= "table" or type(l.rules) ~= "table" then
    l = { v = 1, entries = {}, rules = {}, checks = 0, mismatches = 0 }
    db.journeyArrowLog = l
  end
  return l
end

local function r4(v) return v and math.floor(v * 10000 + 0.5) / 10000 or nil end
local lastKey, lastMis
function A:RecordTick()
  if settings().arrowRecorder == false then return false end
  if InCombatLockdown and InCombatLockdown() then return false end
  local t = A:Target()
  if not (t and t.map and t.x and t.y) then return false end
  local l = A:Log()
  if not l then return false end
  local rule = t.rule or t.src or "?"
  local step = t.step or (J.target and J.target.index)
  local key = rule .. "|" .. tostring(step) .. "|" .. tostring(t.questID) .. "|" .. string.format("%d:%.3f:%.3f", t.map, t.x, t.y)
  if key ~= lastKey then lastKey = key; l.rules[rule] = (l.rules[rule] or 0) + 1 end
  local qid = U.Num(t.questID)
  if not qid then return false end
  local gm, gx, gy, how = U.QuestLocation(qid)
  if not gm then return false end
  l.checks = (l.checks or 0) + 1
  local yd, _, why = U.Between(t.map, t.x, t.y, gm, gx, gy)
  if yd and yd <= MISMATCH_YARDS then return false end
  local mk = key .. ">" .. string.format("%d:%.3f:%.3f", gm, gx, gy)
  if mk == lastMis then return false end      -- the same difference is noted once
  lastMis = mk
  l.mismatches = (l.mismatches or 0) + 1
  local tg = J.target and J.target.guide
  table.insert(l.entries, {
    at = time(), guide = t.guide or (tg and tg.id), step = step, qid = qid, rule = rule, src = t.src, label = t.label,
    arrow = { m = t.map, x = r4(t.x), y = r4(t.y) }, game = { m = gm, x = r4(gx), y = r4(gy), how = how },
    yd = yd and math.floor(yd + 0.5) or -1, why = why, pm = U.PlayerMap(), ver = SC.version,
  })
  while #l.entries > LOG_MAX do table.remove(l.entries, 1) end
  return true
end

function A:ProbeLine()
  local l = SC.db and SC.db.journeyArrowLog
  local rules = {}
  if type(l) == "table" and type(l.rules) == "table" then
    for r, n in pairs(l.rules) do rules[#rules + 1] = r .. "=" .. tostring(n) end
    table.sort(rules)
  end
  local e = type(l) == "table" and type(l.entries) == "table" and l.entries[#l.entries] or nil
  local last = e and string.format(" last: step %s quest %s %s %s yd", tostring(e.step), tostring(e.qid), tostring(e.rule), tostring(e.yd)) or ""
  return string.format("arrow recorder=%s source=%s now=%s rules[%s] checks=%d mismatches=%d kept=%d%s",
    settings().arrowRecorder == false and "off" or "on", tostring(settings().arrowSource), tostring(A.current and A.current.rule or "-"),
    table.concat(rules, " "), type(l) == "table" and tonumber(l.checks) or 0, type(l) == "table" and tonumber(l.mismatches) or 0,
    type(l) == "table" and type(l.entries) == "table" and #l.entries or 0, last)
end

local rec = CreateFrame("Frame")
local racc = 0
rec:SetScript("OnUpdate", function(_, dt)
  racc = racc + dt
  if racc < 2 then return end
  racc = 0
  if not SC.isReady then return end
  local ok, err = pcall(A.RecordTick, A)
  if not ok and SC.RecordError then SC:RecordError("arrow recorder", err) end
end)

---------------------------------------------------------------------------
-- Choosing: right-click the arrow
---------------------------------------------------------------------------
function A:Pick(id)
  SC.cdb.arrowQuest = id
  if id then settings().arrowSource = "quest" end
  if id and C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then U.Safe(C_SuperTrack.SetSuperTrackedQuestID, id) end
end

function A:SetSource(src)
  settings().arrowSource = src
  if src ~= "quest" then SC.cdb.arrowQuest = nil end
end

-- The choices the menu offers: Journey's step, the map marker, auto, and
-- every quest in your log.
function A:Choices()
  local out = {
    { text = "Automatic (your pick, else Pathfinder's step)", fn = function() A:SetSource("auto") end, on = settings().arrowSource == "auto" },
    { text = "Pathfinder's current step", fn = function() A:SetSource("step") end, on = settings().arrowSource == "step" },
    { text = "My map marker", fn = function() A:SetSource("marker") end, on = settings().arrowSource == "marker" },
  }
  for _, q in ipairs(U.QuestLog()) do
    local id = q.questID
    table.insert(out, { text = q.title or ("Quest " .. id), quest = id, fn = function() A:Pick(id) end, on = A:Quest() == id and settings().arrowSource ~= "step" })
  end
  return out
end

local function openMenu(owner)
  local choices = A:Choices()
  if MenuUtil and MenuUtil.CreateContextMenu then
    MenuUtil.CreateContextMenu(owner, function(_, root)
      root:CreateTitle("Point the arrow at")
      for i, c in ipairs(choices) do
        if i == 4 then root:CreateDivider(); root:CreateTitle("A quest") end
        root:CreateRadio(c.text, function() return c.on end, c.fn)
      end
    end)
    return
  end
  -- No menu API: each right-click moves to the next choice.
  local cur = 1
  for i, c in ipairs(choices) do if c.on then cur = i end end
  local nxt = choices[cur % #choices + 1]
  nxt.fn()
  SC:Print("Arrow: " .. nxt.text .. ".")
end

f:EnableMouse(true)
f:HookScript("OnMouseUp", function(self, btn)
  if btn == "RightButton" and not IsAltKeyDown() then openMenu(self) end
end)
f:HookScript("OnEnter", function(self)
  local Tip = SC.Tip
  if not Tip or A.idle then return end
  local ls = {}
  local t = A.current
  if t then ls[#ls + 1] = { (t.trip and "Trip: " or t.src == "quest" and "Quest: " or t.src == "marker" and "Map marker: " or "Pathfinder step: ") .. (t.label or ""), nil, 0.8, 0.85, 0.9 } end
  local trip = t and t.trip and J.Trip and J.Trip:Lines()
  if trip then for _, l in ipairs(trip) do ls[#ls + 1] = { l, nil, 0.75, 0.8, 0.88 } end end
  ls[#ls + 1] = { "Right-click: choose what it points at (a quest, your map marker or Pathfinder's step).", nil, 0.67, 0.7, 0.73 }
  ls[#ls + 1] = { "Click a quest in your quest log or tracker to point at it. Edit layout to move or resize it.", nil, 0.67, 0.7, 0.73 }
  Tip.Show(self, { title = "H3z0 UI arrow", lines = ls, sides = { "right", "left", "bottom" } })
end)
f:HookScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)

function A:Refresh()
  f:SetShown(settings().arrowFloat and true or false)
end

SC:OnReady(function()
  if SC.Layout then SC.Layout:Register(f, "journeyArrow", { "CENTER", "CENTER", 0, 220 }, { group = "journey", title = "Pathfinder: arrow", dock = function() A:Dock() end }) end
  A:Refresh()
  A:Dock()
end)
-- Where the arrow has never been moved, it keeps clear of the notification zone (the toast, the alert line, the interrupt banner)
-- and of the HUD that is always there: on a screen that is only 768 units tall the toast's place is where the arrow's default
-- was. Computed from fixed lanes and from the pieces that are there all the time (an encounter's pieces are left out), so the
-- place does not depend on what is on screen at that moment. A position you saved is never replaced.
function A:Dock()
  if not (SC.Layout and SC.Layout.Dock) then return false end
  return SC.Layout:Dock("journeyArrow", { tiers = { {}, { keepClear = false } }, lanes = { toast = true, alerts = true, zoneCritical = true, zoneCasts = true }, wx = 0.5, wy = 2, skipGroups = { encounter = true, pvp = true } })
end
SC:Listen("SC_SCREEN_CHANGED", function() if A.Dock and f.__scKey then A:Dock() end end)
SC:On("QUEST_REMOVED", function(_, id) if SC.cdb and SC.cdb.arrowQuest == id then SC.cdb.arrowQuest = nil end end)

SC:RegisterSlash("guidearrow", "the guide arrow: on|off, auto|quest|step|marker, clear (forget the picked quest), log [clear] (where it differed from the game), recorder (on/off)", function(arg)
  local a = (arg or ""):lower():match("^%s*(%S*)")
  if a == "on" or a == "off" then settings().arrowFloat = (a == "on"); A:Refresh()
  elseif a == "auto" or a == "quest" or a == "step" or a == "marker" then A:SetSource(a); settings().arrowFloat = true; A:Refresh()
  elseif a == "clear" then SC.cdb.arrowQuest = nil
  elseif a == "log" then
    if (arg or ""):lower():match("clear") and SC.db then SC.db.journeyArrowLog = nil end
    SC:Print(A:ProbeLine()); return
  elseif a == "recorder" then
    settings().arrowRecorder = not (settings().arrowRecorder ~= false); SC:Print(A:ProbeLine()); return
  end
  SC:Print("Arrow " .. (settings().arrowFloat and "on" or "off") .. ", pointing at: " .. settings().arrowSource .. (A:Quest() and (" (quest " .. questTitle(A:Quest()) .. ")") or "") .. ". Right-click it to choose; Edit layout to move it.")
end)
