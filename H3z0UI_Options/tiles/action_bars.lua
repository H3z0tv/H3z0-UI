local ADDON_NAME, ns = ...

local V2 = {}
ns.H3z0UI_ActionBarsTile = V2

local function IsModern()
    local core = ns.Addon
    local p = core and core.db and core.db.profile
    local ab = p and p.actionBars
    return ab ~= nil and ab.version == "modern"   -- (Modern is a beta: Legacy is the default)
end

local function Page(id, name, featureId)
    return { id = id, name = name, featureId = featureId }
end

function V2.Register(frame)
    local Opts = ns.H3z0UI_Options
    if not Opts or type(Opts.RegisterFeatureTile) ~= "function" then
        return
    end

    -- the Modern bars (the default) have their own tabs; the Legacy tabs show only with the Legacy version
    if IsModern() then
        Opts.RegisterFeatureTile(frame, {
            id = "action_bars",
            icon = "A",
            name = ns.L["Action Bars"],
            moduleFeatureId = "moduleAddon_H3z0UI_ActionBars",
            subPages = {
                Page("modernGeneral", ns.L["General"], "actionBarsModernGeneral"),
                Page("modernLook", "Look", "actionBarsModernLook"),
                Page("modernColours", "Colours", "actionBarsModernColours"),
                Page("modernText", "Text", "actionBarsModernText"),
                Page("modernVisibility", "Visibility", "actionBarsModernVisibility"),
                Page("modernLayout", "Layout", "actionBarsModernLayout"),
                Page("totemBar", ns.L["Totem Bar"], "actionBarsTotemBar"),
                Page("raidMarkers", ns.L["Raid Markers"], "actionBarsRaidMarkersBar"),
            },
        })
        return
    end

    Opts.RegisterFeatureTile(frame, {
        id = "action_bars",
        icon = "A",
        name = ns.L["Action Bars"],
        moduleFeatureId = "moduleAddon_H3z0UI_ActionBars",
        primaryCTA = { label = ns.L["Edit in Layout Mode"], moverKey = "bar1" },
        preview = {
            height = 110,
            build = function(pv)
                if ns.H3z0UI_ActionBarsOptions and ns.H3z0UI_ActionBarsOptions.BuildActionBarsPreview then
                    ns.H3z0UI_ActionBarsOptions.BuildActionBarsPreview(pv)
                end
            end,
        },
        subPages = {
            {
                id = "general",
                name = ns.L["General"],
                featureId = "actionBarsGeneral",
                navRoutes = { { tabIndex = 8, subTabIndex = 0 } },
                searchContext = {
                    tabIndex = 8,
                    tabName = ns.L["Action Bars"],
                    subTabIndex = 0,
                    subTabName = ns.L["General"],
                },
            },
            {
                id = "mouseoverHide",
                name = "Mouseover Hide",
                featureId = "barHidingPage",
                searchContext = {
                    tabIndex = 8,
                    tabName = ns.L["Action Bars"],
                    subTabIndex = 2,
                    subTabName = "Mouseover Hide",
                },
            },
            {
                id = "perBar",
                name = ns.L["Per-Bar"],
                featureId = "actionBarsPerBar",
                navRoutes = { { tabIndex = 8, subTabIndex = 3 } },
                searchContext = {
                    tabIndex = 8,
                    tabName = ns.L["Action Bars"],
                    subTabIndex = 3,
                    subTabName = ns.L["Per-Bar"],
                },
            },
            {
                id = "totemBar",
                name = ns.L["Totem Bar"],
                featureId = "actionBarsTotemBar",
                navRoutes = { { tabIndex = 8, subTabIndex = 5 } },
                searchContext = {
                    tabIndex = 8,
                    tabName = ns.L["Action Bars"],
                    subTabIndex = 5,
                    subTabName = ns.L["Totem Bar"],
                },
            },
            {
                id = "raidMarkers",
                name = ns.L["Raid Markers"],
                featureId = "actionBarsRaidMarkersBar",
                navRoutes = { { tabIndex = 8, subTabIndex = 6 } },
                searchContext = {
                    tabIndex = 8,
                    tabName = ns.L["Action Bars"],
                    subTabIndex = 6,
                    subTabName = ns.L["Raid Markers"],
                },
            },
            {
                id = "bagBar",
                name = ns.L["Bag Bar"],
                featureId = "actionBarsBagBar",
                navRoutes = { { tabIndex = 8, subTabIndex = 7 } },
                searchContext = {
                    tabIndex = 8,
                    tabName = ns.L["Action Bars"],
                    subTabIndex = 7,
                    subTabName = ns.L["Bag Bar"],
                },
            },
            {
                id = "extraZone",
                name = ns.L["Extra & Zone"],
                featureId = "actionBarsExtraZone",
                navRoutes = { { tabIndex = 8, subTabIndex = 8 } },
                searchContext = {
                    tabIndex = 8,
                    tabName = ns.L["Action Bars"],
                    subTabIndex = 8,
                    subTabName = ns.L["Extra & Zone"],
                },
            },
            {
                id = "buffDebuff",
                name = ns.L["Buff/Debuff Frames"],
                featureId = "actionBarsBuffDebuffPage",
                navRoutes = { { tabIndex = 8, subTabIndex = 4 } },
                searchContext = {
                    tabIndex = 8,
                    tabName = ns.L["Action Bars"],
                    subTabIndex = 4,
                    subTabName = ns.L["Buff/Debuff Frames"],
                },
            },
            { id = "version", name = "Version", featureId = "actionBarsVersion" },
        },
    })
end
