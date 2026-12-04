---------------------------------------------------------------------------
-- Where a quest you picked is, on WoW: Forever (the game gives quests there no map points): from the quest data addon
-- (H3z0UI_QuestData, loaded the first time it is needed).
--   ready to hand in -> the NPC or object that takes it
--   otherwise        -> the nearest place of an objective still open: the mob to kill, the mobs that drop the item (or the
--                       object it comes from, or a vendor), the object to use, the NPC to talk to, the spot to reach
--   no objectives    -> the one who takes it
-- U.QuestDBLocation(qid) -> map, x, y (0-1, the live map), "db" (U.QuestLocationAny asks it after the game).
---------------------------------------------------------------------------
local SC = H3z0UI_SB
local U = SC.U

local ADDON = "H3z0UI_QuestData"
local isForever = type(GetBuildInfo) == "function" and tostring((GetBuildInfo())):match("^1%.60%.") ~= nil

local tried
local function DB()
  local Q = H3z0UI_QuestDB
  if Q and Q.ready then return Q end
  if tried or not isForever then return nil end
  tried = true
  local load = (C_AddOns and C_AddOns.LoadAddOn) or LoadAddOn
  if load then pcall(load, ADDON) end
  Q = H3z0UI_QuestDB
  return Q and Q.ready and Q or nil
end
U.QuestDB = DB

-- the quest as the log has it: complete?, and each objective's finished flag (by position)
local function logState(qid)
  local q = SC.Journey and SC.Journey.logByID and SC.Journey.logByID[qid]
  local complete, done = false, {}
  if q then
    complete = q.complete and true or false
    for i, o in ipairs(q.objectives or {}) do done[i] = o.finished and true or false end
  elseif C_QuestLog and C_QuestLog.IsComplete then
    complete = U.Safe(C_QuestLog.IsComplete, qid) and true or false
  end
  if not complete and C_QuestLog and C_QuestLog.GetQuestObjectives then
    local objs = U.Safe(C_QuestLog.GetQuestObjectives, qid)
    if type(objs) == "table" then for i, o in ipairs(objs) do if done[i] == nil then done[i] = o.finished and true or false end end end
  end
  return complete, done
end

-- the nearest of a list of refs' spawn spots (on your continent); also every spot when none can be measured
local function nearest(Q, refs, best)
  best = best or {}
  for _, ref in ipairs(refs) do
    Q.EachSpawn(ref, function(map, era, x, y)
      if not (map and x and y) then return end
      local lx, ly
      if era then lx, ly = U.EraToLive(map, x, y) else lx, ly = x / 100, y / 100 end
      if not lx then return end
      local d = U.DistanceTo(map, lx, ly)
      if d and (not best.d or d < best.d) then
        best.d, best.map, best.x, best.y = d, map, lx, ly
      elseif not best.map then
        best.map, best.x, best.y = map, lx, ly          -- something to show on the map when nothing can be measured
      end
    end)
  end
  return best
end

-- the places an objective is done at
local function objectiveRefs(Q, o)
  if o.kind == "kill" or o.kind == "talk" then return o.id and { o.id } or {} end
  if o.kind == "object" then return o.id and { -o.id } or {} end
  if o.kind == "item" and o.id then
    local drops, objects, vendors = Q.ItemSources(o.id)
    local out = {}
    for i = 1, math.min(6, drops and #drops or 0) do out[#out + 1] = drops[i] end
    for _, r in ipairs(objects or {}) do out[#out + 1] = r end
    if #out == 0 then for _, r in ipairs(vendors or {}) do out[#out + 1] = r end end
    return out
  end
  return {}
end

function U.QuestDBLocation(qid, want)
  qid = U.Num(qid)
  if not qid then return nil end
  local Q = DB()
  if not Q then return nil end
  local q = Q.Quest(qid)
  if not q then return nil end
  -- want = "start": who gives it (an accept step of a guide that has no place for it)
  if want == "start" then
    local best = nearest(Q, q.start)
    if best.map then return best.map, best.x, best.y, "db" end
    return nil
  end
  local complete, done = logState(qid)
  if not complete and #q.objectives > 0 then
    local best = {}
    for i, o in ipairs(q.objectives) do
      if not done[i] then
        if o.kind == "event" and o.map and o.x then
          local lx, ly
          if o.era then lx, ly = U.EraToLive(o.map, o.x, o.y) else lx, ly = o.x / 100, o.y / 100 end
          local d = lx and U.DistanceTo(o.map, lx, ly)
          if lx and (not best.map or (d and (not best.d or d < best.d))) then best.d, best.map, best.x, best.y = d, o.map, lx, ly end
        else
          nearest(Q, objectiveRefs(Q, o), best)
        end
      end
    end
    if best.map then return best.map, best.x, best.y, "db" end
  end
  local best = nearest(Q, q.finish)
  if best.map then return best.map, best.x, best.y, "db" end
  return nil
end
