--[[
    H3z0 UI Tools - the small core around the four tools (Gear Lens, Gold Desk, Roster, Pathfinder).

    The tools are GPL-3.0 code adapted for H3z0 UI (see NOTICE.txt). They run on the shared Modern core
    (H3z0UI\modern\core.lua) and expect a few more parts around them, given here:

      - their defaults (settings, account data, character data)
      - your spec, read from the game (what Gear Lens judges items for)
      - a window for each tool (Tools in the H3z0 UI options menu opens it)
      - their slash words under /h3z0ui
      - an on/off switch per tool (profile.tools.<id>); a tool that is off registers nothing that runs
]]

local ADDON_NAME, ns = ...
local SC = H3z0UI_SB
if not SC then return end

---------------------------------------------------------------------------
-- The tools and their switches
---------------------------------------------------------------------------
local T = { list = {}, byId = {}, windows = {} }
SC.Tools = T
ns.H3z0UITools = T

local function IsRetail()
    return WOW_PROJECT_ID == WOW_PROJECT_MAINLINE and not (ns.Client and ns.Client.isForever)
end

T.DEFS = {
    { id = "gearlens", tab = "gearsense", name = "Gear Lens", icon = "Interface\\Icons\\INV_Chest_Chain_15",
      desc = "Is this item better for your build? Stat orders per class and spec, a verdict on every item tooltip, a wishlist and loadouts. Protects gear your specs want." },
    { id = "golddesk", tab = "market", name = "Gold Desk", icon = "Interface\\Icons\\INV_Misc_Coin_01",
      desc = "Gold per hour, bag triage (keep, sell, send to alts), savings goals, auction house prices from your scans, a sell list, junk selling and repairs." },
    { id = "roster", tab = "account", name = "Roster", icon = "Interface\\Icons\\INV_Misc_Book_07",
      desc = "Every character on your account: level, gold, rested XP, professions, roles, items and mail. A farming tracker and the best crafting profit from your recipes." },
    { id = "pathfinder", tab = "journey", name = "Pathfinder", icon = "Interface\\Icons\\INV_Misc_Map_01",
      desc = "Leveling guide: the next step on a card, an arrow to it, a hand-in planner, live quest mode, a route recorder and duo sync. Guides for WoW Forever and Classic.",
      offOnRetail = true },
}
for _, d in ipairs(T.DEFS) do T.byId[d.id] = d; T.byId[d.tab] = d end

local function Profile()
    local core = ns.Addon
    local db = core and core.db
    return db and db.profile
end

function T.Settings()
    local p = Profile()
    if not p then return nil end
    p.tools = type(p.tools) == "table" and p.tools or {}
    return p.tools
end

function T.Enabled(id)
    local s = T.Settings()
    local v = s and s[id]
    if v == nil then
        local d = T.byId[id]
        return not (d and d.offOnRetail and IsRetail())
    end
    return v and true or false
end

function T.SetEnabled(id, on)
    local s = T.Settings()
    if s then s[id] = on and true or false end
end

-- a tool's files are loaded between these two calls: what they register runs only while the tool is on
function T.Begin(id)
    SC.gate = function() return T.Enabled(id) end
    T.loading = id
end
function T.End()
    SC.gate = nil
    T.loading = nil
end

---------------------------------------------------------------------------
-- Defaults
---------------------------------------------------------------------------
local D = SC.settingsDefaults
local SETTINGS = {
    stepCard = true, arrow = true, duoChip = true, reduceMotion = false, toasts = true,
    -- H3z0 UI has its own quest automation, junk selling, repairs and quest tracker: off here by default
    hideBlizzTracker = false, autoAccept = "off", autoTurnIn = false, autoSellJunk = false, autoRepair = false,
    lockFrames = false, hudScale = 1.0, journeyMap = false, journeyMapScale = 1.0,
    debug = false, combatDim = true, routeProfile = "questrich", trainerButton = true, trainerReminders = true,
    classQuestReminders = true, encounterPrep = true, advisor = true, journeyXPHints = true,
    itemTooltips = true, tooltipPrices = true, professionProfile = "cheapest", gatherHints = true,
    skipOutleveled = true, recoveryMode = "questrich", dungeonOffers = "group",
    journey = "ondemand",          -- the guide on screen: "always", "ondemand" (from Tools), "off"
    journeyTracking = true,
    notify = {}, modules = {},
}
for k, v in pairs(SETTINGS) do if D[k] == nil then D[k] = v end end

