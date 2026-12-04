-- Quest automation: accept, pick from gossip, turn in, suggest rewards.
--
-- Rules:
--  * Holding Shift at any point in an NPC conversation pauses automation
--    until that conversation closes (gossip, quest frame or greeting), so
--    releasing Shift mid-dialogue never lets an action through.
--  * Every action re-checks the pause at the moment it runs.
--  * Matching uses quest IDs first; titles only when the client gives no ID.
--  * Held quests are never turned in automatically.
--  * Each quest is acted on at most once per conversation step.

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey

local A = {}
J.Automation = A

A.paused = false           -- paused for the current conversation
A.done = {}                -- "event:questID|title" -> time, guards repeats

function A:IsPaused()
  if IsShiftKeyDown() then
    if not A.paused then SC:Mark("shift_pause") end
    A.paused = true
  end
  return A.paused
end

-- Moving from the gossip window to a quest window fires a close event, so
-- only end the conversation once no NPC window is open a moment later.
local function npcWindowOpen()
  local gossip = GossipFrame and GossipFrame.IsShown and GossipFrame:IsShown()
  local quest = QuestFrame and QuestFrame.IsShown and QuestFrame:IsShown()
  return gossip or quest
end

function A:EndConversation()
  if npcWindowOpen() then return end
  A.paused = false
  wipe(A.done)
end

for _, e in ipairs({ "GOSSIP_CLOSED", "QUEST_FINISHED" }) do
  SC:On(e, function() C_Timer.After(0.5, function() A:EndConversation() end) end)
end

-- True the first time a given action/quest pair happens in this conversation.
local function firstTime(action, qid, title)
  local k = action .. ":" .. tostring(qid or (title and title:lower()) or "?")
  local now = GetTime()
  if A.done[k] and now - A.done[k] < 5 then return false end
  A.done[k] = now
  return true
end

local function stepMatches(s, qid, title)
  if s.qidSet then return qid ~= nil and s.qidSet[qid] == true end
  return title and s.quest and s.quest:lower() == title:lower() or false
end

-- Does the active guide want this quest accepted? On a side route the
-- main route you'll return to counts too, so its quests aren't missed.
function J:GuideWants(title, qid)
  if not title and not qid then return false end
  local back = SC.cdb.returnGuide and J.guides[SC.cdb.returnGuide]
  for _, g in ipairs({ J:Active(), back ~= J:Active() and back or nil }) do
    for i, s in ipairs(g.steps) do
      if s.type == "accept" and J:Applies(s) and stepMatches(s, qid, title) and not J:Passable(g, i) then return true end
    end
  end
  return false
end

-- Greeting windows list titles only. Picking a title there only opens the
-- quest; accepting it still needs the quest ID to match. So for that one
-- step a guide quest may be picked by title.
function J:GuideWantsTitle(title)
  if not title then return false end
  local back = SC.cdb.returnGuide and J.guides[SC.cdb.returnGuide]
  for _, g in ipairs({ J:Active(), back ~= J:Active() and back or nil }) do
    for i, s in ipairs(g.steps) do
      if s.type == "accept" and s.quest and s.quest:lower() == title:lower() and J:Applies(s) and not J:Passable(g, i) then return true end
    end
  end
  return false
end

function A:ShouldAccept(title, qid)
  -- Quests you skipped are never picked up for you; accept one yourself
  -- and Stormcall offers to resume it.
  if J.IsQuestSkipped and J:IsQuestSkipped(qid, not qid and title or nil) then return false end
  local mode = SC.settings.autoAccept
  if mode == "all" then return true end
  if mode == "guide" then return J:GuideWants(title, qid) or J:IsClassQuest(title, qid) end
  return false
end

function A:ShouldTurnIn(title, qid)
  if not SC.settings.autoTurnIn then return false end
  local held = J:IsHeld(title, qid)
  if held then
    if firstTime("holdmsg", qid, title) then
      SC:Print("Holding " .. tostring(title) .. ": " .. tostring(held) .. " (hand it in yourself to override)")
    end
    return false
  end
  return true
end

local function currentQuest()
  local qid = U.Num(U.Safe(GetQuestID))
  if qid == 0 then qid = nil end
  return U.Safe(GetTitleText), qid
end

-- Run fn only if automation is still allowed when it executes.
local turnInFns, acceptFns = {}, {}
local function act(fn, ...)
  if A:IsPaused() then return false end
  U.Safe(fn, ...)
  if acceptFns[fn] then SC:Mark("auto_accept") elseif turnInFns[fn] then SC:Mark("auto_turnin") end
  A.actions = (A.actions or 0) + 1
  return true
