-- Item advisor: one recommendation per bag item, with a short reason.
--
-- Order of decisions:
--  1. Protections: items you marked Keep, quest items, items reserved by
--     your profession plan, upgrades, and gear kept for your next spec are
--     never sold or mailed.
--  2. Profession materials go to the character whose profession uses them.
--  3. Value comparison: vendor (certain) vs auction (after the 5% cut and a
--     deposit estimate, scaled by price confidence) vs disenchant (expected
--     materials at market value). A guess never beats a certain vendor price
--     unless it is clearly higher.
--  4. Soulbound items are never routed to another character.
-- Stormcall never sells, posts, buys, disenchants or mails without you
-- clicking; the advice only prepares those actions.

local SC = H3z0UI_SB
local U = SC.U
local M = SC.Market

-- Trade goods subclass -> professions that use it (English names).
M.tradeUsers = {
  [5] = { "Tailoring" },                       -- cloth
  [6] = { "Leatherworking" },                  -- leather
  [7] = { "Blacksmithing", "Engineering" },    -- metal and stone
  [8] = { "Cooking" },                         -- meat
  [9] = { "Alchemy", "Inscription" },          -- herbs
  [10] = { "Alchemy", "Enchanting", "Blacksmithing", "Leatherworking", "Tailoring" }, -- elemental
  [12] = { "Enchanting" },                     -- enchanting materials
}

-- Characters on this realm and faction you can mail to.
function M:Mailable()
  local out = {}
  for key, c in pairs(SC.db.characters) do
    if key ~= SC.charKey and c.realm == SC.player.realm and c.faction == SC.player.faction then table.insert(out, c) end
  end
  return out
end

local function profSkill(c, name)
  for _, pr in ipairs((c and c.professions) or {}) do if pr.name == name then return pr.skill or 0 end end
  return nil
end
M.ProfSkill = function(_, c, name) return profSkill(c, name) end

-- Roles: assigned in the Account tab (core Roles.lua keeps the rules); professions are also read from the game.
-- A manual profession role beats a detected one (SC.Roles:Rank).
local Roles = SC.Roles
M.roles = {}
M.roleLabels = {}
M.roleProfession = {}   -- role id -> profession name (every learnable profession)
for _, id in ipairs(Roles.ids) do
  table.insert(M.roles, id)
  M.roleLabels[id] = Roles.label[id]
  if Roles.profName[id] then M.roleProfession[id] = Roles.profName[id] end
end
M.roleLabels.auction = "Auction seller"; M.roleLabels.crafter = "General crafter"
-- A recipe item's subclass: the profession it teaches (the game's item subclasses for class 9).
M.recipeProfession = { [1] = "Leatherworking", [2] = "Tailoring", [3] = "Engineering", [4] = "Blacksmithing", [5] = "Cooking", [6] = "Alchemy", [7] = "First Aid", [8] = "Enchanting", [9] = "Fishing", [10] = "Jewelcrafting" }

-- Assigned by the player (old keys such as enchanter count). Detected professions are not "roles" here.
function M:HasRole(c, role)
  return Roles:Manual(c, role)
end

function M:ToggleRole(c, role)
  Roles:Toggle(c, role)
end

-- The alt best placed for a profession, and its last known skill. Never a character Stormcall has not recorded.
-- Order: assigned role first, then detected on a character with no assigned professions, then detected on one whose
-- assigned professions are others; within a group the higher skill. need = a skill the work requires (disenchanting):
-- an alt below it only wins when nobody reaches it.
function M:AltWith(prof, need)
  local id = Roles:Id(Roles.byProfName[prof] or prof)
  if not id or not Roles.isProfession[id] then return nil end
  local best, bestKey, bestSkill
  for _, c in ipairs(M:Mailable()) do
    local tier, skill = Roles:Rank(c, id)
    if tier then
      local key = { (need and skill < need) and 1 or 0, tier, -skill, c.name or "" }
      local better = not bestKey
      if bestKey then
        for i = 1, 4 do
          if key[i] ~= bestKey[i] then better = key[i] < bestKey[i]; break end
        end
      end
      if better then best, bestKey, bestSkill = c, key, skill end
    end
  end
  return best, bestSkill
