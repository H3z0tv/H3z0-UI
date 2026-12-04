-- Stormcall GearSense: settings, and the judge every other module asks.
--
-- Registered with SC.Gear (core) as its judge, so Market (sell, auction,
-- disenchant protection), quest-reward suggestions, the combat advisor's
-- weapon tip and the tooltip all give the same answer. Where GearSense has
-- no sourced profile it says so and steps aside (the core falls back to
-- the class pack's estimated weights, labelled as estimates).

local SC = H3z0UI_SB
local G = SC.GearSense

-- Upgrades for your plan and other talents are always kept (as since 0.3);
-- protectTradeoffs adds items that might be better.
-- ("look" is kept so old saved settings load; there is one look now.)
G.defaults = { tooltip = true, look = "strip", protectTradeoffs = true, pvp = false, allSpecs = true }

function G:Get(k)
  local s = SC.db and type(SC.db.gearsense) == "table" and SC.db.gearsense or {}
  local v = s[k]
  if v == nil then v = G.defaults[k] end
  return v
end

function G:Set(k, v)
  if G.defaults[k] == nil then return false end
  if k == "look" and v ~= "strip" and v ~= "card" then return false end
  SC.db.gearsense = type(SC.db.gearsense) == "table" and SC.db.gearsense or {}
  if type(G.defaults[k]) == "boolean" then v = v and true or false end
  SC.db.gearsense[k] = v
  SC:Fire("SC_GEARSENSE_CHANGED", k, v)
  return true
end

-- The same context G:Targets uses: your endgame plan is judged by its
-- level-60 list; anything else by your level.
local function contextFor(spec)
  if UnitLevel("player") >= 60 then return "endgame" end
  local C = SC.Combat
  local prefs = C and C:Prefs() or {}
  if spec and spec == prefs.endgame and spec ~= (C and C:Spec()) then return "endgame" end
  return "leveling"
end

local function shape(res, r)
  return {
    upgrade = G:Confident(r),
    verdict = r.verdict, confidence = r.level, pct = r.pct, slot = res.slot, spec = r.spec,
    basis = "gearsense", reason = G:Headline(r) .. ". " .. G:Why(r), outdated = G:Outdated(),
    new = r.newScore, old = r.oldScore, result = res,
  }
end

local judge = {}
G.judge = judge

-- One spec (or your current one). nil when there's no profile to judge by.
function judge:Compare(link, spec, item)
  local opts = { item = item }
  if spec then
    local active = SC.Combat and SC.Combat:Spec()
    local plan = SC.Combat and SC.Combat:Prefs().endgame
    opts.targets = { { spec = spec, context = contextFor(spec), role = (active == spec) and "current" or (plan == spec and "plan") or "other" } }
  end
  local res = G:Evaluate(link, opts)
  if not res.slot then return nil end
  if res.notYet or res.unusable then
    return { upgrade = false, slot = res.slot, spec = spec, confidence = "none", basis = res.unusable and "unusable" or "level", result = res }
  end
  local r = res.primary
  if not r or r.verdict == "no-data" then return nil end
  return shape(res, r)
end

-- Kept if any spec you care about would want it. Trade-offs are kept too
-- (by default): selling something that might be better is the worse error.
local keepVerdict = { upgrade = true, ["likely-upgrade"] = true, uncertain = true, tradeoff = true }
function judge:Keep(item, link)
  local keep, why = G:EndgameKeep(link)
  if keep then return true, why end
  local res = G:Evaluate(link, { item = item })
  if not res.slot or res.unusable then return nil end
  local judged, best = false, nil
  for _, r in ipairs(res.rows) do
    if r.role == "class" then r = nil end   -- your class's other specs are shown, never kept for
    if r and r.verdict ~= "no-data" then judged = true end
    if r then
    if keepVerdict[r.verdict] and ((r.verdict ~= "tradeoff" and r.verdict ~= "uncertain") or G:Get("protectTradeoffs"))
      and (not best or G.verdictRank[r.verdict] < G.verdictRank[best.verdict]) then best = r end
    end
  end
  if best then return true, G:Headline(best) .. (res.notYet and (" at level " .. res.notYet) or "") end
  if judged then return false end
  return nil
end

-- Quest reward choices: the best verdict for the spec you play. Returns
-- false when nothing can be judged, so the caller uses its own fallback.
function judge:Pick(links)
  local best, bestRank, bestR, any
  for i, link in pairs(links) do
    local res = link and G:Evaluate(link)
    local r = res and res.primary
    if r and r.verdict ~= "no-data" and not res.unusable then
      any = true
      if G:Confident(r) and (not bestRank or 1 < bestRank) then best, bestRank, bestR = i, 1, r end
    end
  end
  if not any then return false end
  if not best then return nil end
  return best, string.lower(G:Headline(bestR))
end

function G:Outdated()
  local meta = SC.DataMeta and SC:DataMeta("gearprofiles")
  return meta and meta.outdated and true or false
end

SC.Gear:SetJudge(judge)

---------------------------------------------------------------------------
-- /h3z0ui gear
---------------------------------------------------------------------------
SC:RegisterSlash("gear", "gearsense: spec <name>|auto, tooltip on|off, tradeoffs on|off, pvp on|off, wish|unwish <link>, wishlist, loadout <kind> <name>, loadouts, coverage", function(arg)
  local a, rest = (arg or ""):match("^(%S*)%s*(.-)$")
  a = a:lower()
  if a == "spec" then
    -- the spec Gear Lens judges for (read from your talents unless you set one here; "auto" goes back to your talents)
    local C, list = SC.Combat, G.classSpecs and G.classSpecs[SC.player and SC.player.class or ""] or {}
    if rest == "" then
      SC:Print("Gear Lens judges for: " .. tostring(C and C:Spec() or "no spec") .. ". Set it with /h3z0ui gear spec <" .. table.concat(list, "|") .. "|auto>.")
    elseif rest:lower() == "auto" then
      if SC.cdb and type(SC.cdb.specByGroup) == "table" then SC.cdb.specByGroup[C:ActiveGroup()] = nil end
      C:CheckSpecChange(); SC:Print("Gear Lens reads your spec from your talents: " .. tostring(C:Spec() or "none yet") .. ".")
    else
      local pick
      for _, sp in ipairs(list) do if sp:lower() == rest:lower() then pick = sp end end
      if pick then C:SetSpec(pick); SC:Print("Gear Lens judges for " .. pick .. ".") else SC:Print("Not a spec of your class. Pick one of: " .. table.concat(list, ", ") .. ".") end
    end
  elseif a == "tooltip" and (rest == "on" or rest == "off") then G:Set("tooltip", rest == "on"); SC:Print("Gear Lens tooltip " .. rest .. ".")
  elseif a == "pvp" and (rest == "on" or rest == "off") then G:Set("pvp", rest == "on"); SC:Print("Gear Lens PvP row " .. rest .. ".")
  elseif a == "tradeoffs" and (rest == "on" or rest == "off") then G:Set("protectTradeoffs", rest == "on"); SC:Print("Keeping trade-offs " .. rest .. ".")
  elseif a == "wish" and rest ~= "" then SC:Print(G:Wish(rest) and ("Added to your wishlist: " .. rest) or "Paste an item link: /h3z0ui gear wish <link>")
  elseif a == "unwish" and rest ~= "" then SC:Print(G:Unwish(rest) and "Removed from your wishlist." or "That item isn't on your wishlist.")
  elseif a == "wishlist" then
    local list = G:Wishlist()
    if not list[1] then SC:Print("Your wishlist is empty. /h3z0ui gear wish <link> adds an item.") end
    for _, e in ipairs(list) do
      SC:Print((e.link or e.name or ("item " .. e.itemID)) .. (e.status == "obtained" and " (obtained)" or "")
        .. (G:SourceText(e.source) and ("  ·  " .. G:SourceText(e.source) .. (e.source.from and e.source.conf ~= "historical" and (" (" .. e.source.from .. ")") or "")) or ""))
    end
  elseif a == "loadout" then
    local kind, name = rest:match("^(%S+)%s+(.+)$")
    if kind and G.loadoutKinds[kind] and G:SaveLoadout(name, kind) then SC:Print("Saved what you wear as \"" .. name .. "\" (" .. G.loadoutKinds[kind] .. ").")
    else
      local kinds = {}
      for k in pairs(G.loadoutKinds) do table.insert(kinds, k) end
      table.sort(kinds)
      SC:Print("/h3z0ui gear loadout <" .. table.concat(kinds, "|") .. "> <name>")
    end
  elseif a == "loadouts" then
    local any = false
    for name, l in pairs(G:Loadouts()) do any = true; SC:Print(name .. ": " .. (G.loadoutKinds[l.kind] or l.kind) .. ", " .. tostring(l.spec or "?")) end
    if not any then SC:Print("No saved loadouts. /h3z0ui gear loadout <kind> <name> saves what you wear.") end
  elseif a == "coverage" then
    for _, line in ipairs(G:CoverageLines()) do SC:Print(line) end
  else
    SC:Print("/h3z0ui gear tooltip on|off · tradeoffs on|off · pvp on|off · wish|unwish <link> · wishlist · loadout <kind> <name> · loadouts · coverage")
  end
end)
