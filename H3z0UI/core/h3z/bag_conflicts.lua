local ADDON_NAME, ns = ...

---------------------------------------------------------------------------
-- Other bag addons (Baganator, Bagnon, AdiBags, ...)
-- While H3z0 UI Bags is on, other bag addons are turned off (after a reload)
-- so only one set of bags opens. Turning H3z0 UI Bags off turns the ones it
-- switched off back on. Which ones were switched off is kept in
-- H3z0UIDB.global.h3zBagsTurnedOff.
---------------------------------------------------------------------------

local OTHER_BAGS = {
    "Baganator", "Bagnon", "AdiBags", "ArkInventory", "BetterBags", "Combuctor",
    "Inventorian", "Sorted", "OneBag3", "OneBank3", "LiteBag", "BaudBag", "Bagshui",
    "cargBags_Nivaya", "DJBags",
}

local function Api(name)
    return (C_AddOns and C_AddOns[name]) or _G[name]
end

local function Exists(name)
    local fn = Api("DoesAddOnExist")
    if fn then return fn(name) == true end
    local info = Api("GetAddOnInfo")
    return info and info(name) ~= nil or false
end

local function IsOn(name)
    local fn = Api("GetAddOnEnableState")
    if not fn then return false end
    local ok, state = pcall(fn, name, UnitName and UnitName("player"))
    if not ok then ok, state = pcall(fn, name) end
    return ok and (tonumber(state) or 0) > 0
end

local function IsLoaded(name)
    local fn = Api("IsAddOnLoaded")
    return fn and fn(name) == true or false
end

local function H3zBagsOn()
    local core = ns.Addon
    local p = core and core.db and core.db.profile
    if p and p.bags and p.bags.enabled == false then return false end
    return IsOn("H3z0UI_Bags")
end

local function Record()
    local core = ns.Addon
    local g = core and core.db and core.db.global
    if not g then return nil end
    if type(g.h3zBagsTurnedOff) ~= "table" then g.h3zBagsTurnedOff = {} end
    return g.h3zBagsTurnedOff
end

-- H3z0 UI's own popup (never Blizzard's StaticPopup: writing to it from an
-- addon makes Blizzard's own popups blocked, e.g. "RemoveListing()")
local POPUP = {
    text = "%s",
    button1 = "Reload now",
    button2 = "Later",
    OnAccept = function() H3z0UI_ReloadUI() end,
}

local function Ask(text)
    if ns.ShowPopup then ns.ShowPopup(POPUP, text) end
end

local function Global()
    local core = ns.Addon
    return core and core.db and core.db.global
end

local function TurnOthersOff(rec, list)
    local disable = Api("DisableAddOn")
    local loadedNow = {}
    for _, name in ipairs(list) do
        if disable then
            pcall(disable, name)
            rec[name] = true
            if IsLoaded(name) then loadedNow[#loadedNow + 1] = name end
        end
    end
    return loadedNow
end

local function Reload()
    if H3z0UI_ReloadUI then H3z0UI_ReloadUI() elseif ReloadUI then ReloadUI() end
end

-- Another bag addon is on next to H3z0 UI Bags: ask once which one to use (nothing is changed until you pick).
local function AskWhich(found)
    local other = table.concat(found, ", ")
    local otherButton = #found == 1 and found[1] or "The other"
    local popup = {
        text = "%s",
        button1 = "H3z0 UI Bags",
        button2 = otherButton,
        OnAccept = function()
            local g, rec = Global(), Record()
            if g then g.h3zBagsChoice = "h3z" end
            if rec then TurnOthersOff(rec, found) end
            Reload()
        end,
        OnCancel = function()
            local g = Global()
            if g then g.h3zBagsChoice = "other" end
            local core = ns.Addon
            local p = core and core.db and core.db.profile
            if p then p.bags = type(p.bags) == "table" and p.bags or {}; p.bags.enabled = false end
            Reload()
        end,
    }
    if ns.ShowPopup then
        ns.ShowPopup(popup, "Another bag addon is on: " .. other .. ".\n\nTwo sets of bags would open at once. Which bags do you want to use?\n\n"
            .. "H3z0 UI Bags turns " .. (#found > 1 and "them" or "it") .. " off. " .. otherButton .. " turns H3z0 UI Bags off (Bags > General turns it back on).\n\nThe game reloads after you pick.")
    end
end

local function Check()
    local rec = Record()
    if not rec then return end
    local enable = Api("EnableAddOn")

    if H3zBagsOn() then
        local found = {}
        for _, name in ipairs(OTHER_BAGS) do
            if Exists(name) and IsOn(name) then found[#found + 1] = name end
        end
        if #found == 0 then return end
        local g = Global()
        if g and g.h3zBagsChoice == "h3z" then
            -- picked before: the other bags stay off (a newly installed one too)
            local loadedNow = TurnOthersOff(rec, found)
            if #loadedNow > 0 then
                Ask("H3z0 UI Bags is on, so " .. table.concat(loadedNow, ", ")
                    .. (#loadedNow > 1 and " are" or " is") .. " turned off and only H3z0 UI Bags will open.\n\nIt comes back when you turn H3z0 UI Bags off.\n\nReload now?")
            end
        else
            AskWhich(found)
        end
    else
        local back = {}
        for name in pairs(rec) do
            if Exists(name) and enable then
                pcall(enable, name)
                back[#back + 1] = name
            end
            rec[name] = nil
        end
        if #back > 0 then
            table.sort(back)
            Ask("H3z0 UI Bags is off, so " .. table.concat(back, ", ")
                .. (#back > 1 and " are" or " is") .. " turned back on.\n\nReload now to use it?")
        end
    end
end
-- which other bag addons are on right now (the Bags page shows them)
local function Found()
    local out = {}
    for _, name in ipairs(OTHER_BAGS) do if Exists(name) and (IsOn(name) or IsLoaded(name)) then out[#out + 1] = name end end
    return out
end
ns.H3z0BagConflicts = { Check = Check, List = OTHER_BAGS, Found = Found }
_G.H3z0UI_BagConflicts = ns.H3z0BagConflicts

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function(self)
    self:UnregisterAllEvents()
    C_Timer.After(4, function() pcall(Check) end)
end)