local ACCOUNT = {
    characters = {}, explorer = { quests = {}, npcs = {} }, trainer = {}, loot = {}, positions = {},
    layouts = {}, goals = {}, market = { prices = {} }, ui = {}, customGuides = {}, accountSkips = {},
    itemNames = {},
}
local CHAR = {
    step = {}, manual = {}, skipped = {}, done = {}, doneID = {}, titles = {}, holds = {}, trail = {},
    recording = false, mode = "guide", keepItems = {}, mailRules = {}, session = {}, cqDelay = {},
    dungeonSkip = {}, trained = {},
}

local function merge(dst, src)
    for k, v in pairs(src) do
        if type(v) == "table" then
            if type(dst[k]) ~= "table" then dst[k] = {} end
            merge(dst[k], v)
        elseif dst[k] == nil then
            dst[k] = v
        end
    end
end

-- account and character data get their missing parts (runs before the tools start)
local function FillData()
    local core = ns.Addon
    local db = core and core.db
    if not db then return end
    if db.global then
        db.global.modernBags = type(db.global.modernBags) == "table" and db.global.modernBags or {}
        merge(db.global.modernBags, ACCOUNT)
    end
    if db.char then
        db.char.modernBags = type(db.char.modernBags) == "table" and db.char.modernBags or {}
        merge(db.char.modernBags, CHAR)
    end
end
T.FillData = FillData
SC.BeforeReady = SC.BeforeReady or {}
table.insert(SC.BeforeReady, FillData)
FillData()

-- (the original's settings-reset list; Roster's farm tracker adds its defaults to it)
SC.accountDefaults = SC.accountDefaults or { settings = D }

---------------------------------------------------------------------------
-- Your spec, from the game: the specialization (Midnight) or the talent tree with the most points
---------------------------------------------------------------------------
local C = SC.Combat or {}
SC.Combat = C

local SPEC_NAMES = { ["Feral Combat"] = "Feral", ["Beast Mastery"] = "Beast Mastery" }

local function cdb() return SC.cdb end

function C:ActiveGroup()
    local fn = C_SpecializationInfo and C_SpecializationInfo.GetActiveSpecGroup or GetActiveTalentGroup or GetActiveSpecGroup
    if fn then
        local ok, g = pcall(fn)
        if ok and type(g) == "number" then return g end
    end
    return 1
end

function C:Detect()
    -- Midnight / retail: the chosen specialization
    if GetSpecialization and GetSpecializationInfo then
        local ok, idx = pcall(GetSpecialization)
        if ok and type(idx) == "number" and idx > 0 then
            local ok2, _, name = pcall(GetSpecializationInfo, idx)
            if ok2 and type(name) == "string" and name ~= "" then return SPEC_NAMES[name] or name, "client" end
        end
    end
    -- Classic and Forever: the talent tree with the most points
    if GetNumTalentTabs and GetTalentTabInfo then
        local okN, n = pcall(GetNumTalentTabs)
        local best, bestPts = nil, 0
        for i = 1, (okN and tonumber(n) or 0) do
            local ok, a, b, c, d, e = pcall(GetTalentTabInfo, i)
            if ok then
                local name, pts
                if type(a) == "number" then name, pts = b, e else name, pts = a, c end
                pts = tonumber(pts) or 0
                if type(name) == "string" and pts > bestPts then best, bestPts = name, pts end
            end
        end
        if best then return SPEC_NAMES[best] or best, "talents" end
        -- some clients report no points per tree: add up the ranks of the talents instead
        if GetNumTalents and GetTalentInfo then
            for i = 1, (okN and tonumber(n) or 0) do
                local okT, count = pcall(GetNumTalents, i)
                local pts = 0
                for j = 1, (okT and tonumber(count) or 0) do
                    local ok, _, _, _, _, rank = pcall(GetTalentInfo, i, j)
                    pts = pts + (ok and tonumber(rank) or 0)
                end
                if pts > bestPts then
                    local ok, a, b = pcall(GetTalentTabInfo, i)
                    local name = ok and (type(a) == "string" and a or b) or nil
                    if type(name) == "string" then best, bestPts = name, pts end
                end
            end
            if best then return SPEC_NAMES[best] or best, "talents" end
        end
        return nil, "none"
    end
    return nil, "none"
end

function C:Prefs()
    local c = cdb()
    if not c then return {} end
    c.specPrefs = type(c.specPrefs) == "table" and c.specPrefs or {}
    return c.specPrefs
end

function C:SetPref(which, spec)
    C:Prefs()[which] = spec
    SC:Fire("SC_SPEC_CHANGED", C:Spec(), C:Spec())
end

