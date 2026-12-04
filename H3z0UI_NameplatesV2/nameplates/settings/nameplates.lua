local ADDON_NAME, ns = ...

local Settings = ns.Settings
local SurfaceFeatures = Settings and Settings.SurfaceFeatures
if not SurfaceFeatures or type(SurfaceFeatures.Register) ~= "function" then
    return
end

local function GetSurface()
    return ns.H3z0UI_NameplatesSettingsSurface
end

local function GetModel()
    return ns.H3z0UI_NameplatesSettingsModel
end

SurfaceFeatures:Register({
    id = "nameplatesPage",
    category = "frames",
    previewHeight = 360,
    nav = {
        tileId = "h3z_nameplates",
        subPageIndex = 2,
    },
    surface = GetSurface,
    model = GetModel,
})
