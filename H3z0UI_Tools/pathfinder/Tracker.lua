-- Quest tracker: which quests you are tracking, and the guide off/on switch.
--
-- The step card is a tracker as well as a guide. Quests you track in the
-- game's quest log (the same list as the game's own tracker) show on the card
-- with their progress; you can also add or remove them from the card. With the
-- guide's priorities switched off ("tracker only"), the card is just that
-- tracker: your quests, their progress bars, and the arrow to the one you pick.
-- Nothing here moves, targets or casts for you.

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey

local function logIndex(qid)
  return C_QuestLog and C_QuestLog.GetLogIndexForQuestID and U.Num(U.Safe(C_QuestLog.GetLogIndexForQuestID, qid)) or nil
end

-- Is this quest on the game's tracker list?
function J:IsTracked(qid)
  if not (qid and C_QuestLog) then return false end
  if C_QuestLog.GetQuestWatchType then
    local ok, w = pcall(C_QuestLog.GetQuestWatchType, qid)
    if ok then return w ~= nil and w ~= false end
  end
  if C_QuestLog.IsQuestWatched then
    local ok, v = pcall(C_QuestLog.IsQuestWatched, qid)
    if ok then return v and true or false end
  end
  local i = logIndex(qid)
  if i and IsQuestWatched then
    local ok, v = pcall(IsQuestWatched, i)
    if ok then return v and true or false end
  end
  return false
end

-- Track or stop tracking a quest: the game's own list, so the quest log, the
-- game's tracker and this card always agree.
function J:SetTracked(qid, on)
  if not qid then return false end
  local ok = false
  local C = C_QuestLog
  if on then
    if C and C.AddQuestWatch then ok = pcall(C.AddQuestWatch, qid, Enum and Enum.QuestWatchType and Enum.QuestWatchType.Manual or nil) end
    if not ok and AddQuestWatch then local i = logIndex(qid); if i then ok = pcall(AddQuestWatch, i) end end
  else
    if C and C.RemoveQuestWatch then ok = pcall(C.RemoveQuestWatch, qid) end
    if not ok and RemoveQuestWatch then local i = logIndex(qid); if i then ok = pcall(RemoveQuestWatch, i) end end
  end
  if J.QueueUpdate then J:QueueUpdate() end
  return ok
end

-- One quest as the card shows it: its title and every objective's progress.
function J:QuestBlock(q)
  local objs = {}
  for _, o in ipairs(q.objectives or {}) do
    local have, need = U.Num(o.numFulfilled) or 0, U.Num(o.numRequired) or 0
    local text = type(o.text) == "string" and (o.text:gsub(":%s*%d+/%d+$", "")) or ""
    table.insert(objs, { text = text, have = have, need = need, done = o.finished and true or false })
  end
  local m, x, y = U.QuestLocationAny(q.questID)
  local dist = m and U.DistanceTo(m, x, y) or nil
  return { qid = q.questID, title = q.title or "", complete = q.complete and true or false, objs = objs, dist = dist,
    xp = q.complete and J.XPH and J.XPH.BlockText(q.questID) or nil,
    tracked = J:IsTracked(q.questID), level = q.level }
end

-- Your tracked quests, the nearest first; and every quest in the log the same way.
function J:TrackerBlocks()
  local tracked, all = {}, {}
  for _, q in ipairs(U.QuestLog()) do
    local b = J:QuestBlock(q)
    table.insert(all, b)
    if b.tracked then table.insert(tracked, b) end
  end
  local function nearer(a, b)
    local da, db = a.dist or 1e9, b.dist or 1e9
    if da ~= db then return da < db end
    return a.title < b.title
  end
  table.sort(tracked, nearer)
  table.sort(all, nearer)
  return tracked, all
end

-- The guide's priorities off: the card is only the tracker. (The same switch as
-- /h3z0ui live: Journey's "live" mode is your own quest log.)
function J:TrackerOnly() return J:Mode() == "live" end

function J:SetTrackerOnly(on)
  SC.cdb.mode = on and "live" or "guide"
  SC:Fire("SC_SETTINGS_CHANGED", "trackerOnly", on and true or false)
  J:Update()
end

-- The game says the tracker list changed (in the quest log, or from the card).
for _, ev in ipairs({ "QUEST_WATCH_LIST_CHANGED", "QUEST_WATCH_UPDATE", "QUEST_POI_UPDATE" }) do
  SC:On(ev, function() if J.QueueUpdate then J:QueueUpdate() end end)
end

