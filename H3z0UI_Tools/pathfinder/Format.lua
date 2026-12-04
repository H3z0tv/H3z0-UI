-- Guide text format. Built-in guides, recorded routes and shared guides all
-- use it, and it is parsed as data (never executed), so a guide pasted
-- from someone else cannot run code.
--
--   #guide|id=H_DUROTAR|title=Durotar|bracket=1-10|faction=Horde|races=Orc,Troll|levels=1-12|zone=Durotar|next=H_BARRENS
--   accept|Your Place In The World|npc=Kaltunk|x=43.3|y=68.5
--   complete|Cutting Teeth|note=Kill Mottled Boars around the valley
--   turnin|Cutting Teeth|npc=Gornek|x=42.1|y=68.3|v=turn
--   goto|Razor Hill|x=52|y=43|map=Durotar
--   level|6|note=Grind boars until level 6
--   note|Sell junk and repair at the vendor
--   -- lines starting with two dashes are comments
--
-- Step keys: npc, x, y, map, qid, note, v (turn/hold/dont/skip), why,
-- hold (reason to hold after completing), class, race, radius, to, verify,
-- optional, skipAbove (skip if your level is above this), reward,
-- tier (core | grind | extra | story — which route profiles include it).
--
-- Guide header keys: confidence (client | authoritative | recorded |
-- external | provisional), outline=true for zone outlines.

local SC = H3z0UI_SB
local F = {}
SC.GuideFormat = F

local numeric = { x = true, y = true, qid = true, radius = true, skipAbove = true, reward = true, xp = true, mapid = true, era = true }

local function trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

local function parseFields(parts, start, into)
  for i = start, #parts do
    local k, v = parts[i]:match("^%s*([%w_]+)%s*=%s*(.-)%s*$")
    if k then
      -- Numeric fields that aren't numbers are dropped, not kept as text.
      if numeric[k] then v = tonumber(v) end
      if v == "true" then v = true elseif v == "false" then v = false end
      into[k] = v
    end
  end
end

local function splitList(s)
  if type(s) ~= "string" then return nil end
  local out = {}
  for item in s:gmatch("[^,]+") do out[trim(item)] = true end
  return out
end

-- Returns a list of guide tables.
-- A step that repeats the one before it (same verb, target, quest, place and audience; the generator emitted it twice) is marked
-- dupOf and never applies, so it is not shown or counted. Steps are not removed: saved progress and skips are by step number. A
-- repeat that adds a note the first lacks gives the note to the first; two steps with different notes are two places to do the
-- same thing and both stay.
F.SAME = { "type", "arg", "qid", "qids", "npc", "map", "x", "y", "to", "level", "xp", "radius", "race", "class", "notclass", "tier", "skipAbove", "factionOnly", "hold", "why", "v" }
local function overlaps(a, b)
  if not a or not b then return true end
  for k in pairs(a) do if b[k] then return true end end
  return false
end
function F.MarkRepeats(g)
  local prev, prevI
  local open = {}   -- quest ID -> the accept step that has no hand-in yet
  for i, st in ipairs(g.steps) do
    st.idx, st.guide = i, g
    local same = prev ~= nil
    if same then
      for _, k in ipairs(F.SAME) do if st[k] ~= prev[k] then same = false; break end end
      if same and st.note and prev.note and st.note ~= prev.note then same = false end
    end
    if same then
      st.dupOf = prevI
      if st.note and not prev.note then prev.note = st.note end
    else
      prev, prevI = st, i
    end
  end
end

-- Chain quests that share one title (Gerenzo's Orders 1090 and 1092 are two quests with the same name: "Accept Gerenzo's Orders" twice
-- in a row read as a duplicate). Within a guide, a title that is used by more than one quest ID (for the same race/class audience)
-- gets "part n of N" on each of its steps, in the order the quests first appear. Same-ID steps (race variants, accept/finish/hand in)
-- share one part.
function F.LabelChainParts(g)
  local groups = {}
  for _, st in ipairs(g.steps) do
    local id = st.qid
    if not tonumber(id) and st.qidSet then for q in pairs(st.qidSet) do if not tonumber(id) or q < id then id = q end end end
    if st.quest and tonumber(id) and (st.type == "accept" or st.type == "complete" or st.type == "turnin") then
      local key = st.quest .. "\1" .. tostring(st.race or "") .. "\1" .. tostring(st.class or "")
      local gr = groups[key]
      if not gr then gr = { ids = {}, n = 0 }; groups[key] = gr end
      if not gr.ids[id] then gr.n = gr.n + 1; gr.ids[id] = gr.n end
      st.partKey, st.partId = key, id
    end
  end
  for _, st in ipairs(g.steps) do
    local gr = st.partKey and groups[st.partKey]
    if gr and gr.n > 1 then st.part, st.parts = gr.ids[st.partId], gr.n end
    st.partKey, st.partId = nil, nil
  end
end

