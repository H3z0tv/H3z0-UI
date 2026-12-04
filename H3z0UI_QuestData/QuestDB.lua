---------------------------------------------------------------------------
-- H3z0 UI Quest Data: where every quest of WoW: Forever is given, done and handed in (quest, NPC, object and item records).
-- Loaded on demand by Pathfinder (H3z0UI_Tools) on WoW: Forever only, the first time it needs a quest's place: the game gives
-- quests there no map points.
--
-- The records are Polestar 0.4.4.2's quest database (https://github.com/fitzforge/polestar, GPL-3.0; its data notices are in
-- LICENSE-DATA.txt). This reader is adapted from Polestar's Core/LuaChunks.lua and Quests/QuestDB.lua (GPL-3.0): records stay
-- text in long-string chunks and a record is decoded when it is read.
---------------------------------------------------------------------------

local Q = {}
H3z0UI_QuestDB = Q

local find, sub, byte, gmatch, gsub, char = string.find, string.sub, string.byte, string.gmatch, string.gsub, string.char
local tonumber, type, floor = tonumber, type, math.floor
local unpack = unpack or table.unpack

-- chunks[kind] = { { lo, hi, text }, ... } sorted by lo
local chunks, cache = {}, {}

function Q.AddChunk(kind, lo, hi, text)
	if type(text) ~= "string" then return end
	local list = chunks[kind]
	if not list then list = {}; chunks[kind] = list end
	local c = { lo, hi, text }
	local i = #list + 1
	while i > 1 and list[i - 1][1] > lo do
		list[i] = list[i - 1]
		i = i - 1
	end
	list[i] = c
	cache[kind] = nil
end

local function chunkOf(list, id)
	local a, b = 1, #list
	while a <= b do
		local m = floor((a + b) / 2)
		local c = list[m]
		if id < c[1] then b = m - 1 elseif id > c[2] then a = m + 1 else return c[3] end
	end
end

local function raw(kind, id)
	local list = chunks[kind]
	id = tonumber(id)
	if not (list and id) then return nil end
	local text = chunkOf(list, id)
	if not text then return nil end
	local _, e = find(text, "\n" .. id .. "\t", 1, true)
	if not e then return nil end
	local stop = find(text, "\n", e + 1, true)
	return sub(text, e + 1, (stop or 0) - 1)
end

local function hex(h) return char(tonumber(h, 16)) end

-- a record's payload: fields by ";", "'" text (%XX escaped), "{" a list of numbers by ",", else a number (nil when empty)
local function decode(s)
	local vals, n = {}, 0
	for f in gmatch(s .. ";", "([^;]*);") do
		n = n + 1
		local c = byte(f, 1)
		if c == 39 then
			local text = sub(f, 2)
			if find(text, "%", 1, true) then text = gsub(text, "%%(%x%x)", hex) end
			vals[n] = text
		elseif c == 123 then
			local list, m = {}, 0
			for e in gmatch(sub(f, 2) .. ",", "([^,]*),") do m = m + 1; list[m] = tonumber(e) end
			list.n = m
			vals[n] = list
		else
			vals[n] = tonumber(f)
		end
	end
	vals.n = n
	return vals
end

local WEAK = { __mode = "v" }
local function get(kind, id)
	id = tonumber(id)
	if not id then return nil end
	local c = cache[kind]
	if not c then c = setmetatable({}, WEAK); cache[kind] = c end
	local rec = c[id]
	if rec then return rec end
	local s = raw(kind, id)
	if not s then return nil end
	rec = decode(s)
	c[id] = rec
	return rec
end

-- quest record fields
local TITLE, LEVEL, START, FINISH, OBJ, ZONE, EVENTS = 1, 2, 7, 8, 12, 13, 14
Q.KIND = { "kill", "item", "object", "event", "talk" }

-- one id or a list -> a list
local function list(v)
	if type(v) == "table" then
		local out = {}
		for i = 1, v.n or #v do if v[i] then out[#out + 1] = v[i] end end
		return out
	end
	if v == nil then return {} end
	return { v }
end

-- { title, level, zone, start = { refs }, finish = { refs }, objectives = { { kind, id, count, map, x, y, era } } }
-- A ref is an NPC id (> 0) or an object id (< 0).
function Q.Quest(id)
	local r = get("quests", id)
	if not r then return nil end
	local q = { id = id, title = r[TITLE], level = r[LEVEL], zone = r[ZONE], start = list(r[START]), finish = list(r[FINISH]), objectives = {} }
	local obj, ev = r[OBJ], r[EVENTS]
	if type(obj) == "table" then
		for i = 1, (obj.n or #obj), 3 do
			local kind, oid, count = obj[i], obj[i + 1], obj[i + 2]
			local o = { kind = Q.KIND[kind or 0], id = oid, count = count }
			if kind == 4 then
				o.id = nil
				if type(ev) == "table" and oid and oid > 0 then
					local k = (oid - 1) * 4
					o.map, o.era, o.x, o.y = ev[k + 1], ev[k + 2] == 0, ev[k + 3], ev[k + 4]
				end
			end
			q.objectives[#q.objectives + 1] = o
		end
	end
	return q
end

-- fn(map, era, x, y, radius) for every spawn spot of a ref; returns the name
function Q.EachSpawn(ref, fn)
	local rec = ref and (ref > 0 and get("npcs", ref) or get("objects", -ref))
	if not rec then return nil end
	local i, n = 2, rec.n or #rec
	while i + 2 <= n do
		local map, frame, count = rec[i], rec[i + 1], rec[i + 2]
		local j = i + 3
		for _ = 1, (count or 0) do
			fn(map, frame == 0, rec[j], rec[j + 1], rec[j + 2])
			j = j + 3
		end
		i = j
	end
	return rec[1]
end

function Q.Name(ref)
	local rec = ref and (ref > 0 and get("npcs", ref) or get("objects", -ref))
	return rec and rec[1] or nil
end

-- where an item comes from: { npc refs by chance }, { object refs (negative) }, { vendor npc refs }
function Q.ItemSources(itemID)
	local rec = get("items", itemID)
	if not rec then return nil end
	local drops, objects, vendors = {}, {}, {}
	local n = rec[2] or 0
	for k = 1, n do
		local npc = rec[1 + 2 * k]
		if npc then drops[#drops + 1] = npc end
	end
	local i = 3 + 2 * n
	local no = rec[i] or 0
	for k = 1, no do
		local obj = rec[i + 2 * k - 1]
		if obj then objects[#objects + 1] = -obj end
	end
	for j = i + 2 * no + 1, (rec.n or #rec) do
		if rec[j] then vendors[#vendors + 1] = rec[j] end
	end
	return drops, objects, vendors, rec[1]
end

Q.ready = true
