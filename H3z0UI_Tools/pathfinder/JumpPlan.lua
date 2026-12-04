-- Safe jumps: one function works out what moving the guide ahead would leave behind, and every way of moving ahead (the drift
-- advisor's Resume, the Overview row, the step card and its menu, the journey page rows, loading a guide) asks it first.
--
--   J:JumpPlan(g, target, opts)  -> plan   what a jump to `target` leaves behind, by category, and where the pointer really lands
--   J:RequestJump(target, how)             apply it when nothing consequential is left behind, otherwise open the preview
--   J:ApplyJumpPlan(plan)                  the explicit "Skip anyway": moves the pointer, remembers the old one (undoable in one click)
--   J:UndoJump(guideId)                    puts the previous pointer and the manual ticks back
--
-- Nothing here ever marks a step skipped or done: a jump only moves the saved place. What it leaves behind stays open, so the
-- hand-in planner (Missed) keeps listing the quests and the preview says so. Offline-tested only (tests/v8_journey_safe.py).

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey



-- Steps the walk passes over without asking: not for you, really finished, or passable for a stated reason (skipped, blocked,
-- outleveled, not in your log).
local function passed(g, i)
  local s = g.steps[i]
  return (not J:Applies(s)) or J:StepDone(g, i) or J:Passable(g, i) ~= nil
end

-- Where the pointer really comes to rest when the guide is placed at i: the first step after it that is for you and not finished.
function J:LandingFrom(g, i)
  i = math.max(1, i)
  while i <= #g.steps and passed(g, i) do i = i + 1 end
  return i
end

-- The edge of the level band: the first open step the guide expects a higher level for (a "Reach level N" you have not reached, or
-- a quest whose minimum level is above yours). Evidence of progress beyond it is not used to move the guide there.
function J:BandEnd(g, from)
  local lvl = UnitLevel("player")
  for i = math.max(1, from or 1), #g.steps do
    local s = g.steps[i]
    if J:Applies(s) and not J:StepDone(g, i) then
      if s.type == "level" and (s.level or 0) > lvl then return i, "Level " .. tostring(s.level) end
      if s.type == "accept" and J:Passable(g, i) == nil then
        local id = J:StepID(s)
        local q = id and J.questLevel[id]
        if q and q[2] and q[2] > lvl then return i, "Level " .. q[2] end
      end
    end
  end
  return #g.steps + 1
end

-- Does Training say there is something to learn? (The trainer steps only count when the character needs them.)
local function needsTraining()
  local T = SC.Training
  if not (T and T.Plan) then return true end
  local ok, plan = pcall(T.Plan, T)
  if not ok or type(plan) ~= "table" then return true end
  return plan.decision ~= nil
end

local function questKey(s)
  return J:StepID(s) or (s.quest and s.quest:lower()) or nil
end

-- A step the guide lists for your class only (a class quest line), whether or not Stormcall's class-quest data knows it.
function J:IsClassStep(s)
  return s.classSet ~= nil and s.classSet[SC.player.class] == true
end

local function classOrProtected(s)
  if s.v == "dont" then return true end
  if not J:IsQuestStep(s) then return false end
  if J:IsClassStep(s) then return true end
  local id = J:StepQuestID(s)
  if J:IsClassQuest(s.quest, id) then return true end
  if J.attunements and id and J.attunements[id] then return true end
  return J:IsSideQuestStep(s)
end

local order = { "class", "handin", "accept", "trainer", "home" }

-- The plan. target = the step you would move the guide to (raw, as the caller names it). opts.from = where the saved place is now.
-- plan = { guide, from, requested, target, landing, safe, moves, bounded, bandReason, landingStep, landingText,
--          counts = { class, handin, accept, trainer, home, chain, route }, quests, total, consequential, open = { { index, cat, title, text } },
--          chain = { { qid, title, via } }, summary, zones }
function J:JumpPlan(g, target, opts)
  opts = opts or {}
  g = g or J:Active()
  if not g then return nil end
  local from = math.max(1, opts.from or SC.cdb.step[g.id] or 1)
  local requested = math.min(math.max(target or from, 1), #g.steps + 1)
  local plan = { guide = g.id, from = from, requested = requested, counts = { class = 0, handin = 0, accept = 0, trainer = 0, home = 0, chain = 0, route = 0 },
    open = {}, chain = {}, zones = 0 }
  local bandEnd, reason = J:BandEnd(g, from)
  local t = requested
  if bandEnd < t then t = math.max(bandEnd, from); plan.bounded, plan.bandReason = true, reason end
  plan.target = t
  local seenQuest, openIDs = {}, {}
  local train = needsTraining()
  for i = from, t - 1 do
    local s = g.steps[i]
    if not passed(g, i) then
      local ty = s.type
      if J:IsQuestStep(s) then
        local key = questKey(s)
        local cat
        if classOrProtected(s) then cat = "class"
        elseif J:InLog(s) then cat = "handin"
        elseif ty == "accept" then cat = "accept" end
        if cat and not (key and seenQuest[key]) then
          if key then seenQuest[key] = cat end
          plan.counts[cat] = plan.counts[cat] + 1
          local id = J:StepID(s)
          if id and ty == "accept" then openIDs[id] = s.quest or true end
          plan.open[#plan.open + 1] = { index = i, cat = cat, title = s.quest, text = J:StepText(s), qid = id }
        end
      elseif ty == "train" then
        if train then
          plan.counts.trainer = plan.counts.trainer + 1
          plan.open[#plan.open + 1] = { index = i, cat = "trainer", text = J:StepText(s) }
        end
      elseif ty == "home" then
        plan.counts.home = plan.counts.home + 1
        plan.open[#plan.open + 1] = { index = i, cat = "home", text = J:StepText(s) }
      else
        plan.counts.route = plan.counts.route + 1
        if ty == "zone" then plan.zones = plan.zones + 1 end
      end
    end
  end
  -- Chains: later quests in this guide that need a quest being left behind (a prerequisite is not done and not in the log).
  if next(openIDs) then
    local roots, queue, seen = {}, {}, {}
    for id, title in pairs(openIDs) do queue[#queue + 1] = id; roots[id] = id; seen[id] = true end
    local qi = 1
    while qi <= #queue and #queue < 200 do
      local cur = queue[qi]; qi = qi + 1
      for _, d in ipairs(J:Dependents(cur)) do
        if not seen[d] then seen[d] = true; roots[d] = roots[cur]; queue[#queue + 1] = d end
      end
    end
    local listed = {}
    for i = t, #g.steps do
      local s = g.steps[i]
      if s.type == "accept" and s.qidSet and J:Applies(s) and not J:StepDone(g, i) then
        for id in pairs(s.qidSet) do
          if seen[id] and not openIDs[id] and not listed[id] and not (SC.cdb.doneID[id] or U.IsQuestDone(id)) and not J.logByID[id] then
            listed[id] = true
            plan.chain[#plan.chain + 1] = { qid = id, title = s.quest or J:TitleFor(id), via = J:TitleFor(roots[id]), index = i }
          end
        end
      end
    end
    plan.counts.chain = #plan.chain
  end
  table.sort(plan.open, function(a, b) return a.index < b.index end)
  -- The first open step that matters is as far as a jump may go on its own.
  plan.safe = plan.open[1] and plan.open[1].index or nil
  plan.landing = J:LandingFrom(g, t)
  plan.landingStep = g.steps[plan.landing]
  plan.landingText = plan.landingStep and J:StepText(plan.landingStep) or nil
  plan.quests = plan.counts.handin + plan.counts.accept
  plan.total = plan.counts.class + plan.counts.handin + plan.counts.accept + plan.counts.trainer + plan.counts.home
  plan.consequential = plan.total > 0 or plan.counts.chain > 0
  plan.moves = plan.landing > J:LandingFrom(g, from)
  plan.summary = J:JumpSummary(plan)
  return plan
end

local function plural(n, one, many) return n .. " " .. (n == 1 and one or many) end

-- "29 quests you haven't done, 3 trainer visits and 1 class quest" (only the consequential kinds, biggest first).
function J:JumpSummary(plan)
  local c = plan.counts
  local parts = {}
  if plan.quests > 0 then
    parts[#parts + 1] = plural(plan.quests, "quest you haven't finished", "quests you haven't finished")
  end
  if c.class > 0 then parts[#parts + 1] = plural(c.class, "class quest", "class quests") end
  if c.trainer > 0 then parts[#parts + 1] = plural(c.trainer, "trainer visit", "trainer visits") end
  if c.home > 0 then parts[#parts + 1] = "setting your hearthstone" end
  if #parts == 0 then
    if c.chain > 0 then return plural(c.chain, "later quest needs", "later quests need") .. " one you haven't done" end
    return ""
  end
  local out
  if #parts == 1 then out = parts[1]
  else out = table.concat(parts, ", ", 1, #parts - 1) .. " and " .. parts[#parts] end
  return out
end

---------------------------------------------------------------------------
-- Undo
---------------------------------------------------------------------------
-- JumpTo remembers the saved place and the manual ticks it clears, per guide. One level: the latest jump.
function J:LastJump(gid)
  gid = gid or SC.cdb.guide
  return gid and SC.cdb.jumpUndo and SC.cdb.jumpUndo[gid] or nil
end

function J:UndoJump(gid)
  gid = gid or SC.cdb.guide
  local u = gid and J:LastJump(gid)
  if not u then return false end
  SC.cdb.step[gid] = u.from
  local manual = SC.cdb.manual[gid] or {}
  SC.cdb.manual[gid] = manual
  for _, k in ipairs(u.manual or {}) do manual[k] = true end
  SC.cdb.jumpUndo[gid] = nil
  J.focus = nil
  J.suggest[gid] = nil
  J:Update()
  return true
end

---------------------------------------------------------------------------
-- Requests: every way of moving ahead goes through here
---------------------------------------------------------------------------
J.suggest = J.suggest or {}      -- guide id -> a plan the player may want to review (set by loading a guide, never applied)

local function undoToast(plan, g)
  if not (SC.HUD and SC.HUD.Toast) then return end
  if J.Visible and not J:Visible() then return end
  SC.HUD:Toast({ category = "journey", chipText = "MOVED", color = "slate2",
    title = "Guide moved to step " .. plan.landing,
    body = (plan.landingText or "") .. ". Nothing was marked done or skipped.", duration = 12,
    actions = { { label = "Undo", onClick = function() J:UndoJump(g.id) end } } })
end

-- The explicit action: move the saved place to the plan's landing step.
function J:ApplyJumpPlan(plan)
  local g = plan and J.guides[plan.guide]
  if not g or J:Active() ~= g then return false end
  if not plan.moves then return false end
  J:JumpTo(plan.landing)
  J.suggest[g.id] = nil
  undoToast(plan, g)
  return true
end

-- Moving ahead to `target`: nothing consequential in the way -> done (undoable); otherwise the preview, and nothing moves.
-- Returns "applied", "preview" or "none", then the plan.
function J:RequestJump(target, how)
  local g = J:Active()
  if not g then return "none" end
  local plan = J:JumpPlan(g, target)
  if not plan or not plan.moves then return "none", plan end
  if not plan.consequential then
    J:ApplyJumpPlan(plan)
    return "applied", plan
  end
  plan.how = how
  if J.JumpDialog then J.JumpDialog:Open(plan) end
  return "preview", plan
end

-- A click on a step of the route: back is always a plain move (undoable); forward goes through the plan.
function J:GoToStep(i)
  local g = J:Active()
  if not g or not g.steps[i] then return end
  if i <= (SC.cdb.step[g.id] or 1) then J:JumpTo(i) return "applied" end
  return J:RequestJump(i, "route")
end

-- The furthest the drift advisor's evidence reaches: the last turn-in you have already done (class and side-route quests do not
-- say how far you are on the main route), inside the level band.
function J:DriftTarget(g)
  g = g or J:Active()
  if not g then return nil end
  local p = J:Pointer(g)
  local bandEnd = J:BandEnd(g, p)
  local ahead
  for i = p + 1, math.min(#g.steps, bandEnd - 1) do
    local s = g.steps[i]
    if s.type == "turnin" and J:Applies(s) and J:Done(s) and not J:IsSideQuestStep(s) and not J:IsClassStep(s) and not J:IsClassQuest(s.quest, J:StepID(s)) then ahead = i end
  end
  return ahead and (ahead + 1) or nil
end

SC:RegisterSlash("undojump", "put the guide back where it was before the last skip-ahead", function()
  if J:UndoJump() then SC:Print("Guide put back.") else SC:Print("No skip-ahead to undo.") end
end)
