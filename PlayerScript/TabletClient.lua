-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Data = require(script.Data)
local Theme = require(script.Theme)
local State = require(script.State)
local MediaData = require(script.MediaData)
local Shell = require(script.Shell)
State.Start()
MediaData.Start()
MediaData.Added.Event:Connect(function(arguments: string) -- line: 24
    -- upvalues: State (copy)

    State.AddBadge(arguments)
end)
local v1 = false
task.spawn(function() -- line: 30
    -- upvalues: Data (copy), Theme (copy), Shell (copy), v1 (ref), State (copy), MediaData (copy), ReplicatedStorage (copy)

    Data.Load()
    Theme.Refresh()
    Shell.Build()
    Shell.BindHost()
    Shell.WatchViewport()
    v1 = true
    Theme.Changed.Event:Connect(function() -- line: 38
        -- upvalues: Shell (copy)

        Shell.Build()
    end)
    local v2 = false

    local function queueRender() -- line: 43
        -- upvalues: v2 (ref), Shell (copy)

        if v2 then
            return
        end

        v2 = true
        task.defer(function() -- line: 48
            -- upvalues: v2 (ref), Shell (copy)

            v2 = false
            Shell.Render()
        end)
    end

    State.Changed.Event:Connect(queueRender)
    MediaData.Changed.Event:Connect(function() -- line: 54
        -- upvalues: Shell (copy), v2 (ref)

        if Shell.CurrentApp() == "media" then
            if v2 then
                return
            end

            v2 = true
            task.defer(function() -- line: 48
                -- upvalues: v2 (ref), Shell (copy)

                v2 = false
                Shell.Render()
            end)
        end
    end)
    local CaseFile = ReplicatedStorage:WaitForChild("CaseFile", 60)

    if CaseFile then
        CaseFile.AttributeChanged:Connect(queueRender)
    end

    while true do
        Shell.Tick()
        task.wait(1)
    end
end)
UserInputService.InputBegan:Connect(
    function(input: InputObject, gameProcessedEvent: boolean) -- line: 71
        -- upvalues: v1 (ref), LocalPlayer (copy), Shell (copy)

        if not v1 then
            return
        end

        if
            (input.KeyCode == Enum.KeyCode.J or input.KeyCode == Enum.KeyCode.ButtonL2)
            and not gameProcessedEvent
        then
            local Rewards = LocalPlayer.PlayerGui:FindFirstChild("Rewards")

            if Rewards and Rewards:IsA("ScreenGui") and Rewards.Enabled and _G.ended then
                return
            end

            Shell.Toggle()
        elseif
            Shell.IsOpen
            and (input.KeyCode == Enum.KeyCode.ButtonB or input.KeyCode == Enum.KeyCode.Escape)
        then
            Shell.Back()
        elseif Shell.IsOpen and input.KeyCode == Enum.KeyCode.ButtonX then
            Shell.SecondaryAction()
        end
    end
)
LocalPlayer.CharacterRemoving:Connect(function() -- line: 90
    -- upvalues: Shell (copy)

    if Shell.IsOpen then
        Shell.Close()
    end
end)
