if H3z0UI_SB.libs["Util"] then return end
H3z0UI_SB.libs["Util"] = true
-- Shared helpers: money, maps, positions, quest log, items.
-- Every call into the client goes through pcall so a renamed or
-- restricted API degrades one feature instead of the whole addon.

local SC = H3z0UI_SB
local U = {}
SC.U = U

local function passResults(ok, ...)
  if ok then return ... end
  return nil
end

function U.Safe(fn, ...)
  if type(fn) ~= "function" then return nil end
  return passResults(pcall(fn, ...))
end

-- Secret values (Midnight-era restriction) cannot be compared or used in
-- arithmetic. Treat them as unknown.
function U.IsSecret(v)
  if issecretvalue then
    local ok, secret = pcall(issecretvalue, v)
    return ok and secret
  end
  return false
end

function U.Num(v)
  if v == nil or U.IsSecret(v) or type(v) ~= "number" then return nil end
  return v
end

---------------------------------------------------------------------------
-- Money
---------------------------------------------------------------------------
function U.Money(copper, short)
  copper = U.Num(copper) or 0
  local neg = copper < 0
  copper = math.abs(math.floor(copper))
  local g = math.floor(copper / 10000)
  local s = math.floor((copper % 10000) / 100)
  local c = copper % 100
  local out = {}
  if g > 0 then table.insert(out, "|cffe6b95e" .. g .. "g|r") end
  if s > 0 or (g > 0 and not short) then table.insert(out, "|cffc7ced8" .. s .. "s|r") end
  if (not short or g == 0) and (c > 0 or (#out == 0)) then table.insert(out, "|cffd08c5a" .. c .. "c|r") end
  return (neg and "-" or "") .. table.concat(out, " ")
end

-- Money as the game writes it: the number, then the gold, silver or copper
-- coin picture (so "4" and a silver coin, not an ambiguous "4s").
local COIN = { g = "Interface\\MoneyFrame\\UI-GoldIcon", s = "Interface\\MoneyFrame\\UI-SilverIcon", c = "Interface\\MoneyFrame\\UI-CopperIcon" }
local function coin(n, kind, size) return "|cffe8ecf2" .. n .. "|r|T" .. COIN[kind] .. ":" .. size .. ":" .. size .. ":2:0|t" end
function U.MoneyIcons(copper, short, size)
  size = size or 12
  copper = U.Num(copper) or 0
  local neg = copper < 0
  copper = math.abs(math.floor(copper))
  local g = math.floor(copper / 10000)
  local s = math.floor((copper % 10000) / 100)
  local c = copper % 100
  local out = {}
  if g > 0 then table.insert(out, coin(g, "g", size)) end
  if s > 0 or (g > 0 and not short) then table.insert(out, coin(s, "s", size)) end
  if (not short or g == 0) and (c > 0 or #out == 0) then table.insert(out, coin(c, "c", size)) end
  return (neg and "-" or "") .. table.concat(out, " ")
end

function U.Duration(sec)
  sec = U.Num(sec) or 0
  if sec <= 0 then return "now" end
  local d = math.floor(sec / 86400)
  local h = math.floor((sec % 86400) / 3600)
  local m = math.floor((sec % 3600) / 60)
  if d > 0 then return d .. "d " .. h .. "h" end
  if h > 0 then return h .. "h " .. m .. "m" end
  return m .. "m"
end

function U.Ago(t)
  if not t then return "never" end
  if time() - t < 60 then return "just now" end
  return U.Duration(time() - t) .. " ago"
end

---------------------------------------------------------------------------
-- Maps
---------------------------------------------------------------------------
local mapIndex       -- lower-case name -> { mapID, ... }

local function buildMapIndex()
  mapIndex = {}
  if not (C_Map and C_Map.GetMapInfo) then return end
  for id = 1, 3000 do
    local info = U.Safe(C_Map.GetMapInfo, id)
    if info and info.name and info.name ~= "" then
      local key = info.name:lower()
      mapIndex[key] = mapIndex[key] or {}
      -- Zones and cities first; dungeons and micro maps after.
      if info.mapType == 3 or info.mapType == 4 then
        table.insert(mapIndex[key], 1, id)
      else
        table.insert(mapIndex[key], id)
      end
    end
  end
end

function U.PlayerMap()
  if not C_Map then return nil end
  return U.Num(U.Safe(C_Map.GetBestMapForUnit, "player"))
end

function U.Continent(mapID, x, y)
  if not (mapID and C_Map and C_Map.GetWorldPosFromMapPos) then return nil end
  local cont, pos = U.Safe(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(x or 0.5, y or 0.5))
  return cont, pos
end

-- Resolve a zone name to a uiMapID. Forever may use different map IDs from
-- retail, so we look names up at runtime and prefer the player's continent.
function U.MapByName(name)
  if not name then return nil end
  if type(name) == "number" then return name end
  if not mapIndex then buildMapIndex() end
  local list = mapIndex[name:lower()]
  if not list or #list == 0 then return nil end
  if #list == 1 then return list[1] end
  local pm = U.PlayerMap()
  local pc = pm and U.Continent(pm)
  if pc then
    for _, id in ipairs(list) do
      if U.Continent(id) == pc then return id end
    end
  end
  return list[1]
end

function U.MapName(mapID)
  local info = mapID and U.Safe(C_Map.GetMapInfo, mapID)
  return info and info.name or "?"
end

-- Player position on their current map: mapID, x, y (0-1). Nil in places
-- where the client hides position (instances).
function U.PlayerPos()
  local mapID = U.PlayerMap()
  if not mapID then return nil end
  local pos = U.Safe(C_Map.GetPlayerMapPosition, mapID, "player")
  if not pos then return nil end
  local x, y = U.Safe(pos.GetXY, pos)
  x, y = U.Num(x), U.Num(y)
  if not x or (x == 0 and y == 0) then return nil end
  return mapID, x, y
end

-- World position in yards: north, west. Map x and y are fractions of a map
-- that is not square (and a cave or town map is a different map again), so
-- distances and angles are only ever worked out from these world yards.
function U.World(mapID, x, y)
  mapID, x, y = U.Num(mapID), U.Num(x), U.Num(y)
  if not (mapID and x and y) then return nil end
  local cont, pos = U.Continent(mapID, x, y)
  cont = U.Num(cont)
  if not cont or not pos then return nil end
  local wx, wy = U.Safe(pos.GetXY, pos)
  wx, wy = U.Num(wx), U.Num(wy)
  if not (wx and wy) then return nil end
  return cont, wx, wy
end

-- Yards and bearing (radians clockwise from north) from one map point to
-- another, through world positions. -> yards, bearing; or nil, nil, why:
-- "nomap" (a point has no world position), "continent" (another continent).
function U.Between(m1, x1, y1, m2, x2, y2)
  local c1, n1, w1 = U.World(m1, x1, y1)
  if not c1 then return nil, nil, "nomap" end
  local c2, n2, w2 = U.World(m2, x2, y2)
  if not c2 then return nil, nil, "nomap" end
  if c1 ~= c2 then return nil, nil, "continent" end
  local dn = n2 - n1      -- world x grows to the north
  local de = w1 - w2      -- world y grows to the west: west decreasing means east
  return math.sqrt(dn * dn + de * de), math.atan2(de, dn)
end

-- Distance in yards and bearing (radians clockwise from north) from the
-- player to a map point. Nil if on another continent or position hidden;
-- the third value says which: "hidden" (your position is not readable,
-- e.g. in an instance), "continent", or "nomap".
function U.DistanceTo(mapID, x, y)
  local pm, px, py = U.PlayerPos()
  if not pm then return nil, nil, "hidden" end
  if not mapID or not x then return nil, nil, "nomap" end
  local d, b, why = U.Between(pm, px, py, mapID, x, y)
  if why == "nomap" and not U.World(pm, px, py) then why = "hidden" end
  return d, b, why
end

function U.Facing()
  local f = U.Num(U.Safe(GetPlayerFacing))
  return f
end

-- Guide coords are written 0-100; the API uses 0-1.
function U.Norm(v)
  if not v then return nil end
  if v > 1 then return v / 100 end
  return v
end

function U.FormatCoords(x, y)
  if not x or not y then return "" end
  return string.format("%.1f, %.1f", x * 100, y * 100)
end

---------------------------------------------------------------------------
-- Quest log
---------------------------------------------------------------------------
-- Returns array of { questID, title, level, complete, failed, objectives }
function U.QuestLog()
  local out = {}
  if not (C_QuestLog and C_QuestLog.GetNumQuestLogEntries) then return out end
  local n = U.Safe(C_QuestLog.GetNumQuestLogEntries) or 0
  for i = 1, n do
    local info = U.Safe(C_QuestLog.GetInfo, i)
    if info and not info.isHeader and not info.isHidden and info.questID and info.questID > 0 then
      local qid = info.questID
      local q = {
        questID = qid,
        title = info.title,
        level = info.level,
        index = i,
        complete = U.Safe(C_QuestLog.IsComplete, qid) or false,
        failed = info.isFailed,
        objectives = U.Safe(C_QuestLog.GetQuestObjectives, qid) or {},
      }
      if U.Safe(C_QuestLog.ReadyForTurnIn, qid) then q.complete = true end
      table.insert(out, q)
    end
  end
  return out
end

function U.QuestLogByTitle()
  local map = {}
  for _, q in ipairs(U.QuestLog()) do
    if q.title then map[q.title:lower()] = q end
  end
  return map
end

function U.IsQuestDone(qid)
  if not qid or not C_QuestLog then return false end
  -- U.completedSet: the client's full completion history, when read (Resume.lua).
  if U.completedSet and U.completedSet[qid] then return true end
  return U.Safe(C_QuestLog.IsQuestFlaggedCompleted, qid) and true or false
end

-- Best known location for a quest in the log: next waypoint or POI.
-- Where the game itself points for a quest, in the order its own
-- navigation uses: the quest's next waypoint (the game's route: a cave
-- mouth, a zone exit, a boat), then the quest's map point (the objective
-- area; the hand-in once the quest is complete) on your map, on the maps
-- above it (a cave or town map lists nothing for the zone around it), and
-- on the quest's own map (so a quest in the next zone still gets a true
-- direction). -> mapID, x, y, how ("waypoint" | "poi"), or nil.
-- Secret or missing values count as nothing; none is compared.
-- A point in the game's older (Era) frame of a map (x, y in 0-100) -> the live map's x, y (0-1). Forever moved some zones, so the
-- point goes through its world position. U.EraFrames comes with the data that uses it (H3z0UI_Tools core\EraFrames.lua). Without a
-- frame, or a client that can't place it, the point is taken as it is.
function U.EraToLive(mapID, x, y)
  mapID, x, y = U.Num(mapID), U.Num(x), U.Num(y)
  if not (mapID and x and y) then return nil end
  local b = U.EraFrames and U.EraFrames[mapID]
  if b and C_Map and C_Map.GetMapPosFromWorldPos and CreateVector2D then
    local wx = b.top + (b.bottom - b.top) * y / 100
    local wy = b.left + (b.right - b.left) * x / 100
    local ok, m, pos = pcall(C_Map.GetMapPosFromWorldPos, b.c, CreateVector2D(wx, wy), mapID)
    if ok and pos and pos.GetXY then
      local lx, ly = pos:GetXY()
      lx, ly = U.Num(lx), U.Num(ly)
      if lx and ly and lx >= -0.5 and lx <= 1.5 and ly >= -0.5 and ly <= 1.5 then return lx, ly end
    end
  end
  return x / 100, y / 100
