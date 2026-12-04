-- One model of a quest for the whole of Journey (window, step card, map):
-- its facts with where each came from, its availability for you now, and
-- whether it suits you or your party, with the reasons. Nothing here is
-- invented: a fact the data doesn't hold is nil and shown as unknown.
--
-- Data: J.questLevel and J.prereq (QuestInfo.lua), J.facts (QuestFacts.lua),
-- J.areas (QuestAreas.lua, the map slice), all built from Polestar
-- forever-db; your quest log; your party as the client reports it.

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey

J.facts = J.facts or {}
J.areas = J.areas or {}

local TYPES = { [1] = "group", [41] = "pvp", [62] = "raid", [81] = "dungeon", [84] = "escort", [82] = "event" }
J.RANK = { [1] = "elite", [2] = "rare elite", [3] = "boss", [4] = "rare" }

-- Where the facts come from, in words for tooltips.
J.SOURCE = {
  data = "Quest data (Polestar forever-db)",
  records = "Classic-era server records via forever-db; not yet checked on Forever",
  log = "Your quest log",
  rule = "H3z0 UI's level rule",
}

---------------------------------------------------------------------------
-- Facts
---------------------------------------------------------------------------
local cache = {}
-- -> { id, level, minLevel, type, elite = { name, minLevel, maxLevel, rank }
--      or nil, objectives = { { kind, count, name, minLevel, maxLevel, rank } },
--      prereq, prereqSource, hasArea, known }
function J:Facts(qid)
  qid = tonumber(qid)
  if not qid then return nil end
  if cache[qid] then return cache[qid] end
  local lv, f = J.questLevel[qid], J.facts[qid]
  local out = { id = qid, level = lv and lv[1] ~= 0 and lv[1] or nil, minLevel = lv and lv[2] ~= 0 and lv[2] or nil,
    type = f and TYPES[f.t] or nil, objectives = {}, prereq = J.prereq[qid], prereqSource = J:PrereqSource(qid),
    hasArea = J.areas[qid] ~= nil, known = lv ~= nil or f ~= nil }
  for _, o in ipairs((f and f.o) or {}) do
    local ob = { kind = o[1], count = o[2], name = o[3] or nil, minLevel = o[4], maxLevel = o[5], rank = o[6] or 0 }
    table.insert(out.objectives, ob)
    -- The toughest elite among the objective's creatures.
    -- Talking to an elite isn't fighting one.
    if ob.kind ~= "talk" and (ob.rank == 1 or ob.rank == 2 or ob.rank == 3) and (not out.elite or (ob.maxLevel or 0) > (out.elite.maxLevel or 0)) then out.elite = ob end
  end
  cache[qid] = out
  return out
end

---------------------------------------------------------------------------
-- Availability: one state per quest, for you, now
---------------------------------------------------------------------------
-- key -> label, colour (kit token), glyph. Kept in one place so the window,
-- the step card and the map draw a state the same way.
J.STATES = {
  ready     = { "Ready to hand in", "brass", "I_check" },
  active    = { "In progress", "pos", "I_ring" },
  available = { "Available now", "blue", "I_dot" },
  later     = { "Better later", "cau", "I_dot" },
  level     = { "Needs a higher level", "tx3", "I_lock" },
  prereq    = { "After another quest", "tx3", "I_lock" },
  blocked   = { "Blocked", "neg", "I_dash" },
  skipped   = { "Skipped", "tx3", "I_dash" },
  grey      = { "Low level", "tx3", "I_dot" },
  done      = { "Done", "tx3", "I_check" },
  unknown   = { "Not in quest data", "tx3", "I_info" },
}
J.LATER_GAP = 5   -- quest level this far above yours: shown as better later

