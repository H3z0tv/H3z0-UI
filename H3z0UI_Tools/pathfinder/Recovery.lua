-- Skips and route recovery: an overlay of your decisions on top of the
-- original guides, which are never changed.
--
-- Quest states: completed (the game confirms it), active (in your log),
-- skipped (you chose not to do it), blocked (a prerequisite was skipped or
-- is blocked itself), unavailable (above your level), available, unknown.
-- Skipping never marks anything completed. Hold is separate: a held quest
-- is still wanted, only its turn-in waits.
--
-- Prerequisites come from Polestar's forever-db (Guides\QuestInfo.lua).
-- Where a quest has no prerequisite data, Stormcall assumes nothing: it
-- doesn't block later steps, and says it can't tell what depends on it.

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey

J.prereq = J.prereq or {}
J.questLevel = J.questLevel or {}
J.GREY_GAP = 6       -- quest level this far below yours: grey, skipped if outleveled steps are skipped

---------------------------------------------------------------------------
-- Skip store
---------------------------------------------------------------------------
function J:Skips()
  SC.cdb.skips = SC.cdb.skips or { v = 1, quests = {}, titles = {} }
  SC.db.accountSkips = SC.db.accountSkips or {}
  return SC.cdb.skips
end

function J:IsQuestSkipped(qid, title)
  local s = J:Skips()
  if qid and (s.quests[qid] or SC.db.accountSkips[qid]) then return s.quests[qid] or SC.db.accountSkips[qid] end
  if not qid and title and s.titles[title:lower()] then return s.titles[title:lower()] end
  return nil
end

local function isDone(qid)
  return qid and (SC.cdb.doneID[qid] or U.IsQuestDone(qid)) and true or false
end
J.IsIDDone = function(_, qid) return isDone(qid) end

-- Prerequisites met? true, false, or nil when the database doesn't say.
-- A prerequisite counts when it's turned in or in your log: some chains
-- (for example the Stranglethorn chapters) only need the parent accepted.
local function have(id) return isDone(id) or J.logByID[id] ~= nil end
function J:PrereqMet(qid)
  local p = J.prereq[qid]
  if not p then return nil end
  for _, id in ipairs(p.all or {}) do if not have(id) then return false end end
  if p.any and #p.any > 0 then
    for _, id in ipairs(p.any) do if have(id) then return true end end
    return false
  end
  return true
end

-- Where a quest's prerequisite information comes from:
--   "listed"     the quest data lists prerequisites
--   "breadcrumb" only optional breadcrumb quests are listed
--   "none"       the quest is in the data and no prerequisites are listed
--   "unknown"    the quest isn't in the data
function J:PrereqSource(qid)
  if J.prereq[qid] then return "listed" end
  if J.breadcrumbs and J.breadcrumbs[qid] then return "breadcrumb" end
  if J.questLevel[qid] then return "none" end
  return "unknown"
end
J.prereqSourceText = {
  listed = "Prerequisites listed in the quest data",
  breadcrumb = "Only optional breadcrumb quests lead here",
  none = "No prerequisites listed in the quest data",
  unknown = "Not in H3z0 UI's quest data: prerequisites unknown",
}

-- Blocked: a required prerequisite is skipped or blocked, so this quest
-- can't be picked up the way the guide planned. Depth-limited.
function J:IsBlocked(qid, depth)
  depth = depth or 0
  if depth > 12 then return false end
  local p = J.prereq[qid]
  if not p or J:PrereqMet(qid) ~= false then return false end
  local function dead(id) return (not isDone(id)) and (J:IsQuestSkipped(id) ~= nil or J:IsBlocked(id, depth + 1)) end
  for _, id in ipairs(p.all or {}) do if dead(id) then return true end end
  if p.any and #p.any > 0 then
    for _, id in ipairs(p.any) do if not dead(id) then return false end end
    return true
  end
  return false
end

