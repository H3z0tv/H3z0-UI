-- Stormcall GearSense: Endgame Intelligence (foundation).
--
-- The data structures for serious endgame gearing, without inventing any
-- data. What exists today:
--   * Wishlist: items you want, where they come from (your Atlas loot
--     records or a list's source), and a notice when one drops, is looted
--     or lands in your bags. Shown on the item tooltip.
--   * Loadouts: named equipment sets (leveling, single-target raid,
--     multi-target raid, healing, tanking, PvP, a specific encounter),
--     saved from what you wear. Items in a loadout are protected from
--     selling, auction and disenchant advice.
--   * BiS lists, group (buff/debuff) effects and simulation imports: the
--     registries and their status labels. They hold no data until a
--     researched, versioned list or a validated import is added; nothing is
--     ranked or simulated in game.
-- Docs: docs/GEARSENSE_ROADMAP.md. Every pack registers with SC:RegisterData
-- so tools/patch_update.py reports changes after a patch.

local SC = H3z0UI_SB
local U = SC.U
local G = SC.GearSense

---------------------------------------------------------------------------
-- How sure a gearing claim is. Every list entry and import carries one.
---------------------------------------------------------------------------
G.claim = {
  confirmed   = { label = "Confirmed BiS", rank = 1, desc = "Agreed by current, cited sources for this content and build" },
  candidate   = { label = "BiS candidate", rank = 2, desc = "Researched, not confirmed: sources disagree or are pre-launch" },
  simulated   = { label = "Simulated upgrade", rank = 3, desc = "From a validated, imported Forever simulation" },
  qualitative = { label = "Qualitative upgrade", rank = 4, desc = "Gear Lens's stat-order judgement" },
  situational = { label = "Situational", rank = 5, desc = "Good for a specific fight, resistance or role" },
}

-- Loadout kinds (saved sets).
G.loadoutKinds = {
  leveling = "Leveling", ["raid-st"] = "Single-target raid", ["raid-mt"] = "Multi-target raid", healing = "Healing",
  tanking = "Tanking", pvp = "PvP", encounter = "Encounter",
}

---------------------------------------------------------------------------
-- BiS lists: researched, versioned, per class/spec/role/build/content.
-- list = { id, class, spec, role, build, content, version, sources = {...},
--          entries = { { slot, itemID, name, claim, rank, source = { instance, boss }, note } } }
-- None ship yet: no researched Forever BiS list exists (pre-launch).
---------------------------------------------------------------------------
G.bis = G.bis or {}          -- [id] = list
G.bisByItem = G.bisByItem or {}

local function validList(l)
  if type(l) ~= "table" or not (l.id and l.class and l.spec and l.version and type(l.sources) == "table" and l.sources[1]) then return false end
  for _, e in ipairs(l.entries or {}) do
    if not (e.itemID and e.slot and G.claim[e.claim or ""]) then return false end
  end
  return true
end

function G:RegisterBiS(list)
  if not validList(list) then return false, "a BiS list needs id, class, spec, version, sources and a claim per entry" end
  G.bis[list.id] = list
  for _, e in ipairs(list.entries or {}) do
    G.bisByItem[e.itemID] = G.bisByItem[e.itemID] or {}
    table.insert(G.bisByItem[e.itemID], { list = list, entry = e })
  end
  SC:RegisterData("bis:" .. list.id, { version = list.version, source = table.concat(list.sources, "; "), confidence = "reference",
    affects = { "Gear Lens", "Gold Desk", "Bags", "Atlas" }, tests = { "gearsense.py" } }, list.entries)
  return true
end

-- Lists naming this item, for your class -> { { list, entry } }
function G:BiSFor(itemID)
  local out = {}
  local class = SC.player and SC.player.class
  for _, m in ipairs(G.bisByItem[itemID] or {}) do
    if not class or m.list.class == class then table.insert(out, m) end
  end
  table.sort(out, function(a, b) return G.claim[a.entry.claim].rank < G.claim[b.entry.claim].rank end)
  return out
end

---------------------------------------------------------------------------
-- Composition-aware gearing: your raid, not an assumed ideal one.
--
-- Group effects (buffs, debuffs, support effects) live in a catalog of
-- effects verified for Forever (empty until verified). A saved
-- composition holds:
--   size        10/20/25/40: CONTEXT ONLY, never used in any calculation
--   roster      classes and roles seen in your group (detected where the
--               client allows, or typed); never implies a talent or buff
--   effects     only the effects YOU confirmed are present
--   conditions  fight length, target count, movement, encounter notes
--   talents     your build, when known
-- Everything that changes a recommendation comes from confirmed effects
-- and conditions, so the reason can always be stated ("this group has no
-- hit debuff, so you need 3% more hit from gear"), never from raid size.
-- effect = { id, name, kind = "buff"|"debuff"|"support", stats = { TOKEN = amount }, source, verified,
--            providers = { CLASS, ... } (who MAY provide it: a suggestion to confirm, never assumed) }
---------------------------------------------------------------------------
G.groupEffects = G.groupEffects or {}
function G:RegisterGroupEffect(e)
  if not (e and e.id and e.name and e.source and (e.kind == "buff" or e.kind == "debuff" or e.kind == "support")) then return false end
  G.groupEffects[e.id] = e
  return true
end

-- Raid formats. Which exist in Forever's raids is a launch check.
G.raidFormats = { 10, 20, 25, 40 }
G.raidFormatsConfirmed = false

local function acct()
  SC.db.gearsense = type(SC.db.gearsense) == "table" and SC.db.gearsense or {}
  return SC.db.gearsense
end
local function char()
  SC.cdb.gearsense = type(SC.cdb.gearsense) == "table" and SC.cdb.gearsense or {}
  local c = SC.cdb.gearsense
  c.wishlist = type(c.wishlist) == "table" and c.wishlist or {}
  c.loadouts = type(c.loadouts) == "table" and c.loadouts or {}
  return c
end

-- comp = SaveComp(name, { size, roster, effects, conditions, talents, notes })
function G:SaveComp(name, t)
  if not name or name == "" then return false end
  t = t or {}
  local a = acct()
  a.comps = type(a.comps) == "table" and a.comps or {}
  local confirmed = {}
  for _, id in ipairs(t.effects or {}) do if G.groupEffects[id] then table.insert(confirmed, id) end end
  local cond = {}
  for _, k in ipairs({ "fightSeconds", "targets", "movement", "encounter" }) do cond[k] = t.conditions and t.conditions[k] end
  a.comps[name] = { name = name, size = tonumber(t.size), roster = t.roster or {}, effects = confirmed, conditions = cond,
    talents = t.talents, notes = t.notes, saved = time and time() or 0 }
  return a.comps[name]
end
function G:Comps() local a = acct(); return type(a.comps) == "table" and a.comps or {} end
function G:DeleteComp(name) local a = acct(); if type(a.comps) == "table" then a.comps[name] = nil end end

-- Your current group's classes and roles, where the client gives them.
-- Talents, buffs and debuffs are never inferred from a class.
function G:DetectGroup()
  local out = {}
  local n = U.Num(U.Safe(GetNumGroupMembers)) or 0
  local raid = IsInRaid and U.Safe(IsInRaid)
  for i = 1, math.max(n, 1) do
    local unit = (n == 0) and "player" or (raid and ("raid" .. i)) or (i == 1 and "player" or ("party" .. (i - 1)))
    local _, class = U.Safe(UnitClass, unit)
    local role = UnitGroupRolesAssigned and U.Safe(UnitGroupRolesAssigned, unit)
    if type(class) == "string" then table.insert(out, { class = class, role = (type(role) == "string" and role ~= "NONE") and role or nil }) end
  end
  return out
end

-- Effects someone in the roster MIGHT provide: suggestions for you to
-- confirm, never counted until you do.
function G:PossibleEffects(roster)
  local have, out = {}, {}
  for _, m in ipairs(roster or {}) do have[m.class] = true end
  for id, e in pairs(G.groupEffects) do
    for _, c in ipairs(e.providers or {}) do if have[c] then table.insert(out, id) break end end
  end
  table.sort(out)
  return out
end

-- The stat changes a composition brings: confirmed, verified effects only.
-- (Size is deliberately not read here.)
function G:CompStats(comp)
  local total, from = {}, {}
  for _, id in ipairs(comp and comp.effects or {}) do
    local e = G.groupEffects[id]
    if e and e.verified then
      for tok, v in pairs(e.stats or {}) do total[tok] = (total[tok] or 0) + v; from[tok] = from[tok] or {}; table.insert(from[tok], e.name) end
    end
  end
  return total, from
end

-- Why a recommendation can differ between two compositions, in words:
-- the confirmed effects and conditions that differ.
function G:ExplainComps(a, b)
  local lines = {}
  local sa, fa = G:CompStats(a)
  local sb, fb = G:CompStats(b)
  local toks = {}
  for k in pairs(sa) do toks[k] = true end
  for k in pairs(sb) do toks[k] = true end
  for tok in pairs(toks) do
    local d = (sb[tok] or 0) - (sa[tok] or 0)
    if d ~= 0 then
      local who = d > 0 and (fb[tok] or {}) or (fa[tok] or {})
      table.insert(lines, string.format("%s %s %s from the group (%s)", b.name, d > 0 and "has" or "lacks", (G.tokenLabel[tok] or tok) .. " " .. math.abs(d), table.concat(who, ", ")))
    end
  end
  for _, k in ipairs({ "fightSeconds", "targets", "movement" }) do
    local x, y = a.conditions and a.conditions[k], b.conditions and b.conditions[k]
    if x ~= y and (x or y) then table.insert(lines, string.format("%s: %s vs %s", k, tostring(x or "?"), tostring(y or "?"))) end
  end
  table.sort(lines)
  if not lines[1] then lines[1] = "No confirmed effect or condition differs, so Gear Lens has no reason to recommend differently." end
  return lines
end

-- The four answers endgame gearing gives, kept apart.
G.answers = {
  theoretical = "Theoretical BiS: the best items for your spec with every relevant effect present",
  composition = "Composition BiS: the best items for a saved composition's confirmed effects and conditions",
  owned = "Best owned loadout: the best set from what you have in bags, bank and equipped",
  next = "Best next upgrade: the single obtainable item that improves that loadout most",
}
-- What each needs before Stormcall can give it (see docs/GEARSENSE_ROADMAP.md).
G.answerNeeds = {
  theoretical = { "researched BiS list or validated simulation" },
  composition = { "verified group-effect catalog", "validated simulation or full weights", "cap maths" },
  owned = { "full-loadout evaluation (caps, sets, weapon pairing)" },
  next = { "best owned loadout", "drop sources (Atlas)" },
}

---------------------------------------------------------------------------
-- Simulation imports: produced outside the game (tools/gearsense_import.py
-- validates them) and shipped as data. Weights from an import switch that
-- spec's profile to the "published weights" level, with the import named
-- as the source. Never generated in game.
-- import = { id, schema = 1, tool, toolVersion, gameBuild, date, class, spec, context,
--            weights = { TOKEN = value }, validatedBy, sources }
---------------------------------------------------------------------------
G.imports = G.imports or {}
G.IMPORT_SCHEMA = 1
function G:RegisterImport(im)
  if type(im) ~= "table" or im.schema ~= G.IMPORT_SCHEMA then return false, "unknown schema" end
  for _, k in ipairs({ "id", "tool", "toolVersion", "gameBuild", "date", "class", "spec", "context", "validatedBy" }) do
    if not im[k] then return false, "missing " .. k end
  end
  local p = G.profiles[im.class] and G.profiles[im.class][im.spec] and G.profiles[im.class][im.spec][im.context]
  if type(im.weights) == "table" and next(im.weights) then
    -- Partial weights would make a misleading percentage: every stat the
    -- profile ranks must have a weight.
    for _, tier in ipairs(p and p.priority or {}) do
      for _, tok in ipairs(tier) do if im.weights[tok] == nil then return false, "weights don't cover " .. tok end end
    end
  end
  G.imports[im.id] = im
  if type(im.weights) == "table" and next(im.weights) then
    if p then
      local w = {}
      for tok, v in pairs(im.weights) do for _, key in ipairs(G.tokens[tok] or { tok }) do w[key] = v end end
      p.weights, p.weightsSource = w, string.format("%s %s (game build %s, %s), validated by %s", im.tool, im.toolVersion, im.gameBuild, im.date, im.validatedBy)
    end
  end
  SC:RegisterData("simresults:" .. im.id, { version = im.date, build = im.gameBuild, source = im.tool .. " " .. im.toolVersion,
    confidence = "simulated", affects = { "Gear Lens" }, tests = { "gearsense.py" } }, { im })
  return true
end

---------------------------------------------------------------------------
-- Wishlist (per character)
---------------------------------------------------------------------------
local function itemID(x)
  if type(x) == "number" then return x end
  return x and tonumber(tostring(x):match("item:(%d+)"))
end
G.ItemID = itemID

-- Where it drops, from your own Atlas records (instance, boss) or a list.
function G:SourceOf(id)
  for instance, bosses in pairs(SC.db.loot or {}) do
    for boss, links in pairs(bosses) do
      for link in pairs(links) do if itemID(link) == id then return { instance = instance, boss = boss, from = "your loot records" } end end
    end
  end
  for _, m in ipairs(G.bisByItem[id] or {}) do
    if m.entry.source then return { instance = m.entry.source.instance, boss = m.entry.source.boss, from = m.list.sources[1] } end
  end
  -- Stormcall Atlas's catalogue (optional): the most certain source it has.
  local A = SC.AtlasLoot
  local s = A and A.Available and A:Available() and A:BestSource(id)
  if s then
    return { instance = s.kind == "boss" and s.instance or nil, boss = s.kind == "boss" and s.boss or nil, text = s.text,
      conf = s.conf, from = A.confidence[s.conf] and A.confidence[s.conf].label }
  end
  return nil
end

-- "Wishlist: Edwin VanCleef, The Deadmines (Classic 1.12 record)"
function G:SourceText(src)
  if not src then return nil end
  local t = src.instance and (src.instance .. (src.boss and (", " .. src.boss) or "")) or src.text
  if not t then return nil end
  if src.conf == "historical" then t = t .. " (Classic 1.12 record)" end
  return t
end

function G:Wish(link, note)
  local id = itemID(link)
  if not id then return false end
  local w = char().wishlist
  local info = U.ItemInfo(link)
  w[id] = { added = time and time() or 0, note = note, name = info and info.name, link = type(link) == "string" and link or nil, status = "wanted" }
  SC:Fire("SC_WISHLIST_CHANGED", id)
  return true
end
function G:Unwish(link)
  local id = itemID(link)
  if id and char().wishlist[id] then char().wishlist[id] = nil; SC:Fire("SC_WISHLIST_CHANGED", id); return true end
  return false
end
function G:Wished(link) local id = itemID(link); return id and char().wishlist[id] or nil end
function G:Wishlist()
  local out = {}
  for id, w in pairs(char().wishlist) do
    local e = { itemID = id, name = w.name, link = w.link, note = w.note, status = w.status, source = G:SourceOf(id) }
    table.insert(out, e)
  end
  table.sort(out, function(a, b) return (a.status == "wanted") and b.status ~= "wanted" or ((a.status == b.status) and (a.name or "") < (b.name or "")) end)
  return out
end

-- Recognise wishlist items: in the loot window, and when one reaches your bags.
SC:On("LOOT_READY", function()
  local w = char().wishlist
  for i = 1, (U.Num(U.Safe(GetNumLootItems)) or 0) do
    local link = U.Safe(GetLootSlotLink, i)
    local id = itemID(link)
    if id and w[id] and w[id].status == "wanted" then
      SC.Notify:Post({ category = "progression", key = "wish-" .. id, title = "Wishlist item", body = link, ttl = 6 })
    end
  end
end)
SC:On("BAG_UPDATE_DELAYED", function()
  local w = char().wishlist
  if not next(w) then return end
  U.ForEachBagItem(function(_, _, info)
    local e = info.itemID and w[info.itemID]
    if e and e.status == "wanted" then
      e.status = "obtained"
      SC:Print("Wishlist: you have " .. (info.hyperlink or e.name or ("item " .. info.itemID)) .. ".")
    end
  end)
end)

---------------------------------------------------------------------------
-- Loadouts (per character): named sets saved from what you wear.
---------------------------------------------------------------------------
function G:SaveLoadout(name, kind, spec)
  if not (name and G.loadoutKinds[kind or ""]) then return false end
  local items = {}
  for slot = 1, 19 do
    local id = itemID(GetInventoryItemLink("player", slot))
    if id then items[slot] = id end
  end
  char().loadouts[name] = { name = name, kind = kind, spec = spec or (SC.Combat and SC.Combat:Spec()), items = items }
  return char().loadouts[name]
end
function G:Loadouts() return char().loadouts end
function G:DeleteLoadout(name) char().loadouts[name] = nil end
-- Loadouts that use this item -> list of names
function G:InLoadouts(link)
  local id, out = itemID(link), {}
  for name, l in pairs(char().loadouts) do
    for _, x in pairs(l.items or {}) do if x == id then table.insert(out, name) break end end
  end
  table.sort(out)
  return out
end

---------------------------------------------------------------------------
-- The status line on the tooltip: wishlist, loadouts, BiS claims.
---------------------------------------------------------------------------
function G:Status(link)
  local bits = {}
  local id = itemID(link)
  if not id then return nil end
  local w = G:Wished(id)
  if w then
    local src = G:SourceOf(id)
    local st = G:SourceText(src)
    table.insert(bits, (w.status == "obtained" and "Wishlist: obtained" or "On your wishlist") .. (st and (": " .. st) or ""))
  end
  local lo = G:InLoadouts(id)
  if lo[1] then table.insert(bits, "In your " .. table.concat(lo, ", ") .. " set" .. (lo[2] and "s" or "")) end
  local b = G:BiSFor(id)[1]
  if b then table.insert(bits, G.claim[b.entry.claim].label .. ": " .. b.list.spec .. (b.list.content and (", " .. b.list.content) or "")) end
  if not bits[1] then return nil end
  return table.concat(bits, "  \194\183  ")
end

-- Protection for Market and Bags: wishlist and loadout items are kept.
function G:EndgameKeep(link)
  local id = itemID(link)
  if not id then return nil end
  local lo = G:InLoadouts(id)
  if lo[1] then return true, "In your " .. lo[1] .. " set" end
  local w = G:Wished(id)
  if w then return true, "On your wishlist" end
  local b = G:BiSFor(id)[1]
  if b then return true, G.claim[b.entry.claim].label .. " for " .. b.list.spec end
  return nil
end