function C:Spec()
    local c = cdb()
    local group = C:ActiveGroup()
    local manual = c and type(c.specByGroup) == "table" and c.specByGroup[group]
    if manual then return manual end
    local spec = C:Detect()
    if spec then return spec end
    local prefs = C:Prefs()
    return prefs.leveling or prefs.endgame
end

function C:SetSpec(spec)
    local c = cdb()
    if not c then return end
    c.specByGroup = type(c.specByGroup) == "table" and c.specByGroup or {}
    c.specByGroup[C:ActiveGroup()] = spec
    C:CheckSpecChange()
end

function C:InterestSpecs()
    local out, seen = {}, {}
    local function add(s) if s and not seen[s] then seen[s] = true; table.insert(out, s) end end
    local prefs = C:Prefs()
    add(prefs.leveling); add(prefs.endgame)
    local c = cdb()
    for _, s in pairs(c and c.specByGroup or {}) do add(s) end
    add(C:Spec())
    return out
end

function C:CheckSpecChange()
    local spec = C:Spec()
    if spec == C.lastSpec then return end
    local before = C.lastSpec
    C.lastSpec = spec
    SC:Fire("SC_SPEC_CHANGED", spec, before)
end

for _, e in ipairs({ "PLAYER_TALENT_UPDATE", "ACTIVE_TALENT_GROUP_CHANGED", "PLAYER_SPECIALIZATION_CHANGED", "CHARACTER_POINTS_CHANGED" }) do
    SC:On(e, function() C:CheckSpecChange() end)
end
SC:OnReady(function() C.lastSpec = C:Spec() end)

---------------------------------------------------------------------------
-- Small parts of the original core
---------------------------------------------------------------------------
SC.Scope = SC.Scope or { Hidden = function() return false end }

function SC:Mark(id)
    SC.marks = SC.marks or {}
    SC.marks[id] = (SC.marks[id] or 0) + 1
end

-- another character's view (Roster's Account page): only "you" here; the page asks before reading
SC.viewKey = nil
function SC:SetView(key)
    if key == SC.charKey then key = nil end
    if key and type(SC.db.characters) == "table" and type(SC.db.characters[key]) ~= "table" then return false end
    SC.viewKey = key
    if SC.Ledger then SC.Ledger.selected = key end
    SC:Fire("SC_VIEW_CHANGED", key)
    for id, w in pairs(T.windows) do if w:IsShown() then SC:RefreshTab(id) end end
    return true
end

function SC:ViewList()
    local out = {}
    for key, c in pairs(SC.db.characters or {}) do
        if type(c) == "table" and c.name then table.insert(out, { key = key, c = c, me = key == SC.charKey }) end
    end
    table.sort(out, function(a, b)
        if a.me ~= b.me then return a.me end
        if (a.c.realm or "") ~= (b.c.realm or "") then return (a.c.realm or "") < (b.c.realm or "") end
        if (a.c.level or 0) ~= (b.c.level or 0) then return (a.c.level or 0) > (b.c.level or 0) end
        return a.c.name < b.c.name
    end)
    return out
end

---------------------------------------------------------------------------
-- A window for each tool
---------------------------------------------------------------------------
local HEAD = 56
local tabs = {}
SC.toolTabs = tabs

-- the tools register their page the way they did in the original's window
local registerTab = SC.RegisterTab
function SC:RegisterTab(tab)
    if type(tab) ~= "table" or not tab.id then return end
    tabs[tab.id] = tab
    if registerTab then pcall(registerTab, SC, tab) end
end

local function ToolOfTab(tabId) return T.byId[tabId] end

