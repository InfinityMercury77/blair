-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Pose = require(script.Pose)
local Camera = require(script.Camera)
local Visibility = require(script.Visibility)
local LocalPlayer = Players.LocalPlayer
local v1 = true
local denominator = 15
local lookup = {}
local remoteEvent
local subtrahend = 0
local subtrahend_1 = 0
local v2 = true

local function readAttributes() -- line: 24
    -- upvalues: v1 (ref), denominator (ref)

    do
        local Enabled = script:GetAttribute("Enabled")
        v1 = typeof(Enabled) ~= "boolean" or Enabled
    end
    local SendRate = script:GetAttribute("SendRate")
    denominator = if typeof(SendRate) == "number" and SendRate > 0 then SendRate else 15
end

readAttributes()
script.AttributeChanged:Connect(readAttributes)

local function cutsceneBlocked() -- line: 34
    return _G.IntroCutscene == true or _G.StormCutscene == true or _G.ViewingEndStage == true
end

local function isDead(instance: userdata, humanoid: userdata) -- line: 38
    if humanoid.Health <= 0 then
        return true
    end

    local Dead = instance:FindFirstChild("Dead")

    return Dead ~= nil and Dead:IsA("BoolValue") and Dead.Value == true
end

local function track(player: userdata) -- line: 46
    -- upvalues: Pose (copy), lookup (copy)

    local function onCharacter(u1: userdata) -- line: 47
        -- upvalues: Pose (copy), lookup (copy), player (copy)

        task.spawn(function() -- line: 48
            -- upvalues: Pose (copy), u1 (copy), lookup (copy), player (copy)

            local rig = Pose.attach(u1)

            if rig and u1.Parent then
                lookup[u1] = { player = player, rig = rig }
            end
        end)
    end

    player.CharacterAdded:Connect(onCharacter)

    if player.Character then
        onCharacter(player.Character)
    end

    player.CharacterRemoving:Connect(function(character: Model) -- line: 63
        -- upvalues: lookup (copy)

        lookup[character] = nil
    end)
end

for _, player in Players:GetPlayers() do
    track(player)
end

Players.PlayerAdded:Connect(track)
task.spawn(function() -- line: 73
    -- upvalues: ReplicatedStorage (copy), remoteEvent (ref)

    local LookPitch = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("LookPitch")

    if LookPitch:IsA("RemoteEvent") then
        remoteEvent = LookPitch
    end
end)
Visibility.start(LocalPlayer)

local function sendPitch(n1: number) -- line: 83
    -- upvalues: remoteEvent (ref), subtrahend (ref), denominator (ref), subtrahend_1 (ref)

    if not remoteEvent then
        return
    end

    local clockTime = os.clock()

    if
        clockTime - subtrahend < 1 / denominator
        or math.abs(n1 - subtrahend_1) < 0.5 and (n1 ~= 0 or subtrahend_1 == 0)
    then
        return
    end

    subtrahend = clockTime
    subtrahend_1 = n1
    remoteEvent:FireServer(n1)
end

RunService.PreSimulation:Connect(function(deltaTimeSim: number) -- line: 99
    -- upvalues: Camera (copy), lookup (copy), LocalPlayer (copy), v1 (ref), Pose (copy), sendPitch (copy), isDead (copy), cutsceneBlocked (copy)

    local v3, v4 = Camera.sway(deltaTimeSim)
    local CurrentCamera = workspace.CurrentCamera
    local list

    for key, val in lookup do
        if not key.Parent then
            list = list or {}
            table.insert(list, key)
        else
            local Player = val.player
            local Rig = val.rig

            if not Rig.humanoid.Parent or not Rig.root.Parent then
                list = list or {}
                table.insert(list, key)
            else
                local matches = Player == LocalPlayer
                local negated = not isDead(Player, Rig.humanoid)
                local conditional = matches and cutsceneBlocked()
                local conditional_1 = matches and _G.ViewingCameras == true

                if conditional_1 then
                    if val.heldPitch == nil then
                        val.heldPitch = Rig.pitch
                    end
                elseif matches then
                    val.heldPitch = nil
                end

                local v5 = 0

                if v1 and negated and not conditional then
                    if conditional_1 and val.heldPitch ~= nil then
                        v5 = val.heldPitch
                    elseif matches and CurrentCamera and Rig.root.Parent then
                        v5 = Pose.viewPitchDegrees(Rig.root, CurrentCamera)
                    elseif not matches then
                        local LookPitch = Player:GetAttribute("LookPitch")

                        if typeof(LookPitch) == "number" then
                            v5 = LookPitch
                        end
                    end
                end

                local v6 = key:FindFirstChildWhichIsA("Tool") ~= nil

                if
                    v6
                    and not matches
                    and LocalPlayer:GetAttribute("ViewmodelExperiment") == true
                    and Player:GetAttribute("ViewmodelExperiment") == true
                then
                    v6 = false
                end

                local conditional_2 = matches and v1 and negated and not conditional and not conditional_1
                local v7 = Pose.step(
                    Rig,
                    v5,
                    deltaTimeSim,
                    v6,
                    if conditional_2 then v3 else 0,
                    if conditional_2 then v4 else 0,
                    if matches and v6 and negated and not conditional and not conditional_1 and CurrentCamera then CurrentCamera else nil
                )

                if matches then
                    sendPitch(if v1 and negated and not conditional then v7 else 0)
                end
            end
        end
    end

    if list then
        for _, val in list do
            lookup[val] = nil
        end
    end
end)
RunService:BindToRenderStep(
    "PlayerCharacter_Camera",
    Enum.RenderPriority.Camera.Value + 5,
    function(arg1) -- line: 181
        -- upvalues: v1 (ref), Camera (copy)

        if not v1 then
            return
        end

        Camera.apply(arg1)
    end
)

local function cleanup() -- line: 188
    -- upvalues: v2 (ref), RunService (copy)

    if not v2 then
        return
    end

    v2 = false
    RunService:UnbindFromRenderStep("PlayerCharacter_Camera")
end

script.Destroying:Connect(cleanup)
script.AncestryChanged:Connect(function() -- line: 197
    -- upvalues: v2 (ref), RunService (copy)

    if not script:IsDescendantOf(game) then
        if not v2 then
            return
        end

        v2 = false
        RunService:UnbindFromRenderStep("PlayerCharacter_Camera")
    end
end)