end

function M:BankAlt()
  for _, c in ipairs(M:Mailable()) do if M:HasRole(c, "bank") or M:HasRole(c, "auction") then return c end end
  return nil
end

function M:ToggleBankRole()
  local me = SC.Ledger:Me()
  M:ToggleRole(me, "bank")
  SC:Print(M:HasRole(me, "bank") and "This character is now your bank alt. Other characters will route auction items and spare materials here." or "This character is no longer marked as a bank alt.")
end

-- How old an alt's profession data is, if it matters.
function M:Staleness(c)
  local seen = c and (c.professionsSeen or c.last)
  if not seen then return "never seen" end
  local days = (time() - seen) / 86400
  if days > 7 then return string.format("skill last seen %dd ago", days) end
  return nil
end

local function whoUses(subclass)
  local profs = M.tradeUsers[subclass]
  if not profs then return nil end
  for _, want in ipairs(profs) do
    if profSkill(SC.Ledger:Me(), want) then return "self", want end
  end
  for _, want in ipairs(profs) do
    local c = M:AltWith(want)
    if c then return c, want end
  end
  return nil
end

M.actions = {
  equip = { "EQUIP", "ok" },
  spec = { "KEEP FOR SPEC", "storm" },
  profession = { "USE FOR PROFESSION", "ok" },
  vendor = { "VENDOR", "skip" },
  auction = { "AUCTION", "gold" },
  hold = { "HOLD", "storm" },
  bank = { "SEND TO BANK ALT", "void" },
  enchanter = { "SEND TO ENCHANTER", "void" },
  crafter = { "SEND TO CRAFTER", "void" },
  quest = { "QUEST ITEM", "storm" },
  keep = { "KEEP", "storm" },
  unknown = { "REVIEW", "slate2" },
}
M.transfer = { bank = true, enchanter = true, crafter = true }

function M:ActionLabel(r)
  if r.action == "profession" and r.tool then return "PROFESSION TOOL" end
  if r.action == "spec" and r.reason then
    local spec = r.reason:match("for your (%a+) plan") or r.reason:match("for (%a+) %(other talents%)") or r.reason:match("for (%a+) tanking")
      or r.reason:match("for (%a+) PvP") or r.reason:match("for (%a+)$")
    if spec then return "KEEP FOR " .. spec:upper() end
  end
  return (M.actions[r.action] or M.actions.unknown)[1]
end

-- Compare with what's equipped in the same slot, using the class pack's weights.
local slotFor = SC.Gear.slotFor

-- spec: score with another spec's weights (your plan or other talent group).
-- The comparison itself belongs to SC.Gear (core), shared with the combat
-- advisor and quest rewards.
function M:Upgrade(item, link, spec)
  local r = SC.Gear:Compare(link, spec, item)
  if r.confidence == "none" then return false end
  return r.upgrade, r.new, r.old, r
end

