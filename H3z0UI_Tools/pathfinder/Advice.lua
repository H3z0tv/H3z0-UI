-- Journey's advisor providers: class quests, guide drift, hand-ins.
-- Training (core) and Atlas add their own; the step card shows the winner.

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey
local A = SC.Advisor

A:Register("classquests", function()
  local top = J:ClassQuestOverview()[1]
  if not top then return nil end
  local prio = { critical = 90, now = top.q.critical and 90 or 80, detour = 80, ready = 55, available = 55, required = 50, blocked = 50,
    upcoming = 25, group = 22, combine = 12 }
  local p = prio[top.display or top.state]
  if not p then return nil end
  local st = J.classQuestStates[top.display or top.state]
  local g = top.q.guide and J.guides[top.q.guide]
  local rec = { priority = p, key = "cq-" .. top.q.title .. "-" .. (top.display or top.state), chip = st[1], color = st[2],
    text = top.q.title, why = top.why }
  -- A full route to the NPCs and objectives beats a reminder.
  -- Covered when your main route reaches it in this guide or the next.
  local covered = false
  local active = J:Active()
  local want = {}
  for _, id in ipairs(top.q.qids or {}) do want[id] = true end
  if active and not J:IsSideGuide(active) and next(want) then
    for _, gg in ipairs({ active, active.next and J.guides[active.next] }) do
      for i = (gg == active and J:Pointer(active) or 1), #gg.steps do
        local st = gg.steps[i]
        if st.qidSet and J:Applies(st) then for id in pairs(st.qidSet) do if want[id] then covered = true end end end
      end
    end
  end
  if covered then rec.why = (top.why or "") .. " Your route covers it soon." end
  local actionable = { now = true, available = true, critical = true, detour = true, ready = true }
  if g and active ~= g and not covered and actionable[top.display or top.state] then
    rec.why = (top.why or "") .. " Click to follow its route; you'll return to your guide after."
    rec.action = function() J:SetActive(g.id, true) end
  end
  return rec
end)

-- Double-dipping: a quest the route picks up soon whose targets are where one
-- of your quests is. Offered while its giver is close, so the pick-up costs
-- little; the quest's own level is respected.
A:Register("together", function()
  local list = J:DoTogether(30)
  if #list == 0 then return nil end
  local pm = U.PlayerMap()
  for _, t in ipairs(list) do
    local d
    if t.giver and t.giver.map and pm and t.giver.map == pm then d = U.DistanceTo(t.giver.map, t.giver.x, t.giver.y) end
    if d and d <= 350 then
      return { priority = 70, key = "together-" .. t.qid, chip = "TOGETHER", color = "pos",
        text = "Pick up " .. t.title .. " too",
        why = "Its targets are where " .. t.with .. " is, and the giver is " .. math.floor(d) .. " yd away. One trip for both.",
        action = function() J:RequestJump(t.index, "together") end }
    end
  end
  return nil
end)

