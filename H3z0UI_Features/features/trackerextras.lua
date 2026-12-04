local ADDON_NAME, ns = ...
local Helpers = ns.Helpers

---------------------------------------------------------------------------
-- H3z0 UI - Quest Tracker extras (WoW: Forever only)
-- Small things on top of the game's objective tracker. None of them changes how
-- the tracker is built or laid out, so they stay out of its way:
--   * Fade        : the tracker fades out when you are not using it (transparency
--                   only, which the game allows in combat)
--   * Sounds      : a quiet sound when an objective is done, another when a quest
--                   is ready to turn in
--   * Item note   : a quest item's tooltip says when no quest in your log asks for
--                   it any more
--   * Zone only   : only the quests of the zone you are in stay tracked
--   * Quest levels: [12] before the quest name, only where it fits on the line
--   * Dungeon card: its own small card in dungeons (time, bosses, deaths, XP, gold)
--   * Quest count : how many quests you have and how many you can have (36/40) on
--                   the tracker's top line
-- Everything is off or on from H3z0 Features > Quest Tracker.
---------------------------------------------------------------------------
if not (ns.Client and ns.Client.isForever) then return end

local DEFAULTS = {
    fade = false, fadeHold = 15, fadedAlpha = 0.1,
    soundObjective = true, soundQuest = true,
    itemNote = true,
    zoneOnly = false, zoneUnwatched = {},
    questLevels = false,
    questCount = true,
    dungeonCard = true, cardScale = 1, cardAlpha = 0.85, cardLocked = true,
    cardPoint = "RIGHT", cardX = -24, cardY = 120,
}

local function S()
    local s = Helpers and Helpers.GetModuleSettings and Helpers.GetModuleSettings("trackerExtras", DEFAULTS)
    return s or DEFAULTS
end

local function Tracker() return _G.ObjectiveTrackerFrame end

local function InInstance()
    local ok, inInst, kind = pcall(IsInInstance)
    if not ok or not inInst then return false, nil end
    return true, kind
end

local function SafeCall(fn, ...)
    local ok, a, b, c, d = pcall(fn, ...)
    if ok then return a, b, c, d end
    return nil
end

---------------------------------------------------------------------------
-- Quest log helpers
---------------------------------------------------------------------------
local function EachQuest(fn)
    if not (C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo) then return end
    local n = C_QuestLog.GetNumQuestLogEntries() or 0
    local header
    for i = 1, n do
        local info = C_QuestLog.GetInfo(i)
        if info then
            if info.isHeader then
                header = info.title
            elseif info.questID and not info.isHidden then
                fn(info, header, i)
            end
        end
    end
end

local function IsWatched(questID)
    if C_QuestLog and C_QuestLog.GetQuestWatchType then
        return C_QuestLog.GetQuestWatchType(questID) ~= nil
    end
    if C_QuestLog and C_QuestLog.GetQuestLogIndexByID and IsQuestWatched then
        local idx = C_QuestLog.GetQuestLogIndexByID(questID)
        return idx and idx > 0 and IsQuestWatched(idx) and true or false
    end
    return false
end

---------------------------------------------------------------------------
-- 1. Fade
---------------------------------------------------------------------------
local fadeFrame = CreateFrame("Frame")
local lastActive = GetTime()
local fadeAlpha = 1
local weFaded = false

local function Touch() lastActive = GetTime() end

local function LayoutModeOn()
    local lm = ns.H3z0UI_LayoutMode
    if lm and lm.isActive then return true end
    local mgr = _G.EditModeManagerFrame
    if mgr and mgr.IsEditModeActive and mgr:IsEditModeActive() then return true end
    return false
end

local function WantsVisible(s)
    if InInstance() then return true end
    if LayoutModeOn() then return true end
    local t = Tracker()
    if t and t:IsShown() and t.IsMouseOver and t:IsMouseOver() then return true end
    if GetTime() - lastActive < (tonumber(s.fadeHold) or 15) then return true end
    return false
end

