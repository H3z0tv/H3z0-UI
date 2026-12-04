---------------------------------------------------------------------------
-- H3z0 UI - Hit Numbers
-- Picks the font of the damage and healing numbers that pop up over units
-- (the game's floating combat text), their size and how they fly, and
-- optionally the font of the scrolling combat text on your own character.
--
-- The game reads the damage number font once, when you log in: a new font
-- shows after a log out (a /reload is not enough). Size and flight change
-- right away.
---------------------------------------------------------------------------
local ADDON_NAME, ns = ...
local LSM = LibStub and LibStub("LibSharedMedia-3.0", true)

local HitNumbers = {}
ns.H3z0HitNumbers = HitNumbers

local DEFAULTS = {
    enabled = false,
    worldText = true,          -- damage / healing numbers over units
    font = "Poppins Black",
    scale = 1.0,               -- size of the numbers
    gravity = 0.5,             -- how fast they fall
    duration = 1.0,            -- how long they stay
    uiText = false,            -- scrolling combat text on your character
    uiFont = "Poppins Black",
    uiOutline = "OUTLINE",
    uiShadow = 1,
}
HitNumbers.DEFAULTS = DEFAULTS

-- the game's own values, put back when Hit Numbers is switched off
local GAME_DEFAULTS = { scale = "1", gravity = "0.5", duration = "1" }

local function DB()
    local core = ns.Addon or _G.H3z0UI
    local p = core and core.db and core.db.profile
    if not p then return nil end
    if type(p.hitNumbers) ~= "table" then p.hitNumbers = {} end
    local s = p.hitNumbers
    for k, v in pairs(DEFAULTS) do
        if s[k] == nil then s[k] = v end
    end
    return s
end
HitNumbers.DB = DB

local function FontPath(name)
    if LSM and name then
        local ok, path = pcall(LSM.Fetch, LSM, "font", name, true)
        if ok and path then return path end
    end
    return nil
end

local function SetCVarAll(base, value)
    if not SetCVar then return end
    for _, suffix in ipairs({ "", "_v2" }) do
        pcall(SetCVar, base .. suffix, tostring(value))
    end
end

-- remembers that the game's values were changed, so switching off can put them back
local function Changed(s, on)
    local core = ns.Addon or _G.H3z0UI
    local g = core and core.db and core.db.global
    if g then g.hitNumbersChanged = on and true or nil end
end

local function WasChanged()
    local core = ns.Addon or _G.H3z0UI
    local g = core and core.db and core.db.global
    return g and g.hitNumbersChanged
end

function HitNumbers.Apply()
    local s = DB()
    if not s then return end

    if not s.enabled then
        if WasChanged() then
            SetCVarAll("WorldTextScale", GAME_DEFAULTS.scale)
            SetCVarAll("WorldTextGravity", GAME_DEFAULTS.gravity)
            SetCVarAll("WorldTextRampDuration", GAME_DEFAULTS.duration)
            Changed(s, false)
        end
        return
    end

    if s.worldText then
        local path = FontPath(s.font)
        if path then
            -- read by the game when you log in
            _G.DAMAGE_TEXT_FONT = path
        end
        SetCVarAll("WorldTextScale", s.scale or 1)
        SetCVarAll("WorldTextGravity", s.gravity or 0.5)
        SetCVarAll("WorldTextRampDuration", s.duration or 1)
        Changed(s, true)
    end

    if s.uiText then
        local path = FontPath(s.uiFont)
        if path then
            local flags = s.uiOutline or ""
            local off = tonumber(s.uiShadow) or 1
            for _, fontObj in ipairs({ _G.CombatTextFont, _G.DamageNumberFont, _G.WorldFont }) do
                if fontObj and fontObj.SetFont then
                    pcall(fontObj.SetFont, fontObj, path, 16, flags)
                    if fontObj.SetShadowOffset then
                        fontObj:SetShadowOffset(off, -off)
                        fontObj:SetShadowColor(0, 0, 0, 1)
                    end
                end
            end
        end
    end
end
_G.H3z0UI_RefreshHitNumbers = HitNumbers.Apply

-- the damage number font has to be set while the game loads, before it reads it
pcall(HitNumbers.Apply)

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_LOGIN")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", function() pcall(HitNumbers.Apply) end)
if LSM and LSM.RegisterCallback then
    LSM.RegisterCallback(HitNumbers, "LibSharedMedia_Registered", function() pcall(HitNumbers.Apply) end)
end
