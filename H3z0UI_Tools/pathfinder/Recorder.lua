-- Quest explorer and route recorder.
--
-- The explorer always runs: every quest you see is stored account-wide
-- with its giver, turn-in NPC and exact coordinates. Guides use this data
-- before their own approximate coordinates, so accuracy improves as you play.
--
-- The recorder is optional: it writes your route as a guide you can replay
-- on alts or share with friends.

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey
local F = SC.GuideFormat

local R = {}
SC.Recorder = R

local function here()
  local m, x, y = U.PlayerPos()
  if not m then return nil end
  return { m = m, x = tonumber(string.format("%.4f", x)), y = tonumber(string.format("%.4f", y)), z = U.MapName(m) }
end

local function npcName()
  return U.Safe(UnitName, "npc") or U.Safe(UnitName, "target")
end

local function entry(qid, title)
  if not qid or qid == 0 then return nil end
  local ex = SC.db.explorer.quests
  ex[qid] = ex[qid] or { seen = time(), f = SC.player.faction, r = SC.player.race }
  local e = ex[qid]
  if title then e.t = title end
  return e
end

local function trail(step)
  if not SC.cdb.recording then return end
  step.t = time()
  step.lvl = UnitLevel("player")
  table.insert(SC.cdb.trail, step)
  SC:Fire("SC_RECORDER_UPDATE")
end

SC:On("QUEST_DETAIL", function()
  local qid = U.Safe(GetQuestID)
  local e = entry(qid, U.Safe(GetTitleText))
  if not e then return end
  local pos = here()
  if pos and not e.g then e.g = pos end
  if pos then e.g.npc = npcName() end
  e.obj = U.Safe(GetObjectiveText) or e.obj
  e.minLvl = e.minLvl or UnitLevel("player")
end)

local function recordEnder()
  local qid = U.Safe(GetQuestID)
  local e = entry(qid, U.Safe(GetTitleText))
  if not e then return end
  local pos = here()
  if pos then
    e.e = pos
    e.e.npc = npcName()
  end
end
SC:On("QUEST_PROGRESS", recordEnder)
SC:On("QUEST_COMPLETE", recordEnder)

SC:On("QUEST_ACCEPTED", function(_, a, b)
  local qid = b or a
  C_Timer.After(0.3, function()
    local title = SC.cdb.titles[qid] or (C_QuestLog and U.Safe(C_QuestLog.GetTitleForQuestID, qid))
    entry(qid, title)
    local pos = here()
    trail({ type = "accept", quest = title, qid = qid, npc = npcName(), map = pos and pos.z, x = pos and pos.x, y = pos and pos.y })
  end)
end)

SC:On("QUEST_TURNED_IN", function(_, qid, xp, money)
  local title = SC.cdb.titles[qid]
  local e = entry(qid, title)
  if e then
    e.xp = U.Num(xp) or e.xp
    e.money = U.Num(money) or e.money
  end
  local pos = here()
  trail({ type = "turnin", quest = title, qid = qid, npc = e and e.e and e.e.npc, map = pos and pos.z, x = pos and pos.x, y = pos and pos.y })
end)

-- Objectives finished: record where.
local completeSeen = {}
SC:Listen("SC_JOURNEY_UPDATE", function()
  if not SC.cdb.recording then return end
  for qid, q in pairs(J.logByID) do
    if q.complete and not completeSeen[qid] then
      completeSeen[qid] = true
      local pos = here()
      trail({ type = "complete", quest = q.title, qid = qid, map = pos and pos.z, x = pos and pos.x, y = pos and pos.y })
    end
  end
end)

SC:On("PLAYER_LEVEL_UP", function(_, level) trail({ type = "level", level = level }) end)
SC:On("HEARTHSTONE_BOUND", function() trail({ type = "home", text = GetBindLocation and GetBindLocation() }) end)
SC:Listen("SC_TRAINER_CLOSED", function() trail({ type = "train", text = "Train at your class trainer" }) end)
SC:On("TAXIMAP_CLOSED", function()
  C_Timer.After(1.5, function()
    if UnitOnTaxi("player") then trail({ type = "fly", text = "next flight point" }) end
  end)
end)
SC:On("ZONE_CHANGED_NEW_AREA", function()
  local m = U.PlayerMap()
  if m then trail({ type = "zone", text = U.MapName(m) }) end
end)

