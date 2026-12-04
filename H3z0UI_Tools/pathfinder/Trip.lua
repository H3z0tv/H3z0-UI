-- Pathfinder's trip planner (WoW: Forever only).
-- Whatever the arrow points at (a quest you clicked, Pathfinder's step, your map marker), when the quickest way there is not a
-- plain walk, the arrow follows the trip one leg at a time: the flight master and where to fly, the boat, zeppelin, airship or
-- tram and where it goes, a portal, your Hearthstone, a class teleport, then the walk to the place itself. Each leg is planned
-- again from where you are, so the arrow moves on by itself when you land or step off the boat.
-- It only reads what the game shows you (your position, your flight masters when you open a flight map, your bags, your spells).
-- Walks are straight lines (times 1.25), so it never needs walking maps.
--
-- The way it weighs the legs is adapted from Polestar 0.4.4.2's Nav/Travel.lua (GPL-3.0-or-later), which was adapted from
-- Shortest Path Forever by Cillian Berragan (GPL-3.0-or-later). The data is TravelData.lua (see there and NOTICE.txt).
--
-- /h3z0ui trip          the current trip, leg by leg
-- /h3z0ui trip on|off   turn the planner on or off
-- /h3z0ui trip chat on|off   the trip printed in chat when it starts (off by default)

local v = GetBuildInfo and GetBuildInfo()
if not (type(v) == "string" and v:match("^1%.60%.")) then return end

local SC = H3z0UI_SB
local U = SC.U
local J = SC.Journey
local D = J and J.TravelData
local A = J and J.Arrow
if not (D and A) then return end

local T = {}
J.Trip = T

local sqrt, huge, floor = math.sqrt, math.huge, math.floor
local RUN = 7                -- yd/s on foot
local DETOUR = 1.25          -- a straight line is never the way you walk
local BOARD = 10             -- s: talking to the flight master, taking off
local HEARTH_PENALTY = 90    -- s: hearth only when it clearly pays
local TELEPORT_PENALTY = 30
local AT = 15                -- yd: at a flight master, a dock or a portal
local DOCKED = 150           -- yd: a ride has arrived
local REPLAN = 4             -- s between plans while you move
local HEARTHSTONE = 6948

local function settings()
  local s = SC.settings
  if s.tripPlanner == nil then s.tripPlanner = true end
  -- the trip in chat: off unless you turn it on (a new key: the old one was saved on by default)
  if s.tripChatShow == nil then s.tripChatShow = false end
  s.tripChat = nil
  return s
end
function T:On() return settings().tripPlanner and true or false end

---------------------------------------------------------------------------
-- The player
---------------------------------------------------------------------------
local function faction()
  local f = UnitFactionGroup and UnitFactionGroup("player")
  return f == "Alliance" and 1 or f == "Horde" and 2 or 0
end
local function allowed(mask, fac) return mask == nil or mask == 3 or (fac ~= 0 and mask == fac) end

local function classFile() local _, c = UnitClass("player"); return c end
local function raceName() local r = UnitRace and UnitRace("player"); return r end

local function speed()
  if not (GetNumSkillLines and GetSkillLineInfo) then return RUN end
  for i = 1, GetNumSkillLines() or 0 do
    local name, header, _, rank = GetSkillLineInfo(i)
    if not header and name == "Riding" and type(rank) == "number" and rank > 0 then return RUN * (rank >= 150 and 2 or 1.6) end
  end
  return RUN
end

local function itemCount(id)
  local fn = (C_Item and C_Item.GetItemCount) or GetItemCount
  local n = fn and U.Safe(fn, id)
  return type(n) == "number" and n or 0
end

local function itemReady(id)
  local fn = (C_Container and C_Container.GetItemCooldown) or GetItemCooldown
  if not fn then return true end
  local start, dur = U.Safe(fn, id)
  start, dur = U.Num(start), U.Num(dur)
  if not start or start == 0 or not dur then return true end
  return start + dur - GetTime() <= 1.5
end

local function spellKnown(id)
  if IsPlayerSpell and U.Safe(IsPlayerSpell, id) then return true end
  if IsSpellKnown and U.Safe(IsSpellKnown, id) then return true end
  return false
end

local function spellReady(id)
  local start, dur
  if C_Spell and C_Spell.GetSpellCooldown then
    local info = U.Safe(C_Spell.GetSpellCooldown, id)
    if type(info) == "table" then start, dur = info.startTime, info.duration end
  elseif GetSpellCooldown then
    start, dur = U.Safe(GetSpellCooldown, id)
  end
  start, dur = U.Num(start), U.Num(dur)
  if not start or start == 0 or not dur or dur <= 1.5 then return true end
  return start + dur - GetTime() <= 1.5
end

---------------------------------------------------------------------------
-- Flight masters you have: learned from every flight map you open
---------------------------------------------------------------------------
local taxiByID, taxiByName = {}, {}
for _, n in ipairs(D.taxi) do
  taxiByID[n[1]] = n
  taxiByName[(n[9] or ""):lower()] = n
end

local function known()
  local k = SC.cdb.tripTaxi
  if type(k) ~= "table" then k = {}; SC.cdb.tripTaxi = k end
  return k
end

function T:RecordTaxiMap()
  local k, added = known(), false
  local mapID = GetTaxiMapID and U.Safe(GetTaxiMapID)
  if mapID and C_TaxiMap and C_TaxiMap.GetAllTaxiNodes then
    local list = U.Safe(C_TaxiMap.GetAllTaxiNodes, mapID)
    local S = Enum and Enum.FlightPathState
    local cur, reach = S and S.Current or 0, S and S.Reachable or 1
    if type(list) == "table" then
      for _, info in ipairs(list) do
        local id = type(info) == "table" and U.Num(info.nodeID)
        if id and taxiByID[id] and (info.state == cur or info.state == reach) and not k[id] then k[id] = true; added = true end
      end
    end
  end
  if NumTaxiNodes and TaxiNodeName and TaxiNodeGetType then
    for i = 1, NumTaxiNodes() or 0 do
      local ty = TaxiNodeGetType(i)
      if ty == "CURRENT" or ty == "REACHABLE" then
        local n = taxiByName[(TaxiNodeName(i) or ""):lower()]
        if n and not k[n[1]] then k[n[1]] = true; added = true end
      end
    end
  end
  if added then T.graph = nil; T:Dirty() end
end

---------------------------------------------------------------------------
-- The graph: flight masters, docks, portals and inns (built once per login
-- and again when you learn a flight master)
---------------------------------------------------------------------------
local function yards(a, b)
  if a.c ~= b.c then return huge end
  local dx, dy = a.wx - b.wx, a.wy - b.wy
  return sqrt(dx * dx + dy * dy)
end

-- The zone a point walks in: its own map when that is a zone, none in the wild (walked straight), else the smallest zone frame
-- holding it.
function T.ZoneOf(g, c, wx, wy, map)
  if map and g.wild[map] then return false end
  local z = map and g.zones[map]
  if z and z.c == c then return map end
  local best, area = false, huge
  for id, f in pairs(g.zones) do
    if f.c == c and wx <= f.top and wx >= f.bottom and wy <= f.left and wy >= f.right then
      local a = (f.top - f.bottom) * (f.left - f.right)
      if a < area then best, area = id, a end
    end
  end
  return best
end

local function canWalk(g, u, w)
  if u.c ~= w.c then return false end
  local a, b = u.zone, w.zone
  if not a or not b or a == b then return true end
  local o = g.open[a]
  return o and o[b] or false
end

-- a data end { name, continent, wx, wy, uiMap, x, y, frame, area[, board] } -> a place
local function endPlace(e, kind, extra)
  local p = { kind = kind, name = e[1], c = e[2], wx = e[3], wy = e[4], map = e[5], ex = e[6], ey = e[7], live = e[8] == "l", out = {} }
  if extra then for key, val in pairs(extra) do p[key] = val end end
  return p
end

local function shortName(name) return (tostring(name or "?"):match("^([^,]+)") or name) end

function T:Graph()
  if T.graph then return T.graph end
  local fac, cls, race = faction(), classFile(), raceName()
  local k = known()
  local anyKnown = next(k) ~= nil
  local g = { places = {}, taxi = {}, anyKnown = anyKnown }
  local function add(p) g.places[#g.places + 1] = p; return p end

  for _, n in ipairs(D.taxi) do
    local okClass = n[10] == nil or n[10] == cls
    if allowed(n[8], fac) and okClass then
      g.taxi[n[1]] = add({ kind = "taxi", id = n[1], name = shortName(n[9]), full = n[9], c = n[2], wx = n[3], wy = n[4], map = n[5],
        ex = n[6], ey = n[7], live = n[11] == "l", out = {} })
    end
  end
  local fl = D.flights
  for i = 1, #fl - 2, 3 do
    local a, b, yards = g.taxi[fl[i]], g.taxi[fl[i + 1]], fl[i + 2]
    -- you fly from any flight master you reach (talking to it learns it) to the ones you have
    if a and b and (not anyKnown or k[fl[i + 1]]) then
      a.out[#a.out + 1] = { to = b, s = yards / 30 + 2, kind = "fly", key = "fly:" .. fl[i] .. ">" .. fl[i + 1] }
    end
  end

  for _, t in ipairs(D.transports) do
    if allowed(t.faction, fac) then
      local a, b = add(endPlace(t.a, "dock")), add(endPlace(t.b, "dock"))
      local wa, wb = (t.waitA or 120) * 0.6, (t.waitB or 120) * 0.6
      a.out[#a.out + 1] = { to = b, s = wa + (t.ab or 120), kind = t.kind or "boat", key = t.id .. ">", ride = t.ab, wait = t.waitA }
      b.out[#b.out + 1] = { to = a, s = wb + (t.ba or 120), kind = t.kind or "boat", key = t.id .. "<", ride = t.ba, wait = t.waitB }
    end
  end

  for _, p in ipairs(D.portals) do
    local ok = allowed(p.faction, fac) and (p.race == nil or p.race == race) and (p.item == nil or itemCount(p.item) > 0)
    if ok then
      local a, b = add(endPlace(p.a, "portal")), add(endPlace(p.b, "arrive"))
      a.out[#a.out + 1] = { to = b, s = (p.seconds or 5) + 5, kind = p.npc and "npc" or "portal", key = p.id, dest = p.name, npc = p.npc }
    end
  end

  g.inns = {}
  for _, inn in ipairs(D.inns) do
    local p = add({ kind = "inn", name = inn.names[1], names = inn.names, c = inn.c, wx = inn.wx, wy = inn.wy, map = inn.map,
      ex = inn.x, ey = inn.y, live = inn.f == "l", out = {} })
    for _, nm in ipairs(inn.names) do g.inns[nm:lower()] = p end
  end

  -- walking between zones: through the crossings (and the zones with an open border), never straight over the mountains
  local W = D.walk or {}
  g.zones, g.wild, g.open = W.zones or {}, {}, {}
  for _, m in ipairs(W.wild or {}) do g.wild[m] = true end
  local o = W.open or {}
  for i = 1, #o - 2, 3 do
    local a, b = o[i], o[i + 1]
    g.open[a] = g.open[a] or {}; g.open[a][b] = true
    if o[i + 2] ~= 1 then g.open[b] = g.open[b] or {}; g.open[b][a] = true end
  end
  local function crossing(e, toward)
    return add({ kind = "cross", c = e.c, wx = e.wx, wy = e.wy, map = e.map, zone = e.map, toward = toward, out = {} })
  end
  local function zoneName(m) local z = g.zones[m]; return z and z.name or nil end
  for _, x in ipairs(W.crossings or {}) do
    local a, b = crossing(x.a, zoneName(x.b.map)), crossing(x.b, zoneName(x.a.map))
    local yd = yards(a, b)
    a.out[#a.out + 1] = { to = b, s = yd / RUN + 2, kind = "cross", yd = yd }
    if not x.oneWay then b.out[#b.out + 1] = { to = a, s = yd / RUN + 2, kind = "cross", yd = yd } end
  end
  for _, l in ipairs(W.links or {}) do
    local a, b = crossing(l.a, l.name), crossing(l.b, zoneName(l.a.map))
    a.out[#a.out + 1] = { to = b, s = l.yd / RUN + 5, kind = "cross", yd = l.yd }
    b.out[#b.out + 1] = { to = a, s = l.yd / RUN + 5, kind = "cross", yd = l.yd }
  end

  g.teleports = {}
  for _, tp in ipairs(D.teleports or {}) do
    local spot = tp.to and add(endPlace(tp.to, "arrive")) or nil
    g.teleports[#g.teleports + 1] = { spell = tp.spell, name = tp.name, cast = tp.cast or 10, reagents = tp.reagents, to = spot, bind = tp.bind }
  end
  for _, p in ipairs(g.places) do if p.zone == nil then p.zone = T.ZoneOf(g, p.c, p.wx, p.wy, p.map) end end
  -- who walks to whom among the fixed places, worked out once
  for _, p in ipairs(g.places) do
    local nb, nd = {}, {}
    for _, w in ipairs(g.places) do
      if w ~= p and canWalk(g, p, w) then nb[#nb + 1] = w; nd[#nd + 1] = yards(p, w) end
    end
    p.nb, p.nd = nb, nd
  end
  T.graph = g
  return g
end

-- Where a place is on its map (0-1), for the arrow
local function mapPoint(p)
  if p.mx then return p.map, p.mx, p.my end
  local x, y
  if C_Map and C_Map.GetMapPosFromWorldPos and CreateVector2D then
    local ok, _, pos = pcall(C_Map.GetMapPosFromWorldPos, p.c, CreateVector2D(p.wx, p.wy), p.map)
    if ok and pos and pos.GetXY then
      x, y = pos:GetXY()
      x, y = U.Num(x), U.Num(y)
      if x and (x < -0.2 or x > 1.2 or y < -0.2 or y > 1.2) then x = nil end
    end
  end
  if not x and p.ex then
    if p.live then x, y = p.ex / 100, p.ey / 100 else x, y = U.EraToLive(p.map, p.ex, p.ey) end
  end
  p.mx, p.my = x, y
  return p.map, x, y
end
T.MapPoint = mapPoint

---------------------------------------------------------------------------
-- The plan: the quickest way from you to the goal (Dijkstra over the
-- places; walking joins any two on the same continent)
---------------------------------------------------------------------------
local function bindInn(g)
  local name = GetBindLocation and U.Safe(GetBindLocation)
  return type(name) == "string" and g.inns[name:lower()] or nil
end

-- from, goal: { c, wx, wy } -> legs or nil
function T:Plan(from, goal)
  local g = T:Graph()
  local spd = speed()
  local start = { kind = "start", c = from.c, wx = from.wx, wy = from.wy, out = {} }
  local target = { kind = "goal", c = goal.c, wx = goal.wx, wy = goal.wy, out = {}, name = goal.label }
  start.zone = T.ZoneOf(g, from.c, from.wx, from.wy, from.map)
  target.zone = T.ZoneOf(g, goal.c, goal.wx, goal.wy, goal.map)
  local V = { start, target }
  for _, p in ipairs(g.places) do V[#V + 1] = p end
  local onC = {}            -- the places on each continent (a walk never leaves its continent)
  for i = 1, #V do
    local p = V[i]
    local l = onC[p.c]
    if not l then l = {}; onC[p.c] = l end
    l[#l + 1] = p
  end

  -- what you can do from where you stand
  local extra = {}
  local inn = bindInn(g)
  if inn and itemCount(HEARTHSTONE) > 0 and itemReady(HEARTHSTONE) then
    extra[#extra + 1] = { to = inn, s = 10 + 10 + HEARTH_PENALTY, kind = "hearth", key = "hearth" }
  end
  for _, tp in ipairs(g.teleports) do
    local dest = tp.bind and inn or tp.to
    local ok = dest and spellKnown(tp.spell) and spellReady(tp.spell)
    if ok and tp.reagents then ok = itemCount(tp.reagents[1]) >= (tp.reagents[2] or 1) end
    if ok then extra[#extra + 1] = { to = dest, s = tp.cast + 10 + TELEPORT_PENALTY, kind = "teleport", key = "tp:" .. tp.spell, spell = tp.name } end
  end
  start.out = extra

  local prevKey = T.firstKey
  local dist, via, done = {}, {}, {}
  for i = 1, #V do dist[V[i]] = huge end
  dist[start] = 0
  -- a binary heap of { seconds, place } (stale entries are skipped)
  local heap, hn = {}, 0
  local function push(sec, p)
    hn = hn + 1
    local i = hn
    heap[i] = { sec, p }
    while i > 1 do
      local up = floor(i / 2)
      if heap[up][1] <= sec then break end
      heap[i], heap[up] = heap[up], heap[i]
      i = up
    end
  end
  local function pop()
    if hn == 0 then return nil end
    local top = heap[1]
    heap[1] = heap[hn]; heap[hn] = nil; hn = hn - 1
    local i = 1
    while true do
      local l, r, m = i * 2, i * 2 + 1, i
      if l <= hn and heap[l][1] < heap[m][1] then m = l end
      if r <= hn and heap[r][1] < heap[m][1] then m = r end
      if m == i then break end
      heap[i], heap[m] = heap[m], heap[i]
      i = m
    end
    return top[1], top[2]
  end
  local function relax(w, sec, how)
    if sec < dist[w] then dist[w] = sec; via[w] = how; push(sec, w) end
  end
  push(0, start)
  while true do
    local best, u = pop()
    if not u then break end
    if not done[u] then
    if u == target then break end
    done[u] = true
    -- walk to every place on this continent you can walk to
    local walkS = DETOUR / spd
    if u.nb then
      local nb, nd = u.nb, u.nd
      for i = 1, #nb do
        local w = nb[i]
        if not done[w] then
          local sec = best + nd[i] * walkS
          if sec < dist[w] then relax(w, sec, { from = u, kind = "walk", yd = nd[i] }) end
        end
      end
      if canWalk(g, u, target) then
        local yd = yards(u, target)
        relax(target, best + yd * walkS, { from = u, kind = "walk", yd = yd })
      end
    else
      local here = onC[u.c] or {}
      for i = 1, #here do
        local w = here[i]
        if not done[w] and w ~= u and w.kind ~= "start" and canWalk(g, u, w) then
          local yd = yards(u, w)
          relax(w, best + yd * walkS, { from = u, kind = "walk", yd = yd })
        end
      end
    end
    for _, e in ipairs(u.out) do
      local w = e.to
      if not done[w] then
        local cost = e.s
        if e.kind == "fly" or e.kind == "hearth" or e.kind == "teleport" then cost = cost + (e.kind == "fly" and (via[u] and via[u].kind == "fly" and 0 or BOARD) or 0) end
        if prevKey and e.key == prevKey then cost = cost * 0.9 end   -- keep the way you are on unless another is clearly quicker
        local sec = best + cost
        if sec < dist[w] then relax(w, sec, { from = u, kind = e.kind, e = e, yd = e.yd }) end
      end
    end
    end
  end
  if dist[target] == huge then return nil end

  -- the path, then legs (flights through several masters are one leg)
  local steps = {}
  local p = target
  while via[p] do table.insert(steps, 1, { to = p, from = via[p].from, kind = via[p].kind, e = via[p].e, yd = via[p].yd }); p = via[p].from end
  local legs = {}
  for _, s in ipairs(steps) do
    local kind = s.kind == "cross" and "walk" or s.kind
    local last = legs[#legs]
    if last and last.kind == kind and (kind == "fly" or kind == "walk") then
      last.to = s.to; last.yd = (last.yd or 0) + (s.yd or 0)
      last.pts[#last.pts + 1] = s.to
    else
      last = { kind = kind, from = s.from, to = s.to, e = s.e, yd = s.yd, pts = { s.from, s.to } }
      legs[#legs + 1] = last
    end
    -- a walk into another zone: the first crossing on the way (the arrow points there first)
    if kind == "walk" and not last.via and s.to.kind == "cross" and s.kind == "walk" then last.via = s.to end
  end
  return legs, dist[target]
end

---------------------------------------------------------------------------
-- Words
---------------------------------------------------------------------------
local RIDE = { boat = "boat", zeppelin = "zeppelin", airship = "airship", tram = "tram" }
local function placeName(p)
  if p.kind == "goal" then return p.name or "your goal" end
  return shortName(p.name)
end

-- The action a leg asks of you (what the arrow says)
local function actionText(leg)
  local k = leg.kind
  if k == "fly" then return "Fly to " .. placeName(leg.to) .. " (flight master, " .. placeName(leg.from) .. ")" end
  if RIDE[k] then return "Take the " .. RIDE[k] .. " to " .. placeName(leg.to) end
  if k == "portal" then return "Take the portal to " .. tostring(leg.e.dest or placeName(leg.to)) end
  if k == "npc" then return "Ask " .. tostring(leg.e.npc) .. " to take you to " .. tostring(leg.e.dest or placeName(leg.to)) end
  if k == "hearth" then return "Use your Hearthstone (" .. placeName(leg.to) .. ")" end
  if k == "teleport" then return "Cast " .. tostring(leg.e.spell) end
  return "Go to " .. placeName(leg.to)
end
T.ActionText = actionText

-- One line per leg, for the tooltip and the chat
local function legLine(leg, spd)
  if leg.kind == "walk" then
    local mins = (leg.yd or 0) * DETOUR / spd / 60
    local to = leg.to.kind == "taxi" and ("the flight master in " .. placeName(leg.to))
      or leg.to.kind == "dock" and ("the dock at " .. placeName(leg.to))
      or leg.to.kind == "portal" and ("the portal at " .. placeName(leg.to))
      or placeName(leg.to)
    return string.format("Walk to %s (%d yd, about %d min)", to, floor((leg.yd or 0) + 0.5), math.max(1, floor(mins + 0.5)))
  end
  return actionText(leg)
end

---------------------------------------------------------------------------
-- Steering the arrow
---------------------------------------------------------------------------
local cur = { key = nil, at = 0, legs = nil }
function T:Dirty() cur.at = 0 end

local function here()
  local pm, px, py = U.PlayerPos()
  if not pm then return nil end
  local c, wx, wy = U.World(pm, px, py)
  if not c then return nil end
  return { c = c, wx = wx, wy = wy, map = pm }
end

local function goalKey(t) return string.format("%d:%.3f:%.3f", t.map, t.x, t.y) end

local function announce(t, legs)
  if not (settings().tripChatShow and legs) then return end
  local spd = speed()
  SC:Print("Trip to " .. tostring(t.label or "your target") .. ":")
  for i, leg in ipairs(legs) do SC:Print(string.format("  %d. %s", i, legLine(leg, spd))) end
end

-- The way you are on while a flight or a ride carries you
local riding = nil

-- t: the arrow's target { map, x, y, label, ... } -> the target to show (the leg's), or t
function T:Steer(t)
  if not (t and t.map and t.x and T:On()) then
    if cur.legs then cur.legs = nil; T.version = (T.version or 0) + 1 end
    riding = nil
    return t
  end
  local key = goalKey(t)
  if key ~= cur.key then
    cur.key, cur.at, cur.legs, cur.told, riding, T.firstKey = key, 0, nil, nil, nil, nil
    T.version = (T.version or 0) + 1
  end

  -- on a flight: the landing
  if UnitOnTaxi and UnitOnTaxi("player") then
    local leg = cur.legs and cur.legs[1]
    if leg and leg.kind == "walk" then leg = cur.legs[2] end
    if leg and leg.kind == "fly" then
      T.current = (cur.legs[1].kind == "walk") and 2 or 1
      local m, x, y = mapPoint(leg.to)
      if m and x then return { map = m, x = x, y = y, label = "Flying to " .. placeName(leg.to), src = t.src, rule = "trip", questID = t.questID, trip = true } end
    end
    return t
  end

  local me = here()
  if not me then return t end

  -- on a boat, zeppelin, airship or tram
  if riding then
    local d = yards(me, riding.to)
    if d <= DOCKED or GetTime() > riding.untilT then riding = nil; cur.at = 0
    elseif yards(me, riding.from) > AT * 3 then
      T.current = riding.index
      local m, x, y = mapPoint(riding.to)
      return { map = m, x = x, y = y, label = "On the " .. riding.what .. " to " .. placeName(riding.to), src = t.src, rule = "trip", questID = t.questID, trip = true }
    end
  end

  local now = GetTime()
  -- planned again every few seconds, and only once you have moved (or something changed: T:Dirty)
  local moved = not cur.me or cur.me.c ~= me.c or yards(cur.me, me) > 25
  if now - cur.at >= REPLAN and (moved or cur.at == 0) then
    cur.me = me
    cur.at = now
    local gc, gx, gy = U.World(t.map, t.x, t.y)
    if gc then
      local ok, legs = pcall(T.Plan, T, me, { c = gc, wx = gx, wy = gy, map = t.map, label = t.label })
      if not ok then
        if SC.RecordError then SC:RecordError("trip planner", legs) end
        legs = nil
      end
      cur.legs = legs
      T.version = (T.version or 0) + 1
      local first = legs and (legs[1].kind == "walk" and legs[2] or legs[1])
      T.firstKey = first and first.e and first.e.key or nil
      if legs and #legs > 1 and not cur.told then cur.told = true; announce(t, legs) end
    else
      cur.legs = nil
    end
  end

  local legs = cur.legs
  if not legs then return t end
  local first = legs[1]
  T.current = 1
  -- a walk into another zone: the place where you cross into it first (a lift, a pass, a road)
  if first.kind == "walk" and first.via and yards(me, first.via) > AT then
    local m, x, y = mapPoint(first.via)
    if m and x then
      local nxt = legs[2] and actionText(legs[2]) or t.label
      return { map = m, x = x, y = y, label = "Walk to " .. tostring(first.via.toward or "the next zone") .. (nxt and ("  ›  " .. nxt) or ""),
        src = t.src, rule = "trip", questID = t.questID, trip = true, step = t.step, guide = t.guide }
    end
  end
  if #legs < 2 then return t end    -- a plain walk: the arrow points at the place itself
  local i = first.kind == "walk" and 2 or 1
  local leg = legs[i]
  local label = actionText(leg)
  if leg.kind == "hearth" or leg.kind == "teleport" then
    return { label = label, src = t.src, rule = "trip", questID = t.questID, trip = true }
  end
  local at = leg.from
  if i == 1 or yards(me, at) <= AT then T.current = i end
  if RIDE[leg.kind] and yards(me, at) <= AT * 2 then
    riding = { from = at, to = leg.to, what = RIDE[leg.kind], index = i, untilT = now + (leg.e.wait or 180) + (leg.e.ride or 180) + 120 }
  end
  local m, x, y = mapPoint(at)
  if not (m and x) then return t end
  return { map = m, x = x, y = y, label = label, src = t.src, rule = "trip", questID = t.questID, trip = true, step = t.step, guide = t.guide }
end

-- The trip as planned last: legs, or nil
function T:Legs() return cur.legs end

-- The legs, for the arrow's tooltip
function T:Lines()
  local legs = cur.legs
  if not (legs and #legs > 1) then return nil end
  local spd, out = speed(), {}
  for i, leg in ipairs(legs) do out[#out + 1] = string.format("%d. %s", i, legLine(leg, spd)) end
  if not T:Graph().anyKnown then out[#out + 1] = "Open a flight master's map once so the trip uses only the flight paths you have." end
  return out
end

---------------------------------------------------------------------------
-- Events and the command
---------------------------------------------------------------------------
SC:On("TAXIMAP_OPENED", function() T:RecordTaxiMap() end)
for _, ev in ipairs({ "ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD", "PLAYER_CONTROL_GAINED", "BAG_UPDATE_COOLDOWN", "HEARTHSTONE_BOUND", "LEARNED_SPELL_IN_TAB", "SKILL_LINES_CHANGED" }) do
  SC:On(ev, function()
    if ev == "LEARNED_SPELL_IN_TAB" or ev == "PLAYER_ENTERING_WORLD" then T.graph = nil end
    T:Dirty()
  end)
end

SC:RegisterSlash("trip", "the trip planner (WoW: Forever): on|off, chat on|off, or no word for the current trip", function(arg)
  local a = (arg or ""):lower():match("^%s*(%S*)")
  if a == "on" or a == "off" then
    settings().tripPlanner = (a == "on"); T:Dirty()
    SC:Print("Trip planner " .. a .. ".")
    return
  end
  if a == "chat" then
    local w = (arg or ""):lower():match("chat%s+(%S+)")
    if w == "on" or w == "off" then settings().tripChatShow = (w == "on") else settings().tripChatShow = not settings().tripChatShow end
    SC:Print("Trip in chat " .. (settings().tripChatShow and "on" or "off") .. ".")
    return
  end
  local ls = T:Lines()
  if not ls then SC:Print(T:On() and "No trip: the arrow's target is a plain walk away, or there is nothing to point at." or "Trip planner is off (/h3z0ui trip on).") return end
  SC:Print("Trip:")
  for _, l in ipairs(ls) do SC:Print("  " .. l) end
end)
