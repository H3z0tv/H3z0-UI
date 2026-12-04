-- Journey engine: guide registry, step state, quest tracking, holds,
-- live quest-log mode and the current navigation target.

local SC = H3z0UI_SB
local U = SC.U
local F = SC.GuideFormat

local J = {}
SC.Journey = J

J.guides = {}
J.list = {}
-- Guides retired by a route update -> their replacement (an id, or a function of the character), or false: the guide that fits the
-- character's race and level (SuggestGuide). Only these ids are migrated; any other missing guide (a custom one, a disabled addon's)
-- is left exactly as saved.
J.RENAMED = {
  HP_HORDE_ORC_TROLL_01_DUROTAR = function() return (select(2, UnitRace("player")) == "Troll") and "HP_HORDE_TROLL_01_DUROTAR" or "HP_HORDE_ORC_01_DUROTAR" end,
  HP_HORDE_ORC_TROLL_02_THE_BARRENS = false,
  HP_HORDE_30_40_01_DESOLACE = false,
  HP_HORDE_30_40_02_STRANGLETHORN_VALE = false,
  HP_HORDE_30_40_03_ARATHI_HIGHLANDS = false,
  HF_SHENDRALAS = "LP_40_50_SHENDRALAS",   -- both factions now (2026-11-13)
  -- Polestar 0.4.4.2 routes (2026-12-03): the new zones' outlines became full routes, Alliance's Silithus moved to 06
  XF_SHENDRALAS = "LP_40_50_SHENDRALAS",
  XF_HYJAL_60 = "LP_50_60_MOUNT_HYJAL",
  HF_RIVERGLADES_35_45 = "HP_HORDE_40_50_01B_RIVERGLADES",
  AF_RIVERGLADES_35_45 = "AP_ALLIANCE_40_50_01B_RIVERGLADES",
  AP_ALLIANCE_50_60_05_SILITHUS = "AP_ALLIANCE_50_60_06_SILITHUS",
}
-- The routes' version: when it changes, places saved by step number are found again from the quests you've done (the steps moved).
J.ROUTES = "polestar-0.4.4.2"
J.classQuests = {}   -- lower title -> { level, note, class }
J.log = {}           -- lower title -> quest from the log
J.logByID = {}

J.brackets = {
  { id = "1-10", label = "1–10" }, { id = "10-20", label = "10–20" },
  { id = "20-30", label = "20–30" }, { id = "30-40", label = "30–40" },
  { id = "40-50", label = "40–50" }, { id = "50-60", label = "50–60" },
  { id = "60", label = "60" },
}

