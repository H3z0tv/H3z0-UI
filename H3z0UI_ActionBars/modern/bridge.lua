--[[
    H3z0 UI Action Bars - Modern bars: tie the Modern look of the game's own bars to H3z0 UI.

    Action Bars > General > Action Bars Version picks Modern (the game's own bars, restyled and faded by
    these files) or Legacy (H3z0 UI's own bars). Only one of them touches the game's buttons; changing
    the version needs a reload.
]]

local ADDON_NAME, ns = ...
local SC = H3z0UI_SB
if SC then SC.gate = nil end
local B = SC and SC.Bars
if not B then return end

local get = B.Get
function B:Get(k, id)
    if k == "enabled" then return SC.BarsLive() end
    return get(self, k, id)
end

local M = {}
ns.ModernBarsBridge = M

function M.IsLive() return SC.BarsLive() end

-- a Modern bar setting changed (H3z0 UI's options): draw the bars again
function M.Changed(key)
    SC:Fire("SC_BARS_CHANGED", key)
    if SC.BarsLive() and B.Request then B:Request() end
    if SC.Blackout and SC.Blackout.Refresh then pcall(SC.Blackout.Refresh, SC.Blackout) end
end

function M.Apply()
    if SC.isReady and SC.BarsLive() and B.Request then B:Request() end
end

local function Start()
    SC:Ready()
    if SC.isReady and SC.BarsLive() and B.Request then
        B:Request()
        C_Timer.After(2, function() if SC.BarsLive() then B:Request() end end)
    end
end

if ns.WhenLoggedIn then
    ns.WhenLoggedIn(Start)
elseif IsLoggedIn and IsLoggedIn() then
    Start()
else
    local f = CreateFrame("Frame")
    f:RegisterEvent("PLAYER_LOGIN")
    f:SetScript("OnEvent", function() Start() end)
end
