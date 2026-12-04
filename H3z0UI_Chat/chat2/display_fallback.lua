local ADDON_NAME, ns = ...

local I = assert(ns.H3z0UI.Chat and ns.H3z0UI.Chat._internals,
    "H3z0 UI Chat: display_fallback.lua loaded before chat.lua. Check H3z0UI_Chat.toc — chat.lua must precede display_fallback.lua.")

ns.H3z0UI.Chat.DisplayFallback = ns.H3z0UI.Chat.DisplayFallback or {}
local Fallback = ns.H3z0UI.Chat.DisplayFallback

local lastAppliedCustom

function Fallback.Apply()
    local Capture = ns.H3z0UI.Chat.MessageCapture
    local Display = ns.H3z0UI.Chat.DisplayLayer
    local TabManager = ns.H3z0UI.Chat.TabManager
    if not (Capture and Display) then return end

    local settings = I.GetSettings and I.GetSettings()
    local enabled = I.IsChatEnabled and I.IsChatEnabled(settings)
    local active = enabled and true or false
    local entering = active and lastAppliedCustom ~= true
    lastAppliedCustom = active

    if active then
        local StoreMod = ns.H3z0UI.Chat.MessageStore
        local shouldBackfill = entering and StoreMod and StoreMod.Size and StoreMod.Size() == 0
        local History = ns.H3z0UI.Chat.History
        if History and History.Initialize then History.Initialize() end
        Capture.Setup()
        Display.EnsureCreated()
        Display.Refresh()
        Display.Show()
        if entering then
            if shouldBackfill and Capture.BackfillFromDefaultFrame then
                Capture.BackfillFromDefaultFrame()
            end
            if TabManager and TabManager.ReapplyAll then
                TabManager.ReapplyAll()
            end
        end
        local TabUI = ns.H3z0UI.Chat.TabUI
        if TabUI and TabUI.EnsureAttached then
            TabUI.EnsureAttached()
        end
        local Scrollbar = ns.H3z0UI.Chat.Scrollbar
        if Scrollbar and Scrollbar.EnsureAttached then
            Scrollbar.EnsureAttached()
        end
        local Copy = ns.H3z0UI.Chat.Copy
        if Copy and Copy.EnsureCustomCopyButton then
            Copy.EnsureCustomCopyButton()
        end
        local EditBox = ns.H3z0UI.Chat.EditBoxBasics
        if EditBox and EditBox.StyleEditBox then
            EditBox.StyleEditBox(_G.ChatFrame1)
        end
    else
        Capture.Teardown()
        if Display.IsCreated and Display.IsCreated() then
            Display.Hide()
        end
        local EditBox = ns.H3z0UI.Chat.EditBoxBasics
        if EditBox and EditBox.RemoveEditBoxStyle then
            EditBox.RemoveEditBoxStyle(_G.ChatFrame1)
        end
    end
    local Suppress = ns.H3z0UI.Chat.BlizzardSuppress
    if Suppress and Suppress.Apply then
        Suppress.Apply()
    end
    local ButtonBar = ns.H3z0UI.Chat.ButtonBar
    if ButtonBar and ButtonBar.Reapply then
        ButtonBar.Reapply()
    end
end

if ns.Registry then
    ns.Registry:Register("chatCustomDisplaySkin", {
        refresh = function()
            local settings = I.GetSettings and I.GetSettings()
            if not (I.IsChatEnabled and I.IsChatEnabled(settings)) then return end
            local Display = ns.H3z0UI.Chat.DisplayLayer
            if not (Display and Display.IsCreated and Display.IsCreated()) then return end
            if Display.RefreshAppearance then Display.RefreshAppearance() end
            local TabUI = ns.H3z0UI.Chat.TabUI
            if TabUI and TabUI.Rebuild then TabUI.Rebuild() end
            local Scrollbar = ns.H3z0UI.Chat.Scrollbar
            if Scrollbar and Scrollbar.Restyle then Scrollbar.Restyle() end
        end,
        priority = 50,
        group = "skinning",
        importCategories = { "skinning", "theme" },
    })
end