end
SC:OnReady(function()
  for _, f in ipairs({ AcceptQuest, C_GossipInfo and C_GossipInfo.SelectAvailableQuest or false, SelectAvailableQuest or false }) do if f then acceptFns[f] = true end end
  for _, f in ipairs({ CompleteQuest, GetQuestReward, C_GossipInfo and C_GossipInfo.SelectActiveQuest or false, SelectActiveQuest or false }) do if f then turnInFns[f] = true end end
end)

SC:On("QUEST_DETAIL", function()
  if A:IsPaused() then return end
  local title, qid = currentQuest()
  if QuestGetAutoAccept and U.Safe(QuestGetAutoAccept) then
    act(AcknowledgeAutoAcceptQuest)
    return
  end
  if A:ShouldAccept(title, qid) and firstTime("accept", qid, title) then act(AcceptQuest) end
end)

SC:On("QUEST_PROGRESS", function()
  if A:IsPaused() then return end
  local title, qid = currentQuest()
  if U.Safe(IsQuestCompletable) and A:ShouldTurnIn(title, qid) and firstTime("complete", qid, title) then
    act(CompleteQuest)
  end
end)

-- Pick the reward. With several choices only auto-pick when the guide says
-- which; otherwise suggest one (class pack score, then vendor value).
SC:On("QUEST_COMPLETE", function()
  if A:IsPaused() then return end
  local title, qid = currentQuest()
  if not A:ShouldTurnIn(title, qid) then return end
  local n = U.Safe(GetNumQuestChoices) or 0
  if n <= 1 then
    if firstTime("reward", qid, title) then act(GetQuestReward, n) end
    return
  end
  local s = J:Mode() == "guide" and J:Current()
  if s and s.reward and stepMatches(s, qid, title) then
    if firstTime("reward", qid, title) then act(GetQuestReward, s.reward) end
    return
  end
  if not firstTime("suggest", qid, title) then return end
  local links, bestValue, bestValueIdx = {}, -1, nil
  for i = 1, n do
    local link = U.Safe(GetQuestItemLink, "choice", i)
    links[i] = link
    local info = link and U.ItemInfo(link)
    if info and info.sellPrice > bestValue then bestValue, bestValueIdx = info.sellPrice, i end
  end
  local best, why = SC.Gear:Pick(links)
  local pick = best or bestValueIdx
  if pick then
    local link = U.Safe(GetQuestItemLink, "choice", pick)
    SC:Print("Reward suggestion: " .. (link or ("choice " .. pick)) .. (best and (" (" .. (why or "best for your spec") .. ")") or " (highest vendor value)") .. ". Pick it to finish.")
    local btn = _G["QuestInfoRewardsFrameQuestInfoItem" .. pick]
    if btn and ActionButton_ShowOverlayGlow then pcall(ActionButton_ShowOverlayGlow, btn) end
  end
end)

SC:On("GOSSIP_SHOW", function()
  if A:IsPaused() or not C_GossipInfo then return end
  for _, q in ipairs(U.Safe(C_GossipInfo.GetActiveQuests) or {}) do
    if q.isComplete and A:ShouldTurnIn(q.title, q.questID) and firstTime("gossip-turnin", q.questID, q.title) then
      act(C_GossipInfo.SelectActiveQuest, q.questID)
      return
    end
  end
  for _, q in ipairs(U.Safe(C_GossipInfo.GetAvailableQuests) or {}) do
    if A:ShouldAccept(q.title, q.questID) and firstTime("gossip-accept", q.questID, q.title) then
      act(C_GossipInfo.SelectAvailableQuest, q.questID)
      return
    end
  end
end)

-- Older-style quest greeting windows give titles only (title fallback).
SC:On("QUEST_GREETING", function()
  if A:IsPaused() then return end
  for i = 1, (U.Safe(GetNumActiveQuests) or 0) do
    local title, complete = U.Safe(GetActiveTitle, i)
    if complete and A:ShouldTurnIn(title, nil) and firstTime("greet-turnin", nil, title) then act(SelectActiveQuest, i) return end
  end
  for i = 1, (U.Safe(GetNumAvailableQuests) or 0) do
    local title = U.Safe(GetAvailableTitle, i)
    local want = A:ShouldAccept(title, nil)
      or (SC.settings.autoAccept == "guide" and not (J.IsQuestSkipped and J:IsQuestSkipped(nil, title)) and J:GuideWantsTitle(title))
    if want and firstTime("greet-accept", nil, title) then act(SelectAvailableQuest, i) return end
  end
end)
