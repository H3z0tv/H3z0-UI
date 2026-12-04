-- On-demand Journey: the leveling guide can be always on, shown only when
-- you ask, or off. Hiding it never touches route state, skips, holds or
-- quest automation. "Find my next step" rebuilds where you are from the
-- game's own quest data and picks the best place to continue.
--
-- Settings: SC.settings.journey = "always" | "ondemand" | "off"
--           SC.settings.journeyTracking (keep progress current while hidden)
-- Per character: SC.cdb.journeyShown (on-demand: currently shown)

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey

J.journeyModes = { always = "Always on", ondemand = "On demand", off = "Off" }

function J:JourneyMode()
  local m = SC.settings and SC.settings.journey
  return J.journeyModes[m] and m or "always"
end

-- Is the guide on screen (step card, arrow, waypoints, guide notices)?
function J:Visible()
  local m = J:JourneyMode()
  return m == "always" or (m == "ondemand" and SC.cdb.journeyShown == true)
end

-- Does Journey keep its route state current while hidden? Holds and the
-- quest log are always kept current, because automation relies on them.
function J:Tracking()
  return J:Visible() or SC.settings.journeyTracking ~= false or SC.cdb.recording == true
end

local function changed()
  SC.cdb.findPin = nil
  if not J:Visible() then J:ClearOwnWaypoint() end
  SC:Fire("SC_SETTINGS_CHANGED", "journey", J:JourneyMode())
  J:Update()
  if SC.Advisor then SC.Advisor:Compute() end
end

function J:SetJourneyMode(mode)
  if not J.journeyModes[mode] then return false end
  SC.settings.journey = mode
  if mode ~= "ondemand" then SC.cdb.journeyShown = nil end
  changed()
  return true
end

-- Show or hide without changing what you chose: hiding an always-on guide
-- moves it to on demand, so it stays hidden until you ask again.
function J:ShowGuide()
  if J:JourneyMode() == "off" then SC.settings.journey = "ondemand" end
  if J:JourneyMode() == "ondemand" then SC.cdb.journeyShown = true end
  changed()
end
function J:HideGuide()
  if J:JourneyMode() == "always" then SC.settings.journey = "ondemand" end
  SC.cdb.journeyShown = nil
  changed()
end

---------------------------------------------------------------------------
-- Progress from the game's own history
---------------------------------------------------------------------------
-- C_QuestLog.GetAllCompletedQuestIDs (where the client has it) gives every
-- quest this character has turned in. Accepted or objective-complete
-- quests are never in it, and neither are quests you merely outleveled.
function J:Resync()
  local n
  if C_QuestLog and C_QuestLog.GetAllCompletedQuestIDs then
    local ids = U.Safe(C_QuestLog.GetAllCompletedQuestIDs)
    if type(ids) == "table" then
      local set = {}
      n = 0
      for _, id in ipairs(ids) do
        id = U.Num(id)
        if id then set[id] = true; n = n + 1 end
      end
      U.completedSet = set
    end
  end
  J.historySource = n and "history" or ((C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted) and "flags" or "saved")
  J.historyCount = n
  J.dependents = nil
  J:RefreshLog()
  return J.historySource, n
end

---------------------------------------------------------------------------
-- Where to continue
---------------------------------------------------------------------------
local function zoneOf(g, i)
  for k = i, 1, -1 do
    local s = g.steps[k]
    if s.type == "zone" and s.text then return s.text end
  end
  return g.steps[i] and g.steps[i].map or g.zone
end

-- Is a quest still worth sending you to? Grey quests aren't, unless they
-- are class quests, attunements, or lead to a quest that isn't grey.
-- (Grey prerequisites stay protected from automatic skipping either way;
-- this only decides what Find recommends.)
local function worthIt(s, lvl, depth)
  local id
  for q in pairs(s.qidSet or {}) do id = q end
  if not id then return true end
  local info = J.questLevel[id]
  if not info or not info[1] or info[1] == 0 or info[1] + J.GREY_GAP > lvl then return true end
  if J:ClassQuest(s.quest, id) or J.attunements[id] then return true end
  for _, d in ipairs(J:Dependents(id)) do
    local dl = J.questLevel[d]
    if not J.IsIDDone(nil, d) and dl and dl[1] and dl[1] + J.GREY_GAP > lvl then return true end
  end
  return false
