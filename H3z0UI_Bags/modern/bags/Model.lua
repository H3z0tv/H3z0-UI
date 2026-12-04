-- Stormcall Bags: what's in your bags, and what Stormcall thinks of it.
--
-- One scan builds the item list; every item gets exactly one section and
-- any number of badges. The judgement is never made here: Market says what
-- to do with an item (sell, keep, send to an alt), GearSense says whether
-- gear is better for your specs (through Market and SC.Gear), and Bags
-- only arranges and shows it. Without Market, sections come from item type.
--
-- item = { bag, slot, itemID, link, count, quality, icon, name, ilvl, reqLevel,
--          classID, subclassID, equipLoc, bound, locked, isNew, section,
--          badges = { upgrade, keep, junk, sell, new, quest, protected, wish }, rec }

local SC = H3z0UI_SB
local U = SC.U
local B = {}
SC.Bags = B

-- Forever's bag indexes (Enum.BagIndex, forever branch, build 70532;
-- docs/research/BAGS_RESEARCH.md): 0 backpack, 1-4 bags, 5 reagent bag,
-- -1 KEYRING (not the bank), 6-14 character bank tabs. There is no
-- Classic-style bank container.
local BI = Enum and Enum.BagIndex or {}
B.KEYRING = BI.Keyring or -1
B.REAGENT = BI.ReagentBag or 5
B.BANKTABS = {}
for i = 1, 9 do B.BANKTABS[i] = BI["CharacterBankTab_" .. i] or (5 + i) end

-- Sections, in display order. Each says what earns an item a place.
B.sections = {
  { id = "new",        label = "New",              color = "storm" },
  { id = "upgrades",   label = "Upgrades",         color = "ok" },
  { id = "keep",       label = "Kept for your specs", color = "storm" },
  { id = "equipment",  label = "Equipment",        color = "text" },
  { id = "quest",      label = "Quest",            color = "gold" },
  { id = "consumable", label = "Consumables",      color = "text" },
  { id = "keys",       label = "Keys",             color = "gold" },
  { id = "profession", label = "Professions",      color = "ok" },
  { id = "tradegoods", label = "Trade goods",      color = "text" },
  { id = "transfer",   label = "For your alts",    color = "void" },
  { id = "sell",       label = "To sell",          color = "gold" },
  { id = "junk",       label = "Junk",             color = "muted" },
  { id = "other",      label = "Other",            color = "muted" },
}
B.sectionByID = {}
for i, s in ipairs(B.sections) do s.order = i; B.sectionByID[s.id] = s end

B.defaults = {
  enabled = true,        -- replace the default bags
  view = "sections",     -- slots (physical: every real bag slot, empty ones too) | sections | grid | list (categorised, virtual)
  listDensity = "comfortable",  -- list view rows: comfortable (two lines) | compact (one line)
  iconSize = 34,         -- retired (no control): tiles are a fixed size
  columns = 10,          -- retired (no control): width is in section columns, set by the grip or the Bags tab
  newSection = true,     -- recently looted items in their own section
  holdWhileOpen = true,  -- while the bags are open nothing changes section: new items stay where they appear until you reopen the bags or press Sort
  itemLevel = true,
  junkDim = true,
  questBorder = true,     -- quest items: a gold border and a larger ! (a quest starter: a gold ! badge)
  cdNumbers = true,      -- 0.4.14: the countdown number on the cooldown swipe of a used item
  sortBy = "quality",    -- quality | ilvl | name | type
  counts = true,         -- "your characters have" on item tooltips
  hidden = {},           -- [sectionID] = true
  catView = "sections",  -- the categorised view last used (what the Categories switch returns to)
  compact = false,       -- smaller tiles, for a narrow window (B:SetCompact; the AH workspace uses it)
  fixedHeight = false,   -- set once the player resizes by hand: the window then keeps the height they chose (otherwise it fits its content)
  dropFallback = true,   -- help a drop land in the tile you chose when the game's own click did not place it (paused for the session if it ever misbehaves; see Move.lua)
  blizzardBank = false,  -- at the banker show the game's own bank window instead of Stormcall's Bank window
  slotBarBags = false,   -- the Bags window's bag-slots strip left open (SlotBar.lua): it opens with the window
  slotBarBank = false,   -- the same for the Bank window's bank bag slots
}

