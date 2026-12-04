-- Stat search (0.4.80, owner 2026-11-22: "search the auction house for specific stat items (if you want to search for HP5 gear, or specific
-- mixture of stats etc) - the standard AH does not allow you to do this"). Find gear on the auction house by what it gives: one stat or a
-- mixture, each with its own minimum, any or all of them, by slot, armour or weapon type, required level and price.
--
-- Where the data comes from (read-only, nothing is sent):
--   * the listings: Stormcall's own full auction scan (Scanner.lua). While it reads the game's list it also keeps, for each listing of
--     equippable gear, the item's full link (so "of the Eagle" and "of the Monkey" rolls of one item stay apart) and the lowest price per
--     item. A full scan replaces the whole index (it is the whole auction house), per realm and faction.
--   * the stats: the game's own numbers for that exact link (C_Item.GetItemStats, what GearSense reads too), worked out once per link and
--     kept with it. An item the game has not loaded yet is asked for and read when it arrives.
-- Nothing is bought or listed: a result opens the game's own search for that item, where you check the roll and buy it yourself.
--
-- SavedVariables: SC.db.statIndex[realm .. "-" .. faction] = { at, scanned, items = { [key] = entry } }, key = "itemID:suffixID".
--   entry = { l = link, id, p = lowest price per item (copper), q = items listed, n = listings, nm = name, ql = quality, il = item level,
--             lv = required level, eq = equip slot (INVTYPE_*), cl = class ID, sc = subclass ID, st = { [ITEM_MOD key] = number } | nil }

local SC = H3z0UI_SB
local U = SC.U
local M = SC.Market
local SS = {}
M.StatSearch = SS

