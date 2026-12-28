-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Remotes = ReplicatedStorage.Remotes
local LocalPlayer = Players.LocalPlayer
local Dead = LocalPlayer:WaitForChild("Dead")
local sequence
local instance
local part

function onHuntDataReceived(arg1) -- line: 15
    -- upvalues: sequence (ref)

    sequence = arg1
end

function clearVisualisation() -- line: 20
    -- upvalues: instance (ref), part (ref)

    if instance then
        instance:Destroy()
        instance = nil
    end

    if part then
        part.Text = ""
        part.Visible = false
    end
end

function placeWaypointLabel(instance: userdata, Text: string) -- line: 34
    if not instance then
        print("Attempt to place message on undefined waypoint")

        return
    end

    local WaypointBillboard = instance:FindFirstChild("WaypointBillboard")

    if not WaypointBillboard then
        WaypointBillboard = script.WaypointBillboard:Clone()
        WaypointBillboard.Parent = instance
        WaypointBillboard.Adornee = instance
        WaypointBillboard.Enabled = true
    end

    local v1 = WaypointBillboard.Template:Clone()
    v1.Name = "Label"
    v1.Text = Text
    v1.Parent = WaypointBillboard
    v1.Visible = true
end

function visualise() -- line: 54
    -- upvalues: sequence (ref), instance (ref), part (ref)

    clearVisualisation()

    if not sequence then
        return
    end

    instance = Instance.new("Folder", workspace)
    instance.Name = "HuntDebugFolder"
    local instance_1
    local v2
    local count = 0
    print("Visualise", #sequence, "actions")
    local fn

    for key, val in sequence do
        local v3 = val[1]

        if v3 == "position" then
            local Waypoint_Part = Instance.new("Part", instance)
            Waypoint_Part.Name = "waypoint"
            Waypoint_Part.Size = Vector3.new(0.2, 0.2, 0.2)
            Waypoint_Part.Shape = Enum.PartType.Ball
            Waypoint_Part.Position = val[2]
            Waypoint_Part.Anchored = true
            Waypoint_Part.CanCollide = false
            Waypoint_Part.CanQuery = false
            Waypoint_Part.CanTouch = false
            Waypoint_Part.Transparency = 0.6
            Waypoint_Part.Material = Enum.Material.Neon
            Waypoint_Part.BrickColor = BrickColor.White()

            if v2 then
                Waypoint_Part.BrickColor = BrickColor.new("Neon orange")
            end

            local Attachment = Instance.new("Attachment", Waypoint_Part)
            local Attachment1 = instance_1 and instance_1:FindFirstChild("Attachment")

            if Attachment1 then
                local RodConstraint = Instance.new("RodConstraint", Waypoint_Part)
                RodConstraint.Color = Waypoint_Part.BrickColor
                RodConstraint.Thickness = 0.1
                RodConstraint.Length = (Waypoint_Part.Position - Attachment1.WorldPosition).Magnitude
                RodConstraint.Attachment0 = Attachment
                RodConstraint.Attachment1 = Attachment1
                RodConstraint.Visible = true
            end

            instance_1 = Waypoint_Part
            count += 1

            if fn then
                fn(Waypoint_Part)
                fn = nil
            end

            task.wait(0.05)
        end

        if v3 == "newTarget" then
            v2 = val[2]

            fn = function(_) -- line: 118
                -- upvalues: instance_1 (ref), count (ref), v2 (ref)

                placeWaypointLabel(instance_1, `[{count}s] Target {v2}`)
            end
        end

        if v3 == "lostTarget" then
            v2 = nil

            fn = function(_) -- line: 125
                -- upvalues: instance_1 (ref), count (ref)

                placeWaypointLabel(instance_1, `[{count}s] Lost target`)
            end
        end

        if v3 == "stun" then
            fn = function(_) -- line: 131
                -- upvalues: instance_1 (ref), count (ref)

                placeWaypointLabel(instance_1, `[{count}s] Stun`)
            end
        end

        if part then
            part.Text = `Visualising {key}/{#sequence}`
            part.Visible = true
        end
    end
end

function onDeadChanged() -- line: 145
    -- upvalues: Dead (copy), sequence (ref), LocalPlayer (copy), instance (ref), part (ref)

    if not Dead.Value then
        clearVisualisation()

        return
    end

    if not sequence then
        return
    end

    local TestGui_ScreenGui = Instance.new("ScreenGui", LocalPlayer.PlayerGui)
    TestGui_ScreenGui.Name = "TestGui"
    TestGui_ScreenGui.IgnoreGuiInset = true
    TestGui_ScreenGui.ResetOnSpawn = true
    local v4 = script.QATester:Clone()
    v4.Parent = TestGui_ScreenGui
    v4.Visible = true
    v4.Activated:Connect(function() -- line: 160
        -- upvalues: instance (ref)

        if instance then
            clearVisualisation()
        else
            visualise()
        end
    end)
    part = Instance.new("TextLabel", v4)
    part.Size = UDim2.new(1, 0, 0.8, 0)
    part.Position = UDim2.new(0, 0, 1, 0)
    part.TextScaled = true
    part.BackgroundTransparency = 1
    part.Text = ""
    part.TextColor3 = Color3.new(1, 1, 1)
    part.Font = Enum.Font.SourceSans
end

LocalPlayer.CharacterAdded:Connect(onDeadChanged)
Remotes.QA_SendHuntDebug.OnClientEvent:Connect(onHuntDataReceived)
Dead.Changed:Connect(onDeadChanged)