function B:Get(k)
  local s = SC.db and type(SC.db.bags) == "table" and SC.db.bags or {}
  local v = s[k]
  if v == nil then v = B.defaults[k] end
  return v
end

function B:Set(k, v)
  for _, w in pairs(B.windows or {}) do if w.state then w.state.held = nil end end
  if B.defaults[k] == nil then return false end
  SC.db.bags = type(SC.db.bags) == "table" and SC.db.bags or {}
  SC.db.bags[k] = v
  SC:Fire("SC_BAGS_CHANGED", k, v)
  return true
end

---------------------------------------------------------------------------
-- Custom sections: you can pin an item to a section of your own.
---------------------------------------------------------------------------
function B:Custom()
  SC.db.bags = type(SC.db.bags) == "table" and SC.db.bags or {}
  SC.db.bags.custom = type(SC.db.bags.custom) == "table" and SC.db.bags.custom or {}
  return SC.db.bags.custom
end
function B:Pin(itemID, name)
  if not itemID then return false end
  B:Custom()[itemID] = (name and name ~= "") and name or nil
  SC:Fire("SC_BAGS_CHANGED", "custom")
  return true
end

---------------------------------------------------------------------------
-- Classifying one item
---------------------------------------------------------------------------
local transferActions = { bank = true, enchanter = true, crafter = true }
local sellActions = { vendor = true, auction = true }

