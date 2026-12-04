---------------------------------------------------------------------------
-- H3z0 UI - Quest levels and zone levels
--   * Lorekeeper (every style) shows the level of a quest before its name:
--     in the NPC's list of quests and on the quest itself (offer, progress,
--     reward). The level is coloured like the game colours quest difficulty.
--   * The world map shows the level range of a zone under its name when you
--     hover it (on clients where the game doesn't show it itself).
-- Both can be switched off on the Lorekeeper page.
---------------------------------------------------------------------------
local ADDON_NAME, ns = ...
local Helpers = ns.Helpers

local QL = {}
ns.H3z0QuestLevels = QL

local function DB()
    return Helpers and Helpers.GetModuleDB and Helpers.GetModuleDB("lorekeeper")
end

local function IsSecret(v) return issecretvalue and issecretvalue(v) or false end

local function Num(v)
    if v == nil or IsSecret(v) then return nil end
    v = tonumber(v)
    if not v or v <= 0 then return nil end
    return math.floor(v)
end

local function Str(v)
    if v == nil or IsSecret(v) or type(v) ~= "string" then return nil end
    return v
end

function QL.QuestLevelsOn()
    local d = DB()
    return not (d and d.questLevels == false)
end

function QL.ZoneLevelsOn()
    local d = DB()
    return not (d and d.zoneLevels == false)
end

---------------------------------------------------------------------------
-- What we know: levels seen in NPC lists (by quest id and by name)
---------------------------------------------------------------------------
local byID, byTitle = {}, {}

function QL.Remember(questID, title, level)
    level = Num(level)
    if not level then return end
    local id = Num(questID)
    if id then byID[id] = level end
    local t = Str(title)
    if t and t ~= "" then byTitle[t] = level end
end

local function FromLog(questID)
    local id = Num(questID)
    if not id then return nil end
    local QLog = C_QuestLog
    -- newer clients
    if QLog and QLog.GetLogIndexForQuestID and QLog.GetInfo then
        local ok, index = pcall(QLog.GetLogIndexForQuestID, id)
        if ok and Num(index) then
            local ok2, info = pcall(QLog.GetInfo, index)
            if ok2 and type(info) == "table" and Num(info.level) then return Num(info.level) end
        end
    end
    -- older clients
    if GetQuestLogIndexByID and GetQuestLogTitle then
        local ok, index = pcall(GetQuestLogIndexByID, id)
        if ok and Num(index) then
            local ok2, _, level = pcall(GetQuestLogTitle, index)
            if ok2 and Num(level) then return Num(level) end
        end
    end
    return nil
end

local function FromLogByTitle(title)
    local t = Str(title)
    if not t or not (GetNumQuestLogEntries and GetQuestLogTitle) then return nil end
    local ok, n = pcall(GetNumQuestLogEntries)
    if not ok or not Num(n) then return nil end
    for i = 1, n do
        local ok2, name, level, _, isHeader = pcall(GetQuestLogTitle, i)
        if ok2 and not isHeader and name == t and Num(level) then return Num(level) end
    end
    return nil
end

-- the level of a quest by its id and / or its name
function QL.Level(questID, title)
    local id = Num(questID)
    if id and byID[id] then return byID[id] end
    local lvl = FromLog(id)
    if lvl then return lvl end
    if id and C_QuestLog and C_QuestLog.GetQuestDifficultyLevel then
        local ok, v = pcall(C_QuestLog.GetQuestDifficultyLevel, id)
        if ok and Num(v) then return Num(v) end
    end
    local t = Str(title)
    if t and byTitle[t] then return byTitle[t] end
    return FromLogByTitle(t)
end

-- the level of the quest open in the quest dialog right now
function QL.Current()
    local id = GetQuestID and GetQuestID()
    local title = GetTitleText and GetTitleText()
    return QL.Level(id, title)
end

---------------------------------------------------------------------------
-- Text: "[32] " in the quest difficulty colour
---------------------------------------------------------------------------
local function Hex(r, g, b)
    return string.format("%02x%02x%02x", math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5))
end

function QL.Color(level)
    if GetQuestDifficultyColor then
        local ok, c = pcall(GetQuestDifficultyColor, level)
        if ok and type(c) == "table" and c.r then return c.r, c.g, c.b end
    end
    return 1, 0.82, 0
end

-- dark: for light backgrounds (the parchment), the colours are made darker so they can be read
function QL.Tag(level, dark)
    level = Num(level)
    if not level then return "" end
    local r, g, b = QL.Color(level)
    if dark then r, g, b = r * 0.62, g * 0.62, b * 0.62 end
    return "|cff" .. Hex(r, g, b) .. "[" .. level .. "]|r "
