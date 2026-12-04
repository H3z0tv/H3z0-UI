--[[
    H3z0 UI Bags - Modern bags: tie the Modern bag windows to H3z0 UI.

    Bags > General > Bags Version picks Legacy (H3z0 UI's earlier bags) or Modern (these windows).
    Only one of them takes over the bag keys and the bank; the other stays asleep.
]]

local ADDON_NAME, ns = ...
local SC = H3z0UI_SB
SC.gate = nil   -- the bag windows are loaded: events registered after this are not theirs
local B = SC and SC.Bags
if not B then return end

-- "Replace the default bags" is the version switch on H3z0 UI's Bags page; the "you have" tooltip line
-- only shows while these bags are in use (the Legacy bags have their own)
local get = B.Get
function B:Get(k)
    if k == "enabled" then return SC.Live() end
    if k == "counts" and not SC.Live() then return false end
    return get(self, k)
end

-- the window's gear button and slash words go to H3z0 UI's own options and command
local M = {}
ns.ModernBagsBridge = M

function M.IsLive() return SC.Live() end

-- bring the windows in line with the settings (called by H3z0 UI's bag refresh)
function M.Apply()
    if not SC.isReady then return end
    if B.ApplyRunning then pcall(B.ApplyRunning, B) end
    if SC.Live() and not InCombatLockdown() then
        if B.Prepare then pcall(B.Prepare, B) end
        if B.Queue then pcall(B.Queue, B) end
    end
end

function M.Toggle() if SC.Live() and B.Toggle then B:Toggle() end end
function M.ShowBank() if SC.Live() and B.ShowWindow then B:ShowWindow("bank") end end

-- a change in the Modern settings (H3z0 UI's options write the profile directly)
function M.Changed(key)
    SC:Fire("SC_BAGS_CHANGED", key)
    for _, w in pairs(B.windows or {}) do
        if w.state then w.state.held = nil end
        if w:IsShown() and B.RefreshWindow then pcall(B.RefreshWindow, B, w) end
    end
    if SC.Blackout and SC.Blackout.Refresh then pcall(SC.Blackout.Refresh, SC.Blackout) end
end

local function Start()
    SC:Ready()
    if not SC.isReady then return end
    -- the bags may load after login: what the login handler would have done
    if SC.Live() then
        C_Timer.After(2, function()
            if not SC.Live() then return end
            if B.SaveSnapshots then pcall(B.SaveSnapshots, B) end
            if not InCombatLockdown() and B.Prepare then pcall(B.Prepare, B) end
            local bf = _G.BankFrame
            if B.live and bf and bf.IsShown and bf:IsShown() then B.bankOpen = true; pcall(B.ApplyBankView, B) end
        end)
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