end

function U.QuestLocation(qid)
  qid = U.Num(qid)
  if not (qid and C_QuestLog) then return nil end
  local m, x, y = U.Safe(C_QuestLog.GetNextWaypoint, qid)
  m, x, y = U.Num(m), U.Num(x), U.Num(y)
  if m and x and y and m > 0 then return m, x, y, "waypoint" end
  if not C_QuestLog.GetQuestsOnMap then return nil end
  local tried = {}
  local function on(map)
    if not map or tried[map] then return nil end
    tried[map] = true
    local list = U.Safe(C_QuestLog.GetQuestsOnMap, map)
    if type(list) ~= "table" then return nil end
    for _, poi in ipairs(list) do
      if type(poi) == "table" and U.Num(poi.questID) == qid then
        local px, py = U.Num(poi.x), U.Num(poi.y)
        if px and py then return map, px, py end
      end
    end
    return nil
  end
  local map = U.PlayerMap()
  for _ = 1, 4 do
    if not map then break end
    local fm, fx, fy = on(map)
    if fm then return fm, fx, fy, "poi" end
    local info = C_Map and C_Map.GetMapInfo and U.Safe(C_Map.GetMapInfo, map)
    local parent = type(info) == "table" and U.Num(info.parentMapID) or nil
    local pinfo = parent and parent > 0 and U.Safe(C_Map.GetMapInfo, parent)
    local ptype = type(pinfo) == "table" and U.Num(pinfo.mapType) or nil
    if not (ptype and ptype >= 3) then break end      -- stop below the continent
    map = parent
  end
  local qm = GetQuestUiMapID and U.Num(U.Safe(GetQuestUiMapID, qid))
  if qm and qm > 0 then
    local fm, fx, fy = on(qm)
    if fm then return fm, fx, fy, "poi" end
  end
  return nil