local function FadeTick(_, elapsed)
    local t = Tracker()
    if not t then return end
    local s = S()
    if not s.fade then
        if weFaded then
            fadeAlpha = 1
            weFaded = false
            pcall(t.SetAlpha, t, 1)
        end
        fadeFrame:SetScript("OnUpdate", nil)
        return
    end
    local floor = tonumber(s.fadedAlpha) or 0.1
    local target = WantsVisible(s) and 1 or floor
    if fadeAlpha < target then
        fadeAlpha = math.min(target, fadeAlpha + elapsed / 0.3)
    elseif fadeAlpha > target then
        fadeAlpha = math.max(target, fadeAlpha - elapsed / 0.8 * (1 - floor))
    end
    weFaded = true
    -- other code may set the alpha too (the UI hider puts it back to 1): keep ours
    if math.abs((t:GetAlpha() or 1) - fadeAlpha) > 0.01 then
        pcall(t.SetAlpha, t, fadeAlpha)
    end
end

local function ApplyFade()
    local s = S()
    if s.fade then
        Touch()
        fadeFrame:SetScript("OnUpdate", FadeTick)
    else
        FadeTick(nil, 0)
    end
end

for _, ev in ipairs({ "QUEST_WATCH_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_REMOVED",
                      "SUPER_TRACKING_CHANGED", "QUEST_WATCH_LIST_CHANGED", "UNIT_QUEST_LOG_CHANGED",
                      "PLAYER_ENTERING_WORLD" }) do
    pcall(fadeFrame.RegisterEvent, fadeFrame, ev)
end
fadeFrame:SetScript("OnEvent", function(_, event, unit)
    if event == "UNIT_QUEST_LOG_CHANGED" and unit ~= "player" then return end
    Touch()
    if S().fade and not fadeFrame:GetScript("OnUpdate") then ApplyFade() end
end)

---------------------------------------------------------------------------
-- 2. Sounds
---------------------------------------------------------------------------
local snap, snapNew = {}, {}
local snapReady = false
local soundPending = false

local function Play(id)
    if id then pcall(PlaySound, id) end
end

local function ObjectiveSound()
    return (SOUNDKIT and (SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or SOUNDKIT.IG_QUEST_LOG_OPEN)) or 856
end
local function QuestSound()
    return (SOUNDKIT and (SOUNDKIT.IG_QUEST_LIST_COMPLETE or SOUNDKIT.UI_QUEST_ROLLING_FORWARD_01)) or 878
end

local function ScanQuests()
    soundPending = false
    if not (C_QuestLog and C_QuestLog.GetQuestObjectives and C_QuestLog.IsComplete) then return end
    local s = S()
    wipe(snapNew)
    local objective, ready = false, false
    EachQuest(function(info)
        local id = info.questID
        local done = 0
        local objs = SafeCall(C_QuestLog.GetQuestObjectives, id)
        if type(objs) == "table" then
            for _, o in ipairs(objs) do
                if o and o.finished then done = done + 1 end
            end
        end
        local complete = C_QuestLog.IsComplete(id) and true or false
        local entry = snapNew[id] or {}
        entry.done, entry.complete = done, complete
        snapNew[id] = entry
        local prev = snap[id]
        if snapReady and prev then
            if complete and not prev.complete then ready = true
            elseif done > prev.done then objective = true end
        end
    end)
    snap, snapNew = snapNew, snap
    snapReady = true
    if ready and s.soundQuest then Play(QuestSound())
    elseif (objective or ready) and s.soundObjective then Play(ObjectiveSound()) end
end

local function QueueScan()
    if soundPending then return end
    soundPending = true
    C_Timer.After(0.5, ScanQuests)
end

local soundFrame = CreateFrame("Frame")
for _, ev in ipairs({ "QUEST_LOG_UPDATE", "UNIT_QUEST_LOG_CHANGED", "QUEST_ACCEPTED", "QUEST_REMOVED" }) do
    pcall(soundFrame.RegisterEvent, soundFrame, ev)
end
pcall(soundFrame.RegisterEvent, soundFrame, "PLAYER_ENTERING_WORLD")
soundFrame:SetScript("OnEvent", function(_, event, unit)
    if event == "UNIT_QUEST_LOG_CHANGED" and unit ~= "player" then return end
    if event == "PLAYER_ENTERING_WORLD" then
        -- the first look is the starting point: no sounds for what was already done
        snapReady = false
        soundPending = false
        C_Timer.After(4, function() ScanQuests() end)
        return
    end
    local s = S()
    if not (s.soundObjective or s.soundQuest) then return end
    QueueScan()
end)