-- -> key, reason (a sentence), source key
function J:Availability(qid)
  local st = J:QuestStatus(qid)
  local f = J:Facts(qid) or {}
  local me = UnitLevel("player") or 1
  if st == "completed" then return "done", "Turned in.", "log" end
  if st == "active" then
    local q = J.logByID[qid]
    if q and q.complete then return "ready", "Objectives complete: hand it in.", "log" end
    return "active", "In your quest log.", "log"
  end
  if st == "skipped" then return "skipped", "You skipped this quest.", "log" end
  if st == "blocked" then return "blocked", "A quest it needs was skipped.", "data" end
  if st == "unavailable" then return "level", "Available from level " .. tostring(f.minLevel) .. ".", "data" end
  if st == "unknown" then return "unknown", "H3z0 UI's quest data doesn't list it; level and prerequisites unknown.", "data" end
  if J:PrereqMet(qid) == false then
    local p = f.prereq and ((f.prereq.all and f.prereq.all[1]) or (f.prereq.any and f.prereq.any[1]))
    local t = p and SC.cdb.titles and SC.cdb.titles[p]
    return "prereq", "Needs " .. (t and ('"' .. t .. '"') or "an earlier quest") .. " first.", "data"
  end
  if f.level and f.level + J.GREY_GAP <= me then return "grey", "Quest level " .. f.level .. ": little experience at your level.", "rule" end
  if f.level and f.level - me >= J.LATER_GAP then return "later", "Quest level " .. f.level .. ", you're " .. me .. ".", "rule" end
  return "available", f.level and ("Quest level " .. f.level .. ".") or "Available.", "data"
end

---------------------------------------------------------------------------
-- Your party: what's confirmed, what's chosen, what's unknown
---------------------------------------------------------------------------
-- Heals by class, to say whether someone can heal (only counted when the
-- player knows the spell: confirmed for you; unknown for others).
local HEALS = { SHAMAN = "Healing Wave", PRIEST = "Lesser Heal", DRUID = "Healing Touch", PALADIN = "Holy Light" }

local function know(spell) return spell and SC.ClassInfo and SC.ClassInfo:Knows(spell) and true or false end