SS.MAX_RESULTS = 250
SS.MAX_ITEMS = 6000          -- a safety cap on what one scan may keep (the owner's whole auction house is about 6600 items, gear a part of it)
SS.FILL_BUDGET_MS = 4        -- per frame while working out stats after a scan
SS.FILL_RETRY = 1.0          -- seconds between passes over items the game is still loading
SS.FILL_TRIES = 20

---------------------------------------------------------------------------
-- The stats you can search by
---------------------------------------------------------------------------
-- token -> the game's stat keys it adds up (Classic-era items name spell power, healing and mana regeneration in several ways).
SS.STATS = {
  { "STR", "Strength", { "ITEM_MOD_STRENGTH_SHORT" }, "primary" },
  { "AGI", "Agility", { "ITEM_MOD_AGILITY_SHORT" }, "primary" },
  { "STA", "Stamina", { "ITEM_MOD_STAMINA_SHORT" }, "primary" },
  { "INT", "Intellect", { "ITEM_MOD_INTELLECT_SHORT" }, "primary" },
  { "SPI", "Spirit", { "ITEM_MOD_SPIRIT_SHORT" }, "primary" },
  { "SP", "Spell power", { "ITEM_MOD_SPELL_POWER_SHORT", "ITEM_MOD_SPELL_DAMAGE_DONE_SHORT" }, "caster" },
  { "HEAL", "Healing", { "ITEM_MOD_SPELL_HEALING_DONE_SHORT" }, "caster" },
  { "MP5", "Mana per 5 sec", { "ITEM_MOD_MANA_REGENERATION_SHORT", "ITEM_MOD_POWER_REGEN0_SHORT" }, "caster", "Mana/5" },
  { "SCRIT", "Spell crit", { "ITEM_MOD_SPELL_CRIT_RATING_SHORT" }, "caster" },
  { "SHIT", "Spell hit", { "ITEM_MOD_SPELL_HIT_RATING_SHORT" }, "caster" },
  { "PEN", "Spell penetration", { "ITEM_MOD_SPELL_PENETRATION_SHORT" }, "caster", "Spell pen" },
  { "AP", "Attack power", { "ITEM_MOD_ATTACK_POWER_SHORT" }, "physical" },
  { "RAP", "Ranged attack power", { "ITEM_MOD_RANGED_ATTACK_POWER_SHORT" }, "physical", "Ranged AP" },
  { "CRIT", "Crit", { "ITEM_MOD_CRIT_RATING_SHORT", "ITEM_MOD_CRIT_MELEE_RATING_SHORT", "ITEM_MOD_CRIT_RANGED_RATING_SHORT" }, "physical" },
  { "HIT", "Hit", { "ITEM_MOD_HIT_RATING_SHORT", "ITEM_MOD_HIT_MELEE_RATING_SHORT", "ITEM_MOD_HIT_RANGED_RATING_SHORT" }, "physical" },
  { "HASTE", "Haste", { "ITEM_MOD_HASTE_RATING_SHORT" }, "physical" },
  { "EXP", "Expertise", { "ITEM_MOD_EXPERTISE_RATING_SHORT" }, "physical" },
  { "DPS", "Weapon DPS", { "ITEM_MOD_DAMAGE_PER_SECOND_SHORT" }, "physical" },
  { "HP5", "Health per 5 sec", { "ITEM_MOD_HEALTH_REGEN_SHORT", "ITEM_MOD_HEALTH_REGENERATION_SHORT" }, "defence", "Health/5" },
  { "ARMOR", "Armour", { "RESISTANCE0_NAME" }, "defence" },
  { "DEF", "Defence", { "ITEM_MOD_DEFENSE_SKILL_RATING_SHORT" }, "defence" },
  { "DODGE", "Dodge", { "ITEM_MOD_DODGE_RATING_SHORT" }, "defence" },
  { "PARRY", "Parry", { "ITEM_MOD_PARRY_RATING_SHORT" }, "defence" },
  { "BLOCK", "Block", { "ITEM_MOD_BLOCK_RATING_SHORT" }, "defence" },
  { "BLOCKV", "Block value", { "ITEM_MOD_BLOCK_VALUE_SHORT" }, "defence" },
  { "RFIRE", "Fire resistance", { "RESISTANCE2_NAME" }, "resist", "Fire res" },
  { "RNAT", "Nature resistance", { "RESISTANCE3_NAME" }, "resist", "Nature res" },
  { "RFROST", "Frost resistance", { "RESISTANCE4_NAME" }, "resist", "Frost res" },
  { "RSHAD", "Shadow resistance", { "RESISTANCE5_NAME" }, "resist", "Shadow res" },
  { "RARC", "Arcane resistance", { "RESISTANCE6_NAME" }, "resist", "Arcane res" },
}
SS.GROUPS = { { "primary", "Primary" }, { "caster", "Casting" }, { "physical", "Physical" }, { "defence", "Defence" }, { "resist", "Resistances" } }
SS.byToken, SS.tokenOfKey = {}, {}
for i, s in ipairs(SS.STATS) do
  local t = { token = s[1], label = s[2], keys = s[3], group = s[4], short = s[5] or s[2], order = i }
  SS.byToken[t.token] = t
  for _, k in ipairs(t.keys) do SS.tokenOfKey[k] = t.token end
end
-- A stat key the list above does not know (a client-specific one) still counts: it is shown under its own name (the game's label when it
-- has one) and can be searched like the rest.
function SS.Token(key)
  local t = SS.tokenOfKey[key]
  if t then return t end
  if not SS.byToken[key] then
    local label = rawget(_G, key)
    label = (type(label) == "string" and label ~= "" and not label:find("%%")) and label or key:gsub("^ITEM_MOD_", ""):gsub("_SHORT$", ""):gsub("_", " "):lower()
    SS.byToken[key] = { token = key, label = label, keys = { key }, group = "other", short = label, order = 1000 }
    SS.tokenOfKey[key] = key
  end
  return key
end
-- An item's stats added up by token: { STA = 12, SP = 18, ... }.
function SS.Totals(st)
  local out = {}
  for k, v in pairs(st or {}) do
    if type(v) == "number" and v ~= 0 then
      local t = SS.Token(k)
      out[t] = (out[t] or 0) + v
    end
  end
  return out
end

---------------------------------------------------------------------------
-- Slots and kinds
---------------------------------------------------------------------------
SS.SLOTS = {
  { "head", "Head", { INVTYPE_HEAD = true } }, { "neck", "Neck", { INVTYPE_NECK = true } }, { "shoulder", "Shoulder", { INVTYPE_SHOULDER = true } },
  { "back", "Back", { INVTYPE_CLOAK = true } }, { "chest", "Chest", { INVTYPE_CHEST = true, INVTYPE_ROBE = true } },
  { "wrist", "Wrist", { INVTYPE_WRIST = true } }, { "hands", "Hands", { INVTYPE_HAND = true } }, { "waist", "Waist", { INVTYPE_WAIST = true } },
  { "legs", "Legs", { INVTYPE_LEGS = true } }, { "feet", "Feet", { INVTYPE_FEET = true } }, { "finger", "Finger", { INVTYPE_FINGER = true } },
  { "trinket", "Trinket", { INVTYPE_TRINKET = true } },
  { "onehand", "One-hand weapon", { INVTYPE_WEAPON = true, INVTYPE_WEAPONMAINHAND = true, INVTYPE_WEAPONOFFHAND = true } },
  { "twohand", "Two-hand weapon", { INVTYPE_2HWEAPON = true } },
  { "offhand", "Off-hand / shield", { INVTYPE_SHIELD = true, INVTYPE_HOLDABLE = true } },
  { "ranged", "Ranged / relic", { INVTYPE_RANGED = true, INVTYPE_RANGEDRIGHT = true, INVTYPE_THROWN = true, INVTYPE_RELIC = true } },
}
SS.slotByID = {}
for _, s in ipairs(SS.SLOTS) do SS.slotByID[s[1]] = s end
SS.ARMOR = { { "cloth", "Cloth", 1 }, { "leather", "Leather", 2 }, { "mail", "Mail", 3 }, { "plate", "Plate", 4 } }
SS.armorByID = {}
for _, a in ipairs(SS.ARMOR) do SS.armorByID[a[1]] = a end
function SS.SlotName(eq)
  for _, s in ipairs(SS.SLOTS) do if s[3][eq] then return s[2] end end
  return nil
end

---------------------------------------------------------------------------
-- The index
---------------------------------------------------------------------------
local function realmKey()
  local p = SC.player or {}
  return tostring(p.realm or "?") .. "-" .. tostring(p.faction or "?")
end
SS.RealmKey = realmKey
function SS:Index()
  local db = SC.db
  if type(db) ~= "table" then return { items = {} } end
  db.statIndex = type(db.statIndex) == "table" and db.statIndex or {}
  local k = realmKey()
  local x = db.statIndex[k]
  if type(x) ~= "table" or type(x.items) ~= "table" then x = { items = {} }; db.statIndex[k] = x end
  return x
end
function SS:Count()
  local n, ready = 0, 0
  for _, e in pairs(SS:Index().items) do n = n + 1; if type(e.st) == "table" then ready = ready + 1 end end
  return n, ready
end

-- "itemID:suffixID" from a link: the same item with another random roll is another entry; the player-specific fields are left out.
function SS.KeyOf(link, itemID)
  if type(link) ~= "string" or (issecretvalue and issecretvalue(link)) then return itemID and tostring(itemID) .. ":0" or nil end
  local s = link:match("|H(item:[^|]+)|h") or link:match("^(item:[%-%d:]+)")
  if not s then return itemID and tostring(itemID) .. ":0" or nil end
  local f, i = {}, 0
  for part in (s:sub(6) .. ":"):gmatch("([^:]*):") do i = i + 1; f[i] = part end
  local id = tonumber(f[1]) or itemID
  local suffix = tonumber(f[7]) or 0
  if not id then return nil end
  return tostring(id) .. ":" .. tostring(suffix)
end

-- Gear only: weapons (class 2) and armour (class 4) that go in a slot. Read from the game's instant item info (no item load needed).
function SS.Equippable(itemID)
  local CI = rawget(_G, "C_Item")
  local fn = (CI and CI.GetItemInfoInstant) or rawget(_G, "GetItemInfoInstant")
  if not (fn and itemID) then return false end
  local ok, _, _, _, equipLoc, _, classID = pcall(fn, itemID)
  if not ok then return false end
  classID = U.Num(classID)
  if classID ~= 2 and classID ~= 4 then return false end
  return type(equipLoc) == "string" and equipLoc ~= "" and equipLoc ~= "INVTYPE_NON_EQUIP" and equipLoc ~= "INVTYPE_NON_EQUIP_IGNORE"
    and equipLoc ~= "INVTYPE_BAG" and equipLoc ~= "INVTYPE_TABARD" and equipLoc ~= "INVTYPE_BODY" and equipLoc ~= "INVTYPE_AMMO"
end

local function linkAt(kind, idx)
  if kind == "replicate" then
    local C = rawget(_G, "C_AuctionHouse")
    if C and C.GetReplicateItemLink then return U.Safe(C.GetReplicateItemLink, idx) end
  elseif kind == "classic" then
    local f = rawget(_G, "GetAuctionItemLink")
    if f then return U.Safe(f, "list", idx) end
  end
  return nil
end

-- One listing read by the scanner (complete rows only): kept when it is gear.
function SS.OnRow(job, idx, itemID, count, buyout)
  if not (job and itemID and count and buyout and count > 0 and buyout > 0) then return end
  if job.statsSkip and job.statsSkip[itemID] then return end
  job.statsEq = job.statsEq or {}
  local eq = job.statsEq[itemID]
  if eq == nil then eq = SS.Equippable(itemID); job.statsEq[itemID] = eq end
  if not eq then return end
  local link = linkAt(job.kind, idx)
  if type(link) ~= "string" or (issecretvalue and issecretvalue(link)) then return end
  local key = SS.KeyOf(link, itemID)
  if not key then return end
  job.statsBy = job.statsBy or {}
  local e = job.statsBy[key]
  local unit = buyout / count
  if not e then
    e = { l = link, id = itemID, p = unit, q = 0, n = 0 }
    job.statsBy[key] = e
    job.statsN = (job.statsN or 0) + 1
  end
  if unit < e.p then e.p = unit; e.l = link end
  e.q = e.q + count
  e.n = e.n + 1
end

-- A finished full scan: the index becomes exactly what it found (sold and expired gear is gone). Stats already worked out for a link are
-- kept (they never change for the same link); the rest are filled in the background.
function SS.OnScanDone(job)
  if not job or not job.statsBy then return 0 end
  local x = SS:Index()
  local old = x.items
  local items, n = {}, 0
  for key, e in pairs(job.statsBy) do
    if n >= SS.MAX_ITEMS then break end
    local o = old[key]
    if o and type(o.st) == "table" then
      e.st, e.nm, e.ql, e.il, e.lv, e.eq, e.cl, e.sc = o.st, o.nm, o.ql, o.il, o.lv, o.eq, o.cl, o.sc
    end
    items[key] = e
    n = n + 1
  end
  x.items, x.at, x.scanned = items, time and time() or 0, n
  SS:Fill()
  SC:Fire("SC_STATSEARCH_UPDATED", n)
  return n
end

-- Work out one entry's facts and stats from its link. true when done (or never possible), false while the game is still loading it.
function SS:Read(e)
  local info = U.ItemInfo(e.l)
  if not info then
    local CI = rawget(_G, "C_Item")
    if CI and CI.RequestLoadItemDataByID and e.id then U.Safe(CI.RequestLoadItemDataByID, e.id) end
    return false
  end
  e.nm, e.ql, e.il, e.lv = info.name, U.Num(info.quality), U.Num(info.ilvl), U.Num(info.reqLevel)
  e.eq, e.cl, e.sc = info.equipLoc, U.Num(info.classID), U.Num(info.subclassID)
  local st = {}
  for k, v in pairs(U.ItemStats(e.l) or {}) do
    local num = U.ReadableNum and U.ReadableNum(v) or (type(v) == "number" and v or nil)
    if type(k) == "string" and num and num ~= 0 then st[k] = num end
  end
  e.st = st
  return true
end

-- Fill in what is missing, a slice per frame; items still loading are tried again a few times.
function SS:Fill()
  if SS.filling then SS.fillAgain = true return end
  SS.filling = true
  local tries = 0
  local keys = {}
  for k, e in pairs(SS:Index().items) do if type(e.st) ~= "table" then keys[#keys + 1] = k end end
  local i = 1
  local function step()
    local x = SS:Index().items
    local clock = rawget(_G, "debugprofilestop")
    local t0 = clock and clock()
    local waiting = {}
    local k = 0
    while i <= #keys do
      local e = x[keys[i]]
      if e and type(e.st) ~= "table" and not SS:Read(e) then waiting[#waiting + 1] = keys[i] end
      i = i + 1; k = k + 1
      if clock then if k % 10 == 0 and clock() - t0 >= SS.FILL_BUDGET_MS then break end elseif k >= 60 then break end
    end
    SS.pendingStats = #keys - i + 1 + #waiting
    if i <= #keys then
      SS.carry = SS.carry or {}
      for _, w in ipairs(waiting) do SS.carry[#SS.carry + 1] = w end
      C_Timer.After(0, step); return
    end
    for _, w in ipairs(SS.carry or {}) do waiting[#waiting + 1] = w end
    SS.carry = nil
    SC:Fire("SC_STATSEARCH_UPDATED")
    tries = tries + 1
    if #waiting > 0 and tries < SS.FILL_TRIES then
      keys, i = waiting, 1
      C_Timer.After(SS.FILL_RETRY, step)
      return
    end
    SS.pendingStats = #waiting
    SS.filling = false
    if SS.fillAgain then SS.fillAgain = nil; SS:Fill() end
  end
  if #keys == 0 then SS.filling = false; SS.pendingStats = 0; return end
  C_Timer.After(0, step)
end

-- The game says an item has loaded: read the entries that were waiting for it (after the retries above gave up, too).
SC:On("GET_ITEM_INFO_RECEIVED", function(_, itemID, ok)
  itemID = U.Num(itemID)
  if not itemID or ok == false then return end
  local done = 0
  for _, e in pairs(SS:Index().items) do
    if e.id == itemID and type(e.st) ~= "table" and SS:Read(e) then done = done + 1 end
  end
  if done > 0 then SC:Fire("SC_STATSEARCH_UPDATED") end
end)

---------------------------------------------------------------------------
-- The search
---------------------------------------------------------------------------
-- q = { stats = { [token] = minimum (0 or nil = any amount) }, mode = "any" | "all", slot = SS.SLOTS id, armor = SS.ARMOR id,
--       minLevel, maxLevel (required level), maxPrice (copper per item), usable (required level at most yours), text (name contains),
--       sort = "price" | "total" | "perpoint" | a token (most of that stat) }
-- Returns { { e = entry, key, sel = { [token] = value }, total, perPoint } ... } sorted, at most SS.MAX_RESULTS, and the number that matched.
function SS:Find(q, index)
  q = q or {}
  local items = (index or SS:Index()).items
  local want, nWant = {}, 0
  for tok, min in pairs(q.stats or {}) do want[tok] = tonumber(min) or 0; nWant = nWant + 1 end
  local mode = q.mode == "all" and "all" or "any"
  local slot = q.slot and SS.slotByID[q.slot]
  local armor = q.armor and SS.armorByID[q.armor]
  local text = type(q.text) == "string" and q.text ~= "" and q.text:lower() or nil
  local myLevel = U.Num(SC.player and SC.player.level) or (UnitLevel and U.Num(U.Safe(UnitLevel, "player"))) or 60
  local out = {}
  for key, e in pairs(items) do
    local st = type(e.st) == "table" and e.st or nil
    local ok = st ~= nil
    if ok and slot and not slot[3][e.eq or ""] then ok = false end
    if ok and armor and not (e.cl == 4 and e.sc == armor[3]) then ok = false end
    if ok and q.minLevel and (e.lv or 0) < q.minLevel then ok = false end
    if ok and q.maxLevel and (e.lv or 0) > q.maxLevel then ok = false end
    if ok and q.usable and (e.lv or 0) > myLevel then ok = false end
    if ok and q.maxPrice and (e.p or 0) > q.maxPrice then ok = false end
    if ok and text and not tostring(e.nm or ""):lower():find(text, 1, true) then ok = false end
    local sel, total = {}, 0
    if ok then
      local tot = SS.Totals(st)
      if nWant > 0 then
        local met = 0
        for tok, min in pairs(want) do
          local v = tot[tok] or 0
          if v > 0 then sel[tok] = v; total = total + v end
          if v > 0 and v >= min then met = met + 1 end
        end
        if mode == "all" and met < nWant then ok = false elseif mode == "any" and met == 0 then ok = false end
      else
        for tok, v in pairs(tot) do if v > 0 and tok ~= "ARMOR" and tok ~= "DPS" then total = total + v end end
      end
    end
    if ok then
      out[#out + 1] = { e = e, key = key, sel = sel, total = total, perPoint = total > 0 and (e.p or 0) / total or math.huge }
    end
  end
  local s = q.sort or "price"
  local function byPrice(a, b) if (a.e.p or 0) ~= (b.e.p or 0) then return (a.e.p or 0) < (b.e.p or 0) end return a.key < b.key end
  local cmp
  if s == "total" then cmp = function(a, b) if a.total ~= b.total then return a.total > b.total end return byPrice(a, b) end
  elseif s == "perpoint" then cmp = function(a, b) if a.perPoint ~= b.perPoint then return a.perPoint < b.perPoint end return byPrice(a, b) end
  elseif SS.byToken[s] then cmp = function(a, b) local x, y = a.sel[s] or 0, b.sel[s] or 0; if x ~= y then return x > y end return byPrice(a, b) end
  else cmp = byPrice end
  table.sort(out, cmp)
  local matched = #out
  for i = #out, SS.MAX_RESULTS + 1, -1 do out[i] = nil end
  return out, matched
end

-- The stat tokens that occur in the index (for the picker: stats no listed item has are shown quieter).
function SS:Present()
  local seen = {}
  for _, e in pairs(SS:Index().items) do
    if type(e.st) == "table" then for k in pairs(e.st) do seen[SS.Token(k)] = true end end
  end
  return seen
end

---------------------------------------------------------------------------
-- Acting on a result: the game's own search for that item (you check the roll and buy it there)
---------------------------------------------------------------------------
function SS:SearchAH(e)
  if not e then return false end
  local AH = rawget(_G, "AuctionHouseFrame")
  local name = e.nm or (e.l and e.l:match("%[(.-)%]"))
  if not name then return false end
  if AH and AH.IsShown and AH:IsShown() and AH.SearchBar then
    local sb = AH.SearchBar
    local ok = pcall(function()
      if sb.SetSearchText then sb:SetSearchText(name) elseif sb.SearchBox then sb.SearchBox:SetText(name) end
      if sb.StartSearch then sb:StartSearch() end
    end)
    if ok then return true end
  end
  local box = rawget(_G, "BrowseName")   -- the classic auction house
  if box and box.SetText and box.IsVisible and box:IsVisible() then
    box:SetText(name)
    local go = rawget(_G, "AuctionFrameBrowse_Search")
    if go then pcall(go) end
    return true
  end
  return false
end

SS.Scanner = M.Scanner
