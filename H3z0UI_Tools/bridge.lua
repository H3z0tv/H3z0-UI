-- H3z0 UI Tools: the tools are loaded; start them once you are in the game.
local ADDON_NAME, ns = ...
local SC = H3z0UI_SB
if not SC then return end
SC.Tools.End()

-- The addon these tools came from, still switched on: two auction strips, two sets of tooltip lines, two of every window. Said once
-- per login (the name stays out of the text).
local function DuplicateCheck()
    local loaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
    if not loaded then return end
    local ok, on = pcall(loaded, "Stormcall")
    if ok and on then
        SC:Print("another addon with these same tools is also switched on, so you see its auction strip, tooltip lines and windows next to (or instead of) H3z0 UI's. Turn it off in the AddOns list and reload to use only H3z0 UI's tools.")
    end
end

local function Start()
    SC.Tools.FillData()
    SC:Ready()
    if C_Timer and C_Timer.After then C_Timer.After(6, DuplicateCheck) else DuplicateCheck() end
end
if ns.WhenLoggedIn then
    ns.WhenLoggedIn(Start)
else
    local f = CreateFrame("Frame")
    f:RegisterEvent("PLAYER_LOGIN")
    f:SetScript("OnEvent", Start)
end
