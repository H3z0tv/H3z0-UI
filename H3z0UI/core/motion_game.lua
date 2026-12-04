--[[
    H3z0 UI - motion in the game (0.30.0)

    Small animations outside the options window. Each one has its own switch
    in profile.general.motion (H3z0 Features > Motion):

      smoothBars   health bars slide to the new value instead of jumping
                   (unit frames, party, raid, H3z0 nameplates)
      targetFade   the target and focus frames fade in when you pick a new one
      windowFade   H3z0 UI's own windows (character, bags, alts, what's new)
                   fade in when they open - never during a fight

    Midnight: health values can be secret, so no maths is done on them. There
    the game slides the bar itself (StatusBar interpolation). Forever and
    Classic have no secret values: there H3z0 UI slides the bar.
]]

local ADDON_NAME, ns = ...

local M = {}
ns.H3z0Motion = M
_G.H3z0UI_Motion = M

local DEFAULTS = { smoothBars = true, targetFade = true, windowFade = true }

local function Secret(v) return issecretvalue ~= nil and v ~= nil and issecretvalue(v) or false end

function M.Settings()
    local core = ns.Addon
    local p = core and core.db and core.db.profile
    local g = p and p.general
    if not g then return DEFAULTS end
    if type(g.motion) ~= "table" then g.motion = {} end
    local m = g.motion
    for k, v in pairs(DEFAULTS) do if m[k] == nil then m[k] = v end end
    return m
end

function M.On(key)
    local m = M.Settings()
    return m[key] ~= false
end

local function Ease(p) return 1 - (1 - p) ^ 3 end

---------------------------------------------------------------------------
-- smooth bars
---------------------------------------------------------------------------
local interp = Enum and Enum.StatusBarInterpolation and Enum.StatusBarInterpolation.ExponentialEaseOut
local immediate = Enum and Enum.StatusBarInterpolation and Enum.StatusBarInterpolation.Immediate
local gameSlides = interp ~= nil      -- the game can slide the bar itself (Midnight)

local sliding = {}
local slideDriver = CreateFrame("Frame")
slideDriver:Hide()
slideDriver:SetScript("OnUpdate", function(self, el)
    local any = false
    local k = math.min(1, 12 * el)
    for bar, z in pairs(sliding) do
        local cur = bar:GetValue()
        local lo, hi = bar:GetMinMaxValues()
        if Secret(cur) or Secret(lo) or Secret(hi) or not cur then
            sliding[bar] = nil
            pcall(bar.SetValue, bar, z.target)
        elseif z.last and math.abs(cur - z.last) > 1e-6 then
            -- something else set the bar meanwhile (a test mode, a preview): let it be
            sliding[bar] = nil
        else
            local target = z.target
            local nv = cur + (target - cur) * k
            local span = (hi or 1) - (lo or 0)
            if math.abs(target - nv) <= math.max(span * 0.002, 0.0001) then
                bar:SetValue(target)
                sliding[bar] = nil
            else
                bar:SetValue(nv)
                z.last = bar:GetValue()
                any = true
            end
        end
    end
    if not any then self:Hide() end
end)

-- set a bar's value: slides when Smooth Bars is on. bar._h3zSnap = true makes the next one jump
-- (a new unit on the same bar: no slide from the old unit's health).
function M.SetBarValue(bar, value)
    if not bar then return end
    local snap = bar._h3zSnap
    bar._h3zSnap = nil
    if value == nil then value = 0 end
    if snap or not M.On("smoothBars") then
        sliding[bar] = nil
        if gameSlides and immediate then
            if not pcall(bar.SetValue, bar, value, immediate) then pcall(bar.SetValue, bar, value) end
        else
            pcall(bar.SetValue, bar, value)
        end
        return
    end
    if gameSlides then
        if not pcall(bar.SetValue, bar, value, interp) then pcall(bar.SetValue, bar, value) end
        return
    end
    if Secret(value) then
        sliding[bar] = nil
        pcall(bar.SetValue, bar, value)
        return
    end
    local cur = bar:GetValue()
    if not cur or Secret(cur) then pcall(bar.SetValue, bar, value) return end
    if not bar:IsVisible() then
        sliding[bar] = nil
        bar:SetValue(value)
        return
    end
    sliding[bar] = { target = value, last = cur }
    slideDriver:Show()
end

-- min/max change: keep a running slide inside the new range
function M.SetBarRange(bar, lo, hi)
    if not bar then return end
    pcall(bar.SetMinMaxValues, bar, lo, hi)
end

---------------------------------------------------------------------------
-- fades (target / focus frames, windows)
---------------------------------------------------------------------------
local fading = {}
local fadeDriver = CreateFrame("Frame")
fadeDriver:Hide()
fadeDriver:SetScript("OnUpdate", function(self, el)
    local any = false
    for f, z in pairs(fading) do
        z.t = z.t + el
        local p = math.min(1, z.t / z.dur)
        local e = Ease(p)
        pcall(f.SetAlpha, f, z.to * (z.from + (1 - z.from) * e))
        if p >= 1 then
            fading[f] = nil
            pcall(f.SetAlpha, f, z.to)
        else
            any = true
        end
    end
    if not any then self:Hide() end
end)

function M.FadeIn(f, duration, from)
    if not f then return end
    local z = fading[f]
    local to = z and z.to or f:GetAlpha() or 1
    if Secret(to) then return end
    if to <= 0 then to = 1 end
    fading[f] = { t = 0, dur = duration or 0.18, from = from or 0, to = to }
    pcall(f.SetAlpha, f, to * (from or 0))
    fadeDriver:Show()
end

-- an H3z0 UI window: fade in each time it opens (out of combat only)
function M.WatchWindow(win)
    if not win or win._h3zMotionWatched then return end
    win._h3zMotionWatched = true
    win:HookScript("OnShow", function(self)
        if not M.On("windowFade") or InCombatLockdown() then return end
        M.FadeIn(self, 0.2, 0)
    end)
end

-- the target / focus frame: fade in on a new target. Frames that fade out of combat (Unit Frame
-- Visibility) are left alone: that option already sets their alpha all the time.
local function UFVisibilityOn(key)
    local V = ns.UnitFrameVisibility
    local s = V and V.GetSettings and V.GetSettings(key)
    return s and s.fadeOutOfCombat
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_TARGET_CHANGED")
ev:RegisterEvent("PLAYER_FOCUS_CHANGED")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGIN" then
        -- windows that exist by now
        C_Timer.After(2, function()
            for _, name in ipairs({ "H3z0UI_AltsWindow", "H3z0UI_WhatsNewFrame" }) do
                if _G[name] then M.WatchWindow(_G[name]) end
            end
        end)
        return
    end
    if not M.On("targetFade") then return end
    local key = event == "PLAYER_TARGET_CHANGED" and "target" or "focus"
    if not UnitExists(key) or UFVisibilityOn(key) then return end
    local frames = _G.H3z0UI_UnitFrames
    local f = frames and frames[key]
    if f then M.FadeIn(f, 0.16, 0.25) end
end)

-- windows made later (on first open)
function M.WatchLater(name)
    C_Timer.After(0, function() if _G[name] then M.WatchWindow(_G[name]) end end)
end