local partyCache
-- -> { size, members = { { name, level, class, className, me, role, roleSource,
--      heal, interrupt, dispel } } }. Capability values: true / false
--      (confirmed for you), or nil (unknown: other players). Read out of
--      combat; in combat the last reading is kept.
function J:Party()
  if partyCache and InCombatLockdown and InCombatLockdown() then return partyCache end
  local CI = SC.ClassInfo
  local p = SC.player or {}
  local role, roleSource
  if CI then role, roleSource = CI:Role() end
  local me = { name = p.name, level = UnitLevel("player"), class = p.class, className = p.className, me = true,
    role = role, roleSource = roleSource }
  me.heal = know(HEALS[p.class or ""])
  local ints = CI and CI:Interrupts() or {}
  me.interrupt = false
  for _, a in ipairs(ints) do if a.state == "known" then me.interrupt = a.spell end end
  local members = { me }
  local n = U.Num(U.Safe(GetNumGroupMembers)) or 0
  for i = 1, math.max(0, math.min(n, 5) - 1) do
    local unit = "party" .. i
    local name = U.Safe(UnitName, unit)
    if type(name) == "string" then
      local className, class = U.Safe(UnitClass, unit)
      local lvl = U.Num(U.Safe(UnitLevel, unit))
      table.insert(members, { name = name, level = lvl, class = type(class) == "string" and class or nil,
        className = type(className) == "string" and className or nil, roleSource = "unknown" })
    end
  end
  -- A Stormcall duo partner who isn't in your party yet still counts as
  -- the second player (their level comes from the duo link).
  local partner = J.partner
  if #members == 1 and type(partner) == "table" and partner.name then
    table.insert(members, { name = partner.name, level = tonumber(partner.level), roleSource = "unknown", duo = true })
  end
  partyCache = { size = #members, members = members }
  return partyCache
end
SC:On("GROUP_ROSTER_UPDATE", function() partyCache = nil end)
SC:On("PLAYER_LEVEL_UP", function() partyCache = nil end)
SC:Listen("SC_ROLE_CHANGED", function() partyCache = nil end)
SC:Listen("SC_PARTNER_UPDATE", function() partyCache = nil end)

---------------------------------------------------------------------------
-- Suitability: solo, duo or group, with the reasons
---------------------------------------------------------------------------
-- Only for quests where it matters: flagged as group quests, with elite
-- creatures, or well above your level. A level rule over recorded facts,
-- never a score: the label says what the facts suggest, the reasons say
-- which facts, and the confidence says how far to trust them. A quest's
-- group flag carries no size and is never treated as a requirement.
J.FITS = {
  solo_ok = { "Solo: worth trying", "pos" },
  solo_hard = { "Solo: challenging", "cau" },
  duo_ok = { "Duo: looks manageable", "pos" },
  duo_hard = { "Duo: challenging", "cau" },
  group = { "Group recommended", "cau" },
  later = { "Level up first", "neg" },
  unknown = { "Not enough information", "tx3" },
}

-- -> key, reasons (array of sentences), confidence (sentence); nil when
--    the quest is ordinary for you.
function J:Suitability(qid)
  local f = J:Facts(qid)
  if not f or not f.known then return "unknown", { "This quest isn't in H3z0 UI's quest data." }, "No data." end
  local party = J:Party()
  local low = math.huge
  for _, m in ipairs(party.members) do if m.level and m.level < low then low = m.level end end
  if low == math.huge then low = UnitLevel("player") or 1 end
  local size = party.size
  local why = {}
  local elite = f.elite
  local hard = f.type == "group" or elite ~= nil
  if f.type == "group" then table.insert(why, "Flagged as a group quest in the quest data (no group size is given).") end
  if elite then
    local lv = elite.minLevel == elite.maxLevel and tostring(elite.maxLevel) or (tostring(elite.minLevel) .. "-" .. tostring(elite.maxLevel))
    local rank = J.RANK[elite.rank] or "elite"
    if elite.kind == "item" then
      -- An item objective: the creatures that drop it are the elite ones.
      table.insert(why, string.format("%s drops from %s creatures, level %s.", elite.name or "The item", rank, lv))
    else
      table.insert(why, string.format("%s is %s, level %s.", elite.name or "Its target", rank, lv))
    end
  end
  if not hard then
    if f.level and f.level - low >= J.LATER_GAP then
      table.insert(why, string.format("Quest level %d; %s %d.", f.level, size > 1 and "your party's lowest level is" or "you're", low))
      return "later", why, "Level rule only."
    end
    return nil
  end
  local top = (elite and elite.maxLevel) or f.level or low
  local gap = low - top   -- positive: you're above the elite
  table.insert(why, size == 1 and string.format("You're solo at level %d.", low) or string.format("Party of %d, lowest level %d.", size, low))
  local healer, kick = false, false
  for _, m in ipairs(party.members) do if m.heal then healer = true end if m.interrupt then kick = true end end
  if healer then table.insert(why, "Someone in your party can heal (confirmed for you).") end
  local key
  if size == 1 then key = gap >= 3 and "solo_ok" or (gap >= 0 and "solo_hard" or "later")
  elseif size == 2 then key = gap >= 1 and "duo_ok" or (gap >= -1 and "duo_hard" or "later")
  else key = gap >= -2 and "group" or "later" end
  if key == "later" then table.insert(why, "The toughest enemy is above your level.") end
  local conf = "From recorded levels and elite status (Classic-era records); no quest-specific research yet."
  if f.type == "group" and not elite then conf = "From the group flag and quest level only; the quest data names no elite." end
  return key, why, conf, kick
end

---------------------------------------------------------------------------
-- Here now: objectives you can progress near you, grouped by area
---------------------------------------------------------------------------
-- Each active quest's objective areas (map slice) near the player, merged
-- where they overlap. Without area data, active quests in your zone.
-- -> { { x, y, map, items = { { qid, title, text, have, need, done } } } }
-- The log's objectives for one data objective, matched by its name (the
-- log says "Mottled Boar slain: 3/10"); all of them if the name is unknown
-- or doesn't appear.
local function objectiveItems(q, name)
  local items, pick = {}, nil
  if name then
    local n = name:lower()
    for i, ob in ipairs(q.objectives or {}) do
      if type(ob.text) == "string" and ob.text:lower():find(n, 1, true) then pick = i end
    end
  end
  for i, ob in ipairs(q.objectives or {}) do
    if not pick or pick == i then
      table.insert(items, { qid = q.questID, title = q.title, text = ob.text, have = U.Num(ob.numFulfilled), need = U.Num(ob.numRequired), done = ob.finished and true or false })
    end
  end
  return items
