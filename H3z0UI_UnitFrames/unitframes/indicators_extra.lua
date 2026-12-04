--[[
    H3z0 UI - extra unit frame indicators

    Faction icon: the Alliance or Horde crest in the corner of the target and
    focus frames while the unit is a player (and on the target of target).

    Ping indicator (Midnight): when someone pings your target or focus (attack,
    warning, on my way, assist), that ping's icon shows on the H3z0 target or
    focus frame until it runs out. The game keeps ping events to itself; its own
    target and focus frames get them though, so this follows those (their
    ShowPing / ClearPing), without touching them.

    Settings: h3z0uiUnitFrames[unitKey].extraIndicators = { faction, ping, size }
]]

local ADDON_NAME, ns = ...

local X = {}
ns.UnitFrameExtraIndicators = X

local LEGACY = ns.Client and ns.Client.isLegacy and true or false
local FACTION_UNITS = { target = true, focus = true, targettarget = true }
local PING_UNITS = { target = true, focus = true }

local function IsSecret(v) return issecretvalue ~= nil and v ~= nil and issecretvalue(v) or false end

local function UFDB()
    local core = ns.Addon
    local p = core and core.db and core.db.profile
    return p and p.h3z0uiUnitFrames
end

function X.GetSettings(unitKey)
    if not (FACTION_UNITS[unitKey] or PING_UNITS[unitKey]) then return nil end
    local db = UFDB()
    local u = db and db[unitKey]
    if not u then return nil end
    local s = u.extraIndicators
    if type(s) ~= "table" then s = {}; u.extraIndicators = s end
    if s.faction == nil then s.faction = true end
    if s.ping == nil then s.ping = true end
    if type(s.size) ~= "number" then s.size = 26 end
    return s
end

local function Frame(unitKey)
    local UF = ns.H3z0UI_UnitFrames
    return UF and UF.frames and UF.frames[unitKey]
end

---------------------------------------------------------------------------
-- faction
---------------------------------------------------------------------------
local FACTION_TEX = {
    Alliance = "Interface\\TargetingFrame\\UI-PVP-Alliance",
    Horde = "Interface\\TargetingFrame\\UI-PVP-Horde",
}

local function FactionIcon(frame)
    if frame.h3zFactionIcon then return frame.h3zFactionIcon end
    local holder = CreateFrame("Frame", nil, frame)
    holder:SetAllPoints(frame)
    holder:SetFrameLevel(frame:GetFrameLevel() + 12)
    local t = holder:CreateTexture(nil, "OVERLAY", nil, 6)
    -- the crest sits in the top half of these textures
    t:SetTexCoord(0, 0.625, 0, 0.625)
    t:Hide()
    frame.h3zFactionIcon = t
    return t
end

function X.UpdateFaction(unitKey)
    local frame = Frame(unitKey)
    if not frame then return end
    local s = X.GetSettings(unitKey)
    local t = frame.h3zFactionIcon
    local unit = frame.unit or unitKey
    local show = false
    if s and s.faction and UnitExists(unit) then
        local okP, isPlayer = pcall(UnitIsPlayer, unit)
        if okP and isPlayer and not IsSecret(isPlayer) then
            local okF, faction = pcall(UnitFactionGroup, unit)
            local tex = okF and not IsSecret(faction) and FACTION_TEX[faction or ""]
            if tex then
                t = t or FactionIcon(frame)
                t:SetTexture(tex)
                local size = s.size or 26
                t:SetSize(size, size)
                t:ClearAllPoints()
                -- outside corner: right side for the target and focus, left for the target of target
                if unitKey == "targettarget" then
                    t:SetPoint("CENTER", frame, "TOPLEFT", 2, -2)
                else
                    t:SetPoint("CENTER", frame, "TOPRIGHT", -2, -2)
                end
                show = true
            end
        end
    end
    if t then t:SetShown(show) end
end

---------------------------------------------------------------------------
-- ping (Midnight)
---------------------------------------------------------------------------
local function PingWidget(frame)
    if frame.h3zPing then return frame.h3zPing end
    local w = CreateFrame("Frame", nil, frame)
    w:SetFrameLevel(frame:GetFrameLevel() + 14)
    w.bg = w:CreateTexture(nil, "ARTWORK")
    w.bg:SetAllPoints()
    w.icon = w:CreateTexture(nil, "OVERLAY")
    w.icon:SetPoint("CENTER")
    w:Hide()
    frame.h3zPing = w
    return w
end

local function ShowPing(unitKey, kit)
    local frame = Frame(unitKey)
    local s = X.GetSettings(unitKey)
    if not (frame and s and s.ping and type(kit) == "string" and not IsSecret(kit)) then return end
    local w = PingWidget(frame)
    local size = s.size or 26
    w:SetSize(size + 6, size + 6)
    w.icon:SetSize(size, size)
    w:ClearAllPoints()
    w:SetPoint("CENTER", frame, "TOP", 0, 0)
    local okB = pcall(w.bg.SetAtlas, w.bg, "Ping_Frame_BG_" .. kit)
    local okI = pcall(w.icon.SetAtlas, w.icon, "Ping_Frame_" .. kit)
    w.bg:SetShown(okB)
    if not okI then w:Hide() return end
    w:Show()
end

local function ClearPing(unitKey)
    local frame = Frame(unitKey)
    if frame and frame.h3zPing then frame.h3zPing:Hide() end
end

local function GamePingIcon(gameFrame)
    local content = gameFrame and gameFrame.TargetFrameContent
    local ctx = content and content.TargetFrameContentContextual
    return ctx and ctx.PingIconFrame
end

local pingHooked = false
local function HookPings()
    if pingHooked or LEGACY then return end
    for unitKey, gameFrame in pairs({ target = _G.TargetFrame, focus = _G.FocusFrame }) do
        local pf = GamePingIcon(gameFrame)
        if pf then
            pingHooked = true
            if pf.ShowPing then
                hooksecurefunc(pf, "ShowPing", function(_, kit) pcall(ShowPing, unitKey, kit) end)
            end
            if pf.ClearPing then
                hooksecurefunc(pf, "ClearPing", function() pcall(ClearPing, unitKey) end)
            end
        end
    end
end

---------------------------------------------------------------------------
-- events
---------------------------------------------------------------------------
local ev = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD", "PLAYER_TARGET_CHANGED", "PLAYER_FOCUS_CHANGED",
    "UNIT_TARGET", "UNIT_FACTION" }) do
    pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(_, event, unit)
    if event == "PLAYER_LOGIN" or event == "PLAYER_ENTERING_WORLD" then
        HookPings()
        C_Timer.After(1, function() for k in pairs(FACTION_UNITS) do pcall(X.UpdateFaction, k) end end)
        return
    end
    if event == "PLAYER_TARGET_CHANGED" then
        ClearPing("target")
        pcall(X.UpdateFaction, "target")
        pcall(X.UpdateFaction, "targettarget")
    elseif event == "PLAYER_FOCUS_CHANGED" then
        ClearPing("focus")
        pcall(X.UpdateFaction, "focus")
    elseif event == "UNIT_TARGET" then
        if unit == "target" then pcall(X.UpdateFaction, "targettarget") end
    elseif event == "UNIT_FACTION" then
        if unit == "target" or unit == "focus" then pcall(X.UpdateFaction, unit) end
    end
end)

-- settings changed
function X.RefreshAll()
    for k in pairs(FACTION_UNITS) do pcall(X.UpdateFaction, k) end
    for k in pairs(PING_UNITS) do
        local s = X.GetSettings(k)
        if s and not s.ping then ClearPing(k) end
    end
end
