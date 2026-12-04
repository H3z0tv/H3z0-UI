-- Journey's XP hints: what the quests you have finished are worth, said once and quietly, and (only when it matters) a
-- hand-in hint. Everything comes from Essentials' Quest XP snapshot (read only); nothing here hands a quest in, holds one,
-- abandons one, skips one or reorders the route.
--
-- What is claimed, and how sure:
--   * Rewards are what the game reports at your CURRENT level. A total is an estimate; it is ">=" when a reward is not read
--     yet; a level reached across a level-up is "would reach" (rewards can fall as you outlevel a quest).
--   * Rested bonus is not added (the game's quest XP is not documented to use it on Forever); the tooltip says so.
--   * Unknown rewards are never 0. No data (API missing, cap, XP off, option off) means no line at all.
-- The hand-in hint ("finishing the open quests nearby first may keep their XP") is information, never an order. It is
-- withheld whenever the player's own decisions or the route would make it noise: a class quest is ready (its verdict is "hand
-- in now"), a ready quest unlocks a follow-up, the route's current step is that hand-in, or a quest is held or skipped.
-- Option: journeyXPHints (default on). Off: no XP text from Journey anywhere (card, tracker blocks, planner, Overview line).

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey

J.XPH = J.XPH or {}
local H = J.XPH

H.MIN_PCT = 5          -- a line is "meaningful" at this share of the current level (or when it would level you up)
H.NEAR_YD = 400        -- "nearby" for the finish-first hint (the same reach as the card's "also here")

function J:XPHintsOn()
  if SC.settings and SC.settings.journeyXPHints == false then return false end
  local qx = SC.Essentials and SC.Essentials.QuestXP
  return (qx and qx:Enabled()) and true or false
end

-- The snapshot when hints are on and there is something to project; nil otherwise.
function H.Snap()
  if not J:XPHintsOn() then return nil end
  local qx = SC.Essentials.QuestXP
  local s = qx:Snapshot()
  if not (s and s.mode == "ok" and s.ready and s.ready > 0) then return nil end
  return s, qx
end

-- The one quiet line: "Turn-ins ready: about +4,200 XP (about 34% of this level)" or, when it levels you up,
-- "..., would reach level 13 (estimate)". nil unless it is worth a line.
function H.Line(short)
  local s, qx = H.Snap()
  if not s or s.free < 1 or not s.max or s.max <= 0 then return nil end
  local unk = s.unknownFree > 0
  if s.totalFree <= 0 then return nil end                          -- only unread rewards: nothing honest to say yet
  local p = s.projFree
  local up = p and not p.unavailable and (p.levelsGained or 0) > 0
  local pct = s.totalFree / s.max * 100
  if not up and pct < H.MIN_PCT then return nil end
  local xp = (unk and ">= " or "about ") .. "+" .. qx.fmtN(s.totalFree) .. " XP"
  local head = short and "Turn-ins: " or "Turn-ins ready: "
  if up then
    return string.format("%s%s, %s %slevel %d (estimate)", head, xp, short and "to" or "would reach", (unk or p.partial) and "at least " or "", p.level), s
  end
  return string.format("%s%s (%s%d%% of %s)", head, xp, unk and "at least " or "about ", math.max(1, math.floor(pct)), short and "level" or "this level"), s
end

-- M7: the card's tag, as short as it can be: "+2,200 XP ready . Lv 7" (">= +2,200 XP ready" when a reward is unread, "Lv 7+" when the level
-- is a minimum). Same conditions as Line(); the sentence and its caveats live in the tooltip (Line, Detail).
function H.Tag()
  local s, qx = H.Snap()
  if not s or s.free < 1 or not s.max or s.max <= 0 then return nil end
  if s.totalFree <= 0 then return nil end
  local unk = s.unknownFree > 0
  local p = s.projFree
  local up = p and not p.unavailable and (p.levelsGained or 0) > 0
  local pct = s.totalFree / s.max * 100
  if not up and pct < H.MIN_PCT then return nil end
  local out = (unk and ">= " or "") .. "+" .. qx.fmtN(s.totalFree) .. " XP ready"
  if up then out = out .. " · Lv " .. p.level .. ((unk or p.partial) and "+" or "") end
  return out, s
end

-- Detail lines for a tooltip: the estimate's terms, including what is left out.
function H.Detail()
  local s, qx = H.Snap()
  if not s then return nil end
  local out = {}
  out[#out + 1] = string.format("%d finished quest%s, %s XP counted (estimate, read at your level).", s.free, s.free == 1 and "" or "s", qx.XPText(s.totalFree, s.unknownFree))
  if s.unknownFree > 0 then out[#out + 1] = s.unknownFree .. " reward" .. (s.unknownFree == 1 and "" or "s") .. " not read yet, so the total is a minimum." end
  if s.ready ~= s.free then out[#out + 1] = (s.ready - s.free) .. " held or skipped quest" .. (s.ready - s.free == 1 and " is" or "s are") .. " not counted." end
  if (s.rested or 0) > 0 then out[#out + 1] = "Rested bonus is not included; whether quest hand-ins use it on Forever is not confirmed." end
  return out
end

---------------------------------------------------------------------------
-- The finish-first hint
---------------------------------------------------------------------------
-- Is there a reason this ready quest must not be second-guessed? -> a short reason or nil.
local function protected(r, curStep)
  if J.IsClassQuest and J:IsClassQuest(r.title, r.qid) then return "class quest" end
  if J.Dependents and #J:Dependents(r.qid) > 0 then
    for _, d in ipairs(J:Dependents(r.qid)) do
      if J.logByID and J.logByID[d] then return "unlocks a quest you have" end
    end
    return "unlocks a follow-up"
  end
  if curStep and curStep.type == "turnin" and J.StepQuestID and J:StepQuestID(curStep) == r.qid then return "the route hands it in next" end
  return nil
end

-- Open quests close by whose reward could drop once you level (their level is at or below yours). Never abandoned, held
-- or skipped quests, and never anything that is not in the log.
local function openNearby(s)
  local out, seen = {}, {}
  if not (J.HereNow and J.logByID) then return out end
  for _, g in ipairs(J:HereNow(H.NEAR_YD) or {}) do
    for _, it in ipairs(g.items or {}) do
      local q = J.logByID[it.qid]
      if q and not q.complete and not seen[it.qid] and not it.done then
        seen[it.qid] = true
        local lv = U.ReadableNum(q.level)
        local skipped = J.IsQuestSkipped and J:IsQuestSkipped(it.qid, q.title)
        if lv and s.level and lv <= s.level and not skipped then out[#out + 1] = { qid = it.qid, title = q.title or ("Quest " .. it.qid), level = lv } end
      end
    end
  end
  table.sort(out, function(a, b) return (a.title or "") < (b.title or "") end)
  return out
end

-- -> { text, why, quests } or nil.
function H.FinishFirst()
  local s, qx = H.Snap()
  if not s or not s.levelUpFree or s.free < 1 then return nil end
  local cur = J.Mode and J:Mode() == "guide" and J.Current and J:Current() or nil
  for _, r in ipairs(s.rows) do
    if not r.excluded and protected(r, cur) then return nil end
  end
  local near = openNearby(s)
  if #near < 2 then return nil end
  local names = {}
  for i = 1, math.min(3, #near) do names[#names + 1] = near[i].title end
  return {
    quests = near,
    text = string.format("%d open quests nearby: %s%s", #near, table.concat(names, ", "), #near > 3 and (" and " .. (#near - 3) .. " more") or ""),
    why = "Optional: finishing them before you hand in may keep their full XP, since rewards can drop once you level (estimate). Your route is unchanged.",
  }
end

-- The same sentence for text surfaces that have one line ("Optional: ...").
function H.FinishFirstShort()
  local f = H.FinishFirst()
  if not f then return nil end
  return "Optional: " .. #f.quests .. " open quests nearby could be finished before you hand in (their XP can drop once you level)."
end

-- One quest's reward for a tracker block: "est. +1,300 XP" or nil.
function H.BlockText(qid)
  if not J:XPHintsOn() then return nil end
  local qx = SC.Essentials.QuestXP
  local s = qx:Snapshot()
  if not (s and s.mode == "ok") then return nil end
  for _, r in ipairs(s.rows) do
    if r.qid == qid then
      if r.xp == nil or r.xp <= 0 or r.excluded then return nil end
      return "est. " .. qx.XPText(r.xp) .. " XP"
    end
  end
  return nil
end

-- What the step card draws: the quiet line (nil when nothing meaningful).
function H.CardLine(short) return (H.Line(short)) end

SC:Listen("SC_QUESTXP_UPDATE", function() if J.RefreshXPLine then J:RefreshXPLine() end end)
SC:Listen("SC_SETTINGS_CHANGED", function(k) if k == "journeyXPHints" and J.RefreshXPLine then J:RefreshXPLine() end end)