---------------------------------------------------------------------------
-- Export / import
---------------------------------------------------------------------------
function R:Start()
  SC.cdb.recording = true
  SC:Print("Recorder on. Your route is being written as a guide. /h3z0ui record again to stop.")
  SC:Fire("SC_RECORDER_UPDATE")
end

function R:Stop()
  SC.cdb.recording = false
  SC:Print("Recorder off. " .. #SC.cdb.trail .. " steps recorded. /h3z0ui export to save it as a guide.")
  SC:Fire("SC_RECORDER_UPDATE")
end

function R:Toggle() if SC.cdb.recording then R:Stop() else R:Start() end end

function R:Clear()
  wipe(SC.cdb.trail)
  SC:Fire("SC_RECORDER_UPDATE")
end

local function bracketFor(lvl)
  if lvl >= 60 then return "60" end
  local lo = math.floor(lvl / 10) * 10
  if lo == 0 then return "1-10" end
  return lo .. "-" .. (lo + 10)
end

-- Turn the trail into a guide. Consecutive zone markers collapse; zone
-- changes become goto notes so the replay reads naturally.
function R:BuildGuide(title)
  local steps = {}
  local lo, hi = 999, 0
  local lastZone
  for _, t in ipairs(SC.cdb.trail) do
    if t.lvl then lo = math.min(lo, t.lvl); hi = math.max(hi, t.lvl) end
    if t.type == "zone" then
      if t.text ~= lastZone then
        lastZone = t.text
        table.insert(steps, { type = "note", text = "Travel to " .. tostring(t.text) })
      end
    else
      local s = U.Copy(t)
      s.t, s.lvl = nil, nil
      if s.x then s.x = s.x * 100; s.y = s.y * 100 end
      table.insert(steps, s)
    end
  end
  if lo == 999 then lo = UnitLevel("player") end
  if hi == 0 then hi = lo end
  local id = "REC_" .. SC.player.name .. "_" .. lo .. "_" .. hi .. "_" .. date("%m%d%H%M")
  return {
    id = id,
    title = title or ("Recorded: " .. SC.player.name .. " " .. lo .. "–" .. hi),
    bracket = bracketFor(lo),
    faction = SC.player.faction,
    levels = lo .. "-" .. math.max(hi, lo + 1),
    author = SC.player.name,
    confidence = "recorded",
    steps = steps,
  }
end

function R:ExportText()
  return F.Serialize(R:BuildGuide())
end

-- Save the recorded route as a playable custom guide.
function R:SaveAsGuide()
  local g = R:BuildGuide()
  local text = F.Serialize(g)
  SC.db.customGuides[g.id] = text
  J:RegisterText(text, "custom")
  SC:Print("Saved " .. g.title .. " to your guides (" .. #g.steps .. " steps). All your characters can load it.")
  return g.id
end

function R:Import(text)
  local guides = J:RegisterText(text or "", "custom")
  for _, g in ipairs(guides) do SC.db.customGuides[g.id] = F.Serialize(g) end
  SC:Print("Imported " .. #guides .. " guide(s).")
  return #guides
end

function R:DeleteCustom(id)
  SC.db.customGuides[id] = nil
  J.guides[id] = nil
  for i, g in ipairs(J.list) do if g.id == id then table.remove(J.list, i) break end end
end

SC:RegisterSlash("record", "start or stop the route recorder", function() R:Toggle() end)
SC:RegisterSlash("export", "show your recorded route as guide text", function() SC:Fire("SC_SHOW_EXPORT") end)
SC:RegisterSlash("import", "paste guide text to import", function() SC:Fire("SC_SHOW_IMPORT") end)