end

-- the name with its level in front (secret or unknown: the name as it is)
function QL.Prefix(title, level, dark)
    local t = Str(title)
    if not t or t == "" or not QL.QuestLevelsOn() then return title end
    level = Num(level)
    if not level then return title end
    if t:find("^|c%x%x%x%x%x%x%x%x%[%d+%]|r ") then return title end
    return QL.Tag(level, dark) .. t
end

---------------------------------------------------------------------------
-- Remember the levels of every NPC list (also when Lorekeeper is off, so the
-- quest itself knows its level when it opens)
---------------------------------------------------------------------------
local function ReadGossip()
    local GI = C_GossipInfo
    if GI then
        for _, getter in ipairs({ GI.GetAvailableQuests, GI.GetActiveQuests }) do
            if getter then
                local ok, list = pcall(getter)
                if ok and type(list) == "table" then
                    for _, q in ipairs(list) do QL.Remember(q.questID, q.title, q.questLevel) end
                end
            end
        end
    end
    -- older clients: title, level, isTrivial, ... per quest
    if GetGossipAvailableQuests and not (GI and GI.GetAvailableQuests) then
        local ok, t = pcall(function() return { GetGossipAvailableQuests() } end)
        if ok and t then
            local step = (#t % 7 == 0) and 7 or ((#t % 6 == 0) and 6 or 5)
            for i = 1, #t, step do QL.Remember(nil, t[i], t[i + 1]) end
        end
    end
end

local function ReadGreeting()
    for i = 1, (GetNumAvailableQuests and GetNumAvailableQuests() or 0) do
        local qid
        if GetAvailableQuestInfo then
            local ok, _, _, _, _, id = pcall(GetAvailableQuestInfo, i)
            if ok then qid = id end
        end
        QL.Remember(qid, GetAvailableTitle and GetAvailableTitle(i), GetAvailableLevel and GetAvailableLevel(i))
    end
    for i = 1, (GetNumActiveQuests and GetNumActiveQuests() or 0) do
        QL.Remember(GetActiveQuestID and GetActiveQuestID(i), GetActiveTitle and GetActiveTitle(i),
            GetActiveLevel and GetActiveLevel(i))
    end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("GOSSIP_SHOW")
ev:RegisterEvent("QUEST_GREETING")
ev:SetScript("OnEvent", function(_, event)
    if event == "GOSSIP_SHOW" then pcall(ReadGossip) else pcall(ReadGreeting) end
end)
QL.ReadGossip, QL.ReadGreeting = ReadGossip, ReadGreeting

---------------------------------------------------------------------------
-- Zone levels on the world map
---------------------------------------------------------------------------
-- level ranges of the zones (English names; other zones use the game's own numbers)
local ZONES = {
    ["Elwynn Forest"] = { 1, 10 }, ["Dun Morogh"] = { 1, 10 }, ["Tirisfal Glades"] = { 1, 10 },
    ["Durotar"] = { 1, 10 }, ["Mulgore"] = { 1, 10 }, ["Teldrassil"] = { 1, 10 }, ["Zephras Isle"] = { 1, 12 },
    ["Eversong Woods"] = { 1, 10 }, ["Azuremyst Isle"] = { 1, 10 },
    ["Darkshore"] = { 10, 20 }, ["Loch Modan"] = { 10, 20 }, ["Westfall"] = { 10, 20 },
    ["Silverpine Forest"] = { 10, 20 }, ["Ghostlands"] = { 10, 20 }, ["Bloodmyst Isle"] = { 10, 20 },
    ["The Barrens"] = { 10, 25 }, ["Redridge Mountains"] = { 15, 25 }, ["Stonetalon Mountains"] = { 15, 27 },
    ["Ashenvale"] = { 18, 30 }, ["Duskwood"] = { 18, 30 }, ["Hillsbrad Foothills"] = { 20, 30 },
    ["Wetlands"] = { 20, 30 }, ["Thousand Needles"] = { 25, 35 }, ["Alterac Mountains"] = { 30, 40 },
    ["Arathi Highlands"] = { 30, 40 }, ["Desolace"] = { 30, 40 }, ["Stranglethorn Vale"] = { 30, 45 },
    ["Dustwallow Marsh"] = { 35, 45 }, ["Badlands"] = { 35, 45 }, ["Swamp of Sorrows"] = { 35, 45 },
    ["Riverglades"] = { 35, 45 }, ["Shen'dralas"] = { 35, 45 }, ["Shen'Dralas"] = { 35, 45 },
    ["Feralas"] = { 40, 50 }, ["The Hinterlands"] = { 40, 50 }, ["Tanaris"] = { 40, 50 },
    ["Searing Gorge"] = { 43, 50 }, ["Azshara"] = { 45, 55 }, ["Blasted Lands"] = { 45, 55 },
    ["Un'Goro Crater"] = { 48, 55 }, ["Felwood"] = { 48, 55 }, ["Burning Steppes"] = { 50, 58 },
    ["Western Plaguelands"] = { 51, 58 }, ["Eastern Plaguelands"] = { 53, 60 }, ["Winterspring"] = { 53, 60 },
    ["Deadwind Pass"] = { 55, 60 }, ["Silithus"] = { 55, 60 }, ["Moonglade"] = { 55, 60 }, ["Mount Hyjal"] = { 55, 60 },
    ["Hellfire Peninsula"] = { 58, 63 }, ["Zangarmarsh"] = { 60, 64 }, ["Terokkar Forest"] = { 62, 65 },
    ["Nagrand"] = { 64, 67 }, ["Blade's Edge Mountains"] = { 65, 68 }, ["Netherstorm"] = { 67, 70 },
    ["Shadowmoon Valley"] = { 67, 70 }, ["Isle of Quel'Danas"] = { 70, 70 },
}

local function ZoneRange(mapID, name)
    local r = name and ZONES[name]
    if r then return r[1], r[2] end
    if C_Map and C_Map.GetMapLevels and mapID then
        local ok, minL, maxL = pcall(C_Map.GetMapLevels, mapID)
        if ok and Num(minL) and Num(maxL) and maxL >= minL then return Num(minL), Num(maxL) end
    end
end
QL.ZoneRange = ZoneRange

local function RangeText(minL, maxL)
    local player = UnitLevel and UnitLevel("player") or 1
    local r, g, b
    if Num(player) and player < minL then
        r, g, b = QL.Color(minL)                       -- too high for you yet
    elseif Num(player) and player > maxL then
        r, g, b = 0.6, 0.6, 0.6                        -- you are past it
    else
        r, g, b = 0.25, 0.9, 0.35                      -- right for you
    end
    local text = minL == maxL and ("Level " .. minL) or ("Level " .. minL .. " - " .. maxL)
    return "|cff" .. Hex(r, g, b) .. text .. "|r"
end

-- the game shows the zone levels itself on the newest client
local GAME_SHOWS_IT = ns.Client and ns.Client.isRetail or false

local mapHooked = false
local function HookMap()
    local map = _G.WorldMapFrame
    if mapHooked or not map or GAME_SHOWS_IT then return end
    local scroll = map.ScrollContainer
    if not (scroll and scroll.GetNormalizedCursorPosition and C_Map and C_Map.GetMapInfoAtPosition) then return end
    mapHooked = true

    local holder = CreateFrame("Frame", nil, scroll)
    holder:SetAllPoints(scroll)
    holder:SetFrameStrata("HIGH")
    holder:SetFrameLevel((scroll:GetFrameLevel() or 1) + 200)
    holder:EnableMouse(false)
    local text = holder:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    do
        local path, size = text:GetFont()
        if path then pcall(text.SetFont, text, path, math.max(13, (size or 16) - 2), "OUTLINE") end
    end
    text:SetShadowOffset(1, -1)
    text:Hide()

    -- the game's own name label on the map, so the levels sit right under the name
    local function AreaLabel()
        for provider in pairs(map.dataProviders or {}) do
            local l = type(provider) == "table" and provider.Label
            if l and l.Name and l.Name.GetText then return l end
        end
    end

    do
        local l = AreaLabel()
        if l then QL.areaLabel = l end
    end
    local lastID
    local wait = 0
    holder:SetScript("OnUpdate", function(_, el)
        wait = wait + el
        if wait < 0.05 then return end
        wait = 0
        if not QL.ZoneLevelsOn() or not scroll:IsMouseOver() then
            text:Hide(); lastID = nil
            return
        end
        local mapID = map.GetMapID and map:GetMapID()
        local x, y = scroll:GetNormalizedCursorPosition()
        local info = mapID and x and C_Map.GetMapInfoAtPosition(mapID, x, y)
        if not (info and info.mapID and info.mapID ~= mapID) then
            text:Hide(); lastID = nil
            return
        end
        if info.mapID ~= lastID then
            lastID = info.mapID
            local minL, maxL = ZoneRange(info.mapID, info.name)
            if not minL then text:Hide() return end
            text:SetText(RangeText(minL, maxL))
        end
        local label = AreaLabel()
        text:ClearAllPoints()
        local anchor
        if label and label:IsVisible() then
            local d = label.Description
            if d and d:IsShown() and (d:GetText() or "") ~= "" then anchor = d else anchor = label.Name end
            if anchor and not (anchor:IsShown() and (anchor:GetText() or "") ~= "") then anchor = nil end
        end
        if anchor then
            text:SetPoint("TOP", anchor, "BOTTOM", 0, -2)
        else
            -- no label from the game: next to the mouse
            local cx, cy = GetCursorPosition()
            local s = holder:GetEffectiveScale()
            local left, bottom = holder:GetLeft(), holder:GetBottom()
            if not (left and bottom and s and s > 0) then text:Hide() return end
            text:SetPoint("BOTTOM", holder, "BOTTOMLEFT", cx / s - left, cy / s - bottom + 18)
        end
        text:Show()
    end)
    map:HookScript("OnHide", function() text:Hide(); lastID = nil end)
end
QL.HookMap = HookMap

---------------------------------------------------------------------------
-- Map addons that draw their own map (seamless maps and the like): H3z0 UI
-- can't know where the mouse is on their map, so it looks for the zone names
-- they show: the zone under the mouse (their bar at the bottom) gets its name
-- and level at the top of the map, other zone names get the level next to them.
---------------------------------------------------------------------------
local ZONES_LOWER = {}
for name, r in pairs(ZONES) do ZONES_LOWER[name:lower()] = r end

local function CleanName(t)
    if type(t) ~= "string" or IsSecret(t) or t == "" or #t > 40 then return nil end
    t = t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("^%s+", ""):gsub("%s+$", "")
    return t:lower()
end

local labelPool, labelsUsed = {}, 0
local labelHolder
local function Label(i)
    local l = labelPool[i]
    if not l then
        if not labelHolder then
            labelHolder = CreateFrame("Frame", nil, UIParent)
            labelHolder:SetFrameStrata("TOOLTIP")
            labelHolder:SetAllPoints(UIParent)
            labelHolder:EnableMouse(false)
        end
        l = labelHolder:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        l:SetShadowOffset(1, -1)
        labelPool[i] = l
    end
    return l
end
local found = {}
local function Scan(frame, depth, budget)
    if depth > 10 or budget[1] <= 0 then return end
    if not frame:IsVisible() then return end
    local regions = { frame:GetRegions() }
    for _, r in ipairs(regions) do
        budget[1] = budget[1] - 1
        if r.GetObjectType and r:GetObjectType() == "FontString" and r:IsVisible() then
            local key = CleanName(r:GetText())
            if key and ZONES_LOWER[key] then found[#found + 1] = r end
        end
    end
    for _, child in ipairs({ frame:GetChildren() }) do
        if budget[1] <= 0 then return end
        if child ~= labelHolder and child ~= QL.areaLabel then Scan(child, depth + 1, budget) end
    end
end

-- one text at the top of the map: the zone under the mouse and its levels, no background
local topText
local function TopText()
    if topText then return topText end
    local f = CreateFrame("Frame", nil, UIParent)
    f:SetFrameStrata("TOOLTIP")
    f:SetSize(400, 60)
    f:EnableMouse(false)
    f.name = f:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    f.name:SetPoint("TOP", f, "TOP", 0, 0)
    f.name:SetShadowOffset(2, -2)
    f.level = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    f.level:SetPoint("TOP", f.name, "BOTTOM", 0, -2)
    f.level:SetShadowOffset(1, -1)
    do
        local path, size = f.name:GetFont()
        if path then pcall(f.name.SetFont, f.name, path, math.max(20, size or 20), "OUTLINE") end
        path, size = f.level:GetFont()
        if path then pcall(f.level.SetFont, f.level, path, math.max(18, size or 18), "OUTLINE") end
    end
    f:Hide()
    topText = f
    return f
end

-- screen rectangle of a frame or text (in screen pixels, so different scales compare)
local function Rect(r)
    local l, rt, b, t = r:GetLeft(), r:GetRight(), r:GetBottom(), r:GetTop()
    if not (l and rt and b and t) then return nil end
    local sc = r:GetEffectiveScale() or 1
    return l * sc, rt * sc, b * sc, t * sc
end

-- is the text really on screen inside the map window, and not scrolled out of a list
-- (the quest log on the right keeps its scrolled-out names, they are only cut off)
local function ReallyShown(fs, map)
    local l, r, b, t = Rect(fs)
    if not l then return false end
    local ml, mr, mb, mt = Rect(map)
    if not ml or l < ml - 1 or r > mr + 1 or b < mb - 1 or t > mt + 1 then return false end
    local p = fs:GetParent()
    for _ = 1, 12 do
        if not p or p == map then break end
        if p.GetObjectType and p:GetObjectType() == "ScrollFrame" then
            local sl, sr, sb, st = Rect(p)
            if sl and (b < sb - 1 or t > st + 1) then return false end
        end
        p = p:GetParent()
    end
    return true
end

local function PlaceLabels()
    for i = 1, labelsUsed do labelPool[i]:Hide() end
    labelsUsed = 0
    local map = _G.WorldMapFrame
    if not QL.ZoneLevelsOn() or GAME_SHOWS_IT or not (map and map:IsVisible()) then
        if topText then topText:Hide() end
        return
    end
    wipe(found)
    pcall(Scan, map, 0, { 4000 })
    do
        local keep = {}
        for _, fs in ipairs(found) do
            if ReallyShown(fs, map) then keep[#keep + 1] = fs end
        end
        wipe(found)
        for i, fs in ipairs(keep) do found[i] = fs end
    end

    -- the zone under the mouse: the map addon's bar at the bottom of the map (the lowest zone
    -- name near the bottom of the window). Its level goes to the top of the map, not into the bar.
    -- (only on the map's side of the window, never in the quest list next to it)
    local best, bestBottom
    local _, _, mapBottom = Rect(map)
    local area = map.ScrollContainer or map
    local al, ar = Rect(area)
    local px = (map:GetEffectiveScale() or 1)
    for _, fs in ipairs(found) do
        local l, r, b = Rect(fs)
        if l and mapBottom and (b - mapBottom) < 80 * px
            and (not al or ((l + r) / 2 >= al and (l + r) / 2 <= ar)) then
            if not bestBottom or b < bestBottom then best, bestBottom = fs, b end
        end
    end

    -- every other zone name (place name at the top, quest log headers, names on the map)
    for _, fs in ipairs(found) do
        local r = ZONES_LOWER[CleanName(fs:GetText()) or ""]
        if fs ~= best and r and labelsUsed < 40 then
            labelsUsed = labelsUsed + 1
            local l = Label(labelsUsed)
            local path, size = fs:GetFont()
            size = math.max(10, math.min(18, (size or 12) * 0.9))
            if path then pcall(l.SetFont, l, path, size, "OUTLINE") end
            l:SetText(RangeText(r[1], r[2]))
            l:ClearAllPoints()
            local scale = fs:GetEffectiveScale() / labelHolder:GetEffectiveScale()
            l:SetScale(scale > 0 and scale or 1)
            local justify = fs.GetJustifyH and fs:GetJustifyH() or "LEFT"
            local w = fs:GetStringWidth() or 0
            if justify == "CENTER" then
                l:SetPoint("TOP", fs, "BOTTOM", 0, -1)
            elseif justify == "RIGHT" then
                l:SetPoint("RIGHT", fs, "LEFT", -6, 0)
            else
                l:SetPoint("LEFT", fs, "LEFT", w + 6, 0)
            end
            l:Show()
        end
    end

    -- the zone under the mouse: name and level at the top middle of the map, text only
    local t = TopText()
    local raw = best and best:GetText()
    local key = raw and CleanName(raw)
    local r = key and ZONES_LOWER[key]
    if not r then t:Hide() return end
    t.name:Show()
    t.name:SetText((raw:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")))
    t.name:SetTextColor(1, 0.82, 0)
    t.level:ClearAllPoints()
    t.level:SetPoint("TOP", t.name, "BOTTOM", 0, -2)
    t.level:SetText(RangeText(r[1], r[2]))
    t:ClearAllPoints()
    t:SetScale(area:GetEffectiveScale() / UIParent:GetEffectiveScale())
    t:SetPoint("TOP", area, "TOP", 0, -14)
    t:Show()
end

local watcher = CreateFrame("Frame")
local scanWait = 0
watcher:SetScript("OnUpdate", function(_, el)
    scanWait = scanWait + el
    if scanWait < 0.2 then return end
    scanWait = 0
    pcall(PlaceLabels)
end)

local mapEv = CreateFrame("Frame")
mapEv:RegisterEvent("PLAYER_LOGIN")
mapEv:RegisterEvent("ADDON_LOADED")
mapEv:SetScript("OnEvent", function(self, event, addon)
    if event == "ADDON_LOADED" and addon ~= "Blizzard_WorldMap" then return end
    pcall(HookMap)
    local map = _G.WorldMapFrame
    if map and not QL.topHideHooked then
        QL.topHideHooked = true
        map:HookScript("OnHide", function() if topText then topText:Hide() end end)
    end
    if mapHooked and event == "PLAYER_LOGIN" then self:UnregisterEvent("PLAYER_LOGIN") end
end)