-- What an item IS decides its section unless Market says more (upgrade, keep, sell, send to an alt). SC.Items (core) holds
-- the rule: profession tools are always under Professions and never marked to sell; quest items, keys and consumables
-- (potions, elixirs, flasks, food, drink, bandages, scrolls, item enhancements, ammunition, spell reagents) keep their own
-- section even when Market would sell or mail them (the sell badge stays, so #sell still finds them). A section you pinned
-- an item to always wins.
local function bySection(it)
  local Items = SC.Items
  if Items then return Items:Section(it.itemID, it.classID, it.subclassID, it.quality) end
  local c = it.classID
  if c == 12 then return "quest" end
  if c == 2 or c == 4 then return "equipment" end
  if c == 0 then return "consumable" end
  if c == 7 then return "tradegoods" end
  return "other"
end
B.SectionByType = bySection

function B:Classify(it, info)
  local badges = {}
  it.badges = badges
  local Items = SC.Items
  local tool = Items and Items:Tool(it.itemID)
  local kept = tool or it.classID == 12   -- never junk, whatever the quality
  if it.quality == 0 and not kept then badges.junk = true end
  if it.isNew then badges.new = true end
  local rec = SC.Market and SC.Market.Advise and U.Safe(SC.Market.Advise, SC.Market, info) or nil
  it.rec = rec
  if rec then
    if rec.protected then badges.protected = true end
    if rec.action == "equip" then badges.upgrade = true end
    if rec.action == "spec" then badges.keep = true end
    if rec.action == "quest" then badges.quest = true end
    if sellActions[rec.action] and it.quality ~= 0 and not rec.protected then badges.sell = true end
  end
  if it.isQuest or it.questStarter then badges.quest = true; badges.sell = nil end
  if tool then badges.protected = true; badges.sell = nil end
  if SC.GearSense and SC.GearSense.Wished and SC.GearSense:Wished(it.itemID) then badges.wish = true end
  local pinned = B:Custom()[it.itemID]
  if pinned then return "custom:" .. pinned end
  if tool then return bySection(it) end
  if rec and rec.action == "equip" then return "upgrades" end
  if badges.new and B:Get("newSection") then return "new" end
  if badges.junk then return "junk" end
  local own = bySection(it)
  if own == "quest" or own == "keys" then return own end
  if rec then
    if rec.action == "spec" or rec.action == "hold" then return "keep" end
    if rec.action == "quest" then return "quest" end
    if rec.action == "profession" then return "profession" end
    if own == "consumable" and (transferActions[rec.action] or sellActions[rec.action]) then return own end
    if transferActions[rec.action] then return "transfer" end
    if sellActions[rec.action] then return "sell" end
  end
  return own
end

---------------------------------------------------------------------------
-- Scanning
---------------------------------------------------------------------------
function B:BagList(bank)
  local out = {}
  if bank then
    for _, b in ipairs(B.BANKTABS) do table.insert(out, b) end
  else
    for b = 0, 4 do table.insert(out, b) end
    table.insert(out, B.REAGENT)
    table.insert(out, B.KEYRING)
  end
  return out
end

local function itemLevel(link, bag, slot)
  if C_Item and C_Item.GetCurrentItemLevel and ItemLocation and ItemLocation.CreateFromBagAndSlot then
    local loc = U.Safe(ItemLocation.CreateFromBagAndSlot, ItemLocation, bag, slot)
    local v = loc and U.Num(U.Safe(C_Item.GetCurrentItemLevel, loc))
    if v then return v end
  end
  if C_Item and C_Item.GetDetailedItemLevelInfo then
    local v = U.Num(U.Safe(C_Item.GetDetailedItemLevelInfo, link))
    if v then return v end
  end
  return nil
end

function B:Scan(bank)
  local items, total, free = {}, 0, 0
  local unresolved = 0
  local empties = {}
  B.emptySlots = empties   -- the free slots, in bag order: a free tile in the grid is one of these
  for _, bag in ipairs(B:BagList(bank)) do
    local n = U.Num(U.Safe(C_Container.GetContainerNumSlots, bag)) or 0
    -- A quiver, ammo pouch, herb or soul bag only takes its own kind of item: its
    -- empty slots are not room for loot (live report: "inventory is full" while
    -- the window said 5 free). Its items are still listed; its empty slots are not
    -- counted as free, nor in the total.
    local special = false
    if C_Container.GetContainerNumFreeSlots and bag ~= B.KEYRING then
      local _, family = U.Safe(C_Container.GetContainerNumFreeSlots, bag)
      family = U.Num(family)
      special = family ~= nil and family ~= 0
    end
    -- The keyring's slots don't count as bag space.
    if bag ~= B.KEYRING and not special then total = total + n end
    for slot = 1, n do
      local info = U.Safe(C_Container.GetContainerItemInfo, bag, slot)
      if info and info.itemID then
        local ii = U.ItemInfo(info.hyperlink or info.itemID) or {}
        if not ii.name then unresolved = unresolved + 1 end   -- the client has not told us about this item yet (GET_ITEM_INFO_RECEIVED follows)
        local it = {
          bag = bag, slot = slot, itemID = info.itemID, link = info.hyperlink, count = info.stackCount or 1,
          quality = info.quality or ii.quality or 1, icon = info.iconFileID or ii.icon, name = ii.name or "?",
          reqLevel = ii.reqLevel, classID = ii.classID, subclassID = ii.subclassID, equipLoc = ii.equipLoc, type = ii.type, subtype = ii.subtype,
          bound = info.isBound and true or false, locked = info.isLocked and true or false,
          isNew = (C_NewItems and C_NewItems.IsNewItem and U.Safe(C_NewItems.IsNewItem, bag, slot)) and true or false,
        }
        -- quest items: the game's own answer (an item for a quest, or one that starts a quest you don't have yet), else the Quest type
        local qi = C_Container.GetContainerItemQuestInfo and U.Safe(C_Container.GetContainerItemQuestInfo, bag, slot)
        if type(qi) == "table" then
          it.isQuest = (qi.isQuestItem or (qi.questID and qi.questID ~= 0)) and true or false
          it.questStarter = (qi.questID and qi.questID ~= 0 and not qi.isActive) and true or false
        elseif GetContainerItemQuestInfo then
          local isQ, qid, active = U.Safe(GetContainerItemQuestInfo, bag, slot)
          it.isQuest = (isQ or (qid and qid ~= 0)) and true or false
          it.questStarter = (qid and qid ~= 0 and not active) and true or false
        end
        if it.classID == 12 then it.isQuest = true end
        local isGear = it.equipLoc and it.equipLoc ~= "" and it.equipLoc ~= "INVTYPE_NON_EQUIP_IGNORE"
        it.ilvl = isGear and (itemLevel(it.link, bag, slot) or ii.ilvl) or nil
        it.section = B:Classify(it, info)
        if bag == B.KEYRING then it.section = "keys" end
        table.insert(items, it)
      elseif bag ~= B.KEYRING and not special then
        free = free + 1
        empties[#empties + 1] = { bag, slot }
      end
    end
  end
  B.unresolved = unresolved
  return items, total, free
end

---------------------------------------------------------------------------
-- Physical slots: every real bag slot in bag order, empty ones included.
-- This is what the "slots" view draws (each tile maps to one real bag,slot),
-- as opposed to the categorised views, whose tiles are a presentation.
---------------------------------------------------------------------------
function B:BagName(bag, bank)
  if bag == 0 then return "Backpack" end
  if bag == B.KEYRING then return "Keyring" end
  if bag == B.REAGENT then return "Reagent bag" end
  for i, b in ipairs(B.BANKTABS) do if b == bag then return "Bank tab " .. i end end
  local n = C_Container and C_Container.GetBagName and U.Safe(C_Container.GetBagName, bag)
  if type(n) ~= "string" or n == "" then n = GetBagName and U.Safe(GetBagName, bag) end
  if type(n) == "string" and n ~= "" then return n end
  return "Bag " .. tostring(bag)
end

-- -> { { bag, size, used, family, special, name, slots = { [slot] = item or false } } }
function B:SlotBlocks(bank, items)
  local at = {}
  for _, it in ipairs(items or {}) do if it.bag and it.slot and not it.saved then at[it.bag .. ":" .. it.slot] = it end end
  local out = {}
  for _, bag in ipairs(B:BagList(bank)) do
    local n = U.Num(U.Safe(C_Container.GetContainerNumSlots, bag)) or 0
    if n > 0 then
      local family = 0
      if C_Container.GetContainerNumFreeSlots and bag ~= B.KEYRING then
        local _, f = U.Safe(C_Container.GetContainerNumFreeSlots, bag)
        family = U.Num(f) or 0
      end
      local slots, used = {}, 0
      for s = 1, n do
        local it = at[bag .. ":" .. s]
        slots[s] = it or false
        if it then used = used + 1 end
      end
      table.insert(out, { bag = bag, size = n, used = used, family = family, special = family ~= 0, name = B:BagName(bag, bank), slots = slots })
    end
  end
  return out
end

---------------------------------------------------------------------------
-- Sorting within a section
---------------------------------------------------------------------------
B.sorters = {
  quality = function(a, b)
    if a.quality ~= b.quality then return a.quality > b.quality end
    if (a.ilvl or 0) ~= (b.ilvl or 0) then return (a.ilvl or 0) > (b.ilvl or 0) end
    if a.name ~= b.name then return a.name < b.name end
    return a.count > b.count
  end,
  ilvl = function(a, b)
    if (a.ilvl or 0) ~= (b.ilvl or 0) then return (a.ilvl or 0) > (b.ilvl or 0) end
    if a.quality ~= b.quality then return a.quality > b.quality end
    return a.name < b.name
  end,
  name = function(a, b) if a.name ~= b.name then return a.name < b.name end return a.count > b.count end,
  type = function(a, b)
    if (a.classID or 99) ~= (b.classID or 99) then return (a.classID or 99) < (b.classID or 99) end
    if (a.subclassID or 99) ~= (b.subclassID or 99) then return (a.subclassID or 99) < (b.subclassID or 99) end
    return a.name < b.name
  end,
}

-- items -> { { id, label, color, items } } in display order, empty and
-- hidden sections left out; custom sections after the built-in ones.
function B:Group(items)
  local by, customs = {}, {}
  for _, it in ipairs(items) do
    by[it.section] = by[it.section] or {}
    table.insert(by[it.section], it)
    if it.section:find("^custom:") and not customs[it.section] then customs[it.section] = true end
  end
  local sort = B.sorters[B:Get("sortBy")] or B.sorters.quality
  local hidden = B:Get("hidden") or {}
  local out = {}
  local function add(id, label, color)
    local list = by[id]
    if list and #list > 0 and not hidden[id] then
      table.sort(list, sort)
      table.insert(out, { id = id, label = label, color = color, items = list })
    end
  end
  for _, s in ipairs(B.sections) do
    if s.id == "upgrades" then
      local names = {}
      for id in pairs(customs) do table.insert(names, id) end
      table.sort(names)
      add(s.id, s.label, s.color)
      for _, id in ipairs(names) do add(id, id:sub(8), "gold") end
    else
      add(s.id, s.label, s.color)
    end
  end
  return out
end

---------------------------------------------------------------------------
-- Search: words match the name; #tags and comparisons filter.
--   #upgrade #keep #protected #junk #sell #quest #new #gear #boe #bound #wish #alt
--   ilvl>20 ilvl<=30 lvl>=40 q:rare (poor common uncommon rare epic)
--   -word or -#tag excludes. Everything must match. A word of 3+ letters also matches the item type, subtype and equipment slot.
---------------------------------------------------------------------------
B.qualityNames = { poor = 0, junk = 0, common = 1, uncommon = 2, green = 2, rare = 3, blue = 3, epic = 4, purple = 4, legendary = 5 }
B.tags = {
  upgrade = function(it) return it.badges.upgrade end,
  keep = function(it) return it.badges.keep end,
  protected = function(it) return it.badges.protected end,
  junk = function(it) return it.badges.junk end,
  sell = function(it) return it.badges.sell or it.badges.junk end,
  quest = function(it) return it.section == "quest" or it.badges.quest end,
  new = function(it) return it.isNew end,
  gear = function(it) return it.classID == 2 or it.classID == 4 end,
  boe = function(it) return (it.classID == 2 or it.classID == 4) and not it.bound end,
  bound = function(it) return it.bound end,
  wish = function(it) return it.badges.wish end,
  alt = function(it) return it.section == "transfer" end,
}

local function compare(v, op, n)
  if v == nil then return false end
  if op == ">" then return v > n elseif op == "<" then return v < n elseif op == ">=" then return v >= n
  elseif op == "<=" then return v <= n else return v == n end
end

-- Lower-case "type subtype slot" of an item, for search. Saved snapshots without them simply match by name.
local slotWords = { INVTYPE_2HWEAPON = "two-hand 2h weapon", INVTYPE_WEAPON = "one-hand weapon", INVTYPE_WEAPONMAINHAND = "main hand weapon", INVTYPE_WEAPONOFFHAND = "off hand weapon",
  INVTYPE_HOLDABLE = "held off hand", INVTYPE_SHIELD = "shield off hand", INVTYPE_RANGED = "ranged", INVTYPE_RANGEDRIGHT = "ranged wand", INVTYPE_THROWN = "thrown ranged",
  INVTYPE_CLOAK = "back cloak", INVTYPE_FINGER = "finger ring", INVTYPE_TRINKET = "trinket", INVTYPE_NECK = "neck amulet", INVTYPE_BODY = "shirt", INVTYPE_ROBE = "chest robe",
  INVTYPE_HEAD = "head", INVTYPE_SHOULDER = "shoulder", INVTYPE_CHEST = "chest", INVTYPE_WAIST = "waist belt", INVTYPE_LEGS = "legs", INVTYPE_FEET = "feet boots",
  INVTYPE_WRIST = "wrist bracers", INVTYPE_HAND = "hands gloves", INVTYPE_BAG = "bag", INVTYPE_QUIVER = "quiver ammo" }
function B:KindText(it)
  if it.kindText then return it.kindText end
  local slot = it.equipLoc and it.equipLoc ~= "" and (slotWords[it.equipLoc] or it.equipLoc:gsub("^INVTYPE_", ""):lower()) or ""
  local t = (((it.type or "") .. " " .. (it.subtype or "") .. " " .. slot):lower())
  it.kindText = t
  return t
end

function B:Matcher(query)
  local tests = {}
  for word in (query or ""):lower():gmatch("%S+") do
    local neg = false
    if word:sub(1, 1) == "-" and #word > 1 then neg = true; word = word:sub(2) end
    local t
    local field, op, num = word:match("^(i?lvl)([<>=]+)(%d+)$")
    if field then
      num = tonumber(num)
      t = function(it) return compare(field == "ilvl" and it.ilvl or it.reqLevel, op, num) end
    elseif word:sub(1, 1) == "#" then
      local tag = B.tags[word:sub(2)]
      t = tag and function(it) return tag(it) and true or false end or function() return false end
    elseif word:find("^q:") then
      local q = B.qualityNames[word:sub(3)]
      t = function(it) return q ~= nil and it.quality == q end
    else
      -- A word matches the name; from three letters on also the item type, subtype and equipment slot ("potion", "cloth", "trinket", "head"),
      -- so one search finds a whole kind of thing without knowing its names.
      local wide = #word >= 3
      t = function(it)
        if (it.name or ""):lower():find(word, 1, true) then return true end
        return wide and B:KindText(it):find(word, 1, true) ~= nil
      end
    end
    table.insert(tests, neg and function(it) return not t(it) end or t)
  end
  return function(it)
    for _, t in ipairs(tests) do if not t(it) then return false end end
    return true
  end
end

---------------------------------------------------------------------------
-- Bank cache and other characters (read-only snapshots)
---------------------------------------------------------------------------
local function charKey() return SC.charKey or ((SC.FullName and SC:FullName("player") or UnitName("player") or "?") .. "-" .. (GetRealmName and GetRealmName() or "?")) end
B.charKey = charKey

-- 0.4.16: the slot total and free count are saved with the snapshot, so another character's bags can say "N free of M" too.
function B:Snapshot(kind, items, total, free)
  SC.db.inventories = type(SC.db.inventories) == "table" and SC.db.inventories or {}
  local k = charKey()
  local c = SC.db.inventories[k] or {}
  local list = {}
  for _, it in ipairs(items) do
    table.insert(list, { itemID = it.itemID, link = it.link, count = it.count, quality = it.quality, icon = it.icon, name = it.name,
      ilvl = it.ilvl, classID = it.classID, subclassID = it.subclassID, equipLoc = it.equipLoc, bound = it.bound })
  end
  c[kind] = { items = list, time = time and time() or 0, total = tonumber(total), free = tonumber(free) }
  c.class = SC.player and SC.player.class
  SC.db.inventories[k] = c
end

-- Characters with a saved inventory -> sorted list of keys.
function B:Characters()
  local out = {}
  for k in pairs(type(SC.db.inventories) == "table" and SC.db.inventories or {}) do table.insert(out, k) end
  table.sort(out)
  return out
end

-- A saved inventory as display items (no live judgement: just sections by type).
function B:Saved(key, kind)
  local c = SC.db.inventories and SC.db.inventories[key]
  local snap = c and c[kind]
  if not snap then return nil end
  local out = {}
  for _, s in ipairs(snap.items) do
    local it = {}
    for k, v in pairs(s) do it[k] = v end
    it.section = bySection(it)
    it.badges = it.section == "junk" and { junk = true } or {}
    it.saved = true
    table.insert(out, it)
  end
  return out, snap.time, snap.total, snap.free
end

-- Totals across characters for one item (the tooltip's "You have" line).
function B:Counts(itemID)
  local out = {}
  for k, c in pairs(type(SC.db.inventories) == "table" and SC.db.inventories or {}) do
    local n, per = 0, { bags = 0, bank = 0 }
    for _, kind in ipairs({ "bags", "bank" }) do
      for _, s in ipairs(c[kind] and c[kind].items or {}) do if s.itemID == itemID then n = n + (s.count or 1); per[kind] = per[kind] + (s.count or 1) end end
    end
    if n > 0 then table.insert(out, { char = k, count = n, bags = per.bags, bank = per.bank }) end
  end
  table.sort(out, function(a, b) return a.count > b.count end)
  return out
end
