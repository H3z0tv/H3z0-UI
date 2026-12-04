-- Account ledger: a snapshot of every character, updated as you play.

local SC = H3z0UI_SB
local U = SC.U
local UI = SC.UI

local L = {}
SC.Ledger = L

-- Real profession art (the client's own icons) for a profession name; Market and Professions use it too.
L.professionIcons = {
  Alchemy = "Interface\\Icons\\Trade_Alchemy", Blacksmithing = "Interface\\Icons\\Trade_BlackSmithing", Enchanting = "Interface\\Icons\\Trade_Engraving",
  Engineering = "Interface\\Icons\\Trade_Engineering", Herbalism = "Interface\\Icons\\Spell_Nature_NatureTouchGrow", Leatherworking = "Interface\\Icons\\Trade_LeatherWorking",
  Mining = "Interface\\Icons\\Trade_Mining", Skinning = "Interface\\Icons\\INV_Misc_Pelt_Wolf_01", Tailoring = "Interface\\Icons\\Trade_Tailoring",
  Cooking = "Interface\\Icons\\INV_Misc_Food_15", ["First Aid"] = "Interface\\Icons\\Spell_Holy_SealOfSalvation", Fishing = "Interface\\Icons\\Trade_Fishing",
}
function L:ProfessionIcon(name) return L.professionIcons[name] or "Interface\\Icons\\INV_Misc_QuestionMark" end

-- A row of progress cells that re-lays itself out when its width changes (so a page can reflow). cells:Set(fraction, tone [, warn]).
-- The same small chamfer as K.Cells; filled cells in the tone, the next cell dimmed when a fraction is part-way.
function SC.PageCells(parent, n, h, gap)
  local K = SC.Kit
  local f = CreateFrame("Frame", nil, parent)
  f:SetHeight(h); f.n, f.gap, f.cells, f.frac, f.tone = n, gap or 2.5, {}, 0, nil
  for i = 1, n do local t = f:CreateTexture(nil, "ARTWORK"); t:SetTexture(K.tex("CutS")); f.cells[i] = t end
  local function paint(self)
    local filled = self.frac * self.n
    local whole = math.floor(filled + 0.0001)
    if self.frac > 0 and whole < 1 then whole = 1 end
    for i, t in ipairs(self.cells) do
      local c = self.tone or SC.Kit.p.steel
      if i <= whole then t:SetVertexColor(c[1], c[2], c[3], 1)
      elseif i == whole + 1 and filled - whole > 0.34 then t:SetVertexColor(c[1], c[2], c[3], 0.38)
      else t:SetVertexColor(1, 1, 1, 0.09) end
    end
  end
  local function layout(self)
    local w = tonumber(self:GetWidth()) or 0
    if w <= 0 then return end
    local cw = (w - self.gap * (self.n - 1)) / self.n
    for i, t in ipairs(self.cells) do
      t:ClearAllPoints(); t:SetSize(math.max(1, cw), tonumber(self:GetHeight()) or h); t:SetPoint("LEFT", self, "LEFT", (i - 1) * (cw + self.gap), 0)
    end
  end
  f:SetScript("OnSizeChanged", function(self) layout(self) end)
  function f:Set(frac, tone) self.frac = math.max(0, math.min(1, tonumber(frac) or 0)); self.tone = tone; layout(self); paint(self) end
  return f
end

local REST_PER_8H = 0.05     -- share of a level gained per 8 hours in an inn
local REST_CAP = 1.5         -- rested cap in levels
local OUTSIDE_RATE = 0.25    -- rate outside an inn

function L:Me()
  local key = SC.charKey
  -- Events like SKILL_LINES_CHANGED can fire before login has named the
  -- character: write nowhere (a scratch table); login scans again.
  if not key or not SC.db or not SC.db.characters then return {} end
  SC.db.characters[key] = SC.db.characters[key] or {}
  return SC.db.characters[key]
end

-- `final` is true only from the logout handler (events pass their own name
-- as the first argument, so only an exact true counts). Live bug: gold and
-- rested XP of every other character showed 0, because the game has already
-- taken the figures away by logout and the scan wrote the zeros down.
-- Money, level and XP are kept up to date by their own events all session,
-- so the last scan simply doesn't touch them.
local function scanBasics(final)
  final = final == true
  local c = L:Me()
  local p = SC.player
  c.name, c.realm, c.class, c.className = p.name, p.realm, p.class, p.className
  c.guid = p.guid or c.guid
  c.race, c.faction = p.raceName, p.faction
  if not final then
    local lvl = U.Num(UnitLevel("player"))
    if lvl and lvl > 0 then c.level = lvl end
    c.xp = U.Num(UnitXP("player")) or c.xp
    c.xpMax = U.Num(UnitXPMax("player")) or c.xpMax
    -- No rested XP is nil from the game: only a world that has loaded
    -- (it knows the XP needed) can say "none".
    local ex = U.Num(GetXPExhaustion())
    if ex then c.rested = ex
    elseif c.xpMax and c.xpMax > 0 then c.rested = 0 end
    c.money = U.Num(GetMoney()) or c.money
  end
  c.resting = IsResting() and true or false
  local m = U.PlayerMap()
  c.zone = m and U.MapName(m) or c.zone
  c.subzone = GetSubZoneText and GetSubZoneText() or nil
  c.last = time()
  c.spec = SC.classPack and SC.classPack.SpecName and SC.classPack:SpecName() or c.spec
  -- For viewing this character from another one (Professions page).
  c.raceFile = p.race
  if SC.cdb then
    c.profActive = SC.cdb.profActive
    if type(SC.cdb.profTarget) == "table" then
      c.profTarget = {}
      for k, v in pairs(SC.cdb.profTarget) do c.profTarget[k] = v end
    end
  end
end

-- The professions as the skill list names them (classic-style clients).
L.professionNames = { Alchemy = true, Blacksmithing = true, Enchanting = true, Engineering = true, Herbalism = true, Leatherworking = true,
  Mining = true, Skinning = true, Tailoring = true, Cooking = true, ["First Aid"] = true, Fishing = true }

local function scanProfessions()
  -- Classic-style clients have no GetProfessions: read the skill list
  -- (live report: a bank alt with Enchanting and Tailoring was never
  -- recorded, so Market's Send to alts had nobody to send cloth to).
  if not GetProfessions then
    if not (GetNumSkillLines and GetSkillLineInfo) then return end
    local c = L:Me()
    local found = {}
    for i = 1, (U.Num(U.Safe(GetNumSkillLines)) or 0) do
      local name, isHeader, _, rank, _, _, maxRank = U.Safe(GetSkillLineInfo, i)
      if name and not isHeader and L.professionNames[name] then
        table.insert(found, { name = name, skill = U.Num(rank), max = U.Num(maxRank) })
      end
    end
    -- An empty read right after login (skills not sent yet) never wipes
    -- what was recorded before.
    if #found > 0 or not c.professions then c.professions = found; c.professionsSeen = time() end
    return
  end
  local c = L:Me()
  c.professions = {}
  c.professionsSeen = time()
  local list = { U.Safe(GetProfessions) }
  for i = 1, 6 do
    local idx = list[i]
    -- 0.4.8: secret-safe: a secret index or name is skipped (a secret name saved here would raise wherever it is compared later).
    if idx ~= nil and not U.IsSecret(idx) then
      local name, icon, skill, maxSkill = U.Safe(GetProfessionInfo, idx)
      name = U.Readable(name)
      if type(name) == "string" and name ~= "" then table.insert(c.professions, { name = name, skill = U.Num(skill), max = U.Num(maxSkill), icon = U.Readable(icon) }) end
    end
  end
end

local function scanBags(includeBank)
  local c = L:Me()
  local items = {}
  local names = SC.db.itemNames or {}
  SC.db.itemNames = names
  U.ForEachBagItem(function(_, _, info)
    items[info.itemID] = (items[info.itemID] or 0) + (info.stackCount or 1)
    if info.hyperlink then
      local n = info.hyperlink:match("%[(.-)%]")
      if n then names[info.itemID] = n end
    end
  end, false)
  c.bags = items
  c.bagsSeen = time()
  if includeBank then
    local bank = {}
    U.ForEachBagItem(function(bag, _, info)
      if U.IsBankBag(bag) then
        bank[info.itemID] = (bank[info.itemID] or 0) + (info.stackCount or 1)
        if info.hyperlink then names[info.itemID] = info.hyperlink:match("%[(.-)%]") or names[info.itemID] end
      end
    end, true)
    c.bank = bank
    c.bankSeen = time()
  end
  c.freeSlots = U.FreeBagSlots()
end

local function scanMail()
  if not GetInboxNumItems then return end
  local c = L:Me()
  local n = U.Safe(GetInboxNumItems) or 0
  local soonest
  for i = 1, n do
    local daysLeft = select(7, U.Safe(GetInboxHeaderInfo, i))
    daysLeft = U.Num(daysLeft)
    if daysLeft and (not soonest or daysLeft < soonest) then soonest = daysLeft end
  end
  c.mail = { count = n, expires = soonest and (time() + soonest * 86400) or nil, seen = time() }
end

SC:OnReady(function()
  scanBasics()
  scanProfessions()
  C_Timer.After(3, function() scanBags(false) end)
  -- Money, level and rested XP can still be unsent in the first moments
  -- after login: read them again once the world has settled.
  C_Timer.After(2, function() scanBasics(false) end)
  C_Timer.After(10, function() scanBasics(false) end)
end)
SC:On("PLAYER_MONEY", function() scanBasics(false) end)
SC:On("PLAYER_XP_UPDATE", function() scanBasics(false) end)
SC:On("UPDATE_EXHAUSTION", function() scanBasics(false) end)
SC:On("PLAYER_LEVEL_UP", function() scanBasics(false) end)
SC:On("PLAYER_UPDATE_RESTING", function() scanBasics(false) end)
SC:On("ZONE_CHANGED_NEW_AREA", function() scanBasics(false) end)
SC:On("PLAYER_LOGOUT", function() scanBasics(true) end)
SC:On("SKILL_LINES_CHANGED", scanProfessions)
SC:On("TRADE_SKILL_LIST_UPDATE", scanProfessions)

-- Known recipes per profession, read when the profession window is open.
-- Bounded: up to 400 per profession. Each keeps its name and, where the game
-- gives them, its icon, difficulty colour, link (for the hover tooltip), the
-- item it makes and what it needs. Every read is guarded: a client that
-- answers differently just leaves that detail out.
local function try(fn, ...) if type(fn) ~= "function" then return nil end local ok, a, b, c = pcall(fn, ...) if ok then return a, b, c end return nil end
local function plain(v) if type(v) == "string" and not U.IsSecret(v) then return v end return nil end

local function recipeDetailsNew(id, info)
  local d = { n = info.name, ic = info.icon, d = plain(info.difficulty) }
  local TS = C_TradeSkillUI
  d.l = plain(try(TS.GetRecipeLink, id))
  local out = try(TS.GetRecipeOutputItemData, id)
  if type(out) == "table" then d.it = plain(out.hyperlink) end
  local sch = try(TS.GetRecipeSchematic, id, false)
  if type(sch) == "table" and type(sch.reagentSlotSchematics) == "table" then
    d.rg = {}
    for _, slot in ipairs(sch.reagentSlotSchematics) do
      local r1 = slot.reagents and slot.reagents[1]
      if r1 and r1.itemID and #d.rg < 8 then
        local nm = U.ItemInfo and U.ItemInfo(r1.itemID)
        table.insert(d.rg, { id = r1.itemID, c = slot.quantityRequired or 1, n = nm and nm.name or nil })
      end
    end
  end
  return d
end

local function recipeDetailsOld(i, name, kind)
  local d = { n = name, d = plain(kind) }
  d.ic = try(GetTradeSkillIcon, i)
  d.l = plain(try(GetTradeSkillRecipeLink, i))
  d.it = plain(try(GetTradeSkillItemLink, i))
  local nr = tonumber(try(GetTradeSkillNumReagents, i)) or 0
  if nr > 0 then
    d.rg = {}
    for j = 1, math.min(nr, 8) do
      local rn, _, rc = try(GetTradeSkillReagentInfo, i, j)
      local link = plain(try(GetTradeSkillReagentItemLink, i, j))
      local id = link and tonumber(link:match("item:(%d+)"))
      if plain(rn) then table.insert(d.rg, { id = id, c = tonumber(rc) or 1, n = rn }) end
    end
  end
  return d
end

local function scanRecipes()
  local c = L:Me()
  c.recipes = c.recipes or {}
  if C_TradeSkillUI and C_TradeSkillUI.GetAllRecipeIDs then
    local base = U.Safe(C_TradeSkillUI.GetBaseProfessionInfo)
    local prof = base and base.professionName
    local ids = U.Safe(C_TradeSkillUI.GetAllRecipeIDs)
    -- On Forever GetAllRecipeIDs returns ONE shared list whatever the profession (R4 finding): each recipe is kept only when
    -- IsRecipeInSkillLine says it belongs to the open profession's skill line. When that cannot be asked or does not answer
    -- true/false, the recipe is saved flagged u = true ("unverified"): it is never counted as known or craftable for this profession.
    local line = base and (base.professionID or base.skillLineID)
    local inLine = C_TradeSkillUI.IsRecipeInSkillLine
    if prof and ids then
      local known, list, unverified = {}, {}, 0
      for _, id in ipairs(ids) do
        local info = U.Safe(C_TradeSkillUI.GetRecipeInfo, id)
        if info and info.learned == true and #list < 400 then
          local verdict
          if line and type(inLine) == "function" then
            verdict = U.Safe(inLine, id, line)
            if type(verdict) ~= "boolean" then verdict = nil end
          end
          if verdict ~= false then
            local ok, d = pcall(recipeDetailsNew, id, info)
            if not ok then d = { n = info.name } end
            if verdict == true then table.insert(known, info.name)
            else d.u = true; unverified = unverified + 1 end
            table.insert(list, d)
          end
        end
      end
      c.recipes[prof] = { names = known, list = list, seen = time(), unverified = unverified }
    end
  elseif GetNumTradeSkills and GetTradeSkillLine then
    local prof = U.Safe(GetTradeSkillLine)
    if prof then
      local known, list = {}, {}
      for i = 1, (U.Safe(GetNumTradeSkills) or 0) do
        local name, kind = U.Safe(GetTradeSkillInfo, i)
        if name and kind ~= "header" and #known < 400 then
          table.insert(known, name)
          local ok, d = pcall(recipeDetailsOld, i, name, kind)
          table.insert(list, ok and d or { n = name })
        end
      end
      c.recipes[prof] = { names = known, list = list, seen = time() }
    end
  end
end
SC:On("TRADE_SKILL_LIST_UPDATE", function() C_Timer.After(0.5, scanRecipes) end)
SC:On("TRADE_SKILL_SHOW", function() C_Timer.After(0.5, scanRecipes) end)
local bagTimer
SC:On("BAG_UPDATE_DELAYED", function()
  if bagTimer then return end
  bagTimer = C_Timer.NewTimer(1, function() bagTimer = nil; scanBags(false); SC:RefreshTab("account") end)
end)
SC:On("BANKFRAME_OPENED", function() C_Timer.After(0.5, function() scanBags(true) end) end)
SC:On("MAIL_INBOX_UPDATE", scanMail)
SC:On("TIME_PLAYED_MSG", function(_, total, level)
  local c = L:Me()
  c.played = U.Num(total)
  c.playedLevel = U.Num(level)
  SC:RefreshTab("account")
end)

---------------------------------------------------------------------------
-- Rested projection
---------------------------------------------------------------------------
-- Returns rested now (fraction of a level), and seconds until full.
function L:Rested(c)
  if not c.xpMax or c.xpMax == 0 or (c.level or 0) >= (GetMaxPlayerLevel and GetMaxPlayerLevel() or 60) then return 0, nil end
  local frac = (c.rested or 0) / c.xpMax
  local rate = REST_PER_8H / (8 * 3600) * (c.resting and 1 or OUTSIDE_RATE)
  if c.key ~= SC.charKey then
    frac = frac + (time() - (c.last or time())) * rate
  end
  frac = math.min(REST_CAP, frac)
  local secs = (REST_CAP - frac) / rate
  return frac, secs
end

-- One line for /h3z0ui probe: every stored character with when it was last saved.
function L:ProbeLine()
  local out = {}
  for key, c in pairs(SC.db.characters or {}) do
    local when = c.last and math.max(0, time() - c.last) or nil
    table.insert(out, string.format("%s L%s %s %s ago", tostring(c.name or SC:CharName(key)), tostring(c.level or "?"), c.money and U.Money(c.money, true):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") or "no gold", when and U.Duration(when) or "never"))
  end
  table.sort(out)
  return string.format("ledger %d characters stored: %s", #out, table.concat(out, "; "))
end

function L:Characters()
  local list = {}
  for key, c in pairs(SC.db.characters) do
    c.key = key
    table.insert(list, c)
  end
  table.sort(list, function(a, b) return (a.last or 0) > (b.last or 0) end)
  return list
end

function L:TotalGold(realmOnly)
  local total = 0
  for _, c in pairs(SC.db.characters) do
    if not realmOnly or c.realm == SC.player.realm then total = total + (c.money or 0) end
  end
  return total
end

-- Cross-character item search.
function L:FindItem(query)
  query = (query or ""):lower()
  if query == "" then return {} end
  local names = SC.db.itemNames or {}
  local results = {}
  for id, name in pairs(names) do
    if name:lower():find(query, 1, true) then
      local where = {}
      local total = 0
      for _, c in pairs(SC.db.characters) do
        local n = ((c.bags or {})[id] or 0) + ((c.bank or {})[id] or 0)
        if n > 0 then
          table.insert(where, c.name .. " " .. n)
          total = total + n
        end
      end
      if total > 0 then table.insert(results, { id = id, name = name, total = total, where = table.concat(where, ", ") }) end
    end
  end
  table.sort(results, function(a, b) return a.total > b.total end)
  return results
end

-- "3 letters", never a 12-digit string: a count past 999 reads "999+" (a mailbox holds far fewer).
local function letters(n) n = tonumber(n) or 0; return (n > 999 and "999+" or tostring(n)) .. (n == 1 and " letter" or " letters") end

-- Item counts on other characters, for tooltips.
function L:ItemElsewhere(id)
  local out = {}
  for _, c in pairs(SC.db.characters) do
    if c.key ~= SC.charKey then
      local n = ((c.bags or {})[id] or 0) + ((c.bank or {})[id] or 0)
      if n > 0 then table.insert(out, { c = c, n = n }) end
    end
  end
  return out
end

---------------------------------------------------------------------------
-- Tooltip: show counts on alts
---------------------------------------------------------------------------
SC:OnReady(function()
  -- Where else you hold this item, as ONE merged line ("Also on: Alt 2, Bob 1") through the Stormcall.Tip item provider (order 40).
  local function provider(tooltip, data, ctx)
    if tooltip ~= GameTooltip and tooltip ~= ItemRefTooltip then return end
    if SC.Bags and SC.Bags.Get and SC.Bags:Get("enabled") ~= false and SC.Bags:Get("counts") then return end   -- Bags' "Owned" line says it (no duplicate)
    local id = data and data.id
    if not id then return end
    local list = L:ItemElsewhere(id)
    if #list == 0 then return end
    local parts = {}
    for i, e in ipairs(list) do
      if i > 4 then parts[#parts + 1] = "+" .. (#list - 4) .. " more"; break end
      parts[#parts + 1] = tostring(e.c.name) .. " " .. tostring(e.n)
    end
    ctx:Line("Also on: " .. table.concat(parts, ", "), nil, 0.6, 0.7, 0.9)
  end
  L.TipProvider = provider
  if SC.Tip and SC.Tip.AddItemProvider then SC.Tip.AddItemProvider("ledger-elsewhere", provider, 40) end
end)

---------------------------------------------------------------------------
-- Account tab (V4 "Roster and dossier", docs/design/V4_MARKET_LEDGER.md; V11 Stormlight composition, W7: see build below)
--
-- Top: the account's gold and what needs you (mail about to expire, full
-- bags, who to play next). Left: the roster, each character a crest in its
-- class colour with a rested meter, and an item search across every bag
-- and bank Stormcall has seen. Right: the chosen character as a dossier:
-- four figures, professions, roles (Market's Send to alts), play time.
---------------------------------------------------------------------------
local page, list, search
local V = {}   -- the character view

-- Roles: SC.Roles (Roles.lua) has the list and the rules; the Account tab shows them as a grid of chips.
local DETECT_COLOR = SC.Kit.p.emerald
-- A class colour that is too dark to read on the dark row (Shaman blue, Death Knight red) is lifted toward white until it is.
local function lin(c) return c <= 0.03928 and c / 12.92 or ((c + 0.055) / 1.055) ^ 2.4 end
local function readableOnDark(r, g, b)
  for _ = 1, 12 do
    if 0.2126 * lin(r) + 0.7152 * lin(g) + 0.0722 * lin(b) >= 0.34 then break end
    r, g, b = r + (1 - r) * 0.12, g + (1 - g) * 0.12, b + (1 - b) * 0.12
  end
  return r, g, b
end
local LW, BAND_H, ROW_H, FIND_H = 330, 96, 58, 132
local REST_COLOR = SC.Kit.p.tide

local function selectedChar() return SC.db.characters[L.selected or SC.charKey] or L:Me() end

local function crest(parent, size) return SC.Kit.Crest(parent, size) end

-- Money as figures: the Kit formatter (white numerals, coin-coloured g / s / c); a whole number of gold reads "1843g", not "1843g 0s".
local function money(c)
  c = math.floor(tonumber(c) or 0)
  local t = SC.Kit.Money(math.max(0, c))
  if c >= 10000 and math.floor(c / 100) % 100 == 0 then t = t:gsub(" 0|c%x%x%x%x%x%x%x%xs|r$", "") end
  if c < 10000 and c >= 100 and c % 100 == 0 then t = t:gsub(" 0|c%x%x%x%x%x%x%x%xc|r$", "") end
  return t
end

-- A role chip (V11 Stormlight: a raised chamfer-S chip on the field). Assigned by you: a gold rim, goldHi words and a check; learned by the
-- character: a pos dot (cannot be removed); neither: the quiet raised chip.
local function chip(parent, label, onClick)
  local K = SC.Kit
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(26)
  b.bg = K.Slice(b, "V9_Plate", 4, "BACKGROUND"); b.bg:SetAllPoints()
  b.edge = K.Slice(b, "V9_PlateRim", 4, "BORDER", K.p.steel); b.edge:SetAllPoints()
  b.check = K.Tex(b, "I_check", "ARTWORK", K.p.goldHi); b.check:SetSize(12, 12); b.check:SetPoint("LEFT", 9, 0)
  b.text = K.Text(b, "semi", 13, "tx2"); b.text:SetText(label)
  b.dot = K.Tex(b, nil, "ARTWORK", DETECT_COLOR); b.dot:SetSize(5, 5)
  local function paint(self)
    local hv = rawget(self, "hover") == true
    local lo, hi = K.RaisedState(hv and 1 or 0, 0, self.on)
    K.SetGradient(self.bg, lo, hi)
    if self.on then
      self.edge:SetVertexColor(K.p.gold[1], K.p.gold[2], K.p.gold[3], 1); self.edge:SetAlpha(0.90)
      self.text:SetTextColor(K.p.goldHi[1], K.p.goldHi[2], K.p.goldHi[3])
    else
      local rc = hv and K.p.frost or K.p.steel
      self.edge:SetVertexColor(rc[1], rc[2], rc[3], 1); self.edge:SetAlpha(hv and 0.45 or 0.22)
      local c = (self.detected or hv) and K.c.tx or K.c.tx2
      self.text:SetTextColor(c[1], c[2], c[3])
    end
  end
  -- on: assigned by the player (check); detected: the character has learned it (pos dot, cannot be removed)
  function b:SetOn(on, detected)
    self.on = on and true or false
    self.detected = detected and true or false
    self.check:SetShown(self.on)
    self.dot:SetShown(self.detected)
    self.text:ClearAllPoints(); self.text:SetPoint("LEFT", self.on and 25 or 11, 0)
    self.dot:ClearAllPoints()
    local tw = tonumber(self.text:GetStringWidth()) or 50
    self.dot:SetPoint("LEFT", self, "LEFT", (self.on and 25 or 11) + math.floor(tw + 0.5) + 6, 0)
    self:SetWidth(math.floor(tw + (self.on and 36 or 22) + (self.detected and 11 or 0) + 0.5))
    paint(self)
  end
  b:SetScript("OnClick", onClick)
  b:SetScript("OnEnter", function(self)
    self.hover = true; paint(self)
    if not self.tip then return end
    SC.Tip.Show(self, { title = label, lines = { self.tip(self) }, sides = { "top", "bottom" } })
  end)
  b:SetScript("OnLeave", function(self) self.hover = false; paint(self); SC.Tip.Hide(self) end)
  b:SetOn(false)
  return b
end

local function restSummary(c)
  local frac, secs = L:Rested(c)
  if (c.level or 0) >= (GetMaxPlayerLevel and GetMaxPlayerLevel() or 60) then return "Max level", "no rested XP to gain", nil, "text" end
  if frac >= REST_CAP - 0.001 then return string.format("%d%%", frac * 100), "Full: play now", 1, "ok" end
  return string.format("%d%%", frac * 100), (secs and ("Full in " .. U.Duration(secs)) or "") .. (c.resting and "" or " (not in an inn)"), frac / REST_CAP, "text"
end

-- What needs you across the account: mail about to expire, full bags, and
-- who to play next. Facts Stormcall recorded, soonest first.
local function attention(chars)
  local out = {}
  for _, c in ipairs(chars) do
    local m = c.mail
    if m and (m.count or 0) > 0 and m.expires and m.expires - time() < 3 * 86400 then
      table.insert(out, { title = (c.name or "?") .. "'s mail", sub = letters(m.count) .. " · soonest expires in " .. U.Duration(math.max(0, m.expires - time())), key = c.key, order = m.expires, warn = true })
    end
    if c.freeSlots and c.freeSlots <= 2 then
      table.insert(out, { title = (c.name or "?") .. "'s bags", sub = c.freeSlots == 0 and "Full" or (c.freeSlots .. (c.freeSlots == 1 and " slot left" or " slots left")), key = c.key, order = time() + 4 * 86400 + c.freeSlots, warn = true })
    end
  end
  table.sort(out, function(a, b) return a.order < b.order end)
  local best, bestFrac
  for _, x in ipairs(chars) do
    local frac = L:Rested(x)
    if x.key ~= SC.charKey and frac > 0 and (not bestFrac or frac > bestFrac) then best, bestFrac = x, frac end
  end
  if best then table.insert(out, { title = "Play next", sub = string.format("%s: %d%% of a level rested", best.name or "?", bestFrac * 100), key = best.key }) end
  return out
end

-- Responsive pieces built on the shared layout API (Flow): a wrapping row of chips, and a profession row.
local D, F = SC.Design, SC.Flow

-- A one-line string cut with "..." to a width (the real measured width, x1.07 for a wider client font).
local function ellipsize(text, role, size, width)
  text = tostring(text or "")
  if D.Width(text, role, size) * 1.07 <= width then return text end
  local lo, hi = 0, #text
  while lo < hi do
    local mid = math.ceil((lo + hi) / 2)
    if D.Width((text:sub(1, mid):gsub("%s+$", "")) .. "...", role, size) * 1.07 <= width then lo = mid else hi = mid - 1 end
  end
  return (text:sub(1, lo):gsub("%s+$", "")) .. "..."
end

local function chipFlow(parent)
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(10, 1)
  n.chips = {}
  function n:SetChips(list)
    self.chips = list
    for _, ch in ipairs(list) do ch:SetParent(self) end
    F.Invalidate(self)
  end
  function n:Fit(width)
    local x, y, rowH = 0, 0, 0
    for _, ch in ipairs(self.chips) do
      ch:Show()
      local w, h = tonumber(ch:GetWidth()) or 80, tonumber(ch:GetHeight()) or 26
      if x > 0 and x + w > width then x, y, rowH = 0, y + rowH + 6, 0 end
      ch:ClearAllPoints(); ch:SetPoint("TOPLEFT", self, "TOPLEFT", x, -y)
      x = x + w + 6
      if h > rowH then rowH = h end
    end
    local total = #self.chips > 0 and (y + rowH) or 0
    self:SetSize(width, total)
    return total
  end
  return n
end

-- A profession: the game's icon in an SL.Slot, the name, the skill as figures and an SL.Bar (pos; gold at the cap).
local function profRow(parent)
  local K, SL = SC.Kit, SC.Stormlight
  local f = CreateFrame("Frame", nil, parent)
  f:SetSize(10, 40)
  f.tile = SL.Slot(CreateFrame("Frame", nil, f), 32); f.tile:SetPoint("LEFT", 0, 0)
  f.name = F.Truncate(f, { style = { role = "semi", size = 14 }, color = "primary" })
  f.skill = K.Text(f, "semi", 13, "tx2", "RIGHT"); f.skill:SetWidth(90)
  f.bar = SL.Bar(f, 4, "pos")
  -- (the pre-V11 cells' API: bar:Set(fraction, colour); the colour picks the kind: brass/gold = at the cap)
  function f.bar:Set(frac, tone) self:SetKind((tone == SC.Kit.c.brass or tone == SC.Kit.p.gold) and "gold" or "pos"); self:SetFrac(frac) end
  function f:Fit(width)
    self:SetWidth(width)
    self.name:Fit(math.max(60, width - 44 - 96))
    self.name:ClearAllPoints(); self.name:SetPoint("TOPLEFT", 44, -3)
    self.skill:ClearAllPoints(); self.skill:SetPoint("TOPRIGHT", 0, -4)
    self.bar:ClearAllPoints(); self.bar:SetPoint("TOPLEFT", 44, -25); self.bar:SetPoint("TOPRIGHT", 0, -25)
    return 40
  end
  return f
end

-- A figure of the dossier, on the field (no tile): a tracked label, the value as a numeral, a quiet sub line that wraps (up to three lines)
-- instead of being cut, and an optional storm SL.Bar (rested). The node answers Fit(width) like every flow node.
local FIG_H = 64
local FIG_TONE = { gold = "cau", ok = "pos", muted = "tx3", text = "tx", pos = "pos" }
local SOLO_STEP = 32   -- one-line steps under a lone character (V11 review: the reason is the tooltip)
local SEARCH_TIP = "A character appears here after you log in on it once. Open its bank once so H3z0 UI can see what's in it."

local function figure(parent, label)
  local K, SL = SC.Kit, SC.Stormlight
  local n = CreateFrame("Frame", nil, parent)
  n:SetSize(100, FIG_H)
  n.label = SL.Label(n, label, "tertiary", 11.5); n.label:SetPoint("TOPLEFT", 0, 0)
  n.value = K.Text(n, "semi", 19, "tx"); n.value:SetPoint("TOPLEFT", 0, -17)
  n.bar = SL.Bar(n, 3, "storm"); n.bar:SetPoint("TOPLEFT", 0, -44); n.bar:SetWidth(80); n.bar:Hide()
  n.sub = K.Text(n, "text", 12, "tx3"); n.sub:SetPoint("TOPLEFT", 0, -43)
  if n.sub.SetWordWrap then n.sub:SetWordWrap(true) end
  n.tile = { value = n.value, sub = n.sub, label = n.label }   -- (the pre-V11 tile's fields, for callers that read them)
  function n:Fit(width)
    local aw = math.max(40, width - 8)
    local lines = 1
    if (self.subText or "") ~= "" and SC.Design and SC.Design.Measure then lines = math.max(1, math.min(3, (SC.Design.Measure(self.subText, "text", 12, aw)))) end
    local barOn = self.bar:IsShown()
    self.bar:SetWidth(math.max(20, math.min(aw, 140)))
    self.sub:ClearAllPoints(); self.sub:SetPoint("TOPLEFT", 0, barOn and -52 or -43)
    local h = FIG_H + (lines - 1) * 14.5 + (barOn and 8 or 0)
    self:SetSize(width, h)
    self.value:SetWidth(aw)
    self.sub:SetWidth(aw); self.sub:SetHeight(lines * 14.5)
    return h
  end
  function n:Set(v, sub, tone, frac)
    local c = K.c[FIG_TONE[tone or "text"] or "tx"] or K.c.tx
    self.subText = sub or ""
    self.value:SetText(v or ""); self.value:SetTextColor(c[1], c[2], c[3])
    self.sub:SetText(sub or "")
    self.bar:SetShown(frac ~= nil)
    if frac ~= nil then self.bar:SetKind(frac >= 1 and "pos" or "storm"); self.bar:SetFrac(frac) end
    if SC.Flow and SC.Flow.Invalidate then SC.Flow.Invalidate(self) end
  end
  return n
end

local ROLE_TIP = function(self)
  if self.on and self.detected then return "Learned by this character and assigned by you. Click to remove your assignment; what the character has learned stays." end
  if self.on then return "Assigned by you. Click to remove." .. (SC.Roles.isProfession[self.role] and " Counts even before the profession is trained." or "") end
  if self.detected then return "Detected: this character has learned it, so Gold Desk's Send to alts already counts it. Click to also assign it as a preferred role." end
  return "Click to assign this role." .. (SC.Roles.isProfession[self.role] and " It counts before the profession is trained." or "")
end

-- A UI.List row as an SL.Row (the list's own rounded hover plate retired; SL.Row draws the hairline, the frost lift and the gold mark).
local function slRow(row)
  if row.hl then row.hl:Hide(); row.hl.Show = function() end; row.hl.SetShown = function() end end
  if row.mark then row.mark:Hide() end
  SC.Stormlight.Row(nil, { button = row })
  row.selColor = SC.Kit.p.gold
  return row
end

-- Composition (V11 Stormlight, W7; docs/v11/ART_DIRECTION.md): content on the window field. The head: the account's gold as a figure, the
-- split of it by character (class colours), and what needs you as quiet items with a warn mark. Left: the roster as SL.Row rows (gold mark
-- = the character shown), then the item search under a section label. Right: the chosen character's header is the ONE focal object
-- (SL.Focus; its stormlight now-edge only when that character is the one online); figures, professions and roles sit on the field below.
local function build(p)
  local K, SL = SC.Kit, SC.Stormlight
  page = p
  -- The account head: total gold and what needs you ----------------------------------------------------------------------------------
  local band = CreateFrame("Frame", nil, p)
  band:SetPoint("TOPLEFT", 4, -6); band:SetPoint("TOPRIGHT", -6, -6); band:SetHeight(BAND_H)
  band.kick = SL.Label(band, "Account", "tertiary", 11.5); band.kick:SetPoint("TOPLEFT", 0, -2)
  band.total = SL.Display(band, 32, K.c.tx); band.total:SetPoint("TOPLEFT", -1, -18)
  band.sub = K.Text(band, "text", 13.5, "tx2"); band.sub:SetPoint("BOTTOMLEFT", band.total, "BOTTOMRIGHT", 12, 5)
  -- Where the gold is: one 4-unit split across the account, a segment per character in its class colour (the roster below names them).
  band.dist = CreateFrame("Frame", nil, band); band.dist:SetHeight(4)
  band.dist:SetPoint("TOPLEFT", 0, -66); band.dist:SetWidth(380)
  band.dist.track = K.Tex(band.dist, nil, "BACKGROUND", K.p.abyss); band.dist.track:SetAllPoints()
  band.dist.segs = {}
  band.distLabel = K.Text(band, "text", 12, "tx3"); band.distLabel:SetPoint("LEFT", band.dist, "RIGHT", 10, 0)
  band.alerts = {}
  for i = 1, 3 do
    -- an item that needs you: a 2-unit warn mark at its left, the title and one quiet line; a frost lift on hover; click shows that character
    local a = CreateFrame("Button", nil, band)
    a:SetSize(210, 46)
    a.bg = K.Tex(a, nil, "BACKGROUND", K.p.frost); a.bg:SetAllPoints(); a.bg:SetAlpha(0)
    a.edge = K.Tex(a, nil, "BORDER", K.p.amber); a.edge:SetWidth(2); a.edge:SetPoint("TOPLEFT", 0, -4); a.edge:SetPoint("BOTTOMLEFT", 0, 4)
    a.dot = a.edge   -- (the pre-V11 dot: the mark is the edge now)
    a.title = K.Text(a, "semi", 13.5, "tx"); a.title:SetPoint("TOPLEFT", 14, -6); a.title:SetWidth(176)
    a.sub = K.Text(a, "text", 12, "tx3"); a.sub:SetPoint("TOPLEFT", 14, -25); a.sub:SetWidth(176)
    a:SetScript("OnClick", function(self) if self.key then L.selected = self.key; if SC.SetView then SC:SetView(self.key) end; SC:RefreshTab("account") end end)
    a:SetScript("OnEnter", function(self) self.bg:SetAlpha(0.05) end)
    a:SetScript("OnLeave", function(self) self.bg:SetAlpha(0) end)
    band.alerts[i] = a
  end
  -- Alerts that do not fit beside the total: one quiet "+N" with the rest in its tooltip.
  band.more = CreateFrame("Button", nil, band)
  band.more:SetSize(62, 46); band.more:SetPoint("RIGHT", band, "RIGHT", -16, 0)
  band.more.text = K.Text(band.more, "semi", 13, "blue", "CENTER"); band.more.text:SetPoint("CENTER")
  band.more:SetScript("OnEnter", function(b)
    if not b.lines then return end
    SC.Tip.Show(b, { title = b.lines[1], lines = { (unpack or table.unpack)(b.lines, 2) }, sides = { "bottom", "left" } })
  end)
  band.more:SetScript("OnLeave", function(b) SC.Tip.Hide(b) end)
  band.more:Hide()
  band.rule = SL.Hairline(band, 0.14); band.rule:SetPoint("BOTTOMLEFT", 0, 0); band.rule:SetPoint("BOTTOMRIGHT", 0, 0)
  V.band = band

  -- The roster ---------------------------------------------------------------------------------------------------------------------------
  local left = CreateFrame("Frame", nil, p)
  left:SetPoint("TOPLEFT", band, "BOTTOMLEFT", -4, -10); left:SetPoint("BOTTOMLEFT", 0, 0); left:SetWidth(LW)
  list = UI.List(left, ROW_H, function(row)
    slRow(row)
    row.crest = crest(row, 36); row.crest:SetPoint("LEFT", 12, 0)
    -- the level as a numeral at the crest's foot, on a host above it
    row.lvl = CreateFrame("Frame", nil, row); row.lvl:SetSize(22, 14); row.lvl:SetPoint("BOTTOMRIGHT", row.crest, "BOTTOMRIGHT", 6, -3)
    row.lvl:SetFrameLevel(row:GetFrameLevel() + 4)
    row.lvl.bg = K.Tex(row.lvl, nil, "BACKGROUND", K.p.abyss); row.lvl.bg:SetAllPoints()
    row.lvl.text = K.Text(row.lvl, "bold", 11.5, "tx", "CENTER"); row.lvl.text:SetPoint("CENTER", 0, 0)
    row.name = K.Text(row, "semi", 15, "tx"); row.name:SetPoint("TOPLEFT", 60, -7); row.name:SetWidth(LW - 60 - 110); row.name:SetWordWrap(false)
    row.dot = K.Tex(row, nil, "ARTWORK", K.p.amber); row.dot:SetSize(5, 5)
    row.sub = K.Text(row, "text", 12, "tx3"); row.sub:SetPoint("TOPLEFT", 60, -26); row.sub:SetWidth(LW - 60 - 96); row.sub:SetWordWrap(false)
    row.rest = SL.Bar(row, 3, "storm"); row.rest:SetWidth(54); row.rest:SetPoint("TOPLEFT", 60, -45)
    function row.rest:SetValue(f) self:SetFrac(f) end
    row.ago = K.Text(row, "text", 11.5, "tx3"); row.ago:SetPoint("LEFT", row.rest, "RIGHT", 8, 0); row.ago:SetWidth(64); row.ago:SetWordWrap(false)
    -- Gold share: this character's part of the account's largest purse, in its class colour.
    row.share = CreateFrame("Frame", nil, row); row.share:SetSize(76, 2); row.share:SetPoint("TOPRIGHT", -14, -46)
    row.share.track = K.Tex(row.share, nil, "BACKGROUND", K.p.abyss); row.share.track:SetAllPoints()
    row.share.fill = K.Tex(row.share, nil, "ARTWORK", { 1, 1, 1, 1 }); row.share.fill:SetPoint("TOPLEFT"); row.share.fill:SetPoint("BOTTOMLEFT")
    function row.share:SetValue(f) self.fill:SetWidth(math.max(1, 76 * math.max(0, math.min(1, f)))) end
    row.gold = K.Text(row, "semi", 13.5, "tx", "RIGHT"); row.gold:SetPoint("TOPRIGHT", -14, -8); row.gold:SetWidth(110); row.gold:SetWordWrap(false)
    row.status = K.Text(row, "text", 12, "tx3", "RIGHT"); row.status:SetPoint("TOPRIGHT", -14, -26); row.status:SetWidth(96); row.status:SetWordWrap(false)
    row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    row:SetScript("OnClick", function(r, btn)
      if btn == "LeftButton" then L.selected = r.item.key; if SC.SetView then SC:SetView(r.item.key) end; SC:RefreshTab("account") return end
      if IsShiftKeyDown() and r.item.key ~= SC.charKey then
        SC.db.characters[r.item.key] = nil
        SC:Print("Removed " .. r.item.key .. " from the ledger.")
        SC:RefreshTab("account")
      else
        SC:Print("Shift + right-click a character to remove it from the ledger.")
      end
    end)
    row.OnEnterRow = function(r)
      SC.Tip.Show(r, { title = r.item.name or "?", sides = { "right", "left" },
        lines = { "Click to show this character. Shift + right-click to remove it from the ledger." } })
    end
  end, function(row, c)
    local r, g, b = U.ClassColor(c.class)
    local lw = V.lw or LW
    row.crest:SetClass(c.class)
    row.lvl.text:SetText(tostring(c.level or "?"))
    row.lvl:SetWidth(math.max(18, (tonumber(row.lvl.text:GetStringWidth()) or 12) + 8))
    row.name:SetWidth(lw - 60 - 110)
    row.name:SetText(ellipsize(c.name or "?", "semi", 15, lw - 60 - 110)); row.name:SetTextColor(readableOnDark(r, g, b))
    local online = c.key == SC.charKey
    local tag = ""
    -- Bank alt first, else the first assigned role; "+N" when there are more
    local mine = SC.Roles:ManualList(c)
    if #mine > 0 then
      local first = mine[1]
      for _, id in ipairs(mine) do if id == "bank" then first = id; break end end
      tag = "  ·  " .. SC.Kit.col(SC.Kit.c.brass, SC.Roles.label[first] .. (#mine > 1 and (" +" .. (#mine - 1)) or ""))
    end
    local base = (c.spec and (c.spec .. " ") or "") .. (c.className or "")
    local tagPlain = tag:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    local m0, alert0 = c.mail, nil
    if m0 and (m0.count or 0) > 0 then alert0 = letters(m0.count) end
    if c.freeSlots and c.freeSlots <= 2 then alert0 = c.freeSlots == 0 and "Bags full" or (c.freeSlots .. " bag slots") end
    local statusPlain = alert0 or (c.zone or "")
    local tw = math.ceil(D.Width(statusPlain, "text", 12) * 1.07)
    base = ellipsize(base, "text", 12, lw - 60 - 14 - math.min(tw, 120) - 10 - D.Width(tagPlain, "text", 12) * 1.07)
    row.sub:SetText(base .. tag)
    -- The time since last seen has priority on its line: it takes the room between the rest bar and the gold share, and when that is
    -- narrow it loses words, never characters ("12h 31m ago" -> "12h 31m" -> "12h"), so it is never cut mid-string.
    local agoW = math.max(64, lw - 60 - 62 - 76 - 14 - 8)
    local agoTxt = online and "online" or U.Ago(c.last)
    if D.Width(agoTxt, "text", 11.5) * 1.07 > agoW then agoTxt = agoTxt:gsub(" ago$", "") end
    if D.Width(agoTxt, "text", 11.5) * 1.07 > agoW then agoTxt = agoTxt:match("^(%S+)") or agoTxt end
    row.ago:SetWidth(agoW)
    row.ago:SetText(agoTxt)
    local oc = online and SC.Kit.c.pos or SC.Kit.c.tx3
    row.ago:SetTextColor(oc[1], oc[2], oc[3])
    local topGold = 1
    for _, o in pairs(SC.db.characters or {}) do if (o.money or 0) > topGold then topGold = o.money end end
    row.share:SetValue((c.money or 0) / topGold)
    row.share.fill:SetVertexColor(r, g, b, 0.85)
    row.gold:SetText(money(c.money or 0))
    -- The row's alert, else where they are.
    local m, alert = c.mail, nil
    if m and (m.count or 0) > 0 then alert = letters(m.count) end
    if c.freeSlots and c.freeSlots <= 2 then alert = c.freeSlots == 0 and "Bags full" or (c.freeSlots .. " bag slots") end
    row.status:SetText(alert or (c.zone or ""))
    row.status:SetTextColor(unpack(alert and { SC.Kit.p.amber[1], SC.Kit.p.amber[2], SC.Kit.p.amber[3] } or UI.color.dim))
    -- Spec/class and zone share the second line by their measured widths (the zone had a fixed 96 units and was cut: "Stranglethorn Vale")
    local total = lw - 60 - 14
    local sn = math.ceil((tonumber(row.sub:GetStringWidth()) or 0) * 1.07)
    local tn = math.ceil((tonumber(row.status:GetStringWidth()) or 0) * 1.07)
    local sw = math.max(60, math.min(tn, total - sn - 10))
    row.status:SetWidth(sw); row.sub:SetWidth(math.max(60, total - sw - 10))
    row.dot:SetShown(alert ~= nil)
    row.dot:ClearAllPoints(); row.dot:SetPoint("LEFT", row.name, "LEFT", math.min((tonumber(row.name:GetStringWidth()) or 60) + 7, lw - 60 - 116), 0)
    local _, _, rfrac = restSummary(c)
    row.rest:SetShown(rfrac ~= nil)
    if rfrac then row.rest:SetKind(rfrac >= 1 and "pos" or "storm"); row.rest:SetValue(rfrac) end
    -- no rested bar (max level): the time takes the bar's place at the left of its line
    row.ago:ClearAllPoints()
    if rfrac then row.ago:SetPoint("LEFT", row.rest, "RIGHT", 8, 0) else row.ago:SetPoint("TOPLEFT", row, "TOPLEFT", 60, -40) end
    row.selected = (L.selected or SC.charKey) == c.key
    row:PaintRow()
  end)
  list:SetEmpty("Log in on your other characters once and they appear here.")
  list:SetPoint("TOPLEFT", 0, 0); list:SetPoint("BOTTOMRIGHT", -12, FIND_H)

  -- Find an item: a section label, the field, and up to two matches (each a name, the total and who holds it) or one honest line.
  V.findLabel = SL.Section(left, "Find an item", "tertiary", 11.5)
  V.findLabel:SetPoint("BOTTOMLEFT", 10, FIND_H - 26); V.findLabel:SetWidth(LW - 24)
  search = UI.Input(left, LW - 24, 28)
  search:SetPoint("BOTTOMLEFT", 10, FIND_H - 60)
  search:SetTextInsets(26, 8, 0, 0)
  search.glyph = SL.Glyph(search, "search", 13, "idle"); search.glyph:SetPoint("LEFT", 9, 0)
  search.hint = UI.Text(search, 12.5, "dim"); search.hint:SetPoint("LEFT", 26, 0); search.hint:SetText("Search every bag and bank")
  search:SetScript("OnTextChanged", function(self) self.hint:SetShown((self:GetText() or "") == ""); SC:RefreshTab("account") end)
  search:HookScript("OnEnter", function(self) if SC.Tip then SC.Tip.Label(self, SEARCH_TIP, "top") end end)
  search:HookScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)
  V.results = F.TextBlock(left, { style = "caption", color = "secondary", maxLines = 4 })
  V.results:SetPoint("TOPLEFT", search, "BOTTOMLEFT", 2, -8)
  V.left = left

  -- One character only: the roster is a single row, so the space under it says what to do next, as four steps on the field.
  local solo = CreateFrame("Frame", nil, left)
  solo:SetPoint("TOPLEFT", left, "TOPLEFT", 10, -(ROW_H + 18)); solo:SetPoint("TOPRIGHT", left, "TOPRIGHT", -14, -(ROW_H + 18)); solo:SetHeight(28 + 4 * SOLO_STEP)
  solo.kick = SL.Section(solo, "Your account", "tertiary", 11.5); solo.kick:SetPoint("TOPLEFT", 0, 0); solo.kick:SetPoint("TOPRIGHT", 0, 0)
  solo.rows = {}
  local steps = {
    { "done", "This character", "Recorded in the ledger" },
    { "active", "Log in on another character", "It appears here after one login" },
    { "todo", "Open its bank once", "So H3z0 UI can see what is in it" },
    { "todo", "Visit a mailbox once", "Mail and expiry show up in the ledger" },
  }
  -- (V11 review: each step is one line; why it matters is the row's tooltip)
  for i, st in ipairs(steps) do
    local r = CreateFrame("Frame", nil, solo)
    r:SetHeight(SOLO_STEP - 2)
    r:SetPoint("TOPLEFT", solo, "TOPLEFT", 0, -(28 + (i - 1) * SOLO_STEP)); r:SetPoint("TOPRIGHT", solo, "TOPRIGHT", 0, -(28 + (i - 1) * SOLO_STEP))
    r.tipText = st[3]
    r:EnableMouse(true)
    r:SetScript("OnEnter", function(self) if SC.Tip then SC.Tip.Label(self, self.tipText, "right") end end)
    r:SetScript("OnLeave", function(self) if SC.Tip then SC.Tip.Hide(self) end end)
    if st[1] == "done" then r.mark = SL.Glyph(r, "check", 14, "idle"); r.mark:SetVertexColor(K.p.emerald[1], K.p.emerald[2], K.p.emerald[3], 1)
    else
      r.mark = K.Text(r, "semi", 13, st[1] == "active" and SL.c.storm or K.c.tx3, "CENTER"); r.mark:SetText(tostring(i)); r.mark:SetWidth(14)
    end
    r.mark:SetPoint("TOPLEFT", 12, -2)   -- the number on the step title's line
    r.title = K.Text(r, "semi", 13.5, st[1] == "todo" and "tx2" or "tx"); r.title:SetPoint("TOPLEFT", 36, -2); r.title:SetText(st[2])
    r.sub = K.Text(r, "text", 12, "tx3"); r.sub:SetPoint("TOPLEFT", 36, -20); r.sub:SetText(""); r.sub:Hide()   -- (kept for callers; the text is the tooltip)
    if st[1] == "active" then r.edge = SL.NowEdge(r, nil, { halo = false }) end   -- the next step to take: the stormlight edge
    solo.rows[i] = r
  end
  solo:Hide()
  V.solo = solo

  -- The dossier ----------------------------------------------------------------------------------------------------------------------------
  local dos = CreateFrame("Frame", nil, p)
  dos:SetPoint("TOPLEFT", left, "TOPRIGHT", 18, -4); dos:SetPoint("BOTTOMRIGHT", -6, 6)
  -- The header is the focal object: the crest, the name as display type, who and where, online or last seen.
  dos.head = CreateFrame("Frame", nil, dos)
  dos.head:SetPoint("TOPLEFT", 0, 0); dos.head:SetPoint("TOPRIGHT", 0, 0); dos.head:SetHeight(104)
  SL.Focus(dos.head)
  dos.crest = crest(dos.head, 62); dos.crest:SetPoint("TOPLEFT", 24, -21)
  dos.name = F.Truncate(dos.head, { style = { role = "title", size = 30 }, color = "primary" })
  dos.line = F.TextBlock(dos.head, { style = "body", color = "secondary", maxLines = 2 })
  dos.status = K.Text(dos.head, "semi", 13, "pos", "RIGHT")
  dos.light = dos.crest.glow   -- (the pre-V11 class light: the crest's own glow)
  V.dos = dos

  -- The body: a scroll area under the header; everything inside flows to its width (figures 2 or 4 across, professions and roles side by
  -- side when wide, stacked when narrow) and scrolls when the window is short.
  local sa = F.ScrollArea(dos, { bar = 6 })
  sa:SetPoint("TOPLEFT", dos.head, "BOTTOMLEFT", 4, -18); sa:SetPoint("BOTTOMRIGHT", dos, "BOTTOMRIGHT", -2, 4)
  V.sa = sa
  V.figs = {}
  local figs = F.Columns(sa, { thresholds = { { 0, 2 }, { 460, 4 } }, gap = 20, rowGap = 14 })
  for i, label in ipairs({ "Gold", "Rested", "Bags", "Mail" }) do V.figs[i] = figure(figs, label); figs:Add(V.figs[i]) end
  sa:Add(figs)

  local sections = F.Columns(sa, { thresholds = { { 0, 1 }, { 560, 2 } }, gap = 32, rowGap = 18 })
  -- Professions
  local profs = F.Card(sections, { flat = true, title = "Professions", gap = 8 })
  V.profKick = rawget(profs, "titleNode")
  V.profs = {}
  for i = 1, 6 do V.profs[i] = profRow(profs); profs:Add(V.profs[i]) end
  V.profEmpty = F.TextBlock(profs, { style = "small", color = "tertiary", text = "No professions yet. Professions this character learns appear here with their skill." })
  profs:Add(V.profEmpty)
  V.profMeta = F.Truncate(profs, { style = "caption", color = "tertiary" })
  profs:Add(V.profMeta)
  sections:Add(profs)
  -- Roles: what the character has learned (pos dot) and what you assigned (gold rim and check); learned or assigned professions show,
  -- the rest wait under "More professions". The four general roles are always shown.
  local roles = F.Card(sections, { flat = true, title = "Roles", gap = 8 })
  V.roleKick = rawget(roles, "titleNode")
  -- (V11 review: no legend line; every chip's tooltip says whether it is learned, assigned by you, or both)
  V.roleHint = F.TextBlock(roles, { style = "caption", color = "tertiary", text = "" })
  roles:Add(V.roleHint)
  V.roleChips = {}
  local function addChip(id)
    local ch = chip(dos, SC.Roles.label[id], function()
      SC.Roles:Toggle(selectedChar(), id)
      SC:RefreshTab("account")
    end)
    ch.role = id; ch.tip = ROLE_TIP
    table.insert(V.roleChips, ch)
  end
  for _, pr in ipairs(SC.Roles.professions) do addChip(pr[1]) end
  for _, g in ipairs(SC.Roles.general) do addChip(g[1]) end
  V.flowProf = chipFlow(roles); roles:Add(V.flowProf)
  V.more = F.Disclosure(roles, { key = "ledger.roles.more", title = "More professions" })
  V.flowRest = chipFlow(V.more); V.more:Add(V.flowRest)
  roles:Add(V.more)
  V.flowGen = chipFlow(roles); roles:Add(V.flowGen, { gap = 12 })
  sections:Add(roles)
  sa:Add(sections, { gap = 24 })

  -- Footer: play time and the bank record, under a hairline.
  local rule = CreateFrame("Frame", nil, sa); rule:SetHeight(1)
  rule.tex = SL.Hairline(rule, 0.14); rule.tex:SetAllPoints()
  sa:Add(rule, { gap = 20 })
  local foot = F.Columns(sa, { thresholds = { { 0, 1 }, { 480, 3 } }, gap = 16, rowGap = 10 })
  V.played = F.LabelValue(foot, { label = "Played", value = "", labelWidth = 60, stackBelow = 9999, valueStyle = "body", valueColor = "primary" })
  V.bank = F.LabelValue(foot, { label = "Bank", value = "", labelWidth = 60, stackBelow = 9999, valueStyle = "body", valueColor = "primary" })
  V.playHost = CreateFrame("Frame", nil, foot)
  V.playBtn = UI.Button(V.playHost, "Ask the game", 116, 26, function() U.Safe(RequestTimePlayed) end)
  V.playBtn.tooltip = "Asks the game for this character's /played time. It also prints in chat."
  V.playBtn:SetPoint("TOPLEFT", 0, 0)
  function V.playHost:Fit(width) local h = V.playBtn:IsShown() and 28 or 0; self:SetSize(width, math.max(h, 0.01)); return h end
  foot:Add(V.played); foot:Add(V.bank); foot:Add(V.playHost)
  sa:Add(foot)
  F.Refit(sa, 600)
end

local function refresh()
  if not page then return end
  local K = SC.Kit
  scanBasics()
  local chars = L:Characters()
  -- Responsive: the roster narrows on a narrow page; the dossier takes the rest.
  local pw = tonumber(page:GetWidth()) or 0
  V.lw = (pw > 0 and pw < 940) and 276 or LW
  V.left:SetWidth(V.lw)
  search:SetWidth(V.lw - 24); V.findLabel:SetWidth(V.lw - 24)
  list:SetItems(chars)
  local isSolo = #chars <= 1
  local leftH = tonumber(V.left:GetHeight()) or 0
  V.solo:SetShown(isSolo and (leftH <= 0 or leftH >= ROW_H + 18 + 28 + 4 * SOLO_STEP + 8 + FIND_H))

  -- The head.
  local band = V.band
  band.total:SetText(money(L:TotalGold(true)))
  -- No server name or realm count: Forever's mega servers are effectively
  -- realmless, and the name the game reports for one isn't a realm the
  -- player knows.
  band.sub:SetText("across " .. #chars .. (#chars == 1 and " character" or " characters"))
  local bw = tonumber(band:GetWidth()) or 0
  if bw < 500 then bw = math.max(1000, pw - 10) end   -- (a real band is never this narrow: the window's minimum is 940; an unsized frame reads 0)
  -- The distribution bar: gold share per character, largest first.
  local distW = math.max(120, math.min(380, math.floor(bw * 0.30)))
  do
    local sorted = {}
    for _, c in ipairs(chars) do sorted[#sorted + 1] = c end
    table.sort(sorted, function(a, b) return (a.money or 0) > (b.money or 0) end)
    local total = 0
    for _, c in ipairs(sorted) do total = total + (c.money or 0) end
    local w, x = distW, 0
    band.dist:SetWidth(w)
    band.dist:SetShown(#sorted > 1); band.distLabel:SetShown(#sorted > 1)   -- (one character: a bar with one segment says nothing)
    for i, c in ipairs(sorted) do
      local sg = band.dist.segs[i]
      if not sg then sg = K.Tex(band.dist, nil, "ARTWORK", nil, 1); band.dist.segs[i] = sg end
      local sw = total > 0 and math.floor((w - (#sorted - 1) * 1) * (c.money or 0) / total + 0.5) or 0
      local r, g, b = U.ClassColor(c.class)
      sg:SetVertexColor(r, g, b, 0.85); sg:SetHeight(4)
      sg:ClearAllPoints(); sg:SetPoint("LEFT", band.dist, "LEFT", x, 0); sg:SetWidth(math.max(0.01, sw)); sg:SetShown(sw > 0)
      x = x + sw + 1
    end
    for i = #sorted + 1, #band.dist.segs do band.dist.segs[i]:Hide() end
    local top = sorted[1]
    band.distLabel:SetText(top and total > 0 and (#sorted > 1 and string.format("%s holds %d%%", top.name or "?", math.floor(100 * (top.money or 0) / total + 0.5)) or "") or "")
    band.distLabel:SetWidth(math.max(40, math.min(200, bw - 40 - distW - 10)))
  end
  -- What needs you: as many as fit to the right of the total, the rest behind "+N".
  local att = attention(chars)
  local leftNeeded = math.max((tonumber(band.total:GetStringWidth()) or 120) + 12 + (tonumber(band.sub:GetStringWidth()) or 100), distW + 10 + math.min(200, tonumber(band.distLabel:GetStringWidth()) or 100)) + 32
  local avail = bw - leftNeeded
  for i = #band.alerts, 1, -1 do band.alerts[i]:Hide() end
  band.more:Hide()
  local x, hidden = 0, {}
  for i, e in ipairs(att) do
    local a = band.alerts[i]
    local fits = false
    if a then
      a.key = e.key
      a.title:SetText(ellipsize(e.title, "semi", 13.5, 210))
      local w = math.max(tonumber(a.title:GetStringWidth()) or 80, math.min(210, D.Width(e.sub, "text", 12) * 1.07)) + 24
      w = math.min(math.floor(w * 1.07 + 0.5), 250)
      local reserve = (i < #att) and 64 or 0
      if i == 1 then w = math.min(w, math.max(130, avail)) end   -- the most urgent one is always shown
      if i == 1 or -x + w + reserve <= avail then
        fits = true
        -- the sub line wraps (up to three lines) and the item grows with it; it is never cut
        local lines = math.max(1, math.min(3, (D.Measure(e.sub, "text", 12, w - 20))))
        a.sub:SetWordWrap(true); a.sub:SetText(e.sub)
        a:SetSize(w, 44 + (lines - 1) * 14); a.title:SetWidth(w - 20); a.sub:SetWidth(w - 20); a.sub:SetHeight(lines * 14)
        local c = e.warn and K.p.amber or K.p.steel
        a.edge:SetVertexColor(c[1], c[2], c[3], 1); a.edge:SetAlpha(e.warn and 0.95 or 0.55)
        a:ClearAllPoints(); a:SetPoint("TOPRIGHT", band, "TOPRIGHT", x, -6); a:Show()
        x = x - w - 14
      end
    end
    if not fits then hidden[#hidden + 1] = e.title .. ": " .. e.sub end
  end
  if #hidden > 0 then
    band.more.text:SetText("+" .. #hidden .. " more"); band.more.lines = hidden
    band.more:ClearAllPoints(); band.more:SetPoint("TOPRIGHT", band, "TOPRIGHT", x + 4, -6); band.more:Show()
  end

  -- Search: up to two matches, each "Name x total" with where it is on the line below; or one honest line.
  local q = search:GetText()
  if q and q ~= "" then
    local lines = {}
    for i, r in ipairs(L:FindItem(q)) do
      if i > 2 then break end
      table.insert(lines, r.name .. "  x" .. r.total)
      table.insert(lines, "    " .. r.where)
    end
    V.results:SetText(#lines > 0 and table.concat(lines, "\n") or "Not found in any bag or bank H3z0 UI has seen.")
  else
    -- Only characters you've logged in on with Stormcall installed are here:
    -- the game doesn't let an addon list your other characters.
    V.results:SetText("")   -- (V11 review: the explanation is the search field's tooltip, SEARCH_TIP)
  end
  V.results:Fit(math.max(60, V.lw - 30))

  -- The dossier header.
  local c = selectedChar()
  local dos = V.dos
  dos.crest:SetClass(c.class)
  local dw = (tonumber(dos:GetWidth()) or 0) > 0 and dos:GetWidth() or 640
  local online = c.key == SC.charKey
  if dos.head.sl and dos.head.sl.now then dos.head.sl.now:SetShown(online) end
  dos.status:SetText(online and "Online now" or ("Seen " .. U.Ago(c.last)))
  dos.status:SetTextColor(unpack(online and UI.color.ok or UI.color.dim))
  local sw = math.ceil((tonumber(dos.status:GetStringWidth()) or 90) * 1.07) + 4
  dos.status:SetWidth(sw); dos.status:ClearAllPoints(); dos.status:SetPoint("TOPRIGHT", dos.head, "TOPRIGHT", -22, -22)
  -- A long name steps down in size (30, 26, 22, 18) before it is ever cut.
  local nameW = math.max(80, dw - 106 - sw - 40)
  for _, sz in ipairs({ 30, 26, 22, 18 }) do
    dos.name:Reset({ style = { role = "title", size = sz }, color = "primary" })
    if D.Width(tostring(c.name or "?"), "title", sz) * 1.07 <= nameW then break end
  end
  dos.name:SetText(c.name or "?")
  dos.name:Fit(nameW); dos.name:ClearAllPoints(); dos.name:SetPoint("TOPLEFT", dos.head, "TOPLEFT", 104, -20)
  dos.name:SetColor("primary")
  local what = table.concat({ c.race or "", c.spec or "", c.className or "" }, " "):gsub("%s+", " "):gsub("^ ", "")
  local who = { "Level " .. tostring(c.level or "?") .. " " .. what }
  if c.faction then table.insert(who, c.faction) end
  if c.zone then table.insert(who, c.zone) end
  dos.line:SetText(table.concat(who, " · "))
  dos.line:Fit(math.max(80, dw - 104 - 30)); dos.line:ClearAllPoints(); dos.line:SetPoint("TOPLEFT", dos.head, "TOPLEFT", 105, -62)

  V.figs[1]:Set(money(c.money or 0), online and "" or "when last seen")   -- (V11 review: the dossier is this character; no repeat)
  local rv, rs, rfrac, rcol = restSummary(c)
  V.figs[2]:Set(rv, rs, rcol, rfrac)
  if c.freeSlots then V.figs[3]:Set(c.freeSlots .. " free", "", c.freeSlots <= 2 and "gold" or "text")
  else V.figs[3]:Set("–", "open your bags once", "muted") end
  local m = c.mail
  if m and m.count and m.count > 0 then
    local leftT = m.expires and (m.expires - time())
    V.figs[4]:Set(letters(m.count), leftT and ("expires in " .. U.Duration(leftT)) or "", (leftT and leftT < 3 * 86400) and "gold" or "text")
  elseif m then V.figs[4]:Set("Empty", "checked " .. U.Ago(m.seen), "text")
  else V.figs[4]:Set("–", "visit a mailbox once", "muted") end

  -- Professions.
  local profs = c.professions or {}
  for i, f in ipairs(V.profs) do
    local pr = profs[i]
    f:SetShown(pr ~= nil)
    if pr then
      f.tile:SetIcon((type(pr.icon) == "string" and pr.icon) or L:ProfessionIcon(pr.name))
      f.name:SetText(pr.name or "?")
      f.skill:SetText(pr.skill and pr.max and (pr.skill .. K.col(K.c.tx3, " / " .. pr.max)) or tostring(pr.skill or "?"))
      f.bar:Set((pr.skill and pr.max and pr.max > 0) and pr.skill / pr.max or 0, (pr.skill and pr.max and pr.skill >= pr.max) and K.c.brass or K.p.emerald)
    end
  end
  V.profEmpty:SetShown(#profs == 0)
  V.profMeta:SetText(c.professionsSeen and #profs > 0 and ("Read " .. U.Ago(c.professionsSeen)) or "")

  -- Roles: learned or assigned professions first, the rest in the disclosure; the general roles apart.
  local main, rest, gen = {}, {}, {}
  for _, ch in ipairs(V.roleChips) do
    local on, det = SC.Roles:Manual(c, ch.role), SC.Roles:Detected(c, ch.role)
    ch:SetOn(on, det)
    if SC.Roles.isProfession[ch.role] then
      if on or det then main[#main + 1] = ch else rest[#rest + 1] = ch end
    else gen[#gen + 1] = ch end
  end
  V.flowProf:SetChips(main); V.flowRest:SetChips(rest); V.flowGen:SetChips(gen)
  V.more:SetTitle(#main == 0 and "Assign a profession" or ("More professions (" .. #rest .. ")"))
  V.more:SetShown(#rest > 0)

  V.played:SetValue(c.played and (U.Duration(c.played) .. (c.playedLevel and ("  ·  " .. U.Duration(c.playedLevel) .. " this level") or "")) or "Not asked yet", c.played and "primary" or "tertiary")
  V.playBtn:SetShown(online)
  local bankN = 0
  for _ in pairs(c.bank or {}) do bankN = bankN + 1 end
  V.bank:SetValue(c.bank and (bankN .. " kinds of item recorded") or "Not seen yet: open the bank once", c.bank and "primary" or "tertiary")
  -- The body's size follows the dossier (two anchors give it in the client; the explicit size serves a frame that has not been laid out yet)
  local bodyW, bodyH = (tonumber(dos:GetWidth()) or 0) - 6, (tonumber(dos:GetHeight()) or 0) - 126
  if bodyW > 100 and bodyH > 60 then V.sa:SetSize(bodyW, bodyH) end
  F.Refit(V.sa, V.sa:GetWidth())
end

SC:RegisterTab({ id = "account", title = "Account", order = 40, build = build, refresh = refresh, size = { 1000, 620 }, alt = true })