end

-- Quest steps still to do in a guide: applicable, not done, not passable
-- (skipped, blocked, outleveled, never accepted). Entry is the first of
-- them after the last quest you've finished there, so independent questing
-- moves you forward and nothing earlier is assumed skipped.
function J:GuideStanding(g)
  local last, remaining, firstOpen = 0, 0, nil
  for i, s in ipairs(g.steps) do
    if J:Applies(s) and J:IsQuestStep(s) and not J:IsSideQuestStep(s) then
      if (s.type == "turnin" and J:Done(s)) or (s.type == "accept" and (J:InLog(s) or J:Done(s))) then last = i end
    end
  end
  local entry
  local here, earlier = {}, {}
  local lvl = UnitLevel("player")
  for i, s in ipairs(g.steps) do
    if J:Applies(s) and J:IsQuestStep(s) and not J:StepDone(g, i) and not J:Passable(g, i) and worthIt(s, lvl) then
      remaining = remaining + 1
      firstOpen = firstOpen or i
      if i > last and not entry then entry = i end
      if i < last then table.insert(earlier, i) end
      local z = s.map or zoneOf(g, i)
      if z and s.type == "accept" then here[z] = (here[z] or 0) + 1 end
    end
  end
  return { guide = g, entry = entry or firstOpen, remaining = remaining, last = last, acceptsByZone = here, earlier = earlier }
end

-- An earlier quest in the guide still worth doing now, though you've
-- finished later ones: one in your current zone, preferring quests you
-- already carry (ready to hand in first). Nil if none.
function J:EarlierObjective(st, here)
  if not here then return nil end
  local g = st.guide
  local best, bestRank
  for _, i in ipairs(st.earlier or {}) do
    local s = g.steps[i]
    if (s.map or zoneOf(g, i)) == here then
      local q = J:InLog(s)
      local rank = (q and q.complete and s.type == "turnin") and 1 or (q and 2) or (s.type == "accept" and 3) or nil
      if rank and (not bestRank or rank < bestRank) then best, bestRank = i, rank end
    end
  end
  return best
end

local function levelGap(g, lvl)
  local lo, hi = g.minLevel or 1, g.maxLevel or g.minLevel or 60
  if lvl < lo - 1 then return lo - 1 - lvl end
  if lvl > hi + 1 then return lvl - hi - 1 end
  return 0
end

-- Every main guide that fits you, scored. Higher is better.
function J:EntryOptions()
  local lvl = UnitLevel("player")
  local map = U.PlayerMap()
  local here = map and U.MapName(map)
  local active = J:Active()
  local out, finished = {}, {}
  for _, g in ipairs(J.list) do
    if J:Fits(g) and not J:IsSideGuide(g) and g.minLevel and #g.steps > 0 then
      local st = J:GuideStanding(g)
      local gap = levelGap(g, lvl)
      if st.remaining == 0 then
        if (g.maxLevel or 0) <= lvl + 1 then table.insert(finished, g) end
      elseif gap <= 4 then
        st.gap = gap
        st.zone = zoneOf(g, st.entry)
        st.inZone = here and st.zone == here or false
        st.nearby = here and st.acceptsByZone[here] or 0
        st.score = (gap == 0 and 10 or -3 * gap) + (st.inZone and 6 or 0) + math.min(st.nearby, 10) * 0.5
          + ((active and (active == g or active.id == SC.cdb.returnGuide)) and 3 or 0)
          + (g.outline and -4 or 0) + (g.source == "custom" and 1 or 0)
        table.insert(out, st)
      end
    end
  end
  table.sort(out, function(a, b) return a.score > b.score end)
  return out, finished, here
end

