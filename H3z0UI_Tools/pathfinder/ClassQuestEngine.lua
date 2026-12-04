-- Class quest intelligence: which class quests apply to this character,
-- what state each is in, and when a reminder is actually worth showing.
--
-- Data entries (Guides\ClassQuests.lua):
--   { "Title", level, class = "SHAMAN", races = "Troll,Orc", faction = "Horde",
--     start = { npc =, zone =, x =, y = }, prereq = { "Title", ... },
--     reward = "...", unlocks = "...", critical = true, detour = "high|med|low",
--     forever = true (new in Forever), conf = "authoritative|external|provisional",
--     steps = { "...", ... }, note = "..." }

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey

J.classQuestList = {}

local function raceSet(s)
  if not s then return nil end
  local out = {}
  for r in s:gmatch("[^,]+") do out[(r:gsub("^%s+", ""):gsub("%s+$", ""))] = true end
  return out
end

-- Replaces the simple registration in Engine.lua.
-- qids lists every quest ID in the chain (all parts and alternative
-- starters); the last ID is the final turn-in that marks it done.
-- Every ID is remembered even for variants that don't apply to you, so a
-- quest from another race's chain can't be mistaken for yours by title.
local allIDs = {}

function J:RegisterClassQuests(class, list)
  for _, q in ipairs(list) do
    q.class = class
    q.title = q[1]
    q.level = q[2]
    q.raceSet = raceSet(q.races)
    if q.qid and not q.qids then q.qids = { q.qid } end
    if q.qids then
      -- final = false means the chain's last ID isn't known yet.
      if q.final == nil and not q.anyDone then q.final = q.qids[#q.qids] end
      for _, id in ipairs(q.qids) do allIDs[id] = q end
    end
    table.insert(J.classQuestList, q)
  end
end

function J:ClassQuestApplies(q)
  local p = SC.player
  if not p or q.class ~= p.class then return false end
  if q.faction and q.faction ~= p.faction then return false end
  if q.raceSet and not q.raceSet[p.race] then return false end
  return true
end

-- Applicable quests for this character, by title and by ID. Rebuilt on login.
local applicable, applicableIDs = {}, {}
function J:RebuildClassQuests()
  wipe(applicable)
  wipe(applicableIDs)
  wipe(J.classQuests)
  for _, q in ipairs(J.classQuestList) do
    if J:ClassQuestApplies(q) then
      applicable[q.title:lower()] = q
      J.classQuests[q.title:lower()] = q
      for _, id in ipairs(q.qids or {}) do applicableIDs[id] = q end
    end
  end
end

-- ID first. A known ID from another variant is never yours. Title is the
-- fallback only for IDs no chain lists (for example a renumbered quest).
function J:ClassQuestFor(title, qid)
  if qid then
    if applicableIDs[qid] then SC:Mark("class_quest") return applicableIDs[qid] end
    if allIDs[qid] then return nil end
  end
  return title and applicable[title:lower()] or nil
end

function J:IsClassQuest(title, qid)
  return J:ClassQuestFor(title, qid) ~= nil
end

function J:ClassQuest(title, qid)
  return J:ClassQuestFor(title, qid)
end

-- A route that teaches an ability is done when you know the ability; a
-- route with several endings (race variants) when any of them is handed in.
local function knows(sp)
  if U.IsSpellKnown and U.IsSpellKnown(sp[1]) then return true end
  return SC.Training and SC.Training.KnownRank and SC.Training:KnownRank(sp[2]) ~= nil or false
end

local function isDone(q)
  if q.spells then
    for _, sp in ipairs(q.spells) do if knows(sp) then return true end end
    return false
  end
  if q.finals then
    for _, id in ipairs(q.finals) do if SC.cdb.doneID[id] or U.IsQuestDone(id) then return true end end
    return false
  end
  if q.anyDone and q.qids then
    for _, id in ipairs(q.qids) do
      if SC.cdb.doneID[id] or U.IsQuestDone(id) then return true end
    end
    return false
  end
  if q.final then
    return (SC.cdb.doneID[q.final] or U.IsQuestDone(q.final)) and true or false
  end
  return SC.cdb.done[q.title:lower()] or false
end

local function inLog(q)
  if q.qids then
    for _, id in ipairs(q.qids) do if J.logByID[id] then return J.logByID[id] end end
    return nil
  end
  return J.log[q.title:lower()]
end

local function prereqDone(title)
  local pq = applicable[title:lower()]
  if pq then return isDone(pq) end
  return SC.cdb.done[title:lower()] or false
end

-- States: done, active, required, upcoming, critical, detour, postpone, ready, later
function J:ClassQuestState(q)
  if isDone(q) then return "done" end
  if inLog(q) then return "active" end
  -- You chose to skip it: no reminders, but it stays visible in the planner.
  for _, id in ipairs(q.qids or {}) do if J.IsQuestSkipped and J:IsQuestSkipped(id) then return "skipped" end end
  if not q.qids and J.IsQuestSkipped and J:IsQuestSkipped(nil, q.title) then return "skipped" end
  local lvl = UnitLevel("player")
  if lvl < (q.level or 1) - 2 then return "later" end
  if lvl < (q.level or 1) then return "upcoming" end
  for _, pre in ipairs(q.prereq or {}) do
    if not prereqDone(pre) then return "required", pre end
  end
  if q.critical then return "critical" end
  local here = U.PlayerMap()
  local zone = here and U.MapName(here)
  if q.start and q.start.zone and zone and zone:lower() == q.start.zone:lower() then return "detour" end
  if q.detour == "low" then return "postpone" end
  return "ready"
end

J.classQuestStates = {
  done = { "DONE", "slate2" },
  active = { "IN PROGRESS", "storm" },
  required = { "REQUIRED FIRST", "gold" },
  upcoming = { "UPCOMING", "slate2" },
  critical = { "CRITICAL", "danger" },
  detour = { "RECOMMENDED DETOUR", "ok" },
  postpone = { "WORTH POSTPONING", "gold" },
  ready = { "READY", "ok" },
  later = { "LATER", "slate2" },
  skipped = { "SKIPPED BY YOU", "slate2" },
}

function J:ClassQuestWhy(q, state, extra)
  local where = q.start and q.start.npc and (q.start.npc .. (q.start.zone and (", " .. q.start.zone) or "")) or "your class trainer"
  if state == "upcoming" then return "Available at level " .. q.level .. ". Starts with " .. where .. "." end
  if state == "required" then return "Finish " .. tostring(extra) .. " first." end
  if state == "critical" then return (q.unlocks and ("Unlocks " .. q.unlocks .. ". ") or "") .. "Start it with " .. where .. "." end
  if state == "detour" then return "Its quest giver is in this zone: " .. where .. "." end
  if state == "postpone" then return "Useful, but finish nearby objectives first. " .. (q.reward and ("Reward: " .. q.reward) or "") end
  if state == "ready" then return "Start it with " .. where .. "." end
  if state == "active" then return q.note or "In your quest log." end
  return q.note or ""
end

-- Timing for long chains. Being able to take a quest doesn't mean now is
-- the best time: some parts are level-40 content you can start at 30,
-- some need a group, and some collect drops in zones your route visits
-- later anyway. ClassQuestState stays the progress state; timing is advice
-- on top of it and never marks anything done or blocked.
--   now       recommended now (critical, or nothing in its way)
--   available can be done now; no reason to hurry or wait
--   combine   do it while questing the zones it needs, later on your route
--   group     elite or dungeon part: with your group, or at a higher level
--   later     quest level well above yours; easier in a few levels
--   delayed   you chose to do it later
--   blocked   earlier parts of the chain first
--   upcoming  not available at your level yet
J.PRACTICAL_GAP = 3    -- quest level this far above yours: worth waiting

-- Practical level: the quest's own level in the data, else the hand-written one.
function J:ClassQuestPracticalLevel(q)
  local id = q.final or (q.qids and q.qids[1])
  local info = id and J.questLevel and J.questLevel[id]
  return (info and info[1] and info[1] > 0 and info[1]) or q.practical or q.level or 1
end

-- Zones from q.zones that your route reaches ahead of you, with the guide
-- that takes you there. Searches the active guide and the next few.
-- On a side route, "ahead" means your main route from where you left it.
-- found[i].ahead counts route steps from your position (first guide only).
function J:ClassQuestZonesAhead(zones)
  local found, missing = {}, {}
  local want = {}
  for _, z in ipairs(zones or {}) do want[z] = true end
  local g = J:Active()
  local _, p = J:Current()
  if g and J:IsSideGuide(g) and SC.cdb.returnGuide then
    g = J.guides[SC.cdb.returnGuide]
    p = g and J:Pointer(g)
  end
  local hops, ahead = 0, 0
  while g and hops < 10 and next(want) do
    for i = (hops == 0 and (p or 1) or 1), #g.steps do
      local s = g.steps[i]
      if J:Applies(s) then
        local z = s.type == "zone" and s.text or s.map
        if z and want[z] then
          table.insert(found, { zone = z, guide = g, levels = g.levels, ahead = hops == 0 and ahead or nil })
          want[z] = nil
        end
        ahead = ahead + 1
      end
    end
    g = g.next and J.guides[g.next]
    hops = hops + 1
  end
  for _, z in ipairs(zones or {}) do if want[z] then table.insert(missing, z) end end
  return found, missing
end
J.NEAR_STEPS = 20     -- a quest giver this many route steps ahead counts as "your route is there now"

function J:DelayClassQuest(q, level)
  SC.cdb.cqDelay = SC.cdb.cqDelay or {}
  SC.cdb.cqDelay[q.title:lower()] = level or (UnitLevel("player") + 3)
end
function J:UndelayClassQuest(q)
  if SC.cdb.cqDelay then SC.cdb.cqDelay[q.title:lower()] = nil end
end

local function isGrouped()
  if J.partner then return true end
  return (IsInGroup and U.Safe(IsInGroup)) and true or false
end

function J:ClassQuestTiming(q)
  local state, extra = J:ClassQuestState(q)
  if state == "done" or state == "skipped" then return state end
  if state == "required" then return "blocked", "Finish " .. tostring(extra) .. " first." end
  if state == "later" or state == "upcoming" then return "upcoming", J:ClassQuestWhy(q, state, extra) end
  if state == "active" then
    local e = inLog(q)
    if e and e.complete then return "now", "Objectives done: hand it in." end
  end
  local lvl = UnitLevel("player")
  local delay = SC.cdb.cqDelay and SC.cdb.cqDelay[q.title:lower()]
  if delay and lvl < delay then return "delayed", "You put this off until level " .. delay .. "." end
  local practical = J:ClassQuestPracticalLevel(q)
  -- Collection quests that start far away: pick them up when your route
  -- passes the giver, then collect while you quest.
  if q.zones and state ~= "active" and q.start and q.start.zone then
    local f = J:ClassQuestZonesAhead({ q.start.zone })[1]
    if f and f.ahead and f.ahead <= J.NEAR_STEPS then
      return "now", "Your route is in " .. f.zone .. " now: pick it up from " .. (q.start.npc or "the quest giver") .. ", then collect as you quest."
    elseif f then
      return "combine", "Pick it up from " .. (q.start.npc or "the quest giver") .. " when your route reaches " .. f.zone .. " (" .. (f.levels or "?") .. "), then collect as you quest."
    end
  end
  -- q.useBy: the level by which the chain's reward stops being worth much
  -- (an item level 40 weapon). A zone your route only reaches after that
  -- doesn't count as "on the way": a short trip beats waiting.
  if q.zones and state == "active" then
    local found, missing = J:ClassQuestZonesAhead(q.zones)
    local inTime, late = {}, {}
    for _, f in ipairs(found) do
      if q.useBy and (f.guide.minLevel or 0) > q.useBy then table.insert(late, f) else table.insert(inTime, f) end
    end
    for _, z in ipairs(missing) do table.insert(late, { zone = z }) end
    if #inTime > 0 then
      local where = {}
      for _, f in ipairs(inTime) do table.insert(where, f.zone .. " (" .. (f.levels or "?") .. ")") end
      local rest = {}
      for _, f in ipairs(late) do table.insert(rest, f.zone) end
      return "combine", "Do it while your route is in " .. table.concat(where, ", ")
        .. (#rest > 0 and (". Then a short trip for " .. table.concat(rest, ", ")) or "") .. "."
    elseif #late > 0 then
      local rest = {}
      for _, f in ipairs(late) do table.insert(rest, f.zone .. (f.levels and (" (route: " .. f.levels .. ")") or " (not on your route)")) end
      return "now", "Finish it with a short trip: " .. table.concat(rest, ", ") .. ". Waiting for the route would leave the reward too late to use."
    end
  end
  -- Group content: fine with your group; alone, wait until you clearly
  -- outlevel it (the dungeon's top level + 3, or the quest level + 2).
  if q.group and not isGrouped() then
    local solo = practical + 2
    if q.group == "dungeon" and SC.Atlas and SC.Atlas.Find then
      local d = SC.Atlas:Find(q.dungeon or "")
      local hi = d and tonumber(tostring(d.levels or ""):match("%-(%d+)"))
      if hi then solo = hi + 3 end
    end
    if lvl < solo then
      return "group", (q.group == "dungeon" and ("Needs " .. (q.dungeon or "a dungeon") .. " with a group")
        or "An elite fight: bring your group") .. ", or do it alone from about level " .. solo .. "."
    end
  end
  if practical - lvl >= J.PRACTICAL_GAP + 3 and not q.critical then
    return "later", "Quest level " .. practical .. ": easier at about level " .. (practical - J.PRACTICAL_GAP) .. "."
  end
  if q.critical or state == "detour" then return "now", J:ClassQuestWhy(q, state, extra) end
  return "available", J:ClassQuestWhy(q, state, extra)
end

-- Should a class-quest side route hand back to the main route here? Yes
-- when the step's quest is better done later, in a group or on the way.
function J:SidePauseReason(s)
  if not s then return nil end
  local id
  for qid in pairs(s.qidSet or {}) do id = qid end
  local q = id and J:ClassQuestFor(s.quest, id)
  if not q then return nil end
  local timing, why = J:ClassQuestTiming(q)
  if timing == "combine" or timing == "group" or timing == "later" or timing == "delayed" then return q, timing, why end
  return nil
end

J.classQuestStates.now = { "RECOMMENDED NOW", "ok" }
J.classQuestStates.available = { "AVAILABLE", "ok" }
-- Chips share a 300-px card with the quest name: keep them short.
J.classQuestStates.combine = { "ON ROUTE LATER", "slate2" }
J.classQuestStates.group = { "GROUP / LATER", "gold" }
J.classQuestStates.delayed = { "DELAYED", "slate2" }
J.classQuestStates.blocked = { "REQUIRED FIRST", "gold" }

-- Sorted list for the planner: most urgent first, done last. state is the
-- progress state; display is what to show (timing where it adds advice).
function J:ClassQuestOverview()
  local order = { now = 1, critical = 1, detour = 2, ready = 3, available = 3, required = 4, blocked = 4, active = 5,
    combine = 6, group = 6, upcoming = 7, postpone = 8, delayed = 9, later = 9, skipped = 10, done = 11 }
  local out = {}
  for _, q in pairs(applicable) do
    local state, extra = J:ClassQuestState(q)
    local timing, twhy = J:ClassQuestTiming(q)
    local display = state
    if timing == "combine" or timing == "group" or timing == "delayed" or (timing == "later" and state ~= "active") then display = timing
    elseif timing == "now" or (state ~= "active" and timing == "available") then display = timing end
    table.insert(out, { q = q, state = state, timing = timing, display = display,
      why = (display == state) and J:ClassQuestWhy(q, state, extra) or twhy })
  end
  table.sort(out, function(a, b)
    if order[a.display] ~= order[b.display] then return (order[a.display] or 12) < (order[b.display] or 12) end
    return (a.q.level or 0) < (b.q.level or 0)
  end)
  return out
end

-- Reminders: only when the state changes into something actionable, and
-- at most once per quest per state. Zone changes alone don't re-trigger.
local function remind(force)
  if not SC.settings.classQuestReminders then return end
  SC.cdb.cqReminded = SC.cdb.cqReminded or {}
  for _, item in ipairs(J:ClassQuestOverview()) do
    local s = item.display
    -- quiet entries (generated from forever-db) only when you're where they start.
    local quietOK = not item.q.quiet or item.state == "detour"
    -- Not "upcoming": a quest you can't take yet stays in the planner
    -- without a pop-up (it was distracting at low level).
    if quietOK and (s == "now" or s == "available" or s == "required" or s == "blocked") then
      local key = item.q.title .. ":" .. s
      if not SC.cdb.cqReminded[key] or force then
        SC.cdb.cqReminded[key] = true
        local st = J.classQuestStates[s] or J.classQuestStates[item.state]
        SC.HUD:Toast({ category = "journey", chipText = st[1], color = st[2], title = item.q.title, body = item.why, duration = 9 })
        return   -- one reminder at a time
      end
    end
  end
end

SC:RegisterSlash("later", "do a class quest later: /h3z0ui later <quest> [level]; /h3z0ui later <quest> now to undo", function(rest)
  local name, lvl = (rest or ""):match("^(.-)%s+(%S+)$")
  if not name or not (tonumber(lvl) or lvl == "now") then name, lvl = rest, nil end
  local q = name and applicable[(name or ""):lower()]
  if not q then SC:Print("No class quest called " .. tostring(name) .. ".") return end
  if lvl == "now" then J:UndelayClassQuest(q); SC:Print(q.title .. ": reminders back on.")
  else J:DelayClassQuest(q, tonumber(lvl)); SC:Print(q.title .. ": later, at level " .. SC.cdb.cqDelay[q.title:lower()] .. ".") end
  if SC.Advisor then SC.Advisor:Compute() end
end)

SC:OnReady(function()
  J:RebuildClassQuests()
  C_Timer.After(8, function() remind(false) end)
end)
SC:On("PLAYER_LEVEL_UP", function() C_Timer.After(3, function() remind(false) end) end)
SC:On("ZONE_CHANGED_NEW_AREA", function()
  -- Only the "recommended detour" state depends on zone.
  C_Timer.After(2, function()
    if not SC.settings.classQuestReminders then return end
    SC.cdb.cqReminded = SC.cdb.cqReminded or {}
    for _, item in ipairs(J:ClassQuestOverview()) do
      if item.state == "detour" then
        local key = item.q.title .. ":detour"
        if not SC.cdb.cqReminded[key] then
          SC.cdb.cqReminded[key] = true
          SC.HUD:Toast({ category = "journey", chipText = "RECOMMENDED DETOUR", color = "ok", title = item.q.title, body = item.why, duration = 9 })
        end
        return
      end
    end
  end)
end)
