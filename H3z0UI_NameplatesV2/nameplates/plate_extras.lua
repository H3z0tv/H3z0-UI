local GetSpecialization = (C_SpecializationInfo and C_SpecializationInfo.GetSpecialization) or GetSpecialization
local ADDON_NAME, ns = ...
local NP = ns.H3z0UI_Nameplates
if not NP then return end

local UIKit = ns.UIKit
local H3z0UICore = ns.Addon

local type = type
local pcall = pcall
local wipe = wipe
local CreateFrame = CreateFrame
local UnitThreatSituation = UnitThreatSituation
local IsInInstance = IsInInstance
local IsInRaid = IsInRaid
local IsInGroup = IsInGroup
local UnitExists = UnitExists
local UnitIsUnit = UnitIsUnit
local GetRaidTargetIndex = GetRaidTargetIndex
local UnitHealthPercent = UnitHealthPercent

local NPExtras = {}
NP.Extras = NPExtras

local RAID_MARKER_TEXTURE = "Interface\\TargetingFrame\\UI-RaidTargetingIcons"
local ASSET_ROOT = (ns.Helpers and ns.Helpers.AssetPath) or "Interface\\AddOns\\H3z0UI\\assets\\"

local context = {
    role = "DAMAGER",
    inInstance = false,
    instanceKind = "world",
}
NPExtras.context = context

function NPExtras.GetContext()
    return context
end

local function RefreshContext()
    local ok, inInstance, instanceType = pcall(IsInInstance)
    inInstance = ok and NP.Plain(inInstance, "boolean") or false
    instanceType = ok and NP.Plain(instanceType, "string") or nil
    if inInstance then
        if instanceType == "raid" then
            context.inInstance = true
            context.instanceKind = "raid"
        elseif instanceType == "party" or instanceType == "scenario" then
            context.inInstance = true
            context.instanceKind = "dungeon"
        else
            context.inInstance = false
            context.instanceKind = "world"
        end
    else
        context.inInstance = false
        context.instanceKind = "world"
    end

    local role
    if UnitGroupRolesAssigned then
        local okRole, r = pcall(UnitGroupRolesAssigned, "player")
        r = okRole and NP.Plain(r, "string") or nil
        if r and r ~= "NONE" then role = r end
    end
    if not role and GetSpecialization and GetSpecializationRole then
        local okSpec, spec = pcall(GetSpecialization)
        spec = okSpec and NP.Plain(spec, "number") or nil
        if spec then
            local okR, r = pcall(GetSpecializationRole, spec)
            role = okR and NP.Plain(r, "string") or nil
        end
    end
    context.role = role or "DAMAGER"
end
NPExtras.RefreshContext = RefreshContext

local groupTanks = {}

function NPExtras.GetGroupTanks()
    return groupTanks
end