-- Facts about the character, only from what the game reports.
local function who()
  local p = SC.player or {}
  local spec = SC.Combat and SC.Combat:Spec()
  local race = p.race == "Scourge" and "Undead" or p.race
  return string.format("Level %d %s%s%s", UnitLevel("player"), race and (race .. " ") or "", (spec and spec ~= "none" and spec ~= "hybrid") and (spec .. " ") or "", p.className or "")
end

local function classQuestFacts()
  local doneNames, open = {}, 0
  local lvl = UnitLevel("player")
  local lastDone
  for _, item in ipairs(J:ClassQuestOverview()) do
    local q = item.q
    if q.critical and (q.level or 1) <= lvl then
      if item.state == "done" then
        if not lastDone or (q.level or 0) > (lastDone.level or 0) then lastDone = q end
      elseif item.state ~= "skipped" then
        open = open + 1
      end
    end
  end
  local facts = {}
  if lastDone then table.insert(facts, "Your " .. lastDone.title .. " is complete.") end
  if open > 0 then table.insert(facts, open .. " important class quest" .. (open == 1 and "" or "s") .. " still open for your level.") end
  return table.concat(facts, " ")
end

-- The recommendation. Never changes anything by itself.
-- result = { text, why, option, alternatives = { { text, apply } }, uncertain }
function J:FindNextStep()
  J:Resync()
  local options, finished, here = J:EntryOptions()
  local best = options[1]
  local r = { options = options, finished = finished, here = here, history = J.historySource, alternatives = {} }
  local head = who()
  local cq = classQuestFacts()
  local function stepLine(st)
    local s = st.guide.steps[st.entry]
    return J:StepText(s)
  end
  if best and best.gap == 0 then
    r.option = best
    local title = best.guide.title or best.guide.id
    local where
    if best.inZone then where = (title:find(here, 1, true) and " here" or (" here in " .. here))
    else where = (best.zone and not title:find(best.zone, 1, true)) and (", starting in " .. best.zone) or "" end
    r.text = head .. " — continue " .. title .. where .. "."
    local bits = { "Next: " .. stepLine(best) .. "." }
    local e = J:EarlierObjective(best, here)
    if e then
      best.objective = e
      bits = { "Next: " .. J:StepText(best.guide.steps[e]) .. ". It's earlier in this guide and still open; your saved place is kept." }
    end
    if best.inZone and best.nearby > 0 then table.insert(bits, best.nearby .. " quest" .. (best.nearby == 1 and "" or "s") .. " to pick up in this zone.") end
    if cq ~= "" then table.insert(bits, cq) end
    r.why = table.concat(bits, " ")
  else
    r.uncertain = true
    r.text = head .. " — no guide step fits you well here."
    local bits = {}
    if best then table.insert(bits, "Closest fit: " .. (best.guide.title or best.guide.id) .. " (" .. (best.guide.levels or "?") .. ").") end
    local n = 0
    for _ in pairs(J.logByID) do n = n + 1 end
    if n > 0 then table.insert(bits, "Live mode can rank the " .. n .. " quest" .. (n == 1 and "" or "s") .. " in your log by distance.") end
    if #finished > 0 and not best then table.insert(bits, "You've finished every guide for your level.") end
    if cq ~= "" then table.insert(bits, cq) end
    r.why = table.concat(bits, " ")
    if best then r.option = best end
  end
  -- A few concise alternatives.
  for i = 2, math.min(#options, 3) do
    local o = options[i]
    table.insert(r.alternatives, { text = (o.guide.title or o.guide.id) .. " (" .. (o.guide.levels or "?") .. ")" .. (o.inZone and ", in this zone" or ""),
      apply = function() J:ApplyNextStep(o) end })
  end
  local top = J:ClassQuestOverview()[1]
  if top and (top.display == "now" or top.state == "critical") and top.q.guide and J.guides[top.q.guide] then
    table.insert(r.alternatives, { text = top.q.title .. " (class quest)", apply = function() J:SetActive(top.q.guide, true) end })
  end
  local dq = SC.Atlas and SC.Atlas.BestOpportunity and SC.Atlas:BestOpportunity()
  if dq then
    table.insert(r.alternatives, { text = dq.d.name .. " (optional dungeon)", apply = function() SC.Atlas:StartDungeonRoute(dq) end })
  end
  if next(J.logByID) then
    table.insert(r.alternatives, { text = "Live mode: your own quest log", apply = function() SC.cdb.mode = "live"; J:Update() end })
  end
  return r
end

-- Load an option. Your saved place in the guide and the recommended
-- objective are kept apart:
-- * normally the saved place moves forward to the entry step (never back);
-- * if Find recommends an earlier quest still open, the saved place isn't
--   touched at all, and the objective is held separately (J.focus) until
--   that quest is finished. Nothing is marked done or skipped either way.
function J:ApplyNextStep(o)
  if not o then return end
  local g = o.guide
  local before = SC.cdb.step[g.id]
  SC.cdb.mode = "guide"
  if J:Active() ~= g or not SC.cdb.guide then J.findMode = true; local ok, err = pcall(J.SetActive, J, g.id); J.findMode = nil; if not ok then error(err) end end
  J.focus = nil
  if o.objective then
    if before then SC.cdb.step[g.id] = before end
    if o.objective ~= J:Pointer(g) then J.focus = { guide = g.id, index = o.objective } end
  else
    SC.cdb.step[g.id] = math.max(before or 1, SC.cdb.step[g.id] or 1, o.entry or 1)
  end
  J:Update()
end

---------------------------------------------------------------------------
-- A temporary waypoint when the guide is hidden
---------------------------------------------------------------------------
-- Asking for your next step with the guide off places one waypoint. It
-- isn't guide navigation that sticks around: it goes when that step is
-- done, after J.FIND_PIN_SECONDS, when the guide is shown or switched, or
-- when you dismiss it (/h3z0ui find clear, Ctrl-click the minimap button).
-- A waypoint you've placed yourself since is never removed.
J.FIND_PIN_SECONDS = 600

function J:ClearFindWaypoint(reason)
  local p = SC.cdb.findPin
  if not p then return false end
  SC.cdb.findPin = nil
  if not J:Visible() then
    if not J.ownWaypoint then J.ownWaypoint, J.ownPoint = true, p.point end
    J:ClearOwnWaypoint()
  end
  if reason then SC:Print("Find waypoint removed (" .. reason .. ").") end
  return true
end

function J:CheckFindWaypoint()
  local p = SC.cdb.findPin
  if not p then return end
  -- Shown, the guide's own navigation takes over.
  if J:Visible() then SC.cdb.findPin = nil return end
  if time() >= (p.expires or 0) then return J:ClearFindWaypoint("timed out") end
  local g = p.guide and J.guides[p.guide]
  if g and p.index and (J:StepDone(g, p.index) or J:Passable(g, p.index)) then return J:ClearFindWaypoint("step done") end
end

-- The one-click action: work it out, show it, set a waypoint if the step
-- has a verified position. In Off mode the HUD stays off; you get the
-- answer and the waypoint only.
function J:FindAndShow()
  local r = J:FindNextStep()
  if r.option and not r.uncertain then J:ApplyNextStep(r.option) end
  if J:JourneyMode() == "ondemand" then SC.cdb.journeyShown = true end
  J:Update()
  -- With the guide hidden and tracking off, Update leaves the target alone.
  if not J:Tracking() then J.target = J:BuildTarget() end
  local t = J.target
  SC.cdb.findPin = nil
  local pinned = t and t.map and t.x and not r.uncertain and J:PlaceWaypoint(t, true)
  local note = ""
  if pinned and not J:Visible() then
    SC.cdb.findPin = { guide = t.guide and t.guide.id, index = t.index, expires = time() + J.FIND_PIN_SECONDS, point = J.ownPoint }
    note = " Waypoint set; it clears when that step is done or in " .. math.floor(J.FIND_PIN_SECONDS / 60) .. " minutes. /h3z0ui find clear (or Ctrl-click the minimap button) removes it now."
  end
  r.pinned = pinned and true or false
  -- Say what was worked out: how far you are, and what is in your log.
  local progress = ""
  local g = J:Active()
  if g and not r.uncertain then
    local ptr, total = J:Pointer(g) or 1, #g.steps
    local logged = 0
    for _ in pairs(J.logByID) do logged = logged + 1 end
    progress = string.format(" You are %d%% through this route%s.", math.floor(100 * (ptr - 1) / math.max(1, total)),
      logged > 0 and (" and have " .. logged .. (logged == 1 and " quest" or " quests") .. " in your log") or "")
  end
  SC.HUD:Toast({ category = "journey", chipText = r.uncertain and "NOT SURE" or "CAUGHT UP", color = r.uncertain and "gold" or "storm", title = r.text, body = r.why .. progress .. note, duration = 14 })
  SC:Print(r.text .. " " .. r.why .. note)
  if #r.alternatives > 0 then
    local alt = {}
    for i, a in ipairs(r.alternatives) do table.insert(alt, i .. ". " .. a.text) end
    SC:Print("Other options: " .. table.concat(alt, "  ") .. "  (/h3z0ui find 1-" .. #r.alternatives .. ")")
  end
  J.lastFind = r
  SC:Fire("SC_SETTINGS_CHANGED", "journey", J:JourneyMode())
  if SC.Advisor then SC.Advisor:Compute() end
  return r
end

SC:RegisterSlash("find", "find my next step from your character's progress (/h3z0ui find 2 picks an alternative; /h3z0ui find clear removes its waypoint)", function(arg)
  if (arg or ""):lower():match("^%s*clear") then
    if not J:ClearFindWaypoint() then SC:Print("No Find waypoint to remove.") else SC:Print("Find waypoint removed.") end
    return
  end
  local n = tonumber(arg or "")
  if n and J.lastFind and J.lastFind.alternatives[n] then
    J.lastFind.alternatives[n].apply()
    if J:JourneyMode() == "ondemand" then SC.cdb.journeyShown = true end
    J:Update()
    SC:Print("Loaded: " .. J.lastFind.alternatives[n].text)
    return
  end
  J:FindAndShow()
end)

SC:RegisterSlash("journey", "leveling guide: always, ondemand, off, show, hide; tracking on|off", function(arg)
  local word, rest = (arg or ""):lower():match("^(%S*)%s*(.-)$")
  if J.journeyModes[word] then J:SetJourneyMode(word)
  elseif word == "show" then J:ShowGuide()
  elseif word == "hide" then J:HideGuide()
  elseif word == "tracking" and (rest == "on" or rest == "off") then SC.settings.journeyTracking = rest == "on"
  else
    SC:Print("Guide: " .. J.journeyModes[J:JourneyMode()] .. (J:Visible() and " (shown)" or " (hidden)")
      .. ". Background tracking " .. (SC.settings.journeyTracking ~= false and "on" or "off") .. ". /h3z0ui journey always|ondemand|off|show|hide, /h3z0ui journey tracking on|off")
    return
  end
  SC:Print("Guide: " .. J.journeyModes[J:JourneyMode()] .. (J:Visible() and " (shown)." or " (hidden)."))
end)

SC:Listen("SC_FIND_NEXT_STEP", function() J:FindAndShow() end)
SC:Listen("SC_CLEAR_FIND_WAYPOINT", function()
  if J:ClearFindWaypoint() then SC:Print("Find waypoint removed.") else SC:Print("No Find waypoint to remove.") end
end)
SC:Listen("SC_TOGGLE_JOURNEY", function() if J:Visible() then J:HideGuide() else J:ShowGuide() end end)

-- Coming back after a while (or after a relog with tracking off): bring
-- the state current from the game's own history before the first update.
-- A Find waypoint left from last session is dropped (it was temporary).
SC:OnReady(function()
  if not J:Tracking() then J:Resync() end
  if SC.cdb.findPin then J:ClearFindWaypoint() end
end)