---------------------------------------------------------------------------
-- 3. Quest item note
---------------------------------------------------------------------------
local needText = {}
local needDirty = true
local function RebuildNeeds()
    wipe(needText)
    EachQuest(function(info)
        local objs = SafeCall(C_QuestLog.GetQuestObjectives, info.questID)
        if type(objs) == "table" then
            for _, o in ipairs(objs) do
                if o and o.text then needText[#needText + 1] = o.text:lower() end
            end
        end
        local title = info.title
        if title then needText[#needText + 1] = title:lower() end
    end)
    needDirty = false
end

local noteFrame = CreateFrame("Frame")
for _, ev in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN" }) do
    pcall(noteFrame.RegisterEvent, noteFrame, ev)
end
noteFrame:SetScript("OnEvent", function() needDirty = true end)

local QUEST_CLASS = (Enum and Enum.ItemClass and Enum.ItemClass.Questitem) or 12

local function NoLongerNeeded(itemID, tooltipLines)
    if not (itemID and GetItemInfoInstant) then return false end
    local _, _, _, _, _, classID = GetItemInfoInstant(itemID)
    if classID ~= QUEST_CLASS then return false end
    -- an item that starts a quest, or one you can use, may still be wanted
    if GetItemSpell and GetItemSpell(itemID) then return false end
    if tooltipLines then
        local starts = _G.ITEM_STARTS_QUEST
        for _, line in ipairs(tooltipLines) do
            local txt = line and line.leftText
            if type(txt) == "string" and starts and txt:find(starts, 1, true) then return false end
        end
    end
    local name = GetItemInfo and GetItemInfo(itemID)
    if not name then return false end
    if needDirty then RebuildNeeds() end
    local lname = name:lower()
    for _, t in ipairs(needText) do
        if t:find(lname, 1, true) then return false end
    end
    return true
end

local NOTE = "|cffff9a55No quest in your log asks for this item (probably not needed any more).|r"
local function OnItemTooltip(tooltip, data)
    if not S().itemNote then return end
    if tooltip ~= _G.GameTooltip and tooltip ~= _G.ItemRefTooltip then return end
    local itemID = data and data.id
    if not itemID then return end
    local ok, needless = pcall(NoLongerNeeded, itemID, data.lines)
    if ok and needless then
        tooltip:AddLine(NOTE, 1, 0.6, 0.33, true)
    end
end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, OnItemTooltip)
elseif _G.GameTooltip and _G.GameTooltip.HookScript then
    _G.GameTooltip:HookScript("OnTooltipSetItem", function(tt)
        local _, link = tt:GetItem()
        local id = link and tonumber(link:match("item:(%d+)"))
        if id then OnItemTooltip(tt, { id = id }) end
    end)
end

---------------------------------------------------------------------------
-- 4. Only the quests of this zone
---------------------------------------------------------------------------
local zonePending = false
local zoneBusy = false
local GENERIC_HEADERS = { miscellaneous = true, ["misc"] = true }

local function ZoneNames()
    local names = {}
    local function Add(n) if type(n) == "string" and n ~= "" then names[n:lower()] = true end end
    Add(GetZoneText and GetZoneText())
    Add(GetRealZoneText and GetRealZoneText())
    if C_Map and C_Map.GetBestMapForUnit and C_Map.GetMapInfo then
        local id = C_Map.GetBestMapForUnit("player")
        local guard = 0
        while id and id > 0 and guard < 6 do
            local info = C_Map.GetMapInfo(id)
            if not info then break end
            -- stop above the zone (continent, world)
            if info.mapType and Enum and Enum.UIMapType and info.mapType < Enum.UIMapType.Zone then break end
            Add(info.name)
            id = info.parentMapID
            guard = guard + 1
        end
    end
    return names
end

local function Watch(questID, on)
    if not (C_QuestLog and questID) then return end
    if on then
        if C_QuestLog.AddQuestWatch then
            local manual = Enum and Enum.QuestWatchType and Enum.QuestWatchType.Manual
            pcall(C_QuestLog.AddQuestWatch, questID, manual)
        end
    else
        if C_QuestLog.RemoveQuestWatch then pcall(C_QuestLog.RemoveQuestWatch, questID) end
    end
end

local function ApplyZoneOnly()
    zonePending = false
    local s = S()
    if InCombatLockdown() then
        zonePending = true
        return
    end
    if zoneBusy then return end
    zoneBusy = true
    s.zoneUnwatched = type(s.zoneUnwatched) == "table" and s.zoneUnwatched or {}
    if s.zoneOnly then
        local zones = ZoneNames()
        if next(zones) then
            local followed = C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID and C_SuperTrack.GetSuperTrackedQuestID()
            EachQuest(function(info, header)
                local id = info.questID
                local h = header and header:lower()
                if not h or GENERIC_HEADERS[h] then return end
                local here = zones[h] and true or false
                local watched = IsWatched(id)
                if here then
                    if not watched then Watch(id, true) end
                    s.zoneUnwatched[id] = nil
                elseif watched and id ~= followed then
                    Watch(id, false)
                    s.zoneUnwatched[id] = true
                end
            end)
        end
    end
    zoneBusy = false
end

-- put back the quests this feature stopped tracking
local function RestoreZoneQuests()
    local s = S()
    if InCombatLockdown() then zonePending = true return end
    if type(s.zoneUnwatched) == "table" then
        zoneBusy = true
        for id in pairs(s.zoneUnwatched) do
            if not IsWatched(id) then Watch(id, true) end
        end
        wipe(s.zoneUnwatched)
        zoneBusy = false
    end
end

local zoneFrame = CreateFrame("Frame")
for _, ev in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA", "QUEST_ACCEPTED", "PLAYER_REGEN_ENABLED" }) do
    pcall(zoneFrame.RegisterEvent, zoneFrame, ev)
end
zoneFrame:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_REGEN_ENABLED" then
        if zonePending then
            if S().zoneOnly then ApplyZoneOnly() else zonePending = false end
        end
        return
    end
    if not S().zoneOnly then return end
    zonePending = false
    C_Timer.After(event == "QUEST_ACCEPTED" and 0.6 or 1.5, function()
        if S().zoneOnly then ApplyZoneOnly() end
    end)
end)