---------------------------------------------------------------------------
-- The game's own quest tracker: hidden by default, because the card is the
-- tracker. Bring it back: untick "Hide the game's quest tracker" (Settings >
-- Guide, or Features); it comes back at once, no reload.
--
-- How it is hidden (V11 taint audit, 2026-11-14): ONLY by transparency and by
-- turning its mouse off. Stormcall never calls Hide() or Show() on it: it is an
-- Edit Mode managed frame, and Hide() from addon code runs the game's
-- HideOverride and the right-hand managed container's Layout() with Stormcall's
-- taint (docs/v11/TAINT_INVESTIGATION.md, section 10). SetAlpha and EnableMouse
-- run no game scripts and move nothing, so the game's layout never notices.
-- Nothing is touched in combat: a block the game adds mid-fight stays
-- invisible (the alpha is the tracker's) and loses its mouse after the fight.
-- Protected frames inside it (quest item buttons) are never touched.
---------------------------------------------------------------------------
local function blizzTracker() return _G.ObjectiveTrackerFrame or _G.QuestWatchFrame or _G.WatchFrame end
local hidByUs = false
J.trackerMouse = J.trackerMouse or {}   -- frame -> true: mouse we turned off (to turn back on)

function J:WantBlizzTrackerHidden()
  return SC.settings.hideBlizzTracker ~= false and SC.settings.stepCard ~= false and J:JourneyMode() ~= "off"
end

local function inCombat() return InCombatLockdown and InCombatLockdown() end
-- The game's Edit Mode shows every frame so it can be moved: while it is open the tracker is visible (so it can be placed).
local function inEditMode()
  local em = _G.EditModeManagerFrame
  return (em and em.IsShown and em:IsShown()) and true or false
end

-- Mouse off on the tracker and every unprotected frame inside it (blocks, headers, the minimise button), so the invisible
-- tracker never takes a click meant for the world. Out of combat only.
-- 0.4.48 (owner: the game's party frame box could not be clicked in Edit Mode): a hidden game frame keeps its Edit Mode box (its
-- .Selection child and everything inside it) clickable; that box only shows while Edit Mode is open.
local function mouseOff(fr, depth)
  if depth > 8 or not fr or (fr.IsProtected and fr:IsProtected()) then return end
  if fr.IsMouseEnabled and fr.EnableMouse and fr:IsMouseEnabled() then
    fr:EnableMouse(false); J.trackerMouse[fr] = true
  end
  if fr.GetChildren then for _, c in ipairs({ fr:GetChildren() }) do if rawget(fr, "Selection") ~= c then mouseOff(c, depth + 1) end end end
end
local function mouseBack()
  for fr in pairs(J.trackerMouse) do
    if fr.EnableMouse and not (fr.IsProtected and fr:IsProtected()) then fr:EnableMouse(true) end
  end
  J.trackerMouse = {}
end

local hooked = false
function J:ApplyBlizzTracker()
  local f = blizzTracker()
  if not (f and f.SetAlpha) then return end
  -- Switch (SC.Diag, read once at startup): journeyTrackerSuppress off = the game's tracker is left completely alone.
  if not SC.Diag:Allowed("journeyTrackerSuppress") then return end
  if J:WantBlizzTrackerHidden() then
    if not hooked and f.HookScript and SC.Diag:Allowed("journeyTrackerHooks") then
      hooked = true
      SC.Diag:Registered("journeyTrackerHooks", "ObjectiveTrackerFrame OnShow (SetAlpha only)")
      -- The game shows its tracker again by itself (a quest tracked or updated): keep it transparent. SetAlpha only.
      f:HookScript("OnShow", function(self)
        if J:WantBlizzTrackerHidden() and not (J.editModeOpen or inEditMode()) then self:SetAlpha(0) end
      end)
    end
    local em = _G.EditModeManagerFrame
    if em and em.HookScript and not J.editHooked and SC.Diag:Allowed("journeyEditHooks") then
      J.editHooked = true
      SC.Diag:Registered("journeyEditHooks", "EditModeManagerFrame OnShow/OnHide (SetAlpha only)")
      em:HookScript("OnShow", function() J.editModeOpen = true; local t = blizzTracker(); if t and hidByUs then t:SetAlpha(1) end end)
      em:HookScript("OnHide", function() J.editModeOpen = false; if C_Timer and C_Timer.After then C_Timer.After(0.2, function() J:ApplyBlizzTracker() end) end end)
    end
    if J.editModeOpen or inEditMode() then return end
    f:SetAlpha(0)
    hidByUs = true
    if inCombat() then J.mousePending = true else J.mousePending = nil; mouseOff(f, 0) end
  elseif hidByUs then
    f:SetAlpha(1)
    hidByUs = false
    if inCombat() then J.mouseRestorePending = true else J.mouseRestorePending = nil; mouseBack() end
  end
end

-- The tracker grows blocks as quests change: their mouse goes off too (out of combat; in combat once it ends).
local function refreshMouse()
  local f = blizzTracker()
  if not (hidByUs and f) then return end
  if inCombat() then J.mousePending = true else mouseOff(f, 0) end
end
local function soon()   -- at most once per half second, however often the quest log updates
  if not hidByUs or J.mouseTimer or not (C_Timer and C_Timer.After) then return end
  J.mouseTimer = true
  C_Timer.After(0.5, function() J.mouseTimer = nil; refreshMouse() end)
end
SC:On("QUEST_WATCH_LIST_CHANGED", soon)
SC:On("QUEST_LOG_UPDATE", soon)
SC:On("PLAYER_REGEN_ENABLED", function()
  if J.mouseRestorePending then J.mouseRestorePending = nil; mouseBack() end
  if J.mousePending then J.mousePending = nil; refreshMouse() end
end)

-- A /run you type that shows the tracker is no longer special: it stays transparent while the option is on. To see the game's
-- tracker, untick the option (at once, no reload).
J.HIDE_METHOD = "alpha"   -- (for /h3z0ui diag and the tests)

SC:OnReady(function() C_Timer.After(1, function() J:ApplyBlizzTracker() end) end)
SC:On("PLAYER_ENTERING_WORLD", function() C_Timer.After(2, function() J:ApplyBlizzTracker() end) end)
SC:Listen("SC_SETTINGS_CHANGED", function(k) if k == "hideBlizzTracker" or k == "stepCard" or k == "journey" then J:ApplyBlizzTracker() end end)