end

-- Doing quests together: the quests your route will have you pick up soon whose
-- targets are in the same place as a quest you are already working on. Taking
-- them now saves the second trip. -> { { qid, title, index, with = the quest
-- they share a place with, giver = { map, x, y } or nil } } in route order.
-- Only the recorded spawn areas say where targets are, so a quest with none
-- is never suggested; and only quests you are high enough for.
local TOGETHER = 0.04      -- map units (about 150 yards): "the same place"
local function centroids(a)
  local list = {}
  for _, area in ipairs(a) do
    local sx, sy, n = 0, 0, 0
    for i = 1, #area, 2 do sx = sx + area[i]; sy = sy + area[i + 1]; n = n + 1 end
    if n > 0 then list[#list + 1] = { x = sx / n / 100, y = sy / n / 100 } end
  end
  return list
end
function J:DoTogether(maxAhead)
  local out = {}
  local g = J:Active()
  if not g or J:Mode() ~= "guide" then return out end
  local ptr = J:Pointer(g) or 1
  local mine = {}
  for qid, q in pairs(J.logByID) do
    local a = not q.complete and J.areas[qid]
    if a then for _, c in ipairs(centroids(a)) do mine[#mine + 1] = { map = a.map, x = c.x, y = c.y, title = q.title } end end
  end
  if #mine == 0 then return out end
  local lvl = UnitLevel("player") or 1
  local seen = {}
  local last = math.min(#g.steps, ptr + (maxAhead or 40))
  for i = ptr, last do
    local s = g.steps[i]
    if s and s.type == "accept" and J:Applies(s) and not J:StepDone(g, i) then
      local qid = J:StepID(s)
      local a = qid and J.areas[qid]
      if a and not seen[qid] and not J.logByID[qid] then
        local f = J:Facts(qid)
        if not f.minLevel or f.minLevel <= lvl then
          local best
          for _, c in ipairs(centroids(a)) do
            for _, m in ipairs(mine) do
              if m.map == a.map then
                local d = math.sqrt((m.x - c.x) ^ 2 + (m.y - c.y) ^ 2)
                if d <= TOGETHER and (not best or d < best.d) then best = { d = d, with = m.title } end
              end
            end
          end
          if best then
            seen[qid] = true
            local giver
            if s.x and s.y then giver = { map = U.MapByName(s.mapid or s.map or s.zone or a.map), x = s.x, y = s.y } end
            out[#out + 1] = { qid = qid, title = s.quest, index = i, with = best.with, giver = giver }
          end
        end
      end
    end
  end
  return out
end

function J:HereNow(maxDist)
  maxDist = maxDist or 400
  local groups = {}
  local pm, px, py = U.PlayerPos()
  local zone = pm and U.MapName(pm)
  for qid, q in pairs(J.logByID) do
    if not q.complete then
      local a = J.areas[qid]
      if a and zone and a.map == zone and px then
        for _, area in ipairs(a) do
          local sx, sy, n = 0, 0, 0
          for i = 1, #area, 2 do sx = sx + area[i]; sy = sy + area[i + 1]; n = n + 1 end
          if n > 0 then
            local cx, cy = sx / n / 100, sy / n / 100
            local d = U.DistanceTo(pm, cx, cy)
            if d and d <= maxDist then
              -- Merge with a group whose centre is within 120 yards.
              local into
              for _, g in ipairs(groups) do
                if math.sqrt((g.x - cx) ^ 2 + (g.y - cy) ^ 2) < 0.03 then into = g break end
              end
              if not into then into = { x = cx, y = cy, map = pm, dist = d, items = {}, seen = {} }; table.insert(groups, into) end
              if not into.seen[qid .. ":" .. area.o] then
                into.seen[qid .. ":" .. area.o] = true
                local ob = J:Facts(qid).objectives[area.o]
                for _, it in ipairs(objectiveItems(q, ob and ob.name)) do table.insert(into.items, it) end
              end
              into.dist = math.min(into.dist, d)
            end
          end
        end
      end
    end
  end
  table.sort(groups, function(a, b) return a.dist < b.dist end)
  return groups
end