---------------------------------------------------------------------------
-- 5. Quest levels: [12] before the name, only where it still fits on the line
---------------------------------------------------------------------------
local levelHooked = setmetatable({}, { __mode = "k" })
local inLevelHook = false

local function QuestLevel(questID)
    if C_QuestLog and C_QuestLog.GetQuestLogIndexByID and C_QuestLog.GetInfo then
        local idx = C_QuestLog.GetQuestLogIndexByID(questID)
        if idx and idx > 0 then
            local info = C_QuestLog.GetInfo(idx)
            if info and info.level and info.level > 0 then return info.level end
        end
    end
    return nil
end

local function AddLevel(block)
    if inLevelHook or not S().questLevels then return end
    local fs = block and block.HeaderText
    local id = block and block.id
    if not (fs and fs.GetText and type(id) == "number") then return end
    local text = fs:GetText()
    if type(text) ~= "string" or text == "" or text:find("^%[%d+%]") then return end
    local level = QuestLevel(id)
    if not level then return end
    inLevelHook = true
    local width = fs:GetWidth() or 0
    local before = fs:GetStringWidth() or 0
    local prefixed = "[" .. level .. "] " .. text
    pcall(fs.SetText, fs, prefixed)
    -- no room: it would wrap onto a second line and push the lines below it; keep the name as it was
    local after = fs:GetStringWidth() or 0
    if width > 0 and after > width and before <= width then
        pcall(fs.SetText, fs, text)
    end
    inLevelHook = false
end

local function HookTracker(tracker)
    if not tracker or not tracker.GetBlock or levelHooked[tracker] then return end
    levelHooked[tracker] = true
    hooksecurefunc(tracker, "GetBlock", function(self, blockID, template)
        local blocks = self.usedBlocks and self.usedBlocks[template or self.blockTemplate]
        local block = blocks and blocks[blockID]
        if block and block.SetHeader and not levelHooked[block] then
            levelHooked[block] = true
            hooksecurefunc(block, "SetHeader", function(b) AddLevel(b) end)
        end
    end)
end

local function HookLevelTrackers()
    HookTracker(_G.QuestObjectiveTracker)
    HookTracker(_G.CampaignQuestObjectiveTracker)
    -- blocks the trackers already hold
    for _, name in ipairs({ "QuestObjectiveTracker", "CampaignQuestObjectiveTracker" }) do
        local tr = _G[name]
        if tr and tr.usedBlocks then
            for _, blocks in pairs(tr.usedBlocks) do
                for _, block in pairs(blocks) do
                    if block.SetHeader and not levelHooked[block] then
                        levelHooked[block] = true
                        hooksecurefunc(block, "SetHeader", function(b) AddLevel(b) end)
                    end
                end
            end
        end
    end
end