function J:QuestStatus(qid)
  if isDone(qid) then return "completed" end
  if J.logByID[qid] then return "active" end
  if J:IsQuestSkipped(qid) then return "skipped" end
  if J:IsBlocked(qid) then return "blocked" end
  local lvl = J.questLevel[qid]
  if lvl and lvl[2] and lvl[2] > UnitLevel("player") then return "unavailable" end
  if J:PrereqMet(qid) == nil and not lvl then return "unknown" end
  return "available"
end

-- Status and hold are separate facts: a quest can be skipped and held, or
-- active and held, and completed always wins.
function J:QuestFlags(qid, title)
  return { status = J:QuestStatus(qid), held = J:IsHeld(title, qid) and true or false, skipped = J:IsQuestSkipped(qid) ~= nil }
end

-- Quests that list this one as a prerequisite (directly).
function J:Dependents(qid)
  if not J.dependents then
    J.dependents = {}
    for id, p in pairs(J.prereq) do
      for _, list in ipairs({ p.all or {}, p.any or {} }) do
        for _, pre in ipairs(list) do
          J.dependents[pre] = J.dependents[pre] or {}
          table.insert(J.dependents[pre], id)
        end
      end
    end
  end
  return J.dependents[qid] or {}
end

---------------------------------------------------------------------------
-- Step passability: why the pointer may move past a step without it being done
---------------------------------------------------------------------------
local function stepIDs(s)
  if s.qidSet then return s.qidSet end
  return nil
end

-- The quest ID this step is about, preferring one in your log.
local function anyID(s)
  local ids = stepIDs(s)
  if not ids then return nil end
  for id in pairs(ids) do if J.logByID[id] then return id end end
  for id in pairs(ids) do if isDone(id) then return id end end
  local best
  for id in pairs(ids) do if not best or id < best then best = id end end
  return best
end
J.StepID = function(_, s) return anyID(s) end

function J:Passable(g, i)
  local s = g.steps[i]
  if not s or not J:IsQuestStep(s) then return nil end
  local ids = stepIDs(s)
  if not ids then
    -- Title-only steps: only an explicit title skip passes them.
    if s.quest and J:IsQuestSkipped(nil, s.quest) then return "skipped" end
    return nil
  end
  local inLog, skipped, blocked = false, true, true
  for id in pairs(ids) do
    if J.logByID[id] or isDone(id) then inLog = true end
    if not J:IsQuestSkipped(id) then skipped = false end
    if not J:IsBlocked(id) then blocked = false end
  end
  if inLog then return nil end
  if skipped then return "skipped" end
  if blocked then return "blocked" end
  if s.type == "accept" then
    if SC.settings.skipOutleveled ~= false then
      local id = anyID(s)
      local lvl = id and J.questLevel[id]
      if lvl and lvl[1] and lvl[1] > 0 and lvl[1] + J.GREY_GAP <= UnitLevel("player") and not J:IsProtected(id, s) then return "outleveled" end
    end
    return nil
  end
  -- complete / turn-in for a quest that isn't in your log: you can't finish
  -- it from here, so the route moves on. If you pick it up later it's back.
  -- Not until the game has sent the log, though: right after a login it
  -- reads empty.
  if J.LogReady and not J:LogReady() then return nil end
  return "notaccepted"
end

-- Attunements and other progression Stormcall never passes on its own.
J.attunements = {
  [544] = true, [93680] = true, [545] = true, [92434] = true, [96984] = true,   -- City of Dalaran (Horde)
  [92432] = true, [92458] = true,                                              -- City of Dalaran (Alliance)
}

-- Protected progression: class quests, attunements, steps marked "don't
-- skip", and any quest that a quest you haven't done yet still needs.
-- Quests missing from Stormcall's data count as protected (conservative).
function J:IsProtected(qid, s)
  if not qid then return true end
  if s and s.v == "dont" then return true, "marked important in the guide" end
  if J.attunements[qid] then return true, "attunement" end
  if J:ClassQuest(s and s.quest, qid) then return true, "class quest" end
  if not J.questLevel[qid] then return true, "not in quest data" end
  for _, d in ipairs(J:Dependents(qid)) do
    if not isDone(d) and not J:IsQuestSkipped(d) then return true, "needed for a later quest" end
  end
  return false