-- rec = { action, reason, value, conf, to, details, protected, bound }
function M:Advise(info)
  local item = U.ItemInfo(info.hyperlink or info.itemID)
  local count = info.stackCount or 1
  if not item then return { action = "unknown", reason = "Item data still loading", value = 0, conf = "unknown", details = {} } end
  local vendor = (item.sellPrice or 0) * count
  local details = { vendor = vendor }
  local rec = { value = vendor, conf = "high", details = details, item = item, bound = info.isBound and true or false }
  local function done(action, reason, extra)
    rec.action, rec.reason = action, reason
    for k, v in pairs(extra or {}) do rec[k] = v end
    return rec
  end
  local bound = rec.bound

  -- 1. Protections.
  if SC.cdb.keepItems[info.itemID] then return done("hold", "Marked keep by you", { protected = true }) end
  if item.classID == 12 or info.isQuestItem then return done("quest", "Quest item: never sold", { protected = true }) end
  -- Profession tools, the hearthstone, keys, items in an equipment set and the ammunition you shoot: never sold, auctioned,
  -- disenchanted or sent away, whatever their quality or price (SC.Items, one rule for every module).
  local Items = SC.Items
  local guard, kind
  if Items then guard, kind = Items:Guard(info.itemID, item, info) end
  if guard then
    if kind == "tool" then return done("profession", guard, { protected = true, tool = Items:Tool(info.itemID) }) end
    return done("keep", guard, { protected = true, guard = kind })
  end
  if item.quality == 0 then return done("vendor", "Junk. Sold automatically at vendors") end
  local reserved = SC.Professions and SC.Professions.Reserved and SC.Professions:Reserved(info.itemID)
  if reserved and reserved > 0 then
    return done("profession", "Needed by your " .. tostring(SC.Professions:ActiveName() or "profession") .. " plan (" .. reserved .. " more)", { protected = true })
  end
  local isGear = item.equipLoc ~= nil and item.equipLoc ~= ""
  if isGear then
    local up, _, _, gr = M:Upgrade(item, info.hyperlink)
    if up then return done("equip", (gr and gr.reason) or ("Upgrade for " .. tostring(SC.Combat and SC.Combat:Spec() or "you")), { protected = true }) end
    -- GearSense: kept for any spec you care about (plan, other talents, PvP).
    local keep, why = SC.Gear:Keep(item, info.hyperlink)
    if keep then return done("spec", why, { protected = true }) end
    -- An upgrade for a spec in your plan is kept whatever its level.
    local active = SC.Combat and SC.Combat:Spec()
    for _, spec in ipairs(SC.Combat and SC.Combat:InterestSpecs() or {}) do
      local up2, _, _, r2 = M:Upgrade(item, info.hyperlink, spec)
      if spec ~= active and up2 then
        return done("spec", (r2 and r2.basis == "gearsense" and r2.reason and r2.reason:match("^[^.]+")) or ("Upgrade for " .. spec), { protected = true })
      end
    end
    local pack = SC.classPack
    if pack and pack.KeepForSpec then
      local keep, why = pack:KeepForSpec(item, info.hyperlink)
      if keep then return done("spec", why, { protected = true }) end
    end
  end
  -- Gear that raises a profession skill (Finkle's Skinner, fishing hats, the Goblin Mining Helmet): kept, never sold.
  local boost = Items and Items:Boost(info.itemID)
  if boost then return done("keep", "Raises your " .. boost .. " skill: never sold", { protected = true, guard = "boost" }) end

  -- 2. Profession materials.
  if item.classID == 7 then
    local who, prof = whoUses(item.subclassID)
    if who == "self" then return done("profession", "Your " .. prof .. " uses this", { protected = true }) end
    if who then
      local note = M:Staleness(who)
      return done("crafter", "For " .. who.name .. "'s " .. prof .. (note and (" (" .. note .. ")") or ""), { to = who.name, conf = note and "low" or "medium" })
    end
  end

  -- 3. Values.
  local netAH, riskAH, r
  if not bound then
    netAH, riskAH, r = SC.Price:NetAuction(info.itemID, count)
    details.auction, details.auctionRisk, details.auctionSource = netAH, riskAH, r
  end
  local deValue, deSkill, deConf
  if isGear and SC.Disenchant and SC.Disenchant:Eligible(item) then
    deValue, deSkill, deConf = SC.Disenchant:Value(item, info.hyperlink)
    details.de, details.deSkill, details.deConf = deValue, deSkill, deConf
  end

  if deValue and deValue > math.max(vendor, riskAH or 0) * 1.15 then
    local mySkill = profSkill(SC.Ledger:Me(), "Enchanting")
    if mySkill and mySkill >= (deSkill or 0) then
      return done("profession", "Disenchant it: about " .. U.Money(deValue, true) .. " in materials (provisional table)", { value = deValue, conf = deConf })
    end
    if not bound then
      local ench, skill = M:AltWith("Enchanting", deSkill)
      if ench and (skill or 0) >= (deSkill or 0) then
        local note = M:Staleness(ench)
        return done("enchanter", "Disenchant on " .. ench.name .. ": about " .. U.Money(deValue, true) .. (note and (" (" .. note .. ")") or ""),
          { to = ench.name, value = deValue, conf = note and "low" or deConf })
      elseif ench then
        details.deNote = ench.name .. " needs Enchanting " .. tostring(deSkill)
      end
    end
  end

  if riskAH and riskAH > vendor * 1.2 + 100 then
    local bank = M:BankAlt()
    local why = "About " .. U.Money(netAH, true) .. " after fees (" .. SC.Price.confidence[r.conf][1]:lower() .. " confidence) vs " .. U.Money(vendor, true) .. " at a vendor"
    local me = SC.Ledger:Me()
    if bank and not M:HasRole(me, "auction") and not M:HasRole(me, "bank") then
      return done("bank", "Send to " .. bank.name .. " to auction. " .. why, { to = bank.name, value = netAH, conf = r.conf })
    end
    return done("auction", why, { value = netAH, conf = r.conf })
  end

  -- 4. Everything else.
  if bound then
    if isGear then return done(vendor > 0 and "vendor" or "keep", "Soulbound: can't be mailed." .. (vendor > 0 and " Vendor it if you won't wear it." or "")) end
    return done("keep", "Soulbound")
  end
  if item.classID == 0 then return done("keep", "Consumable") end
  local bank = M:BankAlt()
  if item.classID == 9 then
    -- A recipe teaches ONE profession (the item's subclass says which): learn it
    -- if you or an alt has that profession, otherwise it is only for selling.
    local prof = M.recipeProfession[item.subclassID]
    if prof then
      local mine = profSkill(SC.Ledger:Me(), prof)
      if mine then
        return done("profession", prof .. " recipe: you have " .. prof .. " (" .. mine .. "), so you can learn it", { conf = "unknown" })
      end
      if not bound then
        local alt, askill = M:AltWith(prof)
        if alt then
          return done("crafter", prof .. " recipe: send to " .. alt.name .. " to learn it (" .. prof .. " " .. tostring(askill or 0) .. ")", { to = alt.name, conf = "unknown" })
        end
      end
      if bank then return done("bank", prof .. " recipe, and none of your characters has " .. prof .. ": send to " .. bank.name .. " to sell", { to = bank.name, conf = "unknown" }) end
      return done("unknown", prof .. " recipe, and none of your characters has " .. prof .. ". Check the auction house before selling", { conf = "unknown" })
    end
    if bank then return done("bank", "Recipe: send to " .. bank.name .. " to sell", { to = bank.name, conf = "unknown" }) end
    return done("unknown", "Recipe with no auction data yet. Check the auction house before selling", { conf = "unknown" })
  end
  if not r then
    if vendor == 0 then return done("unknown", "No vendor value and no auction data yet", { conf = "unknown" }) end
    if item.classID == 7 and bank then return done("bank", "Trade good with no auction data yet: send to " .. bank.name .. " to price it", { to = bank.name, conf = "unknown" }) end
    if isGear and (item.quality or 0) >= 2 then return done("unknown", "No auction data yet. Vendor value is " .. U.Money(vendor, true), { conf = "unknown" }) end
    return done("vendor", "No auction data; vendor price is certain")
  end
  return done("vendor", "Vendor " .. U.Money(vendor, true) .. " is about as good as the auction after fees")
end

-- Compatibility with 0.2: action, reason, value, recipient.
function M:Classify(info)
  local r = M:Advise(info)
  return r.action, r.reason, r.value, r.to
end

function M:Triage()
  local out = {}
  U.ForEachBagItem(function(bag, slot, info)
    local r = M:Advise(info)
    table.insert(out, { bag = bag, slot = slot, info = info, action = r.action, why = r.reason, value = r.value or 0, to = r.to, conf = r.conf, rec = r })
  end)
  local order = { vendor = 1, enchanter = 2, crafter = 3, bank = 4, auction = 5, profession = 6, equip = 7, spec = 8, unknown = 9, keep = 10, hold = 11, quest = 12 }
  table.sort(out, function(a, b)
    if a.action ~= b.action then return (order[a.action] or 99) < (order[b.action] or 99) end
    return a.value > b.value
  end)
  return out
end

---------------------------------------------------------------------------
-- Tooltip: at most three lines; hold Shift for the numbers.
---------------------------------------------------------------------------
-- What an item is worth three ways, whatever the advice says: vendor (certain),
-- the auction after the 5% cut and deposit, and disenchanting (expected
-- materials at their auction value), with who could disenchant it, and
-- which is worth most. The same thresholds as Advise: a guess has to beat a
-- certain vendor price clearly. -> table, or nil for items that can't be sold.
function M:Compare(info)
  local item = U.ItemInfo(info.hyperlink or info.itemID)
  if not item or item.classID == 12 or info.isQuestItem then return nil end
  local Items = SC.Items
  local tool = Items and Items:Tool(info.itemID)
  local bound = info.isBound and true or false
  local vendor = item.sellPrice or 0
  local out = { vendor = vendor, bound = bound }
  if not bound then
    local ra = SC.Price:Auction(info.itemID)
    -- The price you would actually list at is near the lowest listing, so the net
    -- is worked from it (when it is recent), not from the higher typical price.
    if ra and ra.min and ra.min > 0 and (ra.ageDays or 0) < 1 and ra.min < (ra.value or ra.min) then ra = setmetatable({ value = ra.min }, { __index = ra }) end
    local net, risk, r = SC.Price:NetAuction(info.itemID, 1, ra)
    if r then out.auction, out.auctionRisk, out.auctionConf = net, risk, r.conf end
  end
  if SC.Disenchant and SC.Disenchant:Eligible(item) and not tool then
    local v, skill, conf = SC.Disenchant:Value(item, info.hyperlink)
    out.deEligible, out.de, out.deSkill, out.deConf = true, v, skill, conf
    if v then
      local mySkill = profSkill(SC.Ledger:Me(), "Enchanting")
      if mySkill and mySkill >= (skill or 0) then out.deBy = "you"
      elseif not bound then
        local ench, es = M:AltWith("Enchanting")
        if ench and (es or 0) >= (skill or 0) then out.deBy = ench.name end
      end
    end
  end
  local best, bestValue = "vendor", vendor
  if out.auctionRisk and out.auctionRisk > vendor * 1.2 + 100 then best, bestValue = "auction", out.auctionRisk end
  if out.de and out.deBy and out.de > math.max(vendor, out.auctionRisk or 0) * 1.15 then best, bestValue = "disenchant", out.de end
  out.best, out.bestValue = best, bestValue
  return out
end

-- Two tooltip lines from a comparison: the three numbers, then which is
-- worth most and by how much.
function M:CompareLines(c, protected)
  if not c then return nil end
  local UI = SC.UI
  local dim = function(s) return UI.C("muted", s) end
  local parts = { dim("Vendor ") .. U.Money(c.vendor, true) }
  if not c.bound then
    table.insert(parts, dim("Auction ") .. (c.auction and (U.Money(c.auction, true) .. dim(" after fees")) or dim("no price")))
  end
  if c.deEligible then
    local s = dim("Disenchant ")
    if c.de then
      s = s .. dim("~") .. U.Money(c.de, true)
      if not c.deBy then s = s .. dim(" (needs an Enchanter)") end
    else s = s .. dim("? (materials not priced yet)") end
    table.insert(parts, s)
  end
  local lines = { table.concat(parts, dim("  ·  ")) }
  if not protected then
    local other = math.max(c.vendor, c.auctionRisk or 0)
    local say
    if c.best == "disenchant" then
      say = "Disenchant " .. (c.deBy == "you" and "it yourself" or ("on " .. c.deBy)) .. ", about " .. U.Money(c.de - other, true) .. " more than selling it"
    elseif c.best == "auction" then
      say = "Auction it, about " .. U.Money(c.auctionRisk - c.vendor, true) .. " more than a vendor"
    elseif c.auction or c.de then
      say = "Vendor it: the auction and disenchanting aren't clearly better"
    else
      say = c.vendor > 0 and "Vendor it (no auction price yet)" or nil
    end
    if say then table.insert(lines, UI.C("storm", "Worth most  ") .. say) end
  end
  return lines
end

-- The auction price, always on the tooltip (live request: it was behind
-- Shift): the market value, the cheapest listing, and how old and how sure
-- it is. Nothing is shown for items that can't be sold (bound, quest items).
-- With no price it says so once a scan has been done, so a gap is explained.
local function ageText(days)
  if not days then return nil end
  if days < 1 / 24 then return "just now" end
  if days < 1 then return math.floor(days * 24) .. "h ago" end
  return math.floor(days) .. "d ago"
end
function M:PriceLines(id, info)
  if not (id and SC.settings and SC.settings.tooltipPrices ~= false) then return nil end
  local UI = SC.UI
  local it = U.ItemInfo(id)
  if (it and it.classID == 12) or (info and info.isBound) then return nil end
  local r = SC.Price:Auction(id)
  if not (r and r.value and r.value > 0) then
    local store = SC.Price:Store()
    if store and store.lastScan and not SC.Price.adapters[1].available() then
      return { UI.C("storm", "Auction  ") .. UI.C("muted", "none listed at the last scan (" .. U.Duration(time() - store.lastScan) .. " ago)") }
    end
    return nil
  end
  local conf = SC.Price.confidence[r.conf or "unknown"] or SC.Price.confidence.unknown
  local first = UI.C("storm", "Auction  ") .. U.Money(r.value, true) .. UI.C("muted", " market")
  if r.min and r.min > 0 and r.min ~= r.value then first = first .. UI.C("muted", "  ·  lowest ") .. U.Money(r.min, true) end
  if r.quantity and r.quantity > 0 then first = first .. UI.C("muted", "  ·  " .. r.quantity .. " listed") end
  local bits = {}
  if r.avg14 and r.scans and r.scans > 1 then table.insert(bits, "14-day " .. U.Money(r.avg14, true)) end
  local age = ageText(r.ageDays)
  table.insert(bits, (r.source or "scan") .. (age and (", " .. age) or ""))
  table.insert(bits, conf[1]:lower())
  return { first, UI.C("muted", table.concat(bits, "  ·  ")) }
end

-- The item tooltip, as one short block (live report: eight lines that
-- repeated each other, with a "9s 40c" that looked like a different price
-- from the auction house's 10s). Three colours say what you are reading:
-- Auction in blue, Vendor in amber, Disenchant in violet; the coins keep
-- their own gold, silver and copper. The auction figure shown first is the
-- LOWEST listing at the last scan, because that is the price you would
-- undercut and the one you see in the auction house; the typical price
-- comes after it. What you would net after fees is worked from the lowest
-- listing too, and says so.
local function PriceBlock(id, info, protected, noSay)
  local K, UI = SC.Kit, SC.UI
  local blue, amber, violet = K.c.blue, K.c.cau, K.c.violet or { 0.66, 0.55, 1 }
  local tx3 = K.c.tx3
  local c = M:Compare(info)
  local r = SC.Price:Auction(id)
  local lines = {}
  local it = U.ItemInfo(id)
  if (it and it.classID == 12) or info.isQuestItem then return lines end
  local vendor = (c and c.vendor) or (it and it.sellPrice) or 0
  if not info.isBound then
    local line = K.col(blue, "Auction  ")
    if r and r.value and r.value > 0 then
      local low = (r.min and r.min > 0) and r.min or nil
      if low then
        line = line .. U.Money(low, true) .. K.col(tx3, " lowest")
        if r.value ~= low then line = line .. K.col(tx3, "   ·   typical ") .. U.Money(r.value, true) end
      else
        line = line .. U.Money(r.value, true) .. K.col(tx3, " typical")
      end
      if r.quantity and r.quantity > 0 then line = line .. K.col(tx3, "   ·   " .. r.quantity .. " listed") end
      -- 0.4.52: where the price came from and how old it is ("your search, just now" / "full scan, 2h ago")
      local age = ageText(r.ageDays)
      local from = ({ scan = "full scan", commodity = "your search", browse = "auction list", item = "your search" })[r.src or "scan"] or "scan"
      if age then line = line .. K.col(tx3, "   ·   " .. from .. ", " .. age) end
    else
      local store = SC.Price:Store()
      line = line .. K.col(tx3, (store and store.lastScan and not SC.Price.adapters[1].available()) and "none listed at the last scan" or "not scanned yet")
    end
    table.insert(lines, line)
  end
  if vendor > 0 or (c and c.deEligible) then
    local line = K.col(amber, "Vendor  ") .. U.Money(vendor, true)
    if c and c.deEligible then
      line = line .. K.col(tx3, "   ·   ") .. K.col(violet, "Disenchant  ")
      if c.de then line = line .. K.col(tx3, "~") .. U.Money(c.de, true) .. (c.deBy and "" or K.col(tx3, " (needs an Enchanter)")) else line = line .. K.col(tx3, "not priced yet") end
    end
    table.insert(lines, line)
  end
  -- Which is worth most, in a sentence.
  if c and not protected and (c.auction or c.de) and not noSay then
    local say
    if c.best == "disenchant" then
      say = K.col(violet, "Disenchant it") .. K.col(tx3, (c.deBy == "you" and "" or (" on " .. tostring(c.deBy))) .. ": worth about ") .. U.Money(c.de, true) .. K.col(tx3, ", more than selling")
    elseif c.best == "auction" then
      say = K.col(blue, "Auction it") .. K.col(tx3, ": nets about ") .. U.Money(c.auction, true) .. K.col(tx3, " after fees, vs ") .. U.Money(vendor, true) .. K.col(tx3, " to a vendor")
    else
      say = K.col(amber, "Vendor it") .. (c.auction and (K.col(tx3, ": the auction nets only ") .. U.Money(c.auction, true) .. K.col(tx3, " after fees")) or "")
    end
    table.insert(lines, say)
  end
  return lines
end
M.PriceBlock = PriceBlock

local KEEPISH = { equip = true, spec = true, hold = true, quest = true, keep = true, bank = true, profession = false }

-- The recommendation as ONE bold, coloured line, first in the block, so a
-- hover answers "what do I do with this?" at a glance: VENDOR IT, AUCTION IT,
-- DISENCHANT IT, SEND TO <alt>, KEEP IT... -> text, colour.
-- V11 Stormlight (W7): the verdict colours are the palette's quiet signals (ART_DIRECTION section 3), the same family as the Sell list's chips
-- and the price lines below: vendor = warn (amber, as the "Vendor" price line), auction = stormlight (as the "Auction" line), disenchant and
-- send = violet, keep and equip = pos, review = secondary text. Gold stays for the player's own action.
local KP = SC.Kit.p
local VERDICT_COLOR = {
  vendor = KP.amber, auction = KP.tide, disenchant = KP.violet,
  send = KP.violet, keep = KP.emerald, equip = KP.emerald, review = KP.tx2,
}
function M:Verdict(r)
  local a = r and r.action
  local to = r and r.to
  if a == "vendor" then return "VENDOR IT", VERDICT_COLOR.vendor
  elseif a == "auction" then return "AUCTION IT", VERDICT_COLOR.auction
  elseif a == "profession" then
    if r.tool then return "PROFESSION TOOL: KEEP IT", VERDICT_COLOR.keep end
    if r.reason and r.reason:find("^Disenchant") then return "DISENCHANT IT", VERDICT_COLOR.disenchant end
    return "USE FOR YOUR PROFESSION", VERDICT_COLOR.keep
  elseif a == "enchanter" then return "DISENCHANT ON " .. string.upper(tostring(to or "YOUR ENCHANTER")), VERDICT_COLOR.disenchant
  elseif a == "bank" or a == "crafter" then return "SEND TO " .. string.upper(tostring(to or "YOUR ALT")), VERDICT_COLOR.send
  elseif a == "equip" then return "EQUIP IT", VERDICT_COLOR.equip
  elseif a == "spec" then return M:ActionLabel(r), VERDICT_COLOR.keep
  elseif a == "hold" then return "HELD: YOU MARKED IT", VERDICT_COLOR.keep
  elseif a == "quest" then return "QUEST ITEM", VERDICT_COLOR.keep
  elseif a == "keep" then return "KEEP IT", VERDICT_COLOR.keep
  end
  return "REVIEW IT", VERDICT_COLOR.review
end

local function tooltipLines(tooltip, id, link, ctx)
  if not (SC.settings and SC.settings.itemTooltips) then return end
  -- Through Stormcall.Tip's provider the lines share one capped block ("ctx"); called directly (tests) they go straight to the tooltip.
  local function add(text, r, g, b)
    if ctx then ctx:Line(text, nil, r, g, b) else tooltip:AddLine(text, r, g, b) end
  end
  local info
  U.ForEachBagItem(function(_, _, i) if not info and i.itemID == id then info = i end end)
  info = info or { itemID = id, hyperlink = link, stackCount = 1 }
  local r = M:Advise(info)
  local UI, K = SC.UI, SC.Kit
  -- The recommendation, first and bold: what to do with it, then why in a few words.
  if r.action and not (ctx and ctx.suppressVerdict) then
    local word, col = M:Verdict(r)
    local why = (r.reason and r.reason ~= "") and (r.reason:match("^[^.]+") or r.reason) or nil
    add(K.col(col, "» " .. word) .. (why and ("   " .. UI.C("muted", why)) or ""))
  end
  if SC.settings.tooltipPrices ~= false then
    for _, l in ipairs(PriceBlock(id, info, r.protected, r.action ~= nil)) do add(l) end
  end
  if IsShiftKeyDown and IsShiftKeyDown() then
    local p = SC.Price:Auction(id)
    local bits = {}
    if p then
      if p.avg14 and p.scans and p.scans > 1 then table.insert(bits, "14-day average " .. U.Money(p.avg14, true)) end
      table.insert(bits, tostring(p.source or "scan") .. ", " .. (SC.Price.confidence[p.conf or "unknown"] or SC.Price.confidence.unknown)[1]:lower() .. " confidence")
      table.insert(bits, "fees: 5% cut plus a deposit")
    end
    if #bits > 0 then add(table.concat(bits, "  ·  "), 0.53, 0.59, 0.67) end
  end
end

M.TooltipLines = tooltipLines

-- One provider on Stormcall.Tip (replaces this module's own TooltipDataProcessor post-call): the verdict first, then the prices, in the shared
-- capped block. It runs for every item tooltip the game shows, as before.
SC:OnReady(function()
  if SC.Tip and SC.Tip.AddItemProvider then
    SC.Tip.AddItemProvider("market-verdict", function(tooltip, data, ctx)
      local link = tooltip.GetItem and select(2, U.Safe(tooltip.GetItem, tooltip))
      pcall(tooltipLines, tooltip, data and data.id, link, ctx)
    end, 20)
  end
end)