---------------------------------------------------------------------------
-- 6. Dungeon card
---------------------------------------------------------------------------
local card
local run = nil          -- { id, name, start, bosses = {names}, bossSet = {}, deaths, xp, money }
local moving = false
local lastXP, lastXPMax, lastMoney
local wasDead = {}     -- group members seen dead, so each death counts once

local function Font()
    local f = Helpers and Helpers.GetGeneralFont and Helpers.GetGeneralFont()
    return f or STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"
end

local function ClassColor()
    local _, class = UnitClass("player")
    local c = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
    if c then return c.r, c.g, c.b end
    return 1, 0.82, 0.2
end

local function FormatTime(sec)
    sec = math.max(0, math.floor(sec or 0))
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = sec % 60
    if h > 0 then return string.format("%d:%02d:%02d", h, m, s) end
    return string.format("%d:%02d", m, s)
end

local function FormatMoney(copper)
    local neg = copper < 0
    copper = math.abs(copper)
    local g = math.floor(copper / 10000)
    local sv = math.floor((copper % 10000) / 100)
    local c = copper % 100
    local txt
    if g > 0 then txt = string.format("%dg %ds", g, sv)
    elseif sv > 0 then txt = string.format("%ds %dc", sv, c)
    else txt = string.format("%dc", c) end
    return (neg and "-" or "") .. txt, neg
end

local function FormatXP(n)
    if n >= 1000000 then return string.format("%.1fM", n / 1000000) end
    if n >= 1000 then return string.format("%.1fk", n / 1000) end
    return tostring(n)
end

local MAX_BOSS_LINES = 8
local function CreateCard()
    if card then return card end
    local Round = ns.Round
    local f
    if Round and Round.Panel then
        f = Round.Panel(UIParent, 8)
        if f.SetFillColor then f:SetFillColor(0.035, 0.04, 0.055, 0.92) end
        if f.SetBorderColor then f:SetBorderColor(1, 1, 1, 0.08) end
    else
        f = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
        f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
        f:SetBackdropColor(0.035, 0.04, 0.055, 0.92)
        f:SetBackdropBorderColor(1, 1, 1, 0.08)
    end
    f:SetSize(210, 120)
    f:SetFrameStrata("MEDIUM")
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(self)
        if not S().cardLocked then self:StartMoving() end
    end)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local s = S()
        local point, _, _, x, y = self:GetPoint(1)
        s.cardPoint, s.cardX, s.cardY = point or "RIGHT", x or 0, y or 0
    end)
    f:SetMovable(true)

    f.line = f:CreateTexture(nil, "OVERLAY")
    f.line:SetPoint("TOPLEFT", 1, -1)
    f.line:SetPoint("TOPRIGHT", -1, -1)
    f.line:SetHeight(2)
    f.line:SetColorTexture(ClassColor())

    local font = Font()
    local function Text(size, r, g, b)
        local t = f:CreateFontString(nil, "OVERLAY")
        t:SetFont(font, size, "")
        t:SetTextColor(r or 0.92, g or 0.94, b or 0.97, 1)
        t:SetJustifyH("LEFT")
        return t
    end
    f.title = Text(12, 1, 0.82, 0.2)
    f.title:SetPoint("TOPLEFT", 10, -9)
    f.title:SetPoint("RIGHT", f, "RIGHT", -64, 0)
    f.title:SetWordWrap(false)
    f.time = Text(13)
    f.time:SetPoint("TOPRIGHT", -10, -8)
    f.time:SetJustifyH("RIGHT")
    f.bossHead = Text(10, 0.6, 0.65, 0.7)
    f.bosses = {}
    for i = 1, MAX_BOSS_LINES do
        local t = Text(11)
        t:SetWordWrap(false)
        f.bosses[i] = t
    end
    f.deaths = Text(11, 0.85, 0.87, 0.9)
    f.gain = Text(11, 0.85, 0.87, 0.9)

    f:Hide()
    card = f
    return f
end

local function PlaceCard()
    if not card then return end
    local s = S()
    card:ClearAllPoints()
    card:SetPoint(s.cardPoint or "RIGHT", UIParent, s.cardPoint or "RIGHT", s.cardX or -24, s.cardY or 120)
    card:SetScale(tonumber(s.cardScale) or 1)
    card:SetAlpha(tonumber(s.cardAlpha) or 0.85)
end

local SAMPLE = {
    name = "Sample Dungeon", start = nil, bosses = { "First Boss", "Second Boss" }, total = 4,
    deaths = 1, xp = 12400, money = 38500,
}