end

-- The game's point for a quest, else the quest database's (U.QuestDBLocation, Pathfinder's quest data on WoW: Forever, where the game
-- gives quests no map points): your nearest objective, or the hand-in once it is ready. For quests you pick yourself, the tracker and
-- live mode; a guide step keeps its own place.
function U.QuestLocationAny(qid)
  local m, x, y, how = U.QuestLocation(qid)
  if m then return m, x, y, how end
  if U.QuestDBLocation then
    local ok, dm, dx, dy, dhow = pcall(U.QuestDBLocation, qid)
    if ok and dm then return dm, dx, dy, dhow or "db" end
  end
  return nil
end

function U.ObjectiveText(q)
  if not q or not q.objectives then return "" end
  for _, o in ipairs(q.objectives) do
    if not o.finished and o.text then return o.text end
  end
  if q.objectives[1] and q.objectives[1].text then return q.objectives[1].text end
  return ""
end

---------------------------------------------------------------------------
-- Items and bags
---------------------------------------------------------------------------
function U.ItemInfo(item)
  if not item then return nil end
  local getter = (C_Item and C_Item.GetItemInfo) or GetItemInfo
  local name, link, quality, ilvl, reqLevel, itype, subtype, stack, equipLoc, icon, sellPrice, classID, subclassID = U.Safe(getter, item)
  if not name then return nil end
  return {
    name = name, link = link, quality = quality, ilvl = ilvl, reqLevel = reqLevel,
    type = itype, subtype = subtype, equipLoc = equipLoc, icon = icon,
    sellPrice = sellPrice or 0, classID = classID, subclassID = subclassID,
  }