---------------------------------------------------------------------------
-- Registry
---------------------------------------------------------------------------
function J:Register(g)
  if not g or not g.id then return end
  J.sideQuestIDs = nil
  J.titleIndex = nil   -- quest titles by ID (Recovery's TitleFor) include this guide's next time they're asked for
  if J.guides[g.id] then
    for i, old in ipairs(J.list) do if old.id == g.id then table.remove(J.list, i) break end end
  end
  J.guides[g.id] = g
  table.insert(J.list, g)
end

function J:RegisterText(text, source)
  local ok, guides = pcall(F.Parse, text, source)
  if not ok then
    SC:Print("Guide failed to parse: " .. tostring(guides))
    return {}
  end
  for _, g in ipairs(guides) do J:Register(g) end
  return guides
end

-- Class quest registration and state live in ClassQuestEngine.lua.

function J:Fits(g)
  local p = SC.player
  if g.faction and g.faction ~= "Both" and g.faction ~= p.faction then return false end
  if g.raceSet and not g.raceSet[p.race] then return false end
  if g.classSet and not g.classSet[p.class] then return false end
  return true
end

-- Side routes (class quests, dungeon quests) are opened from their
-- recommendation and return you to your guide; they aren't main routes.
function J:IsSideGuide(g)
  return g and (g.side ~= nil or (g.id or ""):match("^CS_") ~= nil or (g.id or ""):match("^DQ_") ~= nil) or false
end

function J:GuidesInBracket(bracket)
  local fit, other = {}, {}
  for _, g in ipairs(J.list) do
    if g.bracket == bracket and not J:IsSideGuide(g) then
      table.insert(J:Fits(g) and fit or other, g)
    end
  end
  local function byLevel(a, b) return (a.minLevel or 0) < (b.minLevel or 0) end
  table.sort(fit, byLevel)
  table.sort(other, byLevel)
  return fit, other
end

-- Best guide for a fresh character: fits and covers their level.
function J:SuggestGuide()
  local lvl = UnitLevel("player")
  local best
  for _, g in ipairs(J.list) do
    if J:Fits(g) and not J:IsSideGuide(g) and g.minLevel and g.maxLevel and lvl >= g.minLevel and lvl < g.maxLevel then
      if not best or (g.source ~= "builtin" and best.source == "builtin") or (g.minLevel > best.minLevel) then best = g end
    end
  end
  return best
end

function J:Active()
  local id = SC.cdb.guide
  return id and J.guides[id]
end

function J:SetActive(id, side)
  -- A side guide (a class-quest route) remembers where to come back to.
  if side then
    local cur = SC.cdb.guide
    if cur and cur ~= id and not SC.cdb.returnGuide then SC.cdb.returnGuide = cur end
  elseif not side then
    SC.cdb.returnGuide = nil
  end
  local wasActive = SC.cdb.guide == id and SC.cdb.step[id] ~= nil
  SC.cdb.guide = id
  local g = J.guides[id]
  if g then
    SC.cdb.step[id] = SC.cdb.step[id] or 1
    -- Loading the guide you are already on never moves you; a guide you come back to is only caught up over steps that are done.
    if not wasActive then J:CatchUp(g) end
    if not J.Visible or J:Visible() then SC:Print("Guide loaded: " .. (g.title or id)) end
  end
  SC.cdb.mode = "guide"
  J:Update()
end

-- When a side guide is finished, go back to the main route.
function J:ReturnFromSide(paused)
  local back = SC.cdb.returnGuide
  if not back or not J.guides[back] then SC.cdb.returnGuide = nil return false end
  local g = J:Active()
  SC.cdb.returnGuide = nil
  SC.cdb.guide = back
  if not J.Visible or J:Visible() then
    SC.HUD:Toast({ category = "journey", chipText = "ROUTE", color = "storm", title = "Back to " .. (J.guides[back].title or back),
      body = paused or ((g and g.title or "Class quest route") .. " is done.") })
  end
  return true
end

---------------------------------------------------------------------------
-- Quest tracking
---------------------------------------------------------------------------
-- Matching rule used everywhere: a step or class quest that lists quest IDs
-- matches by ID only. Titles are used only when no ID is known, so two
-- quests that share a title (chain parts, race or faction variants) can't
-- be confused once IDs are filled in.

-- Has the game sent the quest log yet? After a login or /reload the log
-- reads empty for a moment. Live bug: in that moment the route decided the
-- quests you were on "weren't accepted", passed their steps and saved that,
-- so it pointed at a quest you couldn't take (The Red Messenger, while you
-- still had Night Web's Hollow and A Light in the Darkness).
J.logReady = false
function J:LogReady() return J.logReady end
function J:RefreshLog()
  wipe(J.log)
  wipe(J.logByID)
  if not J.logReady and C_QuestLog and C_QuestLog.GetNumQuestLogEntries then
    local n = U.Num(U.Safe(C_QuestLog.GetNumQuestLogEntries)) or 0
    if n > 0 then J.logReady = true end
  end
  local holds = SC.cdb.holds
  for _, q in ipairs(U.QuestLog()) do
    if q.title then
      J.log[q.title:lower()] = q
      SC.cdb.titles[q.questID] = q.title
      -- Migrate title-keyed holds (0.1/0.2) to the quest's ID.
      local legacy = holds[q.title:lower()]
      if legacy and not holds["#" .. q.questID] then
        holds["#" .. q.questID] = legacy
        holds[q.title:lower()] = nil
      end
    end
    J.logByID[q.questID] = q
  end
end

function J:InLog(s)
  if s.qidSet then
    for id in pairs(s.qidSet) do
      if J.logByID[id] then return J.logByID[id] end
    end
    return nil
  end
  return s.quest and J.log[s.quest:lower()]
end

function J:Done(s)
  if s.qidSet then
    for id in pairs(s.qidSet) do
      if SC.cdb.doneID[id] or U.IsQuestDone(id) then return true end
    end
    return false
  end
  return s.quest and SC.cdb.done[s.quest:lower()] or false
end

-- Do two steps refer to the same quest?
function J:SameQuest(a, b)
  if a.qidSet and b.qidSet then
    for id in pairs(a.qidSet) do if b.qidSet[id] then return true end end
    return false
  end
  return a.quest and b.quest and a.quest:lower() == b.quest:lower() or false
end

function J:MarkTurnedIn(qid, title)
  if qid then
    SC.cdb.doneID[qid] = true
    SC.cdb.holds["#" .. qid] = nil
  end
  if title then
    SC.cdb.done[title:lower()] = true
    SC.cdb.holds[title:lower()] = nil
  end
end

function J:HoldKey(title, qid)
  if qid then return "#" .. qid end
  return title and title:lower()
end

-- With a quest ID only the ID-keyed hold counts; the title is the
-- fallback for quests the client gave us no ID for.
function J:IsHeld(title, qid)
  local holds = SC.cdb.holds
  if qid then return holds["#" .. qid] end
  return title and holds[title:lower()]
end

function J:SetHold(title, reason, qid)
  local key = J:HoldKey(title, qid)
  if not key then return end
  SC.cdb.holds[key] = reason or nil
  SC.cdb.holdReleased = SC.cdb.holdReleased or {}
  -- Remember a manual release so the guide doesn't re-apply the hold.
  SC.cdb.holdReleased[key] = (not reason) or nil
  J:Update()
end

---------------------------------------------------------------------------
-- Steps
---------------------------------------------------------------------------
local function setFor(tbl, id)
  tbl[id] = tbl[id] or {}
  return tbl[id]
end

-- Route profiles choose which step tiers are included.
--   core  : always
--   grind : kill/level steps that only the fastest profile uses
--   extra : worthwhile side quests that replace grinding
--   story : optional chains and rewards
J.profiles = {
  fast = { core = true, grind = true, label = "Fastest practical XP" },
  questrich = { core = true, extra = true, label = "Quest-rich efficient" },
  complete = { core = true, extra = true, story = true, label = "Completion" },
}

function J:Profile()
  return J.profiles[SC.settings.routeProfile or "questrich"] or J.profiles.questrich
end

J.confidence = {
  client = { "VERIFIED IN CLIENT", "ok" },
  authoritative = { "VERIFIED DATA", "ok" },
  recorded = { "PLAYER RECORDED", "storm" },
  external = { "RESEARCHED", "gold" },
  provisional = { "PROVISIONAL", "danger" },
}

-- Labels can only be lowered, never raised, by guide text you import or
-- record: a shared guide claiming "verified in client" shows as player
-- recorded. Built-in guides without a label are provisional.
local customAllowed = { recorded = true, external = true, provisional = true }

function J:ConfidenceKey(g)
  if not g then return "provisional" end
  local c = g.confidence
  if g.source == "custom" then
    if not c or not customAllowed[c] then return "recorded" end
    return c
  end
  if not c or not J.confidence[c] then return "provisional" end
  return c
end

function J:Confidence(g)
  return J.confidence[J:ConfidenceKey(g)]
end

-- The same step as another, for you: the converted routes list a step once per race/class group, so for one player the groups can
-- repeat it back to back ("Boat to Booty Bay" four times for a warrior), and a faction variant lists the same quest accept twice.
-- Looking back from a step over the steps that apply to you: the first one that applies decides (the same verb, target, quest and
-- place and no differing note = a repeat), and an accept of a quest you have already been told to accept, with no hand-in of it
-- between, is a repeat too. The first of the run is the step. Not applicable steps are skipped.
local function sameTarget(a, b)
  if a.note and b.note and a.note ~= b.note then return false end
  -- Two "go to" lines for one spot (the zone's name, then the boat's): the same place, one step.
  if a.type == "goto" and b.type == "goto" and a.map == b.map and a.x == b.x and a.y == b.y and a.x ~= nil then return true end
  for _, k in ipairs(F.SAME) do
    if k ~= "race" and k ~= "class" and k ~= "notclass" and a[k] ~= b[k] then return false end
  end
  return true
end
J.SameStep = sameTarget

local function repeatsEarlier(s)
  local g = s.guide
  if not (g and s.idx) then return false end
  local first = true
  local acc = s.type == "accept" and type(s.qid) == "number"
  -- (2026-11-13) the Polestar 0.3.7 routes keep each race/class variant of a travel step in its own line, sometimes with a note
  -- between ("Get the flight path at Ratchet" / "Ratchet" / "Boat to Booty Bay", all at one dock). Looking back from a goto or a
  -- note, other gotos AT ONE PLACE and notes are passed over: reaching the place once is the step. A goto anywhere else, or any other
  -- step, ends the look-back. Accepts look back over the whole run of a long guide (200 steps) for an earlier accept with no hand-in.
  local travel = s.type == "goto" or s.type == "note"
  local place
  for j = s.idx - 1, math.max(1, s.idx - (acc and 200 or 60)), -1 do
    local t = g.steps[j]
    if J:AppliesBase(t) then
      if (first or travel) and sameTarget(s, t) then return true end
      first = false
      if acc and type(t.qid) == "number" and t.qid == s.qid then
        if t.type == "turnin" then return false end
        if t.type == "accept" then return true end
      end
      if not acc then
        if not travel then return false end
        if t.type == "goto" and t.x ~= nil then
          local here = tostring(t.map) .. ":" .. tostring(t.x) .. ":" .. tostring(t.y)
          if s.type == "goto" and here ~= tostring(s.map) .. ":" .. tostring(s.x) .. ":" .. tostring(s.y) then return false end
          if place and place ~= here then return false end
          place = here
        elseif t.type ~= "note" then
          return false
        end
      end
    end
  end
  return false
end

function J:Applies(s)
  if s.dupOf then return false end   -- the generator emitted this step twice in a row (Format.MarkRepeats)
  if not J:AppliesBase(s) then return false end
  return not repeatsEarlier(s)
end

function J:AppliesBase(s)
  if s.dupOf then return false end
  local p = SC.player
  if not J:Profile()[s.tier or "core"] then return false end
  if s.factionOnly and s.factionOnly ~= p.faction then return false end
  if s.classSet and not s.classSet[p.class] then return false end
  if s.notClassSet and s.notClassSet[p.class] then return false end
  if s.raceSet and not s.raceSet[p.race] then return false end
  if s.skipAbove and UnitLevel("player") > s.skipAbove then return false end
  return true
end

function J:StepDone(g, i)
  local s = g.steps[i]
  if not s then return true end
  if setFor(SC.cdb.manual, g.id)[i] or setFor(SC.cdb.skipped, g.id)[i] then return true end
  local t = s.type
  if t == "accept" then
    return (J:InLog(s) or J:Done(s)) and true or false
  elseif t == "complete" then
    if J:Done(s) then return true end
    local q = J:InLog(s)
    return q and q.complete or false
  elseif t == "turnin" then
    return J:Done(s)
  elseif t == "level" then
    local lvl = UnitLevel("player")
    if lvl > (s.level or 0) then return true end
    if lvl == s.level then return (s.xp == nil) or (U.XPPercent() * 100 >= s.xp) end
    return false
  elseif t == "zone" then
    local here = U.PlayerMap()
    -- Reaching the zone completes the step; so does out-leveling it.
    if here and s.text and U.MapName(here):lower() == s.text:lower() then return true end
    return false
  elseif t == "home" then
    -- Live: bound earlier (or on another step) and the step stayed for ever;
    -- it only completed if you bound while on it. Your bind location says.
    local bind = GetBindLocation and U.Safe(GetBindLocation)
    if type(bind) == "string" and not U.IsSecret(bind) and s.text and bind:lower() == s.text:lower() then return true end
    return false
  elseif t == "goto" then
    -- A goto completes by arriving. It also completes when the step after it (the next quest step) is really done: you were there.
    return J:GotoSurpassed(g, i)
  elseif t == "wait" then
    local p = J.partner
    if not p or not p.online then return true end
    return p.guide == g.id and (tonumber(p.step) or 0) >= i
  end
  return false
end

function J:GotoSurpassed(g, i)
  for k = i + 1, math.min(#g.steps, i + 8) do
    local n = g.steps[k]
    if J:Applies(n) then
      local ty = n.type
      if ty == "turnin" then return J:Done(n) end
      if ty == "accept" then return (J:InLog(n) or J:Done(n)) and true or false end
      if ty == "complete" then
        if J:Done(n) then return true end
        local q = J:InLog(n)
        return q and q.complete and true or false
      end
      if not (ty == "goto" or ty == "zone" or ty == "note" or ty == "fly" or ty == "hearth") then return false end
    end
  end
  return false
end

function J:IsQuestStep(s)
  return s.type == "accept" or s.type == "complete" or s.type == "turnin"
end

-- When a guide is loaded part-way through, jump past the last quest step
-- you've already done (turned in, or accepted and still in your log).
-- Anything earlier you never finished shows up as MISSED in the planner.
-- Quests that side routes (class quests, dungeon runs) also cover. Doing
-- one of those early on its side route says nothing about how far you've
-- got on the main route, so catching up ignores them.
function J:IsSideQuestStep(s)
  if not s.qidSet then return false end
  if not J.sideQuestIDs then
    J.sideQuestIDs = {}
    for _, g in ipairs(J.list) do
      if J:IsSideGuide(g) then
        for _, st in ipairs(g.steps) do for id in pairs(st.qidSet or {}) do J.sideQuestIDs[id] = true end end
      end
    end
  end
  for id in pairs(s.qidSet) do
    if J.sideQuestIDs[id] or (J.ClassQuestFor and J:ClassQuestFor(nil, id)) then return true end
  end
  return false
end

function J:CatchUp(g)
  local last = 0
  local side = J:IsSideGuide(g)
  for i, s in ipairs(g.steps) do
    if J:Applies(s) and (side or not (J:IsSideQuestStep(s) or J:IsClassStep(s)))
      and ((s.type == "turnin" and J:Done(s)) or (s.type == "accept" and (J:InLog(s) or J:Done(s)))) then
      last = i
    end
  end
  local cur = SC.cdb.step[g.id] or 1
  if last + 1 <= cur then return end
  -- "Continue from where I am" (Find, on-demand) is the player's own request: it keeps its saved place at the last done step and holds an
  -- earlier open quest apart as the objective (J.focus, set by ApplyNextStep), so the open quest is not lost. Nothing else may do this.
  if J.findMode then SC.cdb.step[g.id] = last + 1 return end
  -- Only over steps that are done or not for you. The first open accept, hand-in, class quest, trainer or home step stops it, and
  -- the bigger jump is offered (with its preview) as a suggestion, never applied here.
  local plan = J:JumpPlan(g, last + 1, { from = cur })
  if not plan then return end
  local to = plan.safe or plan.landing
  if plan.safe then to = math.min(to, plan.landing) end
  if to > cur then SC.cdb.step[g.id] = to end
  J.suggest = J.suggest or {}
  if plan.consequential and plan.moves then J.suggest[g.id] = plan else J.suggest[g.id] = nil end
end

J.REWIND = 80   -- how far back the route looks for a quest you still have open
function J:Pointer(g)
  g = g or J:Active()
  if not g then return nil end
  local function walk(from)
    local saved, p = from, from
    while p <= #g.steps and ((not J:Applies(g.steps[p])) or J:StepDone(g, p) or J:Passable(g, p)) do
      -- Your saved place moves only over steps that are really finished (or
      -- don't apply to you): a step passed for a passing reason ("not in
      -- your log" while the log is still loading) is passed now, not for good.
      if p == saved and ((not J:Applies(g.steps[p])) or J:StepDone(g, p)) then saved = saved + 1 end
      p = p + 1
    end
    return p, saved
  end
  local p, saved = walk(math.max(1, math.min(SC.cdb.step[g.id] or 1, #g.steps + 1)))
  -- The route is ahead of you when it says to take a quest you can't take
  -- yet (its prerequisite isn't done) while a quest in your log still has
  -- an unfinished step behind it: back to that step (the first one).
  if J.logReady and g.steps[p] and g.steps[p].type == "accept" and g.steps[p].qidSet then
    local blocked = false
    -- Strict here: the prerequisite handed in (a parent you still have in
    -- your log doesn't count, as it does for the planner's own checks).
    for id in pairs(g.steps[p].qidSet) do
      local pr = J.prereq and J.prereq[id]
      if pr then
        local function done(x) return J:IsIDDone(x) end
        for _, x in ipairs(pr.all or {}) do if not done(x) then blocked = true end end
        if pr.any and #pr.any > 0 then
          local one = false
          for _, x in ipairs(pr.any) do if done(x) then one = true end end
          if not one then blocked = true end
        end
      end
    end
    if blocked then
      for i = math.max(1, p - J.REWIND), p - 1 do
        local st = g.steps[i]
        if st and (st.type == "complete" or st.type == "turnin") and J:Applies(st) and J:InLog(st) and not J:StepDone(g, i) then
          p, saved = walk(i)
          break
        end
      end
    end
  end
  SC.cdb.step[g.id] = saved
  return p
end

-- The step you're working on: normally your saved place in the guide. Find
-- can point you at an earlier quest still open (J.focus) without moving that
-- saved place; once the quest is finished you're back where you were.
function J:Current()
  local g = J:Active()
  if not g then return nil end
  local p = J:Pointer(g)
  local f = J:Focus(g)
  if f then return g.steps[f], f, g end
  return g.steps[p], p, g
end

local function focusOpen(g, i)
  return g.steps[i] and J:Applies(g.steps[i]) and not J:StepDone(g, i) and not J:Passable(g, i)
end
function J:Focus(g)
  local f = J.focus
  if not f then return nil end
  if not g or f.guide ~= g.id then J.focus = nil return nil end
  if focusOpen(g, f.index) then return f.index end
  -- Finished that step: follow the same quest to its next step, if any.
  local s = g.steps[f.index]
  for k = f.index + 1, #g.steps do
    if s and J:IsQuestStep(g.steps[k]) and J:SameQuest(s, g.steps[k]) and focusOpen(g, k) then
      f.index = k
      return k
    end
  end
  J.focus = nil
  return nil
end

function J:Upcoming(n)
  local g = J:Active()
  if not g then return {} end
  local p = J:Pointer(g)
  local out = {}
  -- Quests that the current step or an upcoming accept will pick up. Their
  -- complete/turn-in steps are not "not accepted" in the look-ahead: without
  -- this, accept A, complete A, turn in A, accept B read as "accept A, accept B"
  -- (live M9: two "Accept Gerenzo's Orders" rows, quests 1090 and 1092).
  local willHave = {}
  local function addAccept(s)
    if not s or s.type ~= "accept" then return end
    if type(s.qid) == "number" then willHave[s.qid] = true
    elseif type(s.qid) == "table" then for _, id in pairs(s.qid) do willHave[id] = true end end
  end
  local function pickedUpAhead(s)
    if not s or (s.type ~= "complete" and s.type ~= "turnin") then return false end
    if type(s.qid) == "number" then return willHave[s.qid] or false end
    if type(s.qid) == "table" then for _, id in pairs(s.qid) do if willHave[id] then return true end end end
    return false
  end
  addAccept(g.steps[p])
  local i = p + 1
  while #out < n and i <= #g.steps do
    local s = g.steps[i]
    if J:Applies(s) and not J:StepDone(g, i) then
      local why = J:Passable(g, i)
      if not why or (why == "notaccepted" and pickedUpAhead(s)) then
        table.insert(out, s)
        addAccept(s)
      end
    end
    i = i + 1
  end
  return out
end

-- Earlier quest steps that were never finished.
function J:Missed()
  local g = J:Active()
  if not g then return {} end
  local p = J:Pointer(g)
  local out = {}
  local skipped = setFor(SC.cdb.skipped, g.id)
  for i = 1, p - 1 do
    local s = g.steps[i]
    if J:IsQuestStep(s) and J:Applies(s) and not skipped[i] and not J:StepDone(g, i) and not J:Passable(g, i) then
      table.insert(out, { step = s, index = i })
    end
  end
  return out
end

function J:CompleteCurrent()
  local s, p, g = J:Current()
  if not s then return end
  setFor(SC.cdb.manual, g.id)[p] = true
  J:Update()
end

function J:Back()
  local g = J:Active()
  if not g then return end
  local p = SC.cdb.step[g.id] or 1
  for i = p - 1, 1, -1 do
    local s = g.steps[i]
    if J:Applies(s) then
      setFor(SC.cdb.manual, g.id)[i] = nil
      setFor(SC.cdb.skipped, g.id)[i] = nil
      SC.cdb.step[g.id] = i
      -- Quest steps that are genuinely complete will be passed again.
      break
    end
  end
  J:Update()
end

function J:JumpTo(i)
  local g = J:Active()
  if not g or not g.steps[i] then return end
  -- Jumping clears manual ticks from here on, but never your skip decisions.
  local manual = setFor(SC.cdb.manual, g.id)
  local cleared = {}
  for k = i, #g.steps do if manual[k] then cleared[#cleared + 1] = k end manual[k] = nil end
  -- One level of undo per guide: the saved place and the ticks cleared (SavedVariables: additive key cdb.jumpUndo).
  SC.cdb.jumpUndo = SC.cdb.jumpUndo or {}
  local prev = SC.cdb.step[g.id] or 1
  if prev ~= i then SC.cdb.jumpUndo[g.id] = { from = prev, to = i, manual = cleared, t = time() } end
  SC.cdb.step[g.id] = i
  -- You chose where to be: a quest the card was pointing back at (Find /
  -- "Also here") no longer holds the card on its old step. This is why
  -- "Resume" did nothing while an earlier quest was still open.
  J.focus = nil
  J:Update()
end

function J:ToggleSkip(i)
  local g = J:Active()
  if not g then return end
  local skipped = setFor(SC.cdb.skipped, g.id)
  skipped[i] = not skipped[i] or nil
  J:Update()
end

---------------------------------------------------------------------------
-- Verdicts and text
---------------------------------------------------------------------------
-- The quest ID a step refers to: from the log if it's there, else the
-- step's own ID list.
function J:StepQuestID(s)
  local q = J:InLog(s)
  if q then return q.questID end
  return s.qid or (s.qidSet and next(s.qidSet)) or nil
end

function J:Verdict(s)
  if not s then return nil end
  if s.v then return s.v end
  -- A finished turn-in shows its check mark only: no "Turn in now" next to it.
  if s.type == "turnin" and J:Done(s) then return nil end
  if J:IsQuestStep(s) and J:IsClassQuest(s.quest, J:StepQuestID(s)) then return "dont" end
  if s.type == "turnin" then
    local q = J:InLog(s)
    return J:IsHeld(s.quest, q and q.questID) and "hold" or "turn"
  end
  if s.type == "complete" and s.hold then return "hold" end
  return nil
end

function J:Why(s)
  if not s then return "" end
  if s.why then return s.why end
  local cq = J:IsQuestStep(s) and J:ClassQuest(s.quest, J:StepQuestID(s))
  if cq then return cq.note or "Class quest. Protected from accidental abandon." end
  if s.hold then return "Hold: " .. s.hold end
  return s.note or ""
end

local verbs = {
  accept = "Accept", turnin = "Turn in", train = "Train", fly = "Fly to",
  hearth = "Hearth to", home = "Set hearthstone in", dungeon = "Dungeon:", zone = "Go to",
}

-- The quest's name; "(part 2 of 2)" when the guide has several quests of that name (a chain: same title, different quest IDs).
function J:QuestLabel(s)
  local q = s.quest or "?"
  if s.part and s.parts and s.parts > 1 then q = q .. " (part " .. s.part .. " of " .. s.parts .. ")" end
  return q
end

function J:StepText(s)
  if not s then return "" end
  local t = s.type
  if t == "accept" or t == "turnin" then return verbs[t] .. " " .. J:QuestLabel(s) end
  if t == "complete" then
    -- The step is the quest; what is left to do goes on the line under it.
    return "Finish " .. J:QuestLabel(s)
  end
  if t == "level" then return "Reach level " .. tostring(s.level) .. (s.xp and (" (" .. s.xp .. "%)") or "") end
  if t == "train" then return s.text or "Train new spells at your class trainer" end
  if t == "wait" then return s.text or "Wait for your partner" end
  if verbs[t] then return verbs[t] .. " " .. (s.text or s.to or "") end
  return J:Readable(s.text or s.note or t)
end

-- Converted guides keep a few steps in their recorder's form ("Kolkar
-- Crag: interact 3189 quest 786.1 @49.8,81.3"). Same facts, readable.
function J:Readable(text)
  if type(text) ~= "string" then return text end
  local place, x, y = text:match("^(.-):%s*interact %d+ quest [%d%.]+ @([%d%.]+),([%d%.]+)$")
  if place then return place .. ": use the quest object at " .. x .. ", " .. y end
  place = text:match("^(.-):%s*interact %d+ quest [%d%.]+$")
  if place then return place .. ": use the quest object" end
  return text
end

function J:SubText(s)
  if not s then return "" end
  local bits = {}
  if s.type == "complete" then
    local q = J:InLog(s)
    local obj = q and U.ObjectiveText(q)
    if obj and obj ~= "" then table.insert(bits, obj) end
  end
  if s.npc and s.type ~= "complete" then table.insert(bits, "Talk to " .. s.npc) end
  if s.note and s.note ~= s.text then table.insert(bits, s.note) end
  -- A finished quest says what it is worth (an estimate, read at your level). Read only: it never changes the route.
  if s.type == "turnin" then
    local qx = SC.Essentials and SC.Essentials.QuestXP
    local q = J:InLog(s)
    if qx and q and q.complete and J:XPHintsOn() then
      local t = qx:QuestText(q.questID)
      if t then
        local one = qx:LevelsYou(q.questID) and ", levels you up" or ""
        table.insert(bits, "est. " .. t:gsub(", counts toward Lv %d+", ""):gsub(", recheck after levelling", "") .. one)
      end
    end
  end
  return table.concat(bits, " · ")
end

---------------------------------------------------------------------------
-- Locations: recorded exact > live quest POI > guide coordinates
---------------------------------------------------------------------------
-- Recorded locations: by quest ID when the step or log gives one; by title
-- only for steps without IDs, and then only from a recording made on the
-- same faction and race (variants often share titles but not NPCs).
function J:ExplorerFor(s)
  local ex = SC.db.explorer.quests
  local q = J:InLog(s)
  if q and ex[q.questID] then return ex[q.questID] end
  if s.qidSet then
    for id in pairs(s.qidSet) do if ex[id] then return ex[id] end end
    return nil
  end
  if s.quest then
    local key = s.quest:lower()
    for _, e in pairs(ex) do
      if e.t and e.t:lower() == key and (not e.f or e.f == SC.player.faction) and (not e.r or e.r == SC.player.race) then return e end
    end
  end
  return nil
end

function J:StepLocation(s, g)
  if not s then return nil end
  local ex = J:IsQuestStep(s) and J:ExplorerFor(s)
  if s.type == "accept" and ex and ex.g and ex.g.m then return ex.g.m, ex.g.x, ex.g.y, "recorded" end
  if s.type == "turnin" and ex and ex.e and ex.e.m then return ex.e.m, ex.e.x, ex.e.y, "recorded" end
  if s.type == "complete" or s.type == "turnin" then
    local q = J:InLog(s)
    if q then
      local m, x, y = U.QuestLocation(q.questID)
      if m then return m, x, y, "quest" end
    end
  end
  if s.x and s.y then
    local m = U.MapByName(s.mapid or s.map or (g and g.zone))
    if m then return m, s.x, s.y, (s.verify or (g and g.verify)) and "approx" or "guide" end
  end
  -- a quest step the guide gives no place for: the quest data's (WoW: Forever)
  if J:IsQuestStep(s) and U.QuestDBLocation then
    local q = J:InLog(s)
    local qid = (q and q.questID) or s.qid
    if qid then
      local ok, m, x, y = pcall(U.QuestDBLocation, qid, s.type == "accept" and not q and "start" or nil)
      if ok and m then return m, x, y, "db" end
    end
  end
  return nil
end

---------------------------------------------------------------------------
-- Live mode: rank quests in the log by distance and state.
---------------------------------------------------------------------------
function J:LiveItems()
  local items = {}
  for _, q in ipairs(U.QuestLog()) do
    local m, x, y = U.QuestLocationAny(q.questID)
    local dist = m and U.DistanceTo(m, x, y)
    local held = J:IsHeld(q.title, q.questID)
    local verdict = q.complete and (held and "hold" or "turn") or nil
    if J:IsClassQuest(q.title, q.questID) then verdict = q.complete and "turn" or "dont" end
    local score = dist or 99999
    if q.complete and not held then score = score * 0.7 end
    if held then score = score + 5000 end
    table.insert(items, {
      quest = q, title = q.title, complete = q.complete, map = m, x = x, y = y,
      dist = dist, verdict = verdict, score = score,
      text = q.complete and ("Turn in " .. q.title) or (q.title .. ": " .. U.ObjectiveText(q)),
    })
  end
  table.sort(items, function(a, b) return a.score < b.score end)
  return items
end

---------------------------------------------------------------------------
-- Target and update loop
---------------------------------------------------------------------------
J.target = nil   -- { text, sub, verdict, map, x, y, src, index, total, zone, questID }

function J:Mode()
  if SC.cdb.mode == "live" or not J:Active() then return "live" end
  return "guide"
end

function J:BuildTarget()
  if J:Mode() == "guide" then
    local s, p, g = J:Current()
    if not s then
      local nextG = g and g.next and J.guides[g.next]
      return { text = "Guide complete", sub = nextG and ("Next guide: " .. nextG.title .. ". Open Pathfinder to load it.") or "Pick the next guide in Pathfinder.", index = p, total = #g.steps, zone = g.title, done = true, guide = g }
    end
    local m, x, y, src = J:StepLocation(s, g)
    local q = J:InLog(s)
    local sub = J:SubText(s)
    local saved = J.focus and J:Pointer(g)
    if saved and saved ~= p then
      sub = "An earlier quest still open. Your place in the guide (step " .. saved .. ") is kept." .. ((sub and sub ~= "") and ("\n" .. sub) or "")
    end
    return {
      step = s, text = J:StepText(s), sub = sub, why = J:Why(s), verdict = J:Verdict(s), earlier = saved and saved ~= p or nil, saved = saved,
      map = m, x = x, y = y, src = src, index = p, total = #g.steps, zone = g.title,
      questID = q and q.questID or s.qid, guide = g, verify = (s.verify or g.verify) and src ~= "recorded" and src ~= "quest",
    }
  end
  local items = J:LiveItems()
  local it = items[1]
  if not it then return { text = "No quests in your log", sub = "Pick up quests nearby, or load a guide in Pathfinder.", live = true, total = 0 } end
  return {
    text = it.text, sub = it.dist and string.format("%d yd", it.dist) or "", verdict = it.verdict,
    map = it.map, x = it.x, y = it.y, src = "quest", live = true, total = #items,
    questID = it.quest.questID, why = it.complete and "Ready to hand in." or "",
  }
end

local lastWaypoint
local function placeWaypoint(t, force)
  -- Stormcall no longer sets the game's map pin or in-world marker by itself as
  -- the guide moves on (live request: it was annoying). It only places one when
  -- you ask: Find my next step, Show on map, a trainer or gathering spot.
  if not (t and t.map and t.x) then return end
  if not force then return end
  local key = t.map .. ":" .. string.format("%.3f:%.3f", t.x, t.y)
  if key == lastWaypoint and not force then return end
  lastWaypoint = key
  J.ownWaypoint = true
  J.ownPoint = { map = t.map, x = t.x, y = t.y }
  if t.questID and t.src == "quest" and C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then
    U.Safe(C_SuperTrack.SetSuperTrackedQuestID, t.questID)
    J.ownPoint.quest = t.questID
    SC:Mark("waypoint")
    return true
  end
  if C_Map and C_Map.SetUserWaypoint and UiMapPoint then
    if C_Map.CanSetUserWaypointOnMap and not U.Safe(C_Map.CanSetUserWaypointOnMap, t.map) then return end
    local point = U.Safe(UiMapPoint.CreateFromCoordinates, t.map, t.x, t.y)
    if point then
      U.Safe(C_Map.SetUserWaypoint, point)
      SC:Mark("waypoint")
      if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
        U.Safe(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
      end
      return true
    end
  end
end

function J:PlaceWaypoint(t, force) return placeWaypoint(t, force) end

-- Is the map's waypoint still the one Stormcall placed? If you've set your
-- own since, it's left alone.
local function stillOurs(p)
  if not (p and C_Map and C_Map.GetUserWaypoint) then return true end
  local w = U.Safe(C_Map.GetUserWaypoint)
  if not w then return false end
  local pos = w.position
  local x, y = pos and pos.x, pos and pos.y
  if pos and pos.GetXY then x, y = pos:GetXY() end
  return w.uiMapID == p.map and x and math.abs(x - p.x) < 0.002 and math.abs(y - p.y) < 0.002 or false
end

function J:ClearOwnWaypoint()
  if not J.ownWaypoint then return end
  local p = J.ownPoint
  J.ownWaypoint, J.ownPoint, lastWaypoint = nil, nil, nil
  if p and p.quest then
    local cur = C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID and U.Safe(C_SuperTrack.GetSuperTrackedQuestID)
    if (cur == nil or cur == p.quest) and C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then U.Safe(C_SuperTrack.SetSuperTrackedQuestID, 0) end
    return
  end
  if stillOurs(p) and C_Map and C_Map.ClearUserWaypoint then U.Safe(C_Map.ClearUserWaypoint) end
end

local lastStepKey
function J:Update()
  if not SC.isReady then return end
  J:RefreshLog()
  SC.cdb.holdReleased = SC.cdb.holdReleased or {}
  local released = SC.cdb.holdReleased
  -- Release holds once their turn-in step comes up.
  local s = J:Mode() == "guide" and J:Current()
  if s and s.type == "turnin" then
    local q = J:InLog(s)
    local key = J:HoldKey(s.quest, q and q.questID)
    if key and SC.cdb.holds[key] then
      SC.cdb.holds[key] = nil
      released[key] = true
    end
  end
  -- Apply holds for completed quests that the guide says to keep.
  local g = J:Active()
  if g then
    local p = J:Pointer(g)
    for _, st in ipairs(g.steps) do
      if st.type == "complete" and st.hold and J:Applies(st) then
        local q = J:InLog(st)
        local key = q and J:HoldKey(st.quest, q.questID)
        if q and q.complete and SC.cdb.holds[key] == nil and not released[key] and not J:Done(st) then
          local turninAhead = false
          for k = p + 1, #g.steps do
            local t2 = g.steps[k]
            if t2.type == "turnin" and J:SameQuest(st, t2) then turninAhead = true end
          end
          if turninAhead then
            SC.cdb.holds[key] = st.hold
            if not J.Visible or J:Visible() then SC.HUD:Toast({ category = "journey", verdict = "hold", title = (st.quest or q.title) .. " complete", body = st.hold }) end
          end
        end
      end
    end
  end
  if next(J.logByID) then SC:Mark("quest_log") end
  -- Holds and the quest log above always run: automation relies on them.
  -- So does tidying up a temporary Find waypoint.
  -- The route itself waits while the guide is hidden and tracking is off.
  if J.CheckFindWaypoint then J:CheckFindWaypoint() end
  if J.Tracking and not J:Tracking() then return end
  if J:Mode() == "guide" and SC.cdb.returnGuide and J:Active() then
    local cur = J:Current()
    if not cur then J:ReturnFromSide()
    elseif J.SidePauseReason and (J:Active().id or ""):match("^CS_") then
      local q, timing, why = J:SidePauseReason(cur)
      if q then J:ReturnFromSide(q.title .. ": " .. J.classQuestStates[timing][1]:lower() .. ". " .. (why or "")) end
    end
  end
  J.target = J:BuildTarget()
  placeWaypoint(J.target)
  local key = (J.target.index or 0) .. (J.target.text or "")
  if key ~= lastStepKey then
    lastStepKey = key
    SC:Fire("SC_STEP_CHANGED", J.target)
  end
  SC:Fire("SC_JOURNEY_UPDATE", J.target)
  SC:RefreshTab("journey")
end

local pending = false
function J:QueueUpdate()
  if pending then return end
  pending = true
  C_Timer.After(0.2, function()
    pending = false
    J:Update()
  end)
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------
local turnedIn = {}

SC:On("QUEST_LOG_UPDATE", function() J.logReady = true; J:QueueUpdate() end)
SC:On("PLAYER_ENTERING_WORLD", function(_, login, reload) if login or reload then J.logReady = false end end)
SC:On("UNIT_QUEST_LOG_CHANGED", function(_, unit) if unit == "player" then J:QueueUpdate() end end)
SC:On("PLAYER_LEVEL_UP", function() C_Timer.After(0.5, function() J:Update() end) end)
SC:On("PLAYER_XP_UPDATE", function() J:QueueUpdate() end)
SC:On("ZONE_CHANGED_NEW_AREA", function() J:QueueUpdate() end)

SC:On("QUEST_ACCEPTED", function(_, a, b)
  local qid = b or a
  J:RefreshLog()
  local q = J.logByID[qid]
  if q and J:IsClassQuest(q.title, qid) then
    if J:Visible() then SC.HUD:Toast({ category = "journey", verdict = "dont", title = q.title, body = "Class quest accepted. H3z0 UI will warn you before you abandon it." }) end
  end
  J:QueueUpdate()
end)

SC:On("QUEST_COMPLETE", function()
  J.pendingTitle = U.Safe(GetTitleText)
  J.pendingQID = U.Num(U.Safe(GetQuestID))
end)

SC:On("QUEST_TURNED_IN", function(_, qid)
  qid = U.Num(qid)
  if not qid then return end
  -- Use the pending title only if it belongs to this quest ID.
  local pending = (J.pendingQID == qid) and J.pendingTitle or nil
  local title = SC.cdb.titles[qid] or (C_QuestLog and U.Safe(C_QuestLog.GetTitleForQuestID, qid)) or pending
  turnedIn[qid] = true
  J:MarkTurnedIn(qid, title)
  SC:Fire("SC_QUEST_TURNED_IN", qid, title)
  J:QueueUpdate()
end)

SC:On("QUEST_REMOVED", function(_, qid)
  C_Timer.After(1, function()
    if turnedIn[qid] or SC.cdb.doneID[qid] then return end
    local title = SC.cdb.titles[qid]
    if title and J:IsClassQuest(title, qid) then
      SC.HUD:Toast({ category = "journey", chipText = "WARNING", color = "danger", title = "Class quest abandoned: " .. title, body = "You'll need to pick it up again from the quest giver.", duration = 12, sound = "RAID_WARNING" })
    end
    J:QueueUpdate()
  end)
end)

-- Warn before abandoning a protected quest.
SC:OnReady(function()
  if StaticPopup_Show then
    hooksecurefunc("StaticPopup_Show", function(which)
      if which ~= "ABANDON_QUEST" and which ~= "ABANDON_QUEST_WITH_ITEMS" then return end
      local qid = C_QuestLog and U.Safe(C_QuestLog.GetAbandonQuest)
      local title = qid and (SC.cdb.titles[qid] or U.Safe(C_QuestLog.GetTitleForQuestID, qid))
      if title and J:IsClassQuest(title, qid) then
        SC:Print(SC.UI.C("danger", "Stop: " .. title .. " is a class quest. Cancel unless you really mean it."))
        RaidNotice_AddMessage(RaidWarningFrame, "H3z0 UI: " .. title .. " is a protected class quest", ChatTypeInfo.RAID_WARNING)
      end
    end)
  end
end)

-- Manual completions: trainer, taxi, hearth.
SC:Listen("SC_TRAINER_CLOSED", function()
  local s = J:Mode() == "guide" and J:Current()
  if s and s.type == "train" then J:CompleteCurrent() end
end)

local onTaxi = false
SC:On("PLAYER_CONTROL_LOST", function() C_Timer.After(1, function() onTaxi = UnitOnTaxi("player") end) end)
SC:On("PLAYER_CONTROL_GAINED", function()
  if onTaxi then
    onTaxi = false
    local s = J:Mode() == "guide" and J:Current()
    if s and s.type == "fly" then J:CompleteCurrent() end
  end
end)

SC:On("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID)
  if unit ~= "player" then return end
  local info = U.SpellInfo(spellID)
  local s = J:Mode() == "guide" and J:Current()
  -- SUCCEEDED fires when the cast finishes, so the hearth has happened.
  -- Only complete the step if it is still the current one.
  if s and s.type == "hearth" and info and info.name and info.name:find("Hearthstone") then
    C_Timer.After(1, function()
      if J:Mode() == "guide" and J:Current() == s then J:CompleteCurrent() end
    end)
  end
end)

SC:On("HEARTHSTONE_BOUND", function()
  local s = J:Mode() == "guide" and J:Current()
  if s and s.type == "home" then J:CompleteCurrent() end
end)

-- Goto steps complete when you arrive.
local tick = CreateFrame("Frame")
local acc = 0
tick:SetScript("OnUpdate", function(_, dt)
  acc = acc + dt
  if acc < 0.5 then return end
  acc = 0
  local t = J.target
  if t and t.step and t.step.type == "goto" and t.map then
    local d = U.DistanceTo(t.map, t.x, t.y)
    if d and d < (t.step.radius or 25) then J:CompleteCurrent() end
  end
end)

SC:Listen("SC_NEXT_STEP", function()
  if J:Mode() == "guide" then J:CompleteCurrent() end
end)
SC:Listen("SC_PREV_STEP", function() J:Back() end)
SC:Listen("SC_TOGGLE_MODE", function()
  SC.cdb.mode = (J:Mode() == "guide") and "live" or "guide"
  if SC.cdb.mode == "guide" and not J:Active() then
    local g = J:SuggestGuide()
    if g then J:SetActive(g.id) end
  end
  SC:Print("Pathfinder mode: " .. J:Mode())
  J:Update()
end)

SC:RegisterSlash("next", "complete the current guide step", function() J:CompleteCurrent() end)
SC:RegisterSlash("back", "go back one guide step", function() J:Back() end)
SC:RegisterSlash("live", "switch between guide and live quest mode", function() SC:Fire("SC_TOGGLE_MODE") end)
SC:RegisterSlash("guide", "load a guide by id, or suggest one", function(arg)
  if arg and arg ~= "" and J.guides[arg] then J:SetActive(arg) return end
  local g = J:SuggestGuide()
  if g then J:SetActive(g.id) else SC:Print("No guide fits your character and level. Live mode still works.") end
end)

-- Points given in the game's older (Era) map frame (era=1 on the step) are moved into the live map once the game's maps can be asked
-- (Forever moved some zones). Done once per step.
function J:FixEraPoints()
  local n = 0
  for _, g in ipairs(J.list) do
    for _, s in ipairs(g.steps or {}) do
      if s.era and s.x and s.y then
        local m = U.MapByName(s.mapid or s.map or g.zone)
        if m and U.EraToLive then
          local lx, ly = U.EraToLive(m, s.x * 100, s.y * 100)
          if lx then s.x, s.y = lx, ly; n = n + 1 end
        end
        s.era = nil
      end
    end
  end
  return n
end

SC:OnReady(function()
  pcall(J.FixEraPoints, J)
  -- Custom guides (imported or recorded) live in saved variables.
  SC.db.customGuides = SC.db.customGuides or {}
  for _, text in pairs(SC.db.customGuides) do J:RegisterText(text, "custom") end
  J:RefreshLog()
  -- Routes updated (Polestar 0.3.7.2 conversion, 2026-11-13): a saved guide that no longer exists hands over to its replacement, or to
  -- the guide that fits the character's race and level (below); the place in it is rebuilt from the quests already done. Said once.
  local old = SC.cdb.guide
  if old and not J.guides[old] and J.RENAMED[old] ~= nil then
    local to = J.RENAMED[old]
    if type(to) == "function" then to = to() end
    SC.cdb.guide = (to and J.guides[to]) and to or nil
    if SC.cdb.guide then SC.cdb.step[SC.cdb.guide] = SC.cdb.step[SC.cdb.guide] or 1; J:CatchUp(J.guides[SC.cdb.guide]) end
    SC:Print("Pathfinder's routes were updated. Your place is found again from the quests you've done.")
  end
  if SC.cdb.returnGuide and not J.guides[SC.cdb.returnGuide] and J.RENAMED[SC.cdb.returnGuide] ~= nil then SC.cdb.returnGuide = nil end
  -- New routes: every guide's steps were renumbered, so saved places, ticks and skips start over and the place in the guide you are on
  -- is found again from the quests already done (never past an open step). Said once.
  if SC.cdb.routes ~= J.ROUTES then
    local had = SC.cdb.routes ~= nil or next(SC.cdb.step or {}) ~= nil
    SC.cdb.routes = J.ROUTES
    SC.cdb.step, SC.cdb.manual, SC.cdb.skipped = {}, {}, {}
    if SC.cdb.guide and J.guides[SC.cdb.guide] then
      SC.cdb.step[SC.cdb.guide] = 1
      J:CatchUp(J.guides[SC.cdb.guide])
    end
    if had then SC:Print("Pathfinder's routes were updated. Your place is found again from the quests you've done.") end
  end
  if not SC.cdb.guide then
    local g = J:SuggestGuide()
    if g then
      SC.cdb.guide = g.id
      SC.cdb.step[g.id] = 1
      J:CatchUp(g)
    end
  end
  C_Timer.After(2, function() J:Update() end)
end)
