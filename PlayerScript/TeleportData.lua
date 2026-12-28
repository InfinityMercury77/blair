-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local TeleportService = game:GetService("TeleportService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local localPlayerTeleportData = TeleportService:GetLocalPlayerTeleportData()
local Settings

if not RunService:IsStudio() then
    if
        typeof(localPlayerTeleportData) == "table"
        and typeof(localPlayerTeleportData.Settings) == "table"
    then
        Settings = localPlayerTeleportData.Settings
    end
else
    Settings = {
        Graphics = "High",
        ShowPickupSelection = true,
        TextSpiritBox = true,
        TextSpiritBoard = true,
        ToolAnimations = true,
        ToggleSprint = false,
        ShowTarotResults = true,
        HolidayTarotArt = true
    }
end

local function PublishSettings(Settings: {[any]: any}) -- line: 30
    -- upvalues: ReplicatedStorage (copy)

    if typeof(_G.Settings) ~= "table" then
        _G.Settings = Settings

        return
    end

    local LiveSettings = require(
        ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
    )
    local SettingsDefinitions = require(
        ReplicatedStorage:WaitForChild("SharedData"):WaitForChild("SettingsDefinitions")
    )

    for key, val in Settings do
        local v1 = SettingsDefinitions.ById[key]

        if v1 then
            if v1.Aliases and typeof(val) == "string" and v1.Aliases[val] then
                val = v1.Aliases[val]
            end

            LiveSettings:Preview(key, val)
        else
            _G.Settings[key] = val
        end
    end
end

if Settings then
    PublishSettings(Settings)
end

if
    ReplicatedStorage.ReplicatedValues:WaitForChild("GotTeleportData").Value == false
    or localPlayerTeleportData and localPlayerTeleportData.AdminMode
then
    ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("TeleportData"):FireServer(
        localPlayerTeleportData
    )
end

if not Settings then
    local GetPlayerSettings = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild(
        "GetPlayerSettings",
        30
    )
    local v2

    if GetPlayerSettings then
        local Success, Result = pcall(function() -- line: 65
            -- upvalues: GetPlayerSettings (copy)

            return GetPlayerSettings:InvokeServer()
        end)

        if Success and typeof(Result) == "table" then
            v2 = Result
        end
    end

    if v2 then
        PublishSettings(v2)
    else
        warn("[TeleportData] No saved settings reached this match; using the defaults")

        if typeof(_G.Settings) ~= "table" then
            _G.Settings = {}
        end
    end
end