-- The guide is behind real progress: later steps are already done. What moving there would leave behind comes from the shared jump
-- plan. With nothing in the way it is the one-click Resume; with unfinished quests, class quests, hand-ins or trainer visits in
-- between it is a REVIEW line that only opens the preview (it ranks below "Train now": it never hides the trainer).
A:Register("drift", function()
  if J:Mode() ~= "guide" then return nil end
  local g = J:Active()
  if not g then return nil end
  local target = J:DriftTarget(g)
  local sug = J.suggest and J.suggest[g.id]
  if sug and (not target or sug.requested > target) then target = sug.requested end
  local plan = target and J:JumpPlan(g, target)
  if plan and plan.moves then
    local where = "step " .. plan.landing .. (plan.landingText and (" (" .. plan.landingText .. ")") or "")
    if plan.consequential then
      return { priority = 58, key = "drift-" .. g.id .. "-" .. plan.landing .. "-review", chip = "REVIEW", color = "gold",
        text = "You're ahead of the guide",
        why = "Moving to " .. where .. " would leave " .. (plan.summary ~= "" and plan.summary or "steps") .. " behind. Click to review first.",
        action = function() J:RequestJump(target, "advisor") end }
    end
    return { priority = 85, key = "drift-" .. g.id .. "-" .. plan.landing, chip = "RESUME", color = "storm",
      text = "You're ahead of the guide", why = "You've done more than it expects. Resume moves the guide to " .. where .. ", where you are. Undo is one click.",
      action = function() J:RequestJump(target, "advisor") end }
  end
  local missed = J:Missed()
  if #missed >= 3 then
    return { priority = 40, key = "missed-" .. g.id .. "-" .. #missed, chip = "MISSED", color = "gold",
      text = #missed .. " earlier quest steps not finished", why = "See the hand-in planner in Pathfinder. Right-click a step there to skip it for good." }
  end
  return nil
end)

-- After a skip-ahead: one click puts the guide back (ten minutes; /h3z0ui undojump any time).
A:Register("jumpundo", function()
  local g = J:Active()
  local u = g and J:LastJump(g.id)
  if not u or time() - (u.t or 0) > 600 then return nil end
  return { priority = 88, key = "jumpundo-" .. g.id .. "-" .. tostring(u.t), chip = "MOVED", color = "slate2",
    text = "Guide moved to step " .. tostring(u.to), why = "Nothing was marked done or skipped. Click to put it back at step " .. tostring(u.from) .. ".",
    action = function() J:UndoJump(g.id) end }
end)

-- Level-up milestone (Essentials' Quest XP): handing in the fewest quests that reach the next level, using rewards the game has
-- read at your level (exact up to that level; an estimate across several). Held and skipped quests are never counted, and this
-- only ever opens the planner: it never turns a quest in. One line per milestone (key by target level) and it replaces the plain
-- "N quests ready" line below instead of adding to it.
local function levelUpRec()
  local qx = SC.Essentials and SC.Essentials.QuestXP
  if not (qx and J:XPHintsOn()) then return nil end
  local s = qx:Snapshot()
  if not (s and s.mode == "ok" and s.rec and s.level) then return nil end
  return s, qx
end

A:Register("questxp", function()
  local s, qx = levelUpRec()
  if not s then return nil end
  local n = #s.rec.rows
  local names = {}
  for i = 1, math.min(n, 3) do names[#names + 1] = s.rec.rows[i].title end
  return { priority = 52, key = "questxp-L" .. (s.level + 1), chip = "LEVEL UP", color = "ok",
    text = string.format("Hand in %d quest%s to reach level %d", n, n == 1 and "" or "s", s.level + 1),
    why = table.concat(names, ", ") .. (n > 3 and (" and " .. (n - 3) .. " more") or "") .. ". About " .. qx.fmtN(s.rec.total) .. " XP (estimate, read at your level). Click to open the hand-in planner; nothing is handed in for you." .. ((J.XPH.FinishFirstShort and (" " .. (J.XPH.FinishFirstShort() or ""))) or ""),
    action = function() if SC.ShowTab then SC:ShowTab("journey") end end }
end)

-- Completed quests that the route doesn't plan to hand in soon.
A:Register("handins", function()
  if levelUpRec() then return nil end
  local ready = {}
  for _, q in pairs(J.logByID) do
    if q.complete and not J:IsHeld(q.title, q.questID) then table.insert(ready, q.title) end
  end
  if #ready < 2 then return nil end
  return { priority = 30, key = "handins-" .. #ready, chip = "TURN IN", color = "ok",
    text = #ready .. " quests ready to hand in", why = table.concat(ready, ", ", 1, math.min(#ready, 3)) }
end)

-- No guide covers this level: suggest Live mode instead of grinding.
A:Register("coverage", function()
  local g = J:Active()
  local lvl = UnitLevel("player")
  if g and g.maxLevel and lvl <= g.maxLevel then return nil end
  local best = J:SuggestGuide()
  if best and best ~= g then
    return { priority = 45, key = "guide-" .. best.id, chip = "GUIDE", color = "storm",
      text = "Load " .. best.title, why = "Fits your level and faction. Click to load.",
      action = function() J:SetActive(best.id) end }
  end
  return nil
end)

-- Riverglades: no public quest data yet, so the researched route skips it.
-- Mention it once in its level band, honestly labelled.
A:Register("riverglades", function()
  local lvl = UnitLevel("player")
  if lvl < 35 or lvl > 44 or SC.player.faction ~= "Horde" then return nil end
  local g = J.guides.HF_RIVERGLADES_35_45
  if not g or J:Active() == g then return nil end
  return { priority = 12, key = "riverglades", chip = "NEW ZONE", color = "slate2",
    text = "The Riverglades (35-45): nearly 200 new quests",
    why = "Not in the researched route yet: no quest data was published before launch. Click for travel and hubs, then use Live mode there.",
    action = function() J:SetActive(g.id, true) end }
end)