local function Build(tabId)
    local tab = tabs[tabId]
    local def = ToolOfTab(tabId)
    if not tab then return nil end
    local K = SC.Kit
    local name = "H3z0UIToolWindow_" .. tabId
    local w = CreateFrame("Frame", name, UIParent)
    w:SetFrameStrata("HIGH")
    w:SetToplevel(true)
    w:SetClampedToScreen(true)
    w:EnableMouse(true)
    local size = type(tab.size) == "table" and tab.size or { 1000, 620 }
    local sw = math.min(size[1] or 1000, (GetScreenWidth and GetScreenWidth() or 1600) - 40)
    local sh = math.min((size[2] or 620) + HEAD, (GetScreenHeight and GetScreenHeight() or 900) - 40)
    w:SetSize(sw, sh)
    if K and K.Frame then K.Frame(w) elseif K and K.Panel then K.Panel(w) end
    w.title = K.Text(w, "display", 22, "brass")
    w.title:SetPoint("TOPLEFT", 22, -16)
    w.title:SetText(def and def.name or tab.title or tabId)
    if def and def.icon then
        w.icon = w:CreateTexture(nil, "ARTWORK")
        w.icon:SetSize(22, 22)
        w.icon:SetTexture(def.icon)
        w.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        w.icon:SetPoint("TOPLEFT", 20, -17)
        w.title:ClearAllPoints()
        w.title:SetPoint("LEFT", w.icon, "RIGHT", 8, 0)
    end
    w.close = K.IconButton(w, "close", 26, function() w:Hide() end, "Close")
    w.close:SetPoint("TOPRIGHT", -10, -12)
    w.page = CreateFrame("Frame", nil, w)
    w.page:SetPoint("TOPLEFT", 0, -HEAD)
    w.page:SetPoint("BOTTOMRIGHT", 0, 0)
    if SC.Layout and SC.Layout.Register then SC.Layout:Register(w, "tool_" .. tabId, { "CENTER", UIParent, "CENTER", 0, 20 }) end
    table.insert(UISpecialFrames, name)
    local ok, err = xpcall(function() return tab.build(w.page) end, function(e)
        local stack = (debugstack and debugstack(2, 8, 0)) or (debug and debug.traceback and debug.traceback()) or ""
        return tostring(e) .. "\n" .. stack
    end)
    if not ok then
        local t = K.Text(w.page, "text", 12.5, "danger")
        t:SetPoint("TOPLEFT", 16, -16); t:SetPoint("TOPRIGHT", -16, -16)
        t:SetText("This page could not be drawn: " .. tostring(err))
        SC:RecordError("tool " .. tabId, err)
    end
    w:SetScript("OnShow", function() SC:RefreshTab(tabId) end)
    -- a new frame starts shown: hidden here, so the first click opens it (not builds it and closes it)
    w:Hide()
    T.windows[tabId] = w
    return w
end

function SC:RefreshTab(tabId)
    for id, w in pairs(T.windows) do
        if (not tabId or id == tabId) and w:IsShown() then
            local tab = tabs[id]
            if tab and tab.refresh then
                local ok, err = pcall(tab.refresh)
                if not ok then SC:RecordError("refresh " .. id, err) end
            end
        end
    end
end

function T.Open(id, toggle)
    local def = T.byId[id]
    local tabId = def and def.tab or id
    if def and not T.Enabled(def.id) then
        SC:Print((def.name or id) .. " is off. Switch it on in Tools (H3z0 UI options) and reload.")
        return
    end
    if not tabs[tabId] then return end
    if InCombatLockdown() and not T.windows[tabId] then
        SC:Print("The tool window opens after combat.")
        return
    end
    local w = T.windows[tabId] or Build(tabId)
    if not w then return end
    if toggle and w:IsShown() then w:Hide() else w:Show(); w:Raise() end
end
function T.Toggle(id) T.Open(id, true) end

-- the tools open each other's pages (and the bag windows' gear button opens the options)
local showTab = SC.ShowTab
function SC:ShowTab(tabId)
    if tabId and tabs[tabId] then return T.Open(tabId) end
    if showTab then return showTab(self, tabId) end
end
function SC:ToggleWindow(tabId) if tabId and tabs[tabId] then return T.Toggle(tabId) end end

---------------------------------------------------------------------------
-- Slash words: /h3z0ui <word> runs a tool's own word (gear, scan, sell, farm, guide, arrow ...)
---------------------------------------------------------------------------
-- a word remembers which tool registered it: a tool that is off has no words
local registerSlash = SC.RegisterSlash
function SC:RegisterSlash(word, help, fn)
    registerSlash(self, word, help, fn)
    if SC.slash[word] then SC.slash[word].tool = T.loading end
end

_G.H3z0UI_ToolSlash = function(word, rest)
    local e = SC.slash and SC.slash[word]
    if not e or type(e.fn) ~= "function" then return false end
    if e.tool and not T.Enabled(e.tool) then
        local d = T.byId[e.tool]
        SC:Print((d and d.name or e.tool) .. " is off (Tools in the H3z0 UI options).")
        return true
    end
    local ok, err = pcall(e.fn, rest or "")
    if not ok then SC:Print("|cffff6060" .. tostring(err) .. "|r") end
    return true
end
_G.H3z0UI_ToolSlashHelp = function(say)
    local words = {}
    for w, e in pairs(SC.slash or {}) do
        if not e.tool or T.Enabled(e.tool) then words[#words + 1] = { w, e.help } end
    end
    table.sort(words, function(a, b) return a[1] < b[1] end)
    for _, x in ipairs(words) do say("/h3z0ui " .. x[1] .. " - " .. tostring(x[2] or "")) end
end
