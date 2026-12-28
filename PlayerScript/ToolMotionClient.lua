-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ToolMotion = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("ToolMotion")
)
ReplicatedStorage = {}

local function release(u1: userdata) -- line: 25
    -- upvalues: ReplicatedStorage (copy)

    local v1 = ReplicatedStorage[u1]

    if not v1 then
        return
    end

    ReplicatedStorage[u1] = nil

    if v1.Grip and v1.BaseC0 and v1.Grip.Parent then
        v1.Grip.C0 = v1.BaseC0
    end
end

local function track(instance: userdata, Character: userdata) -- line: 36
    -- upvalues: ReplicatedStorage (copy), ToolMotion (copy)

    if not instance:IsA("Tool") or ReplicatedStorage[instance] then
        return
    end

    local v2 = ToolMotion.Hanging[instance.Name]

    if not v2 then
        return
    end

    ReplicatedStorage[instance] = { Character = Character, Pendulum = ToolMotion.newPendulum(v2) }
end

local lookup = {}

local function watchPresses(instance: userdata, instance_1: userdata) -- line: 54
    -- upvalues: lookup (copy), ToolMotion (copy)

    if not instance:IsA("Tool") or lookup[instance] then
        return
    end

    lookup[instance] = instance:GetAttributeChangedSignal("ButtonPress"):Connect(
        function() -- line: 58
            -- upvalues: instance (copy), instance_1 (copy), ToolMotion (copy)

            if instance.Parent ~= instance_1 then
                return
            end

            local CurrentCamera = workspace.CurrentCamera
            local HumanoidRootPart = instance_1:FindFirstChild("HumanoidRootPart")

            if
                CurrentCamera
                and HumanoidRootPart
                and (HumanoidRootPart.Position - CurrentCamera.CFrame.Position).Magnitude > 160
            then
                return
            end

            ToolMotion.playPress(instance_1)
        end
    )
end

local function unwatchPresses(u2: userdata) -- line: 71
    -- upvalues: lookup (copy)

    local connection = lookup[u2]

    if connection then
        connection:Disconnect()
        lookup[u2] = nil
    end
end

local function watchCharacter(instance: userdata) -- line: 79
    -- upvalues: track (copy), watchPresses (copy), ReplicatedStorage (copy), lookup (copy), release (copy), unwatchPresses (copy)

    for _, child in instance:GetChildren() do
        track(child, instance)
        watchPresses(child, instance)
    end

    instance.ChildAdded:Connect(function(child: Instance) -- line: 84
        -- upvalues: track (copy), instance (copy), watchPresses (copy)

        track(child, instance)
        watchPresses(child, instance)
    end)
    instance.ChildRemoved:Connect(function(child: Instance) -- line: 88
        -- upvalues: ReplicatedStorage (copy), lookup (copy), release (copy), unwatchPresses (copy)

        if child:IsA("Tool") then
            release(child)
            unwatchPresses(child)
        end
    end)
end

local function watchPlayer(player: userdata) -- line: 96
    -- upvalues: watchCharacter (copy)

    if player.Character then
        watchCharacter(player.Character)
    end

    player.CharacterAdded:Connect(watchCharacter)
end

for _, player in Players:GetPlayers() do
    watchPlayer(player)
end

Players.PlayerAdded:Connect(watchPlayer)
RunService.RenderStepped:Connect(function(deltaTime: number) -- line: 108
    -- upvalues: ReplicatedStorage (copy), ToolMotion (copy)

    if next(ReplicatedStorage) == nil then
        return
    end

    local CurrentCamera = workspace.CurrentCamera
    local conditional = CurrentCamera and CurrentCamera.CFrame.Position

    for key, val in ReplicatedStorage do
        if key.Parent ~= val.Character then
            local v3 = ReplicatedStorage[key]

            if v3 then
                ReplicatedStorage[key] = nil

                if v3.Grip and v3.BaseC0 and v3.Grip.Parent then
                    v3.Grip.C0 = v3.BaseC0
                end
            end
        else
            local Grip, part = ToolMotion.getGrip(val.Character)
            local Handle = key:FindFirstChild("Handle")

            if Grip and part and Handle then
                if Grip.Part1 ~= Handle then
                    val.Grip = nil
                else
                    if val.Grip ~= Grip then
                        val.Grip = Grip
                        val.BaseC0 = Grip.C0
                        val.Pendulum:Reset()
                    end

                    local BaseC0 = val.BaseC0
                    local Position = (part.CFrame * BaseC0).Position

                    if conditional and (Position - conditional).Magnitude > 160 then
                        val.Pendulum:Reset()
                    else
                        local difference = ToolMotion.restHandleCFrame(Grip, BaseC0, part).Position - Position
                        local Magnitude = difference.Magnitude

                        if not (Magnitude < 0.2) then
                            local v4 = val.Pendulum:Step(
                                deltaTime,
                                Position,
                                difference / Magnitude,
                                Magnitude
                            )
                            ToolMotion.applyGripRotation(Grip, BaseC0, part, v4)
                        end
                    end
                end
            else
                val.Grip = nil
            end
        end
    end
end)