local function RefreshCard()
    if not card or not card:IsShown() then return end
    local r = moving and SAMPLE or run
    if not r then return end
    card.title:SetText(r.name or "Dungeon")
    card.time:SetText(FormatTime(moving and 754 or (time() - (r.start or time()))))

    local y = -30
    local head = (r.total and r.total > 0)
        and string.format("BOSSES  %d / %d", #r.bosses, r.total) or "BOSSES"
    card.bossHead:ClearAllPoints()
    card.bossHead:SetPoint("TOPLEFT", card, "TOPLEFT", 10, y)
    card.bossHead:SetText(head)
    y = y - 14
    local shown = math.min(#r.bosses, MAX_BOSS_LINES)
    for i = 1, MAX_BOSS_LINES do
        local t = card.bosses[i]
        if i <= shown then
            t:ClearAllPoints()
            t:SetPoint("TOPLEFT", card, "TOPLEFT", 10, y)
            t:SetPoint("RIGHT", card, "RIGHT", -10, 0)
            t:SetText("|cff55d98a+|r " .. r.bosses[i])
            t:Show()
            y = y - 14
        else
            t:Hide()
        end
    end
    if shown == 0 then
        card.bosses[1]:ClearAllPoints()
        card.bosses[1]:SetPoint("TOPLEFT", card, "TOPLEFT", 10, y)
        card.bosses[1]:SetText("|cff7f8590none yet|r")
        card.bosses[1]:Show()
        y = y - 14
    end
    y = y - 4
    card.deaths:ClearAllPoints()
    card.deaths:SetPoint("TOPLEFT", card, "TOPLEFT", 10, y)
    card.deaths:SetText(string.format("Deaths  |cffffffff%d|r", r.deaths or 0))
    y = y - 15
    local money, neg = FormatMoney(r.money or 0)
    card.gain:ClearAllPoints()
    card.gain:SetPoint("TOPLEFT", card, "TOPLEFT", 10, y)
    card.gain:SetText(string.format("XP |cffffffff%s|r    Gold |cff%s%s|r", FormatXP(r.xp or 0),
        neg and "ff6b6b" or "ffd24d", money))
    y = y - 17
    card:SetHeight(math.abs(y) + 6)
end

local function EnsureCardShown()
    local s = S()
    if not CreateCard() then return end
    PlaceCard()
    card.line:SetColorTexture(ClassColor())
    local inInst = InInstance()
    local show = moving or (s.dungeonCard and inInst and run ~= nil)
    card:SetShown(show and true or false)
    if show then RefreshCard() end
end

local function InstanceName()
    local name = GetInstanceInfo and select(1, GetInstanceInfo())
    return name or (GetRealZoneText and GetRealZoneText()) or "Dungeon"
end

local function CountBosses()
    -- the total only when the game can tell it (the Adventure Guide data)
    if not (EJ_GetInstanceForMap and EJ_GetEncounterInfoByIndex and C_Map and C_Map.GetBestMapForUnit) then return nil end
    local mapID = C_Map.GetBestMapForUnit("player")
    if not mapID then return nil end
    local ok, journalID = pcall(EJ_GetInstanceForMap, mapID)
    if not ok or not journalID or journalID == 0 then return nil end
    local n = 0
    for i = 1, 30 do
        local okE, name = pcall(EJ_GetEncounterInfoByIndex, i, journalID)
        if not okE or not name then break end
        n = n + 1
    end
    return n > 0 and n or nil
end

local function StartRun()
    local _, _, _, _, _, _, _, instanceID = GetInstanceInfo()
    local st = S()
    local saved = st.run
    -- the same dungeon again soon after (a /reload, a ghost run, a disconnect): the run goes on
    if type(saved) == "table" and saved.id == instanceID and saved.lastSeen and time() - saved.lastSeen < 600 then
        run = saved
        if type(run.bosses) ~= "table" then run.bosses = {} end
        run.bossSet = {}
        for _, n in ipairs(run.bosses) do run.bossSet[n] = true end
        return
    end
    wipe(wasDead)
    run = {
        id = instanceID, name = InstanceName(), start = time(), lastSeen = time(),
        bosses = {}, bossSet = {}, deaths = 0, xp = 0, money = 0, total = nil,
    }
    st.run = run
    C_Timer.After(2, function()
        if run then run.total = CountBosses() end
    end)
end

local function AddBoss(name)
    if not run or type(name) ~= "string" or name == "" or run.bossSet[name] then return end
    run.bossSet[name] = true
    run.bosses[#run.bosses + 1] = name
end

local cardFrame = CreateFrame("Frame")
local cardEvents = { "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA", "ENCOUNTER_END", "BOSS_KILL",
                     "PLAYER_DEAD", "PLAYER_XP_UPDATE", "PLAYER_MONEY", "QUEST_TURNED_IN" }
for _, ev in ipairs(cardEvents) do pcall(cardFrame.RegisterEvent, cardFrame, ev) end

local function ReadXP()
    return UnitXP and UnitXP("player") or 0, UnitXPMax and UnitXPMax("player") or 0
end

cardFrame:SetScript("OnEvent", function(_, event, a, b, c, d, e)
    if event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA" then
        local inInst = InInstance()
        if inInst then
            if not run or event == "PLAYER_ENTERING_WORLD" then StartRun() end
        end
        lastXP, lastXPMax = ReadXP()
        lastMoney = GetMoney and GetMoney() or 0
        EnsureCardShown()
        return
    end
    if not run or not InInstance() then
        if event == "PLAYER_XP_UPDATE" then lastXP, lastXPMax = ReadXP() end
        if event == "PLAYER_MONEY" then lastMoney = GetMoney and GetMoney() or 0 end
        return
    end
    if event == "ENCOUNTER_END" then
        -- a, b = encounterID, name; success is the fifth value
        if e == 1 then AddBoss(b) end
    elseif event == "BOSS_KILL" then
        AddBoss(b)
    elseif event == "PLAYER_DEAD" then
        run.deaths = run.deaths + 1
    elseif event == "PLAYER_XP_UPDATE" then
        local xp, mx = ReadXP()
        if lastXP then
            local gained = xp - lastXP
            if gained < 0 and lastXPMax then gained = (lastXPMax - lastXP) + xp end   -- a level was gained
            if gained > 0 then run.xp = run.xp + gained end
        end
        lastXP, lastXPMax = xp, mx
    elseif event == "PLAYER_MONEY" then
        local m = GetMoney and GetMoney() or 0
        if lastMoney then run.money = run.money + (m - lastMoney) end
        lastMoney = m
    elseif event == "QUEST_TURNED_IN" then
        -- quest rewards are not the dungeon's: take them off whichever order the events come in
        local xpReward, moneyReward = b, c
        if type(xpReward) == "number" then run.xp = run.xp - xpReward end
        if type(moneyReward) == "number" then run.money = run.money - moneyReward end
    end
    RefreshCard()
end)

-- other group members' deaths: looked at twice a second, each one counted when they go down
local function CountGroupDeaths()
    local prefix, n
    if IsInRaid and IsInRaid() then prefix, n = "raid", 40
    elseif IsInGroup and IsInGroup() then prefix, n = "party", 4
    else return end
    for i = 1, n do
        local unit = prefix .. i
        if UnitExists(unit) and not UnitIsUnit(unit, "player") then
            local guid = UnitGUID(unit)
            local down = UnitIsDeadOrGhost(unit) and not (UnitIsFeignDeath and UnitIsFeignDeath(unit))
            if guid then
                if down and not wasDead[guid] then
                    wasDead[guid] = true
                    run.deaths = run.deaths + 1
                elseif not down then
                    wasDead[guid] = nil
                end
            end
        end
    end
end

local acc = 0
cardFrame:SetScript("OnUpdate", function(_, elapsed)
    acc = acc + elapsed
    if acc < 0.5 then return end
    acc = 0
    if run and InInstance() then
        run.lastSeen = time()
        pcall(CountGroupDeaths)
    end
    if card and card:IsShown() then RefreshCard() end
end)

---------------------------------------------------------------------------
-- Quest count on the tracker's top line: 36/40
---------------------------------------------------------------------------
local countText
local function NumQuests()
    local n
    if C_QuestLog and C_QuestLog.GetNumQuestLogEntries then
        local ok, _, q = pcall(C_QuestLog.GetNumQuestLogEntries)
        if ok and type(q) == "number" then n = q end
    end
    if not n and GetNumQuestLogEntries then
        local ok, _, q = pcall(GetNumQuestLogEntries)
        if ok and type(q) == "number" then n = q end
    end
    return n
end

local function MaxQuests()
    local QL = C_QuestLog
    for _, fn in ipairs({ QL and QL.GetMaxNumQuestsCanAccept, QL and QL.GetMaxNumQuests }) do
        if fn then
            local ok, v = pcall(fn)
            if ok and type(v) == "number" and v > 0 then return v end
        end
    end
    return tonumber(_G.MAX_QUESTLOG_QUESTS) or tonumber(_G.MAX_QUESTS) or 25
end

local function UpdateCount()
    local tracker = Tracker()
    local header = tracker and tracker.Header
    if not header then return end
    if not S().questCount then
        if countText then countText:Hide() end
        return
    end
    if not countText then
        countText = header:CreateFontString(nil, "OVERLAY")
        local title = header.Text or header.HeaderText
        local path, size = (title and title.GetFont and title:GetFont())
        if not path then path, size = STANDARD_TEXT_FONT, 12 end
        pcall(countText.SetFont, countText, path, size or 12, "OUTLINE")
        countText:SetShadowOffset(1, -1)
        countText:SetJustifyH("RIGHT")
    end
    countText:ClearAllPoints()
    local btn = header.MinimizeButton
    if btn then
        countText:SetPoint("RIGHT", btn, "LEFT", -8, 0)
    else
        countText:SetPoint("RIGHT", header, "RIGHT", -28, 0)
    end
    local n, max = NumQuests(), MaxQuests()
    if not n then countText:Hide() return end
    local r, g, b = 1, 0.82, 0
    if n >= max then
        r, g, b = 1, 0.25, 0.25          -- full
    elseif n >= max - 3 then
        r, g, b = 1, 0.55, 0.15          -- almost full
    end
    countText:SetText(string.format("Quests: |cff%02x%02x%02x%d/%d|r",
        math.floor(r * 255), math.floor(g * 255), math.floor(b * 255), n, max))
    countText:SetTextColor(1, 1, 1)
    countText:Show()
end

local countFrame = CreateFrame("Frame")
for _, ev in ipairs({ "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN", "PLAYER_ENTERING_WORLD" }) do
    pcall(countFrame.RegisterEvent, countFrame, ev)
end
local countQueued = false
countFrame:SetScript("OnEvent", function()
    if countQueued then return end
    countQueued = true
    C_Timer.After(0.2, function()
        countQueued = false
        pcall(UpdateCount)
    end)
end)

---------------------------------------------------------------------------
-- Settings page / commands
---------------------------------------------------------------------------
_G.H3z0UI_TrackerExtrasSettings = S
_G.H3z0UI_RefreshTrackerExtras = function()
    ApplyFade()
    pcall(UpdateCount)
    if S().questLevels then HookLevelTrackers() end
    if S().zoneOnly then
        C_Timer.After(0.3, ApplyZoneOnly)
    else
        RestoreZoneQuests()
    end
    EnsureCardShown()
end
_G.H3z0UI_DungeonCardMove = function()
    moving = not moving
    local s = S()
    s.cardLocked = not moving
    if moving then CreateCard() end
    EnsureCardShown()
    return moving
end
_G.H3z0UI_DungeonCardReset = function()
    local s = S()
    s.cardPoint, s.cardX, s.cardY = DEFAULTS.cardPoint, DEFAULTS.cardX, DEFAULTS.cardY
    PlaceCard()
end

SLASH_H3ZCARD1 = "/h3z0card"
SlashCmdList["H3ZCARD"] = function(msg)
    msg = (msg or ""):lower():gsub("%s+", "")
    if msg == "move" then
        local on = _G.H3z0UI_DungeonCardMove()
        print("|cff34d399H3z0 UI|r " .. (on and "Drag the dungeon card where you want it, then type /h3z0card move again to lock it." or "Dungeon card locked."))
        return
    end
    local s = S()
    s.dungeonCard = not s.dungeonCard
    EnsureCardShown()
    print("|cff34d399H3z0 UI|r Dungeon card " .. (s.dungeonCard and "on" or "off"))
end

local boot = CreateFrame("Frame")
boot:RegisterEvent("PLAYER_LOGIN")
boot:SetScript("OnEvent", function(self)
    self:UnregisterAllEvents()
    C_Timer.After(1.5, function()
        pcall(_G.H3z0UI_RefreshTrackerExtras)
    end)
    -- the trackers can be made a little after login
    C_Timer.After(5, function() if S().questLevels then HookLevelTrackers() end end)
end)