end

J.passLabels = {
  skipped = { "SKIPPED", "slate2" }, blocked = { "BLOCKED", "gold" },
  outleveled = { "OUTLEVELED", "slate2" }, notaccepted = { "NOT ACCEPTED", "slate2" },
}

-- Best-known title for a quest ID: your log, the explorer, then the guides.
function J:TitleFor(qid)
  if not qid then return "?" end
  if SC.cdb.titles[qid] then return SC.cdb.titles[qid] end
  local ex = SC.db.explorer.quests[qid]
  if ex and ex.t then return ex.t end
  if not J.titleIndex then
    J.titleIndex = {}
    for _, g in ipairs(J.list) do
      for _, st in ipairs(g.steps) do
        if st.qidSet and st.quest then for id in pairs(st.qidSet) do J.titleIndex[id] = J.titleIndex[id] or st.quest end end
      end
    end
  end
  return J.titleIndex[qid] or ("quest " .. qid)
end

-- Every quest now blocked because of qid (follows the chain forward).
function J:BlockedChain(qid)
  local out, seen, queue = {}, { [qid] = true }, { qid }
  while #queue > 0 and #out < 50 do
    local cur = table.remove(queue, 1)
    for _, d in ipairs(J:Dependents(cur)) do
      if not seen[d] then
        seen[d] = true
        if J:IsBlocked(d) and not isDone(d) then table.insert(out, d); table.insert(queue, d) end
      end
    end
  end
  return out
end

-- The skipped quests that make qid blocked (what to restore).
function J:BlockedBy(qid, depth, out, seen)
  out, seen, depth = out or {}, seen or {}, depth or 0
  if depth > 12 or seen[qid] then return out end
  seen[qid] = true
  local p = J.prereq[qid]
  if not p then return out end
  for _, list in ipairs({ p.all or {}, p.any or {} }) do
    for _, id in ipairs(list) do
      if not isDone(id) then
        if J:IsQuestSkipped(id) then
          local dup = false
          for _, x in ipairs(out) do if x == id then dup = true end end
          if not dup then table.insert(out, id) end
        elseif J:IsBlocked(id) then
          J:BlockedBy(id, depth + 1, out, seen)
        end
      end
    end
  end
  return out
end