local function RefreshGroupTanks()
    wipe(groupTanks)
    local prefix, count
    local okRaid, inRaid = pcall(IsInRaid)
    if okRaid and NP.Plain(inRaid, "boolean") == true then
        prefix, count = "raid", 40
    else
        local okGroup, inGroup = pcall(IsInGroup)
        if not (okGroup and NP.Plain(inGroup, "boolean") == true) then return end
        prefix, count = "party", 4
    end
    for i = 1, count do
        local token = prefix .. i
        local okExists, exists = pcall(UnitExists, token)
        if okExists and NP.Plain(exists, "boolean") == true then
            local okSelf, isSelf = pcall(UnitIsUnit, token, "player")
            if not (okSelf and NP.Plain(isSelf, "boolean") == true) then
                local okRole, role = pcall(UnitGroupRolesAssigned, token)
                if okRole and NP.Plain(role, "string") == "TANK" then
                    groupTanks[#groupTanks + 1] = token
                end
            end
        end
    end
end
NPExtras.RefreshGroupTanks = RefreshGroupTanks

function NPExtras.MapThreatSituation(situation, offTankHasAggro)
    if situation == nil then return nil end
    if situation >= 2 then return "high" end
    if offTankHasAggro == true then return "offtank" end
    if situation == 1 then return "near" end
    return "low"
end

local function OffTankHasAggro(unit)
    for i = 1, #groupTanks do
        local ok, situation = pcall(UnitThreatSituation, groupTanks[i], unit)
        situation = ok and NP.Plain(situation, "number") or nil
        if situation and situation >= 2 then
            return true
        end
    end
    return false
end

function NPExtras.UpdateThreat(plate)
    local unit = plate.unit
    if not unit then return end
    local ok, situation = pcall(UnitThreatSituation, "player", unit)
    situation = ok and NP.Plain(situation, "number") or nil
    local offTank = false
    if situation ~= nil and situation < 2 and context.role == "TANK" and #groupTanks > 0 then
        offTank = OffTankHasAggro(unit)
    end
    plate.npThreat = NPExtras.MapThreatSituation(situation, offTank)
end

local questCache = {}
local questCacheDirty = false

local function ScanQuestLines(unit)
    if not (C_TooltipInfo and C_TooltipInfo.GetUnit) then return false end
    local okData, data = pcall(C_TooltipInfo.GetUnit, unit)
    if not okData or type(data) ~= "table" or type(data.lines) ~= "table" then
        return false
    end
    local playerName = UnitName and NP.Plain(UnitName("player"), "string") or nil
    for i = 1, #data.lines do
        local line = data.lines[i]
        if type(line) == "table" then
            local lineType = NP.Plain(line.type, "number")
            if lineType == 8 or lineType == 17 then
                return true
            end
            local okText, isQuest = pcall(function()
                local text = line.leftText
                if type(text) ~= "string" then return false end
                if playerName and text == playerName then return false end
                return text:find("%d+/%d+") ~= nil or text:find("%d+%%") ~= nil
            end)
            if okText and isQuest == true then
                return true
            end
        end
    end
    return false
end

function NPExtras.IsQuestUnit(unit)
    if not unit then return false end
    local cached = questCache[unit]
    if cached ~= nil then return cached end
    -- H3z0 UI: the version 1 quest check first (it also works on WoW: Forever and Classic,
    -- where the tooltip data this scan needs is missing)
    local V1 = ns.H3zPlates
    local isQuest
    if V1 and V1.IsQuestUnit then
        local ok, v = pcall(V1.IsQuestUnit, unit)
        if ok and v == true then isQuest = true end
    end
    isQuest = isQuest or ScanQuestLines(unit) == true
    questCache[unit] = isQuest
    return isQuest
end

function NPExtras.InvalidateQuestCache(unit)
    if unit then
        questCache[unit] = nil
    else
        wipe(questCache)
    end
end

local titleCache = {}

function NPExtras.InvalidateTitleCache()
    wipe(titleCache)
end

function NPExtras.GetNpcTitle(unit)
    if not unit or context.inInstance == true then return nil end
    local cached = titleCache[unit]
    if cached ~= nil then return cached or nil end
    local title = false
    if C_TooltipInfo and C_TooltipInfo.GetUnit then
        local okData, data = pcall(C_TooltipInfo.GetUnit, unit)
        if okData and type(data) == "table" and type(data.lines) == "table" then
            local line = data.lines[2]
            local okText, text = pcall(function()
                local t = line and line.leftText
                if type(t) ~= "string" then return nil end
                if t == "" or t:find("%d") then return nil end
                return t
            end)
            if okText and type(text) == "string" then title = text end
        end
    end
    titleCache[unit] = title
    return title or nil
end

local EXECUTE_SPELLS = {
    [5331]   = 20,
    [163201] = 20,
    [5308]   = 20,
    [281001] = 35,
    [206315] = 35,
    [322109] = 15,
    [32379]  = 20,
    [392507] = 35,
    [343294] = 35,
    [328085] = 35,
    [388667] = 20,
    [17877]  = 20,
    [234876] = 35,
    [2948]   = 30,
}

function NPExtras.GetExecuteSpellThresholds()
    return EXECUTE_SPELLS
end

local executeKnownProbe = nil
local autoThreshold, autoResolved = nil, false

function NPExtras.InvalidateExecuteThreshold()
    autoResolved = false
    autoThreshold = nil
end

function NPExtras._SetExecuteKnownProbe(fn)
    executeKnownProbe = fn
    NPExtras.InvalidateExecuteThreshold()
end

local function IsExecuteSpellKnown(spellId)
    if executeKnownProbe then
        return executeKnownProbe(spellId) == true
    end
    if type(IsPlayerSpell) ~= "function" then return false end
    local ok, isKnown = pcall(IsPlayerSpell, spellId)
    return ok and NP.Plain(isKnown, "boolean") == true
end

local function ResolveAutoThreshold()
    autoResolved = true
    autoThreshold = nil
    for spellId, pct in pairs(EXECUTE_SPELLS) do
        if IsExecuteSpellKnown(spellId) then
            if not autoThreshold or pct > autoThreshold then
                autoThreshold = pct
            end
        end
    end
end

function NPExtras.ResolveExecuteThreshold(manualPct, autoEnabled)
    if autoEnabled == false then return manualPct end
    if not autoResolved then ResolveAutoThreshold() end
    return autoThreshold or manualPct
end

local executeCurve, executeCurveThreshold

local function GetExecuteCurve(thresholdPct)
    if executeCurve and executeCurveThreshold == thresholdPct then
        return executeCurve
    end
    if not (C_CurveUtil and C_CurveUtil.CreateCurve and Enum and Enum.LuaCurveType) then
        return nil
    end
    local curve = C_CurveUtil.CreateCurve()
    curve:SetType(Enum.LuaCurveType.Step)
    curve:AddPoint(0.0, 1)
    curve:AddPoint((thresholdPct or 35) / 100, 0)
    executeCurve, executeCurveThreshold = curve, thresholdPct
    return curve
end

function NPExtras.UpdateExecute(plate)
    local overlay = plate.npExecuteOverlay
    if not overlay then return end
    local unit = plate.unit
    local settings = NP.GetTypeSettings(plate) or {}
    local colors = settings.colors or {}
    if not unit or colors.executeEnabled ~= true or type(UnitHealthPercent) ~= "function" then
        overlay:SetAlpha(0)
        return
    end
    local curve = GetExecuteCurve(NPExtras.ResolveExecuteThreshold(
        colors.executeThreshold or 35, colors.executeAuto ~= false))
    if not curve then
        overlay:SetAlpha(0)
        return
    end
    local ok, alpha = pcall(UnitHealthPercent, unit, nil, curve)
    if ok and issecretvalue and issecretvalue(alpha) then
        pcall(overlay.SetAlpha, overlay, alpha) -- @secret-safe: secret alpha rides the C-side SetAlpha sink
    elseif ok and alpha ~= nil then -- @secret-safe: issecretvalue branch above proves alpha plain here
        pcall(overlay.SetAlpha, overlay, alpha)
    else
        overlay:SetAlpha(0)
    end
end

function NPExtras.BuildPlate(plate)
    local marker = plate:CreateTexture(nil, "OVERLAY", nil, 5)
    marker:SetTexture(RAID_MARKER_TEXTURE)
    marker:Hide()
    plate.npRaidMarker = marker

    local glow = plate:CreateTexture(nil, "BACKGROUND", nil, -7)
    glow:SetTexture("Interface\\Buttons\\WHITE8x8")
    glow:SetBlendMode("ADD")
    glow:Hide()
    plate.npTargetGlow = glow

    -- H3z0 UI: thin target border (4 crisp lines around the health bar)
    local edges = {}
    for i = 1, 4 do
        local e = plate:CreateTexture(nil, "OVERLAY", nil, 7)
        e:SetTexture("Interface\\Buttons\\WHITE8x8")
        e:Hide()
        edges[i] = e
    end
    plate.npTargetEdges = edges

    local arrowL = plate:CreateTexture(nil, "OVERLAY", nil, 6)
    arrowL:SetTexture(ASSET_ROOT .. "nameplate_arrow")
    arrowL:SetTexCoord(1, 0, 0, 1)
    arrowL:Hide()
    plate.npTargetArrowL = arrowL

    local arrowR = plate:CreateTexture(nil, "OVERLAY", nil, 6)
    arrowR:SetTexture(ASSET_ROOT .. "nameplate_arrow")
    arrowR:Hide()
    plate.npTargetArrowR = arrowR

    local brackets = plate:CreateTexture(nil, "OVERLAY", nil, 6)
    brackets:SetTexture(ASSET_ROOT .. "nameplate_brackets")
    brackets:Hide()
    plate.npTargetBrackets = brackets

    local glowline = plate:CreateTexture(nil, "OVERLAY", nil, 6)
    glowline:SetTexture(ASSET_ROOT .. "nameplate_glowline")
    glowline:Hide()
    plate.npTargetGlowline = glowline

    local focusGlow = plate:CreateTexture(nil, "BACKGROUND", nil, -7)
    focusGlow:SetTexture("Interface\\Buttons\\WHITE8x8")
    focusGlow:SetBlendMode("ADD")
    focusGlow:Hide()
    plate.npFocusGlow = focusGlow

    local hover = plate.healthBar:CreateTexture(nil, "ARTWORK", nil, 3)
    hover:SetAllPoints(plate.healthBar)
    hover:SetColorTexture(1, 1, 1, 1)
    hover:SetAlpha(0)
    plate.npHoverHighlight = hover

    local execute = plate.healthBar:CreateTexture(nil, "ARTWORK", nil, 2)
    execute:SetAllPoints(plate.healthBar)
    execute:SetAlpha(0)
    plate.npExecuteOverlay = execute

    local hitbox = plate:CreateTexture(nil, "BACKGROUND", nil, -8)
    hitbox:SetColorTexture(0, 0.8, 1, 0.25)
    hitbox:Hide()
    plate.npHitboxVis = hitbox

    local pvp = plate:CreateTexture(nil, "OVERLAY", nil, 6)
    pvp:Hide()
    plate.npPvpIcon = pvp

    local quest = plate:CreateTexture(nil, "OVERLAY", nil, 5)
    quest:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
    quest:Hide()
    plate.npQuestIcon = quest

    -- H3z0 UI: the version 1 quest marker - a gold "!" next to the name, a green tick
    -- once the quest no longer needs this unit
    local carrier = plate.npTextCarrier or plate
    local mark = carrier:CreateFontString(nil, "OVERLAY", nil, 7)
    mark:SetFont(STANDARD_TEXT_FONT, 18, "THICKOUTLINE")
    mark:SetText("!")
    mark:SetTextColor(1, 0.82, 0.1, 1)
    mark:Hide()
    plate.npQuestMark = mark
    local tick = carrier:CreateTexture(nil, "OVERLAY", nil, 7)
    tick:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
    tick:SetVertexColor(0.2, 1, 0.3, 1)
    tick:Hide()
    plate.npQuestTick = tick
end

local PVP_CLASS_ATLAS

local function GetPvpAtlasMap()
    if PVP_CLASS_ATLAS ~= nil then return PVP_CLASS_ATLAS or nil end
    local e = Enum and Enum.PvPUnitClassification
    if not e then
        PVP_CLASS_ATLAS = false
        return nil
    end
    PVP_CLASS_ATLAS = {
        [e.FlagCarrierHorde]    = "nameplates-icon-flag-horde",
        [e.FlagCarrierAlliance] = "nameplates-icon-flag-alliance",
        [e.FlagCarrierNeutral]  = "nameplates-icon-flag-neutral",
        [e.CartRunnerHorde]     = "nameplates-icon-cart-horde",
        [e.CartRunnerAlliance]  = "nameplates-icon-cart-alliance",
        [e.AssassinHorde]       = "nameplates-icon-bounty-horde",
        [e.AssassinAlliance]    = "nameplates-icon-bounty-alliance",
        [e.OrbCarrierBlue]      = "nameplates-icon-orb-blue",
        [e.OrbCarrierGreen]     = "nameplates-icon-orb-green",
        [e.OrbCarrierOrange]    = "nameplates-icon-orb-orange",
        [e.OrbCarrierPurple]    = "nameplates-icon-orb-purple",
    }
    return PVP_CLASS_ATLAS
end

function NPExtras.UpdatePvpIcon(plate)
    local icon = plate.npPvpIcon
    if not icon then return end
    local unit = plate.unit
    if not unit or not plate.npPvpIconEnabled or type(UnitPvpClassification) ~= "function" then
        icon:Hide()
        return
    end
    local map = GetPvpAtlasMap()
    if not map then
        icon:Hide()
        return
    end
    local ok, classification = pcall(UnitPvpClassification, unit)
    local plainClass = ok and NP.Plain(classification, "number") or nil
    local atlas = plainClass and map[plainClass] or nil
    if not atlas then
        icon:Hide()
        return
    end
    local okAtlas = pcall(icon.SetAtlas, icon, atlas, false)
    if okAtlas then icon:Show() else icon:Hide() end
end

function NPExtras.UpdateQuestIcon(plate, forceShow, forceDone)
    local icon = plate.npQuestIcon
    if not icon then return end
    local want = forceShow or (plate.npQuestIconEnabled and plate.npIsQuest == true)
    if want and not forceShow and plate.unit then
        local okDead, dead = pcall(UnitIsDeadOrGhost, plate.unit)
        if okDead and NP.Plain(dead, "boolean") == true then want = false end
    end
    local markStyle = plate.npQuestStyle ~= "icon"
    if not want then
        icon:Hide()
        if plate.npQuestMark then plate.npQuestMark:Hide() end
        if plate.npQuestTick then plate.npQuestTick:Hide() end
        return
    end
    if not markStyle then
        icon:Show()
        if plate.npQuestMark then plate.npQuestMark:Hide() end
        if plate.npQuestTick then plate.npQuestTick:Hide() end
        return
    end
    icon:Hide()
    local done = forceDone
    if done == nil and plate.unit then
        local V1 = ns.H3zPlates
        if V1 and V1.QuestDone then
            local ok, v = pcall(V1.QuestDone, plate.unit)
            done = ok and v == true
        end
    end
    if plate.npQuestMark then plate.npQuestMark:SetShown(not done) end
    if plate.npQuestTick then plate.npQuestTick:SetShown(done == true) end
end

-- H3z0 UI: SetPoint with an extra offset from tbl.offsetX / tbl.offsetY (pixels).
-- (Never read a nameplate region's points back: GetPoint is restricted on nameplates.)
local function PlaceAt(plate, region, tbl, point, rel, relPoint, x, y)
    local ox = (type(tbl) == "table" and tonumber(tbl.offsetX)) or 0
    local oy = (type(tbl) == "table" and tonumber(tbl.offsetY)) or 0
    region:SetPoint(point, rel, relPoint, (x or 0) + H3z0UICore:Pixels(ox, plate), (y or 0) + H3z0UICore:Pixels(oy, plate))
end
NPExtras.PlaceAt = PlaceAt

function NPExtras.ApplyAppearance(plate, settings)
    local highlight = settings.highlight or {}
    local markerS = settings.raidMarker or {}
    local colors = settings.colors or {}

    local size = markerS.size or 24
    H3z0UICore:SetPixelPerfectSize(plate.npRaidMarker, size, size)
    plate.npRaidMarker:ClearAllPoints()
    local pos = markerS.position or "TOPRIGHT"
    local rm = plate.npRaidMarker
    if pos == "TOP" then
        PlaceAt(plate, rm, markerS, "BOTTOM", plate.nameText, "TOP", 0, H3z0UICore:Pixels(2, plate))
    elseif pos == "LEFT" then
        PlaceAt(plate, rm, markerS, "RIGHT", plate.healthBar, "LEFT", -H3z0UICore:Pixels(4, plate), 0)
    elseif pos == "RIGHT" then
        PlaceAt(plate, rm, markerS, "LEFT", plate.healthBar, "RIGHT", H3z0UICore:Pixels(4, plate), 0)
    else
        PlaceAt(plate, rm, markerS, "BOTTOMLEFT", plate.healthBar, "TOPRIGHT", H3z0UICore:Pixels(2, plate), H3z0UICore:Pixels(2, plate))
    end
    plate.npRaidMarkerEnabled = markerS.enabled ~= false

    local questS = settings.questIcon or {}
    local questSize = questS.size or 18
    H3z0UICore:SetPixelPerfectSize(plate.npQuestIcon, questSize, questSize)
    plate.npQuestIcon:ClearAllPoints()
    local questPos = questS.position or "LEFT"
    local qi = plate.npQuestIcon
    if questPos == "RIGHT" then
        PlaceAt(plate, qi, questS, "LEFT", plate.healthBar, "RIGHT", H3z0UICore:Pixels(4, plate), 0)
    elseif questPos == "TOP" then
        PlaceAt(plate, qi, questS, "BOTTOM", plate.nameText, "TOP", 0, H3z0UICore:Pixels(2, plate))
    else
        PlaceAt(plate, qi, questS, "RIGHT", plate.healthBar, "LEFT", -H3z0UICore:Pixels(4, plate), 0)
    end
    -- the "!" marker of version 1: next to the name, moved by the same offsets
    plate.npQuestStyle = questS.style or "mark"
    if plate.npQuestMark then
        local font = (plate.nameText and plate.nameText.GetFont and select(1, plate.nameText:GetFont())) or STANDARD_TEXT_FONT
        pcall(plate.npQuestMark.SetFont, plate.npQuestMark, font, math.max(8, questSize), "THICKOUTLINE")
        local ox = H3z0UICore:Pixels(-3 + (tonumber(questS.offsetX) or 0), plate)
        local oy = H3z0UICore:Pixels(tonumber(questS.offsetY) or 0, plate)
        plate.npQuestMark:ClearAllPoints()
        plate.npQuestMark:SetPoint("RIGHT", plate.nameText, "LEFT", ox, oy)
        plate.npQuestTick:ClearAllPoints()
        plate.npQuestTick:SetPoint("RIGHT", plate.nameText, "LEFT", ox, oy)
        H3z0UICore:SetPixelPerfectSize(plate.npQuestTick, questSize + 6, questSize + 6)
    end
    plate.npQuestIconEnabled = questS.enabled ~= false
    NPExtras.UpdateQuestIcon(plate)

    local pvpS = settings.pvpIcon or {}
    local pvpSize = pvpS.size or 20
    H3z0UICore:SetPixelPerfectSize(plate.npPvpIcon, pvpSize, pvpSize)
    plate.npPvpIcon:ClearAllPoints()
    PlaceAt(plate, plate.npPvpIcon, pvpS, "RIGHT", plate.healthBar, "LEFT", -H3z0UICore:Pixels(4, plate), 0)
    plate.npPvpIconEnabled = pvpS.enabled ~= false
    NPExtras.UpdatePvpIcon(plate)

    local gc = highlight.targetGlowColor or { 0.412, 0.667, 1.0 }
    plate.npTargetGlow:SetVertexColor(gc[1], gc[2], gc[3], highlight.targetGlowAlpha or 1)
    plate.npTargetGlow:ClearAllPoints()
    -- H3z0 UI: Target Thickness (pixels), 2 by default; the glow wash was 6 pixels wide
    local thick = tonumber(highlight.targetThickness) or 2
    if thick < 1 then thick = 1 elseif thick > 8 then thick = 8 end
    local wash = H3z0UICore:Pixels(thick + 1, plate)
    plate.npTargetGlow:SetPoint("TOPLEFT", plate.healthBar, "TOPLEFT", -wash, wash)
    plate.npTargetGlow:SetPoint("BOTTOMRIGHT", plate.healthBar, "BOTTOMRIGHT", wash, -wash)
    plate.npTargetGlowEnabled = highlight.targetGlow ~= false

    local edges = plate.npTargetEdges
    if edges then
        local px = H3z0UICore:Pixels(thick, plate)
        local hb = plate.healthBar
        local top, bottom, left, right = edges[1], edges[2], edges[3], edges[4]
        for _, e in ipairs(edges) do
            e:ClearAllPoints()
            e:SetVertexColor(gc[1], gc[2], gc[3], highlight.targetGlowAlpha or 1)
        end
        top:SetPoint("BOTTOMLEFT", hb, "TOPLEFT", -px, 0)
        top:SetPoint("BOTTOMRIGHT", hb, "TOPRIGHT", px, 0)
        top:SetHeight(px)
        bottom:SetPoint("TOPLEFT", hb, "BOTTOMLEFT", -px, 0)
        bottom:SetPoint("TOPRIGHT", hb, "BOTTOMRIGHT", px, 0)
        bottom:SetHeight(px)
        left:SetPoint("TOPRIGHT", hb, "TOPLEFT", 0, 0)
        left:SetPoint("BOTTOMRIGHT", hb, "BOTTOMLEFT", 0, 0)
        left:SetWidth(px)
        right:SetPoint("TOPLEFT", hb, "TOPRIGHT", 0, 0)
        right:SetPoint("BOTTOMLEFT", hb, "BOTTOMRIGHT", 0, 0)
        right:SetWidth(px)
    end

    local style = highlight.targetStyle or "border"
    plate.npTargetStyle = style
    local ga = highlight.targetGlowAlpha or 1
    local barH = (settings.health and settings.health.height) or 24
    local barW = (settings.health and settings.health.width) or 210

    if style == "arrows" then
        local sz = barH + 8
        H3z0UICore:SetPixelPerfectSize(plate.npTargetArrowL, sz, sz)
        H3z0UICore:SetPixelPerfectSize(plate.npTargetArrowR, sz, sz)
        plate.npTargetArrowL:ClearAllPoints()
        plate.npTargetArrowL:SetPoint("RIGHT", plate.healthBar, "LEFT", -H3z0UICore:Pixels(2, plate), 0)
        plate.npTargetArrowR:ClearAllPoints()
        plate.npTargetArrowR:SetPoint("LEFT", plate.healthBar, "RIGHT", H3z0UICore:Pixels(2, plate), 0)
        plate.npTargetArrowL:SetVertexColor(gc[1], gc[2], gc[3], ga)
        plate.npTargetArrowR:SetVertexColor(gc[1], gc[2], gc[3], ga)
    elseif style == "brackets" then
        H3z0UICore:SetPixelPerfectSize(plate.npTargetBrackets, barW + 16, barH + 8)
        plate.npTargetBrackets:ClearAllPoints()
        plate.npTargetBrackets:SetPoint("CENTER", plate.healthBar, "CENTER", 0, 0)
        plate.npTargetBrackets:SetVertexColor(gc[1], gc[2], gc[3], ga)
    elseif style == "glowline" then
        H3z0UICore:SetPixelPerfectSize(plate.npTargetGlowline, barW, 8)
        plate.npTargetGlowline:ClearAllPoints()
        plate.npTargetGlowline:SetPoint("TOP", plate.healthBar, "BOTTOM", 0, -H3z0UICore:Pixels(1, plate))
        plate.npTargetGlowline:SetVertexColor(gc[1], gc[2], gc[3], ga)
    end

    local fc = highlight.focusGlowColor or { 0.051, 0.820, 0.620 }
    plate.npFocusGlow:SetVertexColor(fc[1], fc[2], fc[3], highlight.focusGlowAlpha or 1)
    plate.npFocusGlow:ClearAllPoints()
    plate.npFocusGlow:SetPoint("TOPLEFT", plate.healthBar, "TOPLEFT", -H3z0UICore:Pixels(6, plate), H3z0UICore:Pixels(6, plate))
    plate.npFocusGlow:SetPoint("BOTTOMRIGHT", plate.healthBar, "BOTTOMRIGHT", H3z0UICore:Pixels(6, plate), -H3z0UICore:Pixels(6, plate))
    plate.npFocusGlowEnabled = highlight.focusGlow == true

    local mc = highlight.mouseoverColor or { 1, 1, 1 }
    plate.npHoverHighlight:SetColorTexture(mc[1] or 1, mc[2] or 1, mc[3] or 1, 1)
    plate.npHoverAlpha = highlight.mouseoverAlpha or 0.3
    plate.npHoverEnabled = highlight.mouseover ~= false

    local ec = colors.execute or { 1, 0.1, 0.1 }
    plate.npExecuteOverlay:SetColorTexture(ec[1], ec[2], ec[3], 0.55)

    NPExtras.ApplyHitboxVisual(plate)
end

function NPExtras.UpdateRaidMarker(plate)
    local marker = plate.npRaidMarker
    if not marker then return end
    local unit = plate.unit
    if not unit or not plate.npRaidMarkerEnabled then
        marker:Hide()
        return
    end
    local ok, index = pcall(GetRaidTargetIndex, unit)
    index = ok and NP.Plain(index, "number") or nil
    if index and index >= 1 and index <= 8 then
        if SetRaidTargetIconTexture then
            pcall(SetRaidTargetIconTexture, marker, index)
        end
        marker:Show()
    else
        marker:Hide()
    end
end

local currentTargetPlate, currentFocusPlate

local function RefreshPlateColor(plate)
    NP.Health.UpdateColor(plate, NP.GetTypeSettings(plate), context)
end

local function HideTargetStyleTextures(plate)
    if plate.npTargetGlow then plate.npTargetGlow:Hide() end
    if plate.npTargetEdges then for _, e in ipairs(plate.npTargetEdges) do e:Hide() end end
    if plate.npTargetArrowL then plate.npTargetArrowL:Hide() end
    if plate.npTargetArrowR then plate.npTargetArrowR:Hide() end
    if plate.npTargetBrackets then plate.npTargetBrackets:Hide() end
    if plate.npTargetGlowline then plate.npTargetGlowline:Hide() end
end

local function ApplyTargetVisual(plate)
    HideTargetStyleTextures(plate)
    if not (plate.npIsTarget == true and plate.npTargetGlowEnabled) then return end
    local style = plate.npTargetStyle or "border"
    if style == "border" then
        if plate.npTargetEdges then for _, e in ipairs(plate.npTargetEdges) do e:Show() end end
    elseif style == "arrows" then
        plate.npTargetArrowL:Show()
        plate.npTargetArrowR:Show()
    elseif style == "brackets" then
        plate.npTargetBrackets:Show()
    elseif style == "glowline" then
        plate.npTargetGlowline:Show()
    else
        plate.npTargetGlow:Show()
    end
end

local playerHasTarget = false

function NPExtras.ApplyPlateAlpha(plate)
    local fading = NP.GetSettings().fading or {}
    local dim = fading.nonTargetAlpha or 1.0
    if dim >= 1 or not playerHasTarget or plate.npIsTarget == true then
        plate:SetAlpha(1)
    else
        plate:SetAlpha(dim)
    end
end

local function ApplyFocusVisual(plate)
    if not plate.npFocusGlow then return end
    if plate.npIsFocus == true and plate.npFocusGlowEnabled then
        plate.npFocusGlow:Show()
    else
        plate.npFocusGlow:Hide()
    end
end

local ResolvePlateFor
ResolvePlateFor = function(token)
    if not (C_NamePlate and C_NamePlate.GetNamePlateForUnit) then return nil end
    local ok, base = pcall(C_NamePlate.GetNamePlateForUnit, token)
    if not ok or not base then return nil end
    return NP.platesByBase[base]
end
NPExtras.ResolvePlateFor = ResolvePlateFor

local function OnTargetChanged()
    local okExists, hasTarget = pcall(UnitExists, "target")
    playerHasTarget = okExists and NP.Plain(hasTarget, "boolean") == true

    local old = currentTargetPlate
    currentTargetPlate = nil
    if old and old.unit then
        old.npIsTarget = false
        ApplyTargetVisual(old)
        RefreshPlateColor(old)
        if NP.Driver and NP.Driver.PinPlateScale then NP.Driver.PinPlateScale(old) end
    end
    local plate = ResolvePlateFor("target")
    -- H3z0 UI: WoW: Forever does not always give the target's nameplate back by the
    -- "target" token: find it by asking every plate's unit
    if not (plate and plate.unit) and playerHasTarget then
        plate = nil
        for _, p in pairs(NP.plates) do
            if p.unit then
                local okU, same = pcall(UnitIsUnit, p.unit, "target")
                if okU and NP.Plain(same, "boolean") == true then plate = p; break end
            end
        end
    end
    if plate and plate.unit then
        plate.npIsTarget = true
        currentTargetPlate = plate
        ApplyTargetVisual(plate)
        RefreshPlateColor(plate)
        if NP.Driver and NP.Driver.PinPlateScale then NP.Driver.PinPlateScale(plate) end
    end

    if NP.Power and NP.Power.AttachToTarget then NP.Power.AttachToTarget() end

    local dim = (NP.GetSettings().fading or {}).nonTargetAlpha or 1.0
    if dim < 1 then
        for _, p in pairs(NP.plates) do
            NPExtras.ApplyPlateAlpha(p)
        end
    else
        if old then NPExtras.ApplyPlateAlpha(old) end
        if plate then NPExtras.ApplyPlateAlpha(plate) end
    end
end

local function OnFocusChanged()
    local old = currentFocusPlate
    currentFocusPlate = nil
    if old and old.unit then
        old.npIsFocus = false
        ApplyFocusVisual(old)
        RefreshPlateColor(old)
    end
    local plate = ResolvePlateFor("focus")
    if plate and plate.unit then
        plate.npIsFocus = true
        currentFocusPlate = plate
        ApplyFocusVisual(plate)
        RefreshPlateColor(plate)
    end
end

local hoverPlate, hoverTicker

local function StopHover()
    if hoverPlate then
        hoverPlate.npHoverHighlight:SetAlpha(0)
        hoverPlate = nil
    end
    if hoverTicker then
        hoverTicker:Cancel()
        hoverTicker = nil
    end
end

local function HoverTick()
    local plate = hoverPlate
    if not plate or not plate.unit then
        StopHover()
        return
    end
    local ok, stillHovered = pcall(UnitIsUnit, "mouseover", plate.unit)
    if not (ok and NP.Plain(stillHovered, "boolean") == true) then
        StopHover()
    end
end

local function OnMouseoverChanged()
    local plate = ResolvePlateFor("mouseover")
    if plate == hoverPlate then return end
    StopHover()
    if not plate or not plate.npHoverEnabled or not plate.unit then return end
    hoverPlate = plate
    plate.npHoverHighlight:SetAlpha(plate.npHoverAlpha or 0.3)
    if C_Timer and C_Timer.NewTicker then
        hoverTicker = C_Timer.NewTicker(0.1, HoverTick)
    end
end

function NPExtras.ApplyHitboxVisual(plate)
    local hitbox = plate.npHitboxVis
    if not hitbox then return end
    local settings = NP.GetSettings()
    local cv = settings and settings.cvars
    if cv and cv.hitboxVisualizer == true and plate.npBase then
        hitbox:ClearAllPoints()
        hitbox:SetAllPoints(plate.npBase)
        hitbox:Show()
    else
        hitbox:Hide()
    end
end

function NPExtras.OnPlateShown(plate)
    NPExtras.UpdateRaidMarker(plate)
    if plate.npIsTarget == true then
        currentTargetPlate = plate
    end
    if plate.npIsFocus == true then
        currentFocusPlate = plate
    end
    ApplyTargetVisual(plate)
    ApplyFocusVisual(plate)
    NPExtras.ApplyPlateAlpha(plate)
    NPExtras.UpdateQuestIcon(plate)
    NPExtras.UpdatePvpIcon(plate)
    NPExtras.UpdateExecute(plate)

    NPExtras.ApplyHitboxVisual(plate)
end

function NPExtras.ClearPlate(plate)
    if currentTargetPlate == plate then currentTargetPlate = nil end
    if currentFocusPlate == plate then currentFocusPlate = nil end
    if hoverPlate == plate then StopHover() end
    if plate.npRaidMarker then plate.npRaidMarker:Hide() end
    HideTargetStyleTextures(plate)
    if plate.npFocusGlow then plate.npFocusGlow:Hide() end
    if plate.npQuestIcon then plate.npQuestIcon:Hide() end
    if plate.npPvpIcon then plate.npPvpIcon:Hide() end
    if plate.npHoverHighlight then plate.npHoverHighlight:SetAlpha(0) end
    if plate.npExecuteOverlay then plate.npExecuteOverlay:SetAlpha(0) end
    if plate.npHitboxVis then plate.npHitboxVis:Hide() end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
eventFrame:RegisterEvent("ZONE_CHANGED_NEW_AREA")
eventFrame:RegisterEvent("PLAYER_SPECIALIZATION_CHANGED")
eventFrame:RegisterEvent("PLAYER_ROLES_ASSIGNED")
eventFrame:RegisterEvent("GROUP_ROSTER_UPDATE")
eventFrame:RegisterEvent("SPELLS_CHANGED")
eventFrame:RegisterEvent("QUEST_LOG_UPDATE")
eventFrame:RegisterEvent("PLAYER_TARGET_CHANGED")
eventFrame:RegisterEvent("PLAYER_FOCUS_CHANGED")
eventFrame:RegisterEvent("RAID_TARGET_UPDATE")
eventFrame:RegisterEvent("UPDATE_MOUSEOVER_UNIT")
eventFrame:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
eventFrame:SetScript("OnEvent", function(_, event, unit)
    if event == "NAME_PLATE_UNIT_REMOVED" then
        local token = NP.Plain(unit, "string")
        if token then
            questCache[token] = nil
            titleCache[token] = nil
        end
        return
    end
    if event == "PLAYER_TARGET_CHANGED" then
        if NP.IsEnabled() then OnTargetChanged() end
        return
    end
    if event == "UPDATE_MOUSEOVER_UNIT" then
        if NP.IsEnabled() then OnMouseoverChanged() end
        return
    end
    if event == "PLAYER_FOCUS_CHANGED" then
        if NP.IsEnabled() then OnFocusChanged() end
        return
    end
    if event == "RAID_TARGET_UPDATE" then
        if NP.IsEnabled() then
            for _, plate in pairs(NP.plates) do
                NPExtras.UpdateRaidMarker(plate)
            end
        end
        return
    end
    if event == "QUEST_LOG_UPDATE" then
        if not questCacheDirty then
            questCacheDirty = true
            C_Timer.After(0, function()
                questCacheDirty = false
                wipe(questCache)
                wipe(titleCache)
                for _, plate in pairs(NP.plates) do
                    if plate.unit then
                        plate.npIsQuest = NPExtras.IsQuestUnit(plate.unit) == true
                        NPExtras.UpdateQuestIcon(plate)
                        NP.Health.UpdateColor(plate, NP.GetTypeSettings(plate), context)
                    end
                end
            end)
        end
        return
    end
    if event == "GROUP_ROSTER_UPDATE" then
        RefreshGroupTanks()
        return
    end
    if event == "SPELLS_CHANGED" then
        NPExtras.InvalidateExecuteThreshold()
        return
    end
    NPExtras.InvalidateExecuteThreshold()
    wipe(titleCache)
    RefreshContext()
    RefreshGroupTanks()
end)