function F.Parse(text, source)
  local guides, cur = {}, nil
  local lineNo = 0
  for raw in (text .. "\n"):gmatch("(.-)\r?\n") do
    lineNo = lineNo + 1
    local line = trim(raw)
    if line ~= "" and not line:match("^%-%-") then
      local parts = { strsplit("|", line) }
      local head = trim(parts[1] or ""):lower()
      if head == "#guide" then
        cur = { steps = {}, source = source or "builtin" }
        parseFields(parts, 2, cur)
        if cur.levels then
          local a, b = tostring(cur.levels):match("(%d+)%s*%-%s*(%d+)")
          cur.minLevel, cur.maxLevel = tonumber(a), tonumber(b)
        end
        cur.raceSet = splitList(cur.races)
        cur.classSet = splitList(cur.classes)
        cur.id = cur.id or ("GUIDE_" .. #guides + 1)
        table.insert(guides, cur)
      elseif cur then
        local step = { type = head, line = lineNo }
        local second = parts[2] and trim(parts[2]) or nil
        if second and second:match("^[%w_]+=") then
          parseFields(parts, 2, step)
        else
          step.arg = second
          parseFields(parts, 3, step)
        end
        if head == "level" then step.level = tonumber(step.arg) end
        if head == "accept" or head == "complete" or head == "turnin" then step.quest = step.arg end
        if head == "goto" or head == "note" or head == "train" or head == "fly"
          or head == "hearth" or head == "home" or head == "dungeon" or head == "wait" or head == "zone" then
          step.text = step.arg
        end
        if head == "note" and step.text then F.CleanInteract(step) end
        if step.x and step.x > 1 then step.x = step.x / 100 end
        if step.y and step.y > 1 then step.y = step.y / 100 end
        step.classSet = splitList(step.class)
        step.raceSet = splitList(step.race)
        step.notClassSet = splitList(step.notclass)
        -- Quest IDs: qid=123 or qids=1522,1523 (any of them matches).
        -- With IDs, matching is by ID only; titles are the fallback for
        -- steps that have none.
        if step.qids then
          step.qidSet = {}
          for id in tostring(step.qids):gmatch("%d+") do step.qidSet[tonumber(id)] = true end
        end
        if type(step.qid) == "number" then
          step.qidSet = step.qidSet or {}
          step.qidSet[step.qid] = true
        end
        table.insert(cur.steps, step)
      end
    end
  end
  for _, g in ipairs(guides) do F.MarkRepeats(g); F.LabelChainParts(g) end
  return guides
end

-- 0.4.45 (owner: the tracker showed "The standing stones: interact 460001 quest 92598.1 ..."): 79 guide notes still hold the guide
-- converter's raw form, "<place>: interact <object id> ["<label>"] quest <id>[.<n>] [@<x>,<y> map <uiMapID>]". They become a readable step:
-- "<place>: <label>" (or "<place>: click the quest object"), the quest id kept as objQuest (shown, never used to complete the step), and,
-- when the note carries them, the coordinates and the map's name from the game's own map data.
function F.CleanInteract(step)
  local text = step.text
  if type(text) ~= "string" then return false end
  local place, objID, rest = text:match("^(.-):%s*interact%s+(%d+)%s*(.*)$")
  if not place then return false end
  local label = rest:match('"([^"]+)"')
  local qid = tonumber(rest:match("quest%s+(%d+)") or "")
  local x, y = rest:match("@%s*([%d%.]+)%s*,%s*([%d%.]+)")
  local mapID = tonumber(rest:match("map%s+(%d+)") or "")
  step.text = place .. ": " .. (label or "click the quest object")
  step.objQuest = qid
  step.objectID = tonumber(objID)
  if x and y and not (step.map and step.x) then
    local name
    if mapID and C_Map and C_Map.GetMapInfo then
      local ok, info = pcall(C_Map.GetMapInfo, mapID)
      if ok and type(info) == "table" and type(info.name) == "string" then name = info.name end
    end
    if name then step.map, step.x, step.y = name, tonumber(x), tonumber(y); step.mapID = mapID end
  end
  return true
end

local function esc(v)
  return (tostring(v):gsub("|", "/"):gsub("\n", " "))
end

-- Serialize one guide back to text (used by the recorder export).
function F.Serialize(g)
  local out = {}
  local head = { "#guide" }
  for _, k in ipairs({ "id", "title", "bracket", "faction", "races", "classes", "levels", "zone", "next", "author", "confidence", "outline" }) do
    if g[k] then table.insert(head, k .. "=" .. esc(g[k])) end
  end
  table.insert(out, table.concat(head, "|"))
  for _, s in ipairs(g.steps) do
    local parts = { s.type }
    local arg = s.quest or s.text or (s.level and tostring(s.level)) or s.arg
    if arg then table.insert(parts, esc(arg)) end
    for _, k in ipairs({ "qid", "qids", "npc", "map", "x", "y", "to", "note", "v", "why", "hold", "tier", "reward" }) do
      local v = s[k]
      if v ~= nil then
        if (k == "x" or k == "y") and type(v) == "number" then v = string.format("%.1f", v <= 1 and v * 100 or v) end
        table.insert(parts, k .. "=" .. esc(v))
      end
    end
    table.insert(out, table.concat(parts, "|"))
  end
  return table.concat(out, "\n")
end