-- One sentence: what is blocked and what to restore.
function J:ExplainBlocked(qid)
  local roots = J:BlockedBy(qid)
  if #roots == 0 then return "Blocked: a prerequisite isn't available." end
  local names = {}
  for i, id in ipairs(roots) do if i <= 2 then table.insert(names, J:TitleFor(id)) end end
  return "Blocked because you skipped " .. table.concat(names, " and ") .. ". Restore " .. (#roots > 1 and "them" or "it") .. " to unblock."
end

local function listTitles(ids, max)
  local names = {}
  for i, id in ipairs(ids) do if i <= (max or 3) then table.insert(names, J:TitleFor(id)) end end
  local more = #ids - #names
  return table.concat(names, ", ") .. (more > 0 and (" and " .. more .. " more") or "")
end

---------------------------------------------------------------------------
-- Skip actions
---------------------------------------------------------------------------
local confirmUntil = {}

-- Returns "confirm" (with a message) for important class quests the first
-- time; skipping goes ahead on a second call within 8 seconds.
function J:SkipQuest(qid, reason, title)
  if not qid and not title then return nil end
  local cq = J:ClassQuest(title, qid)
  if cq and cq.critical and not (confirmUntil[qid or title] and confirmUntil[qid or title] > GetTime()) then
    confirmUntil[qid or title] = GetTime() + 8
    return "confirm", "This chain unlocks " .. (cq.unlocks or "an important Shaman ability") .. ". Skipping it may hold back later class progression. Skip again to confirm."
  end
  local s = J:Skips()
  local rec = { t = time(), guide = SC.cdb.guide, reason = reason or "quest", level = UnitLevel("player"), scope = "char" }
  if qid then s.quests[qid] = rec else s.titles[title:lower()] = rec end
  SC:Fire("SC_SKIPS_CHANGED")
  J:Update()
  local chain = qid and J:BlockedChain(qid) or {}
  rec.blocked = #chain
  local name = qid and J:TitleFor(qid) or title
  local msg
  if qid and not J.questLevel[qid] then
    msg = "Skipped " .. name .. ". It isn't in H3z0 UI's quest data, so H3z0 UI can't tell if anything later depends on it."
  elseif #chain > 0 then
    msg = "Skipped " .. name .. ". Now blocked: " .. listTitles(chain) .. ". Restore " .. name .. " (Pathfinder tab or the step card menu) to unblock them."
  else
    msg = "Skipped " .. name .. ". Nothing later depends on it."
  end
  return "skipped", msg
end

function J:SkipChain(qid, title)
  return J:SkipQuest(qid, "chain", title)
end

-- Skip every quest picked up from step i up to the next travel step.
function J:SkipCircuit(i)
  local g = J:Active()
  if not g then return 0 end
  local n = 0
  local ids = {}
  for k = i, #g.steps do
    local s = g.steps[k]
    if k > i and (s.type == "zone" or s.type == "fly" or s.type == "hearth") then break end
    if J:Applies(s) and s.type == "accept" then
      local id = anyID(s)
      if id and not isDone(id) and not J.logByID[id] and not J:ClassQuest(s.quest, id) then
        J:Skips().quests[id] = { t = time(), guide = g.id, reason = "circuit", level = UnitLevel("player"), scope = "char" }
        n = n + 1
        table.insert(ids, id)
      end
    elseif J:Applies(s) and not J:IsQuestStep(s) then
      SC.cdb.skipped[g.id] = SC.cdb.skipped[g.id] or {}
      SC.cdb.skipped[g.id][k] = true
    end
  end
  SC:Fire("SC_SKIPS_CHANGED")
  J:Update()
  -- Later quests outside the circuit that now can't be done.
  local blocked, seen = {}, {}
  for _, id in ipairs(ids) do
    for _, b in ipairs(J:BlockedChain(id)) do if not seen[b] then seen[b] = true; table.insert(blocked, b) end end
  end
  local msg = "Skipped " .. n .. " quest" .. (n == 1 and "" or "s") .. " up to the next travel step."
  if #blocked > 0 then msg = msg .. " Now blocked: " .. listTitles(blocked) .. ". Restore them from the Pathfinder tab to unblock." end
  return n, msg, blocked
end

function J:RestoreQuest(qid, title)
  local s = J:Skips()
  if qid then s.quests[qid] = nil; SC.db.accountSkips[qid] = nil end
  if title then s.titles[title:lower()] = nil end
  -- Bring the route back to the restored quest if it was already passed.
  local g = J:Active()
  if g then
    local ptr = SC.cdb.step[g.id] or 1
    for k = 1, ptr - 1 do
      local st = g.steps[k]
      if J:IsQuestStep(st) and ((qid and st.qidSet and st.qidSet[qid]) or (title and st.quest and st.quest:lower() == title:lower())) and not J:StepDone(g, k) then
        SC.cdb.step[g.id] = k
        break
      end
    end
  end
  SC:Fire("SC_SKIPS_CHANGED")
  J:Update()
end

function J:RestoreAll()
  local s = J:Skips()
  wipe(s.quests); wipe(s.titles)
  SC:Fire("SC_SKIPS_CHANGED")
  J:Update()
end

function J:SkippedList()
  local out = {}
  for qid, rec in pairs(J:Skips().quests) do
    table.insert(out, { qid = qid, rec = rec, title = J:TitleFor(qid), done = isDone(qid), blocks = #J:BlockedChain(qid) })
  end
  table.sort(out, function(a, b) return (a.rec.t or 0) > (b.rec.t or 0) end)
  return out
end

-- You picked up a quest you'd skipped: offer to resume it (once).
SC:On("QUEST_ACCEPTED", function(_, a, b)
  local qid = b or a
  if qid and J:IsQuestSkipped(qid) then
    J.resumeOffer = qid
    C_Timer.After(0.5, function() SC:Fire("SC_JOURNEY_UPDATE", J.target) end)
  end
end)

---------------------------------------------------------------------------
-- Recovery: when the next step is above your level, or the guide is behind
---------------------------------------------------------------------------
J.recoveryModes = {
  questrich = { label = "Quest-rich recovery", order = { "zone", "guide", "dungeon", "grind" } },
  fastest = { label = "Fastest practical recovery", order = { "zone", "grind", "guide", "dungeon" } },
  stay = { label = "Stay in this zone", order = { "zone", "grind" } },
  switch = { label = "Switch zone", order = { "guide", "zone", "dungeon", "grind" } },
}

function J:RecoveryMode()
  return J.recoveryModes[SC.settings.recoveryMode or "questrich"] or J.recoveryModes.questrich
end

-- Is the current step something you can't do yet because of your level?
function J:Shortfall()
  local s, p, g = J:Current()
  if not s or s.type ~= "accept" then return nil end
  local id = anyID(s)
  local lvl = id and J.questLevel[id]
  if lvl and lvl[2] and lvl[2] > UnitLevel("player") then return lvl[2], s, p, g end
  return nil
end

-- Available quests that fit your level: not above it, not grey.
local function availableAccepts(g, from)
  local out = {}
  local plvl = UnitLevel("player")
  for k = from or 1, #g.steps do
    local s = g.steps[k]
    if s.type == "accept" and J:Applies(s) and not J:StepDone(g, k) and not J:Passable(g, k) then
      local id = anyID(s)
      local lvl = id and J.questLevel[id]
      local fits = lvl and lvl[2] <= plvl and (lvl[1] + J.GREY_GAP > plvl)
      if id and fits and J:QuestStatus(id) == "available" then table.insert(out, k) end
    end
  end
  return out
end

J.RUN_SPEED = 7          -- yards per second on foot; travel time is a rough estimate
J.CLUSTER_YARDS = 500     -- quests this close to each other count as one circuit
J.FAR_MINUTES = 15        -- assumed travel time when the distance is unknown or on another continent

-- Best cluster of available quests in a guide: the nearest available quest
-- and every other available quest within CLUSTER_YARDS of it.
function J:Cluster(g, from)
  local steps = availableAccepts(g, from)
  if #steps == 0 then return nil end
  local pts = {}
  for _, k in ipairs(steps) do
    local m, x, y = J:StepLocation(g.steps[k], g)
    local d = m and U.DistanceTo(m, x, y)
    local cont, n, w = nil, nil, nil
    if m then cont, n, w = U.World(m, x, y) end
    table.insert(pts, { k = k, d = d, cont = cont, n = n, w = w, id = anyID(g.steps[k]) })
  end
  table.sort(pts, function(a, b) return (a.d or 1e9) < (b.d or 1e9) end)
  local first = pts[1]
  local size, forever = 0, 0
  for _, pt in ipairs(pts) do
    local near = pt == first
    if not near and first.n and pt.n and pt.cont == first.cont then
      local dn, dw = pt.n - first.n, pt.w - first.w
      near = math.sqrt(dn * dn + dw * dw) <= J.CLUSTER_YARDS
    end
    if near then
      size = size + 1
      if pt.id and pt.id >= 90000 then forever = forever + 1 end
    end
  end
  local minutes = first.d and (first.d / J.RUN_SPEED / 60) or J.FAR_MINUTES
  return { guide = g, step = first.k, size = size, forever = forever, minutes = minutes, known = first.d ~= nil, total = #steps }
end

-- Value per minute: quests in the circuit (new Forever quests count a bit
-- more) divided by travel time plus a small fixed cost.
local function utility(c) return (c.size + 0.5 * c.forever) / (c.minutes + 1.5) end
J.Utility = function(_, c) return utility(c) end

local function describe(c)
  local where = c.known and string.format("about %d min away on foot", math.max(1, math.floor(c.minutes + 0.5))) or "travel time unknown"
  return c.size .. " quest" .. (c.size == 1 and "" or "s") .. " together, " .. where .. (c.forever > 0 and (", " .. c.forever .. " new in Forever") or "")
end

-- One recommendation: { kind, text, why, action }
function J:RecoveryPlan()
  local need, s, p, g = J:Shortfall()
  if not need then return nil end
  local lvl = UnitLevel("player")
  local zone = J:Cluster(g, 1)
  local best
  for _, other in ipairs(J.list) do
    if other ~= g and J:Fits(other) and not other.outline and other.minLevel and other.maxLevel and lvl >= other.minLevel - 1 and lvl <= other.maxLevel then
      local c = J:Cluster(other, 1)
      if c and c.size >= 2 and (not best or utility(c) > utility(best)) then best = c end
    end
  end
  local mode = SC.settings.recoveryMode or "questrich"
  local function zonePlan()
    if not zone then return nil end
    return { kind = "zone", text = "Do quests later in this guide first", candidate = zone,
      why = "The next step needs level " .. need .. ". " .. describe(zone) .. ", starting with " .. (g.steps[zone.step].quest or "the next quest") .. ".",
      action = function() SC.cdb.step[g.id] = zone.step; J:Update() end }
  end
  local function guidePlan()
    if not best then return nil end
    local other = best.guide
    return { kind = "guide", text = "Switch to " .. other.title .. " for now", candidate = best,
      why = describe(best) .. ". You'll come back to " .. (g.title or "this guide") .. " after.",
      action = function() J:SetActive(other.id, true); SC.cdb.step[other.id] = best.step; J:Update() end }
  end
  local function dungeonPlan()
    local rec = SC.Advisor and SC.Advisor.providers.dungeons and SC.Advisor.providers.dungeons()
    if rec then return { kind = "dungeon", text = rec.text, why = "A dungeon with your quests can cover the gap. " .. (rec.why or ""), action = rec.action } end
  end
  local function grindPlan()
    return { kind = "grind", text = "Level to " .. need .. " here", why = "No suitable quests found nearby. The next step needs level " .. need .. "; mobs around your current step are the shortest way.", action = nil }
  end
  if mode == "stay" then return zonePlan() or grindPlan() end
  if mode == "switch" then return guidePlan() or zonePlan() or dungeonPlan() or grindPlan() end
  if mode == "fastest" then
    if zone and zone.minutes <= 5 then return zonePlan() end
    if best and best.minutes <= 5 then return guidePlan() end
    return grindPlan()
  end
  -- Quest-rich (default): nearby first; a distant guide only when it's
  -- clearly better value per minute of travel.
  if zone and best then
    if utility(best) > utility(zone) * 1.5 then return guidePlan() end
    return zonePlan()
  end
  return zonePlan() or guidePlan() or dungeonPlan() or grindPlan()
end

SC:OnReady(function()
  if not SC.Advisor then return end
  SC.Advisor:Register("recovery", function()
    if J.resumeOffer then
      local qid = J.resumeOffer
      if not J:IsQuestSkipped(qid) or isDone(qid) then J.resumeOffer = nil return nil end
      return { priority = 92, key = "resume-" .. qid, chip = "RESUME", color = "storm",
        text = "You picked up " .. (SC.cdb.titles[qid] or "a quest you skipped"),
        why = "Click to un-skip it so the guide includes it and its chain again.",
        action = function() J.resumeOffer = nil; J:RestoreQuest(qid) end }
    end
    local plan = J:RecoveryPlan()
    if not plan then return nil end
    return { priority = 87, key = "recover-" .. plan.kind .. "-" .. (SC.cdb.guide or ""), chip = "RECOVER", color = "gold",
      text = plan.text, why = plan.why, action = plan.action }
  end)
end)
