local ADDON_NAME, ns = ...

local V2Bags = {}
ns.H3z0UI_BagsTile = V2Bags

local SEARCH_TAB_INDEX = 19
local SEARCH_TAB_NAME = ns.L["Bags"]

local function IsModern()
    local core = ns.Addon
    local p = core and core.db and core.db.profile
    local b = p and p.bags
    return not b or (b.version or "modern") == "modern"
end

local function ModernPage(index, id, name, providerPage, sections)
    return {
        id = id,
        name = name,
        featureId = "bags",
        renderOptions = { providerPage = providerPage },
        searchSections = sections,
        navRoutes = {},
        searchContext = {
            tabIndex = SEARCH_TAB_INDEX,
            tabName = SEARCH_TAB_NAME,
            subTabIndex = 1,
            subTabName = ns.L["Bags"],
            tileId = "bags",
            subPageIndex = index,
        },
    }
end

function V2Bags.Register(frame)
    local Opts = ns.H3z0UI_Options
    if not Opts or type(Opts.RegisterFeatureTile) ~= "function" then
        return
    end

    -- the Modern bags (the default) have their own tabs; the Legacy tabs show only with the Legacy version
    if IsModern() then
        Opts.RegisterFeatureTile(frame, {
            id = "bags",
            icon = "B",
            name = ns.L["Bags"],
            moduleFeatureId = "moduleAddon_H3z0UI_Bags",
            subPages = {
                ModernPage(1, "bags_general", ns.L["General"], "general", { ns.L["General"], "Modern Bags" }),
                ModernPage(2, "bags_layout", "Layout", "m_layout", { "Layout" }),
                ModernPage(3, "bags_sections", "Sections", "m_sections", { "Sections Shown", "Search" }),
                ModernPage(4, "bags_look", "Look", "m_look", { "Look" }),
            },
        })
        return
    end

    Opts.RegisterFeatureTile(frame, {
        id = "bags",
        icon = "B",
        name = ns.L["Bags"],
        moduleFeatureId = "moduleAddon_H3z0UI_Bags",
        preview = ns.H3z0UI_MockPreviews and ns.H3z0UI_MockPreviews.Bags,
        subPages = {
            {
                id = "bags_general",
                name = ns.L["General"],
                featureId = "bags",
                renderOptions = { providerPage = "general" },
                searchSections = { ns.L["General"], ns.L["Appearance"] },
                navRoutes = {
                    { tabIndex = SEARCH_TAB_INDEX, subTabIndex = 0 },
                    { tabIndex = SEARCH_TAB_INDEX, subTabIndex = 1 },
                },
                searchContext = {
                    tabIndex = SEARCH_TAB_INDEX,
                    tabName = SEARCH_TAB_NAME,
                    subTabIndex = 1,
                    subTabName = ns.L["Bags"],
                    tileId = "bags",
                    subPageIndex = 1,
                },
            },
            {
                id = "bags_corners",
                name = ns.L["Icon Corners"],
                featureId = "bags",
                renderOptions = { providerPage = "corners" },
                searchSections = { ns.L["Icon Corners"] },
                navRoutes = {

                },
                searchContext = {
                    tabIndex = SEARCH_TAB_INDEX,
                    tabName = SEARCH_TAB_NAME,
                    subTabIndex = 1,
                    subTabName = ns.L["Bags"],
                    tileId = "bags",
                    subPageIndex = 2,
                },
            },
            {
                id = "bags_behavior",
                name = ns.L["Behavior"],
                featureId = "bags",
                renderOptions = { providerPage = "behavior" },
                searchSections = { ns.L["Behavior"], ns.L["Auto-Open"] },
                navRoutes = {

                },
                searchContext = {
                    tabIndex = SEARCH_TAB_INDEX,
                    tabName = SEARCH_TAB_NAME,
                    subTabIndex = 1,
                    subTabName = ns.L["Bags"],
                    tileId = "bags",
                    subPageIndex = 3,
                },
            },
            {
                id = "bags_categories",
                name = ns.L["Categories"],
                featureId = "bags",
                renderOptions = { providerPage = "categories" },
                searchSections = { ns.L["Categories"], ns.L["Category Order"], ns.L["New Category"] },
                navRoutes = {

                },
                searchContext = {
                    tabIndex = SEARCH_TAB_INDEX,
                    tabName = SEARCH_TAB_NAME,
                    subTabIndex = 1,
                    subTabName = ns.L["Bags"],
                    tileId = "bags",
                    subPageIndex = 4,
                },
            },
            {
                id = "bags_junk",
                name = ns.L["Junk"],
                featureId = "bags",
                renderOptions = { providerPage = "junk" },
                searchSections = { ns.L["Junk"] },
                navRoutes = {

                },
                searchContext = {
                    tabIndex = SEARCH_TAB_INDEX,
                    tabName = SEARCH_TAB_NAME,
                    subTabIndex = 1,
                    subTabName = ns.L["Bags"],
                    tileId = "bags",
                    subPageIndex = 5,
                },
            },
            {
                id = "bags_currency",
                name = ns.L["Currency Bar"],
                featureId = "bags",
                renderOptions = { providerPage = "currency" },
                searchSections = { ns.L["Currency Bar"], ns.L["Currencies"] },
                navRoutes = {

                },
                searchContext = {
                    tabIndex = SEARCH_TAB_INDEX,
                    tabName = SEARCH_TAB_NAME,
                    subTabIndex = 1,
                    subTabName = ns.L["Bags"],
                    tileId = "bags",
                    subPageIndex = 6,
                },
            },
            {
                id = "bags_cache",
                name = ns.L["Cached Data"],
                featureId = "bags",
                renderOptions = { providerPage = "cache" },
                searchSections = { ns.L["Cached Data"] },
                navRoutes = {

                },
                searchContext = {
                    tabIndex = SEARCH_TAB_INDEX,
                    tabName = SEARCH_TAB_NAME,
                    subTabIndex = 1,
                    subTabName = ns.L["Bags"],
                    tileId = "bags",
                    subPageIndex = 7,
                },
            },
        },
    })
end
