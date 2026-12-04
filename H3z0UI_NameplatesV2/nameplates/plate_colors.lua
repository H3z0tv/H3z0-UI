local ADDON_NAME, ns = ...
local NP = ns.H3z0UI_Nameplates
if not NP then return end

local NPColors = {}
NP.Colors = NPColors

local FALLBACK = { 0.39, 0.11, 0.09 }

local RAID_CLASS_COLORS = _G.RAID_CLASS_COLORS or {}

local function FromTable(t, fallback)
    t = t or fallback or FALLBACK
    return t[1] or 1, t[2] or 1, t[3] or 1
end

local function ResolveThreat(colors, plate, context)
    if not context then return nil end
    if colors.threatInstancesOnly ~= false and context.inInstance ~= true then return nil end
    local threat = plate.npThreat
    if threat == nil then return nil end
    local isTank = context.role == "TANK"
    if isTank then
        if threat == "high" then
            return colors.tankHasAggro
        elseif threat == "offtank" then
            return colors.offTankAggro
        else
            return colors.tankNoAggro
        end
    else
        if threat == "high" then
            return colors.dpsHasAggro
        elseif threat == "near" then
            return colors.dpsNearAggro
        end
    end
    return nil
end

---------------------------------------------------------------------------
-- H3z0 UI: Nameplates v2 can use the colours of version 1 (H3z0 Plates):
-- hostile / neutral / friendly / tapped, the Mythic mob colours (boss, mini
-- boss, caster, melee, trivial, minus, rare elite), threat and cast bar colours.
-- On by default (profile.nameplates.useH3z0Colors); the colours are edited on
-- the version 1 Colours settings then, and copied into every v2 plate type.
---------------------------------------------------------------------------
local V1_TO_V2 = {
    hostile = "hostile", neutral = "neutral", friendly = "friendly", tapped = "tapped",
    castInterruptible = "cast", castChannel = "channel", castUninterruptible = "noInterrupt",
    castInterrupted = "interrupted", castImportant = "important",
    tankNoAggro = "lostAggro", offTankAggro = "offTank", dpsHasAggro = "aggro",
    execute = "execute",
}

function NPColors.UseV1Colors()
    local s = NP.GetSettings and NP.GetSettings()
    if type(s) ~= "table" or s.useH3z0Colors == false then return false end
    local V1 = ns.H3zPlates
    return V1 ~= nil and V1.GetSettings ~= nil
end

local function V1Colors()
    local V1 = ns.H3zPlates
    local s = V1 and V1.GetSettings and V1.GetSettings()
    return s and s.colors or (V1 and V1.DEFAULT_COLORS)
end

local function CopyInto(dst, src)
    if type(src) ~= "table" then return end
    dst[1], dst[2], dst[3] = src[1] or 1, src[2] or 1, src[3] or 1
    if dst[4] ~= nil or src[4] ~= nil then dst[4] = src[4] or 1 end
end

-- copy the version 1 colours into every v2 plate type (cheap; done when the look changes)
local lastSyncGen
function NPColors.SyncFromV1(force)
    if not NPColors.UseV1Colors() then return false end
    if not force and lastSyncGen == NP.appearanceGen then return true end
    lastSyncGen = NP.appearanceGen
    local v1 = V1Colors()
    local s = NP.GetSettings()
    if type(v1) ~= "table" or type(s) ~= "table" or type(s.types) ~= "table" then return false end
    for _, ts in pairs(s.types) do
        if type(ts) == "table" then
            ts.colors = type(ts.colors) == "table" and ts.colors or {}
            for v2key, v1key in pairs(V1_TO_V2) do
                local src = v1[v1key]
                if type(src) == "table" then
                    if type(ts.colors[v2key]) ~= "table" then ts.colors[v2key] = { 1, 1, 1 } end
                    CopyInto(ts.colors[v2key], src)
                end
            end
        end
    end
    return true
end

-- the version 1 colour of a live unit (class colours, Mythic mob colours, reaction)
local function V1UnitColor(plate)
    local V1 = ns.H3zPlates
    local unit = plate and plate.unit
    if not (V1 and V1.ColorFor and unit) then return nil end
    -- raid marker colours first, like version 1 (star yellow, skull white...)
    local s1 = V1.GetSettings and V1.GetSettings()
    if V1.MarkerColor and not (s1 and s1.markerColors == false) then
        local okP, isPlayer = pcall(UnitIsPlayer, unit)
        if not (okP and NP.Plain(isPlayer, "boolean") == true) then
            local okM, mr, mg, mb = pcall(V1.MarkerColor, unit)
            if okM and type(mr) == "number" then return mr, mg, mb end
        end
    end
    local ok, r, g, b = pcall(V1.ColorFor, unit)
    if ok and type(r) == "number" and type(g) == "number" and type(b) == "number" then
        return r, g, b
    end
    return nil
end

function NPColors.Resolve(plate, settings, context)
    local colors = (settings and settings.colors) or {}
    local useV1 = NPColors.UseV1Colors()
    if useV1 then
        NPColors.SyncFromV1()
        -- the health bar gets exactly the version 1 colour (tapped, class, Mythic mob
        -- colours, hostile / neutral / friendly): no quest, threat, target or out-of-combat
        -- tints from v2 on top of it
        local vr, vg, vb = V1UnitColor(plate)
        if vr then return vr, vg, vb end
        -- no live unit (the settings preview): the version 1 colour of its reaction
        if plate.npTapDenied == true then return FromTable(colors.tapped) end
        if plate.npIsPlayer == true and plate.npClassToken and RAID_CLASS_COLORS[plate.npClassToken] then
            local c = RAID_CLASS_COLORS[plate.npClassToken]
            return c.r or 1, c.g or 1, c.b or 1
        end
        if plate.npReaction == "friendly" then return FromTable(colors.friendly) end
        if plate.npReaction == "neutral" then return FromTable(colors.neutral) end
        return FromTable(colors.hostile)
    end

    if plate.npTapDenied == true then
        return FromTable(colors.tapped)
    end

    if colors.questEnabled ~= false and plate.npIsQuest == true then
        return FromTable(colors.quest)
    end

    if colors.threatEnabled ~= false and plate.npReaction ~= "friendly" then
        local threatColor = ResolveThreat(colors, plate, context)
        if threatColor then
            return FromTable(threatColor)
        end
    end

    if colors.targetEnabled == true and plate.npIsTarget == true then
        return FromTable(colors.target)
    end
    if colors.focusEnabled == true and plate.npIsFocus == true then
        return FromTable(colors.focus)
    end

    if colors.classColorEnemyPlayers ~= false and plate.npIsPlayer == true then
        local classColor = plate.npClassToken and RAID_CLASS_COLORS[plate.npClassToken]
        if classColor then
            return classColor.r or 1, classColor.g or 1, classColor.b or 1
        end
    end

    local r, g, b
    if plate.npReaction == "friendly" then
        r, g, b = FromTable(colors.friendly)
    elseif plate.npReaction == "neutral" then
        r, g, b = FromTable(colors.neutral)
    else
        r, g, b = FromTable(colors.hostile)
    end

    if colors.oocDarken ~= false and plate.npInCombat == false and plate.npReaction ~= "friendly" then
        local f = colors.oocDarkenFactor or 0.75
        return r * f, g * f, b * f
    end

    return r, g, b
end