end

function U.ItemStats(link)
  local fn = (C_Item and C_Item.GetItemStats) or GetItemStats
  return link and U.Safe(fn, link) or {}
end

-- The bags you carry: backpack 0, bags 1-4 and, on clients that have one, the reagent bag (Forever: Enum.BagIndex.ReagentBag = 5;
-- herbs, ore and cloth often live there). Live report 2026-11-15: herbs in the reagent bag were missing from the Sell list.
local NUM_BAGS = NUM_BAG_SLOTS or 4
function U.BagIDs()
  local out = {}
  for b = 0, NUM_BAGS do out[#out + 1] = b end
  local BI = rawget(_G, "Enum") and Enum.BagIndex
  local reagent = (BI and BI.ReagentBag) or ((tonumber(rawget(_G, "NUM_TOTAL_EQUIPPED_BAG_SLOTS") or 0) or 0) > NUM_BAGS and NUM_BAGS + 1) or nil
  if reagent and reagent > NUM_BAGS then out[#out + 1] = reagent end
  return out
end
-- The bank's containers: Forever's character bank tabs (Enum.BagIndex.CharacterBankTab_1..), else the Classic bank (-1) and its bags.
-- (On Forever -1 is the keyring, not the bank.)
function U.BankBagIDs()
  local out = {}
  local BI = rawget(_G, "Enum") and Enum.BagIndex
  if BI and BI.CharacterBankTab_1 then
    for i = 1, 12 do local b = BI["CharacterBankTab_" .. i]; if b then out[#out + 1] = b end end
    return out
  end
  out[1] = BANK_CONTAINER or -1
  local first = NUM_BAGS + 1
  for b = first, first + (NUM_BANKBAGSLOTS or 7) - 1 do out[#out + 1] = b end
  return out
end
function U.IsBankBag(bag)
  for _, b in ipairs(U.BankBagIDs()) do if b == bag then return true end end
  return false
end

function U.ForEachBagItem(fn, includeBank)
  if not C_Container then return end
  local bags = U.BagIDs()
  if includeBank then for _, b in ipairs(U.BankBagIDs()) do bags[#bags + 1] = b end end
  for _, bag in ipairs(bags) do
    local n = U.Safe(C_Container.GetContainerNumSlots, bag) or 0
    for slot = 1, n do
      local info = U.Safe(C_Container.GetContainerItemInfo, bag, slot)
      if info and info.itemID then fn(bag, slot, info) end
    end
  end
end

function U.FreeBagSlots()
  if not C_Container then return 0 end
  local free = 0
  -- general bag space only: the reagent bag takes reagents alone, so its free slots are not room for loot
  for b = 0, NUM_BAGS do
    free = free + (U.Num(U.Safe(C_Container.GetContainerNumFreeSlots, b)) or 0)
  end
  return free
end

---------------------------------------------------------------------------
-- Spells
---------------------------------------------------------------------------
-- Resolve a spell by name (Forever spell IDs may differ from retail).
function U.SpellInfo(nameOrID)
  if not nameOrID then return nil end
  if C_Spell and C_Spell.GetSpellInfo then
    local info = U.Safe(C_Spell.GetSpellInfo, nameOrID)
    if info then return info end
  end
  if GetSpellInfo then
    local name, _, icon, _, _, _, spellID = U.Safe(GetSpellInfo, nameOrID)
    if name then return { name = name, iconID = icon, spellID = spellID } end
  end
  return nil
end

function U.IsSpellKnown(spellID)
  if not spellID then return false end
  if C_SpellBook and C_SpellBook.IsSpellKnown then
    local known = U.Safe(C_SpellBook.IsSpellKnown, spellID)
    if known ~= nil then return known end
  end
  if IsPlayerSpell then return U.Safe(IsPlayerSpell, spellID) or false end
  if IsSpellKnown then return U.Safe(IsSpellKnown, spellID) or false end
  return false
end

---------------------------------------------------------------------------
-- Misc
---------------------------------------------------------------------------
function U.ClassColor(class)
  local c = (C_ClassColor and U.Safe(C_ClassColor.GetClassColor, class)) or (RAID_CLASS_COLORS and RAID_CLASS_COLORS[class])
  if c then return c.r, c.g, c.b end
  return 0.8, 0.8, 0.8
end

function U.Copy(t)
  if type(t) ~= "table" then return t end
  local o = {}
  for k, v in pairs(t) do o[k] = U.Copy(v) end
  return o
end

function U.Count(t)
  local n = 0
  for _ in pairs(t or {}) do n = n + 1 end
  return n
end

function U.XPPercent()
  local cur, max = U.Num(UnitXP("player")), U.Num(UnitXPMax("player"))
  if not cur or not max or max == 0 then return 0 end
  return cur / max
end

-- An enemy's level colour, the classic way (owner 2026-11-14: the plates showed a level 15 yellow for a level 18 player while the game's
-- target frame showed it green; the client's GetCreatureDifficultyColor uses the newer +-4 yellow band). One rule for every level text:
-- 5+ above red, 3-4 above orange, within 2 yellow, then green down to the grey line, grey at or below it (the classic grey-level table).
-- The colours are the game's own (QuestDifficultyColors) when it has them.
local DIFF_FALLBACK = { impossible = { 1, 0.1, 0.1 }, verydifficult = { 1, 0.5, 0.25 }, difficult = { 1, 0.82, 0 }, standard = { 0.25, 0.75, 0.25 }, trivial = { 0.5, 0.5, 0.5 } }
function U.GrayLevel(player)
  if player <= 5 then return 0 end
  if player <= 39 then return player - math.floor(player / 10) - 5 end
  if player <= 59 then return player - math.floor(player / 5) - 1 end
  return player - 9
end
local levelCache = {}   -- [player * 1000 + level] = { colour, kind }: every plate asks on every update
function U.LevelColor(level, player)
  player = player or U.Num(UnitLevel("player")) or 1
  level = U.Num(level)
  if not level then return nil end
  local key = player * 1000 + level
  local hit = levelCache[key]
  if hit then return hit[1], hit[2] end
  local d = level - player
  local kind
  if level < 0 or d >= 5 then kind = "impossible"
  elseif d >= 3 then kind = "verydifficult"
  elseif d >= -2 then kind = "difficult"
  elseif level > U.GrayLevel(player) then kind = "standard"
  else kind = "trivial" end
  local g = rawget(_G, "QuestDifficultyColors")
  local c = type(g) == "table" and g[kind]
  local col = (type(c) == "table" and type(c.r) == "number") and { c.r, c.g, c.b } or DIFF_FALLBACK[kind]
  levelCache[key] = { col, kind }
  return col, kind
end
