local _, ns = ...
local version, build, _, interfaceVersion = GetBuildInfo()
local isForever = type(version) == "string" and version:match("^1%.60%.") ~= nil
-- Classic games: Classic Era / Anniversary (1.x) and TBC Anniversary (2.x)
local isVanilla = not isForever and type(version) == "string" and version:match("^1%.") ~= nil
local isTBC = type(version) == "string" and version:match("^2%.") ~= nil
local isClassic = isVanilla or isTBC

ns.Client = {
    isForever = isForever,
    isClassic = isClassic,
    isVanilla = isVanilla,
    isTBC = isTBC,
    isRetail = not isForever and not isClassic,
    -- old-style game rules (two spec groups instead of specializations, Spellbook /
    -- Talent micro buttons, Stable / Legacy frames): WoW: Forever and the Classic games
    isLegacy = isForever or isClassic,
    -- retail-only systems the Classic games don't have
    hasAuraContainers = not isClassic,      -- "AuraContainer" frames (H3z0 buff / debuff icons)
    hasSkyriding = not isClassic,
    -- the player's own bags are 0 .. LAST_BAG (retail: + the reagent bag 5;
    -- in the Classic games bag 5 is the first bank bag)
    LAST_BAG = isClassic and (tonumber(NUM_BAG_SLOTS) or 4) or 5,
    restrictedExecutionUnavailable = false,
    flavor = isForever and "forever" or (isVanilla and "vanilla") or (isTBC and "tbc") or "retail",
    version = version,
    build = build,
    interfaceVersion = interfaceVersion,
    -- the addon's name as shown in game ("H3z0 UI Forever" on WoW: Forever)
    displayName = isForever and "H3z0 UI Forever" or (isClassic and "H3z0 UI Classic") or "H3z0 UI",
    -- interface number to use for "is this the 12.x API?" checks
    apiVersion = isForever and 120105 or (tonumber(interfaceVersion) or 0),
}

-- Register an event only when this game has it (the Classic games don't know
-- every retail event, and registering an unknown event is an error there).
local function EventExists(event)
    local EU = C_EventUtils
    if EU and EU.IsEventValid then
        local ok, valid = pcall(EU.IsEventValid, event)
        if ok and valid == false then return false end
    end
    return true
end
ns.Client.EventExists = EventExists
_G.H3z0UI_EventExists = EventExists
-- Does this game know an XML template? (some retail templates are missing in the Classic games)
local templateCache = {}
local function TemplateExists(name)
    if type(name) ~= "string" then return false end
    local known = templateCache[name]
    if known ~= nil then return known end
    local XU = C_XMLUtil
    if XU and XU.GetTemplateInfo then
        local ok, info = pcall(XU.GetTemplateInfo, name)
        known = (ok and info ~= nil) and true or false
    else
        known = not isClassic
    end
    templateCache[name] = known
    return known
end
ns.Client.TemplateExists = TemplateExists
_G.H3z0UI_TemplateExists = TemplateExists
_G.H3z0UI_SafeRegisterEvent = function(frame, event, ...)
    if not (frame and event) or not EventExists(event) then return false end
    if select("#", ...) > 0 and frame.RegisterUnitEvent then
        return pcall(frame.RegisterUnitEvent, frame, event, ...)
    end
    return pcall(frame.RegisterEvent, frame, event)
end

---------------------------------------------------------------------------
-- Specialization API compatibility.
-- WoW: Forever removed some of the old global spec functions; the
-- C_SpecializationInfo versions (or a safe fallback) are used instead.
-- Modules alias these at the top of the file; nothing global is replaced.
---------------------------------------------------------------------------
local CSI = C_SpecializationInfo or {}

local function PlayerClassID()
    local _, _, classID = UnitClass("player")
    return classID
end

local Compat = {}
ns.Compat = Compat

Compat.GetSpecialization = _G.GetSpecialization or CSI.GetSpecialization or function() return 1 end

Compat.GetSpecializationInfo = _G.GetSpecializationInfo or CSI.GetSpecializationInfo or function(index)
    local classID = PlayerClassID()
    local byClass = _G.GetSpecializationInfoForClassID or CSI.GetSpecializationInfoForClassID
    if classID and byClass then return byClass(classID, index or 1) end
    return nil
end

Compat.GetNumSpecializations = _G.GetNumSpecializations or function()
    local classID = PlayerClassID()
    local count = _G.GetNumSpecializationsForClassID or CSI.GetNumSpecializationsForClassID
    if classID and count then
        local ok, n = pcall(count, classID)
        if ok and type(n) == "number" and n > 0 then return n end
    end
    return 1
end

Compat.GetSpecializationInfoByID = _G.GetSpecializationInfoByID or CSI.GetSpecializationInfoByID or function(specID)
    return specID, nil
end

Compat.GetSpecializationRole = _G.GetSpecializationRole or CSI.GetSpecializationRole or function()
    local role = UnitGroupRolesAssigned and UnitGroupRolesAssigned("player")
    if role and role ~= "NONE" then return role end
    return "DAMAGER"
end

---------------------------------------------------------------------------
-- Average item level, the one number every H3z0 UI window shows.
-- The player: the game's own number when it has one. Other units (inspect) and
-- clients without it: the game's way of counting - the 16 gear slots (no shirt,
-- tabard or relic), empty slots count as 0, a two-hander counts for both hands.
---------------------------------------------------------------------------
do
    local SLOTS = { 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17 }
    local function IsSecretValue(v) return issecretvalue and issecretvalue(v) or false end

    local function ItemLevelOf(unit, slot)
        local link = GetInventoryItemLink(unit, slot)
        if not link or IsSecretValue(link) then return nil, nil end
        local lvl
        if C_Item and C_Item.GetDetailedItemLevelInfo then
            local ok, v = pcall(C_Item.GetDetailedItemLevelInfo, link)
            if ok and type(v) == "number" and not IsSecretValue(v) then lvl = v end
        elseif GetDetailedItemLevelInfo then
            local ok, v = pcall(GetDetailedItemLevelInfo, link)
            if ok and type(v) == "number" and not IsSecretValue(v) then lvl = v end
        end
        local _, _, _, baseLvl, _, _, _, _, equipLoc = GetItemInfo(link)
        if not lvl and type(baseLvl) == "number" then lvl = baseLvl end
        return lvl, equipLoc
    end

    function ns.H3z0ItemLevel(unit)
        unit = unit or "player"
        if unit == "player" and GetAverageItemLevel then
            local ok, _, equipped = pcall(GetAverageItemLevel)
            if ok and type(equipped) == "number" and not IsSecretValue(equipped) and equipped > 0 then
                return equipped
            end
        end
        if unit ~= "player" and C_PaperDollInfo and C_PaperDollInfo.GetInspectItemLevel then
            local ok, v = pcall(C_PaperDollInfo.GetInspectItemLevel, unit)
            if ok and type(v) == "number" and not IsSecretValue(v) and v > 0 then return v end
        end
        local sum, any = 0, false
        local mhLvl, mhLoc, ohLvl
        for _, slot in ipairs(SLOTS) do
            local lvl, loc = ItemLevelOf(unit, slot)
            if lvl then sum, any = sum + lvl, true end
            if slot == 16 then mhLvl, mhLoc = lvl, loc end
            if slot == 17 then ohLvl = lvl end
        end
        if mhLvl and not ohLvl and mhLoc == "INVTYPE_2HWEAPON" then
            sum = sum + mhLvl
        end
        if not any then return 0 end
        return sum / #SLOTS
    end
end
