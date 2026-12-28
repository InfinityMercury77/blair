-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LiveSettings = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
)
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
Players = { Small = 0.85, Normal = 1, Large = 1.2 }
local dictionary = {
    ToolBarGui = { { "Main", "BottomHolder" } },
    KeybindHints = { { "Container" } },
    Objectives = { { "Container" }, { "PerfectGameContainer" }, { "QuestsTrackerFrame" } },
    Notification = { { "FeedbackFrame" } },
    ControlHints = { { "ControlsFrame" } },
    PlayerEffects = { { "Container" } },
    Stamina = { { "BarRoot" } }
}
local Scale = 1

local function applyTo(Parent: userdata) -- line: 28
    -- upvalues: Scale (ref)

    local UIScale = Parent:FindFirstChildOfClass("UIScale")

    if UIScale and UIScale.Name ~= "SettingsHudScale" then
        return
    end

    if not UIScale then
        if Scale == 1 then
            return
        end

        UIScale = Instance.new("UIScale")
        UIScale.Name = "SettingsHudScale"
        UIScale.Parent = Parent
    end

    UIScale.Scale = Scale
end

local function applyGui(instance: userdata) -- line: 44
    -- upvalues: dictionary (copy), Scale (ref)

    local v1 = dictionary[instance.Name]

    if not v1 or not instance:IsA("ScreenGui") then
        return
    end

    for _, val in v1 do
        task.spawn(function() -- line: 50
            -- upvalues: instance (copy), val (copy), Scale (ref)

            local instance_1 = instance

            for _, val in val do
                instance_1 = instance_1 and instance_1:WaitForChild(val, 10)
            end

            if instance_1 and instance_1:IsA("GuiObject") then
                local UIScale = instance_1:FindFirstChildOfClass("UIScale")

                if UIScale and UIScale.Name ~= "SettingsHudScale" then
                    return
                end

                if not UIScale then
                    if Scale == 1 then
                        return
                    end

                    UIScale = Instance.new("UIScale")
                    UIScale.Name = "SettingsHudScale"
                    UIScale.Parent = instance_1
                end

                UIScale.Scale = Scale
            end
        end)
    end
end

local function applyAll() -- line: 62
    -- upvalues: dictionary (copy), PlayerGui (copy), applyGui (copy)

    for key in dictionary do
        local firstChild = PlayerGui:FindFirstChild(key)

        if firstChild then
            applyGui(firstChild)
        end
    end
end

PlayerGui.ChildAdded:Connect(applyGui)
LiveSettings:Observe("HudScale", function(arg1) -- line: 72
    -- upvalues: Scale (ref), Players (copy), applyAll (copy)

    Scale = Players[arg1] or 1
    applyAll()
end)
