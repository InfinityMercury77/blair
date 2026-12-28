-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character

if not Character then
    Character = LocalPlayer.CharacterAdded
    Character = Character:Wait()
end

local list = {}
local list_1 = {}
local list_2 = {}
local v1
local v2 = "none"
local v3
local total = 0
local list_3 = { "LeftFoot", "RightFoot" }
local tweenInfo = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function getMap() -- line: 59
    -- upvalues: Workspace (copy)

    return Workspace:FindFirstChild("Map")
end

local function getMuffleGains(s1: string) -- line: 63
    if s1 == "floor" then
        return -36, -18, -4
    end

    if s1 == "wall" then
        return -24, -12, -2
    end

    return 0, 0, 0
end

local function getMuffledRollOff(s2: string, n1: number, n2: number) -- line: 72
    local minimum = math.min(
        n1 * (if s2 == "floor" then 0.55 else 0.7),
        if s2 == "floor" then 6 else 8
    )
    local minimum_1 = math.min(
        n2 * (if s2 == "floor" then 0.75 else 0.9),
        if s2 == "floor" then 48 else 58
    )

    if minimum_1 < minimum + 1 then
        minimum_1 = minimum + 1
    end

    return minimum, minimum_1
end

local function getVolumeMultiplier(s3: string) -- line: 86
    return if s3 == "floor" then 0.65 elseif s3 == "wall" then 0.78 else 1
end

local function disconnectGhostTracking() -- line: 95
    -- upvalues: list_1 (copy), list (copy), list_2 (copy), v1 (ref), v3 (ref)

    for _, val in list_1 do
        val:Disconnect()
    end

    table.clear(list_1)
    table.clear(list)
    table.clear(list_2)
    v1 = nil
    v3 = nil
end

local function ensureEqualizer(instance: userdata) -- line: 106
    do
        local GhostMuffleEQ = instance:FindFirstChild("GhostMuffleEQ")

        if GhostMuffleEQ and GhostMuffleEQ:IsA("EqualizerSoundEffect") then
            return GhostMuffleEQ
        end
    end
    local EqualizerSoundEffect = instance:FindFirstChildOfClass("EqualizerSoundEffect")

    if not EqualizerSoundEffect then
        EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")
        EqualizerSoundEffect.Name = "GhostMuffleEQ"
        EqualizerSoundEffect.HighGain = 0
        EqualizerSoundEffect.MidGain = 0
        EqualizerSoundEffect.LowGain = 0
        EqualizerSoundEffect.Parent = instance
    end

    return EqualizerSoundEffect
end

local fn = function(u1: userdata, s4: string, b1: boolean?) -- line: 124
    -- upvalues: list (copy), ensureEqualizer (copy), TweenService (copy), tweenInfo (copy), getMuffledRollOff (copy), getMuffleGains (copy), getVolumeMultiplier (copy)

    local v4 = list[u1]

    if not v4 then
        return
    end

    local v5 = ensureEqualizer(u1)
    local HighGain, MidGain, LowGain = getMuffleGains(s4)
    local Volume = v4.volume
    local RollOffMin = v4.rollOffMin
    local RollOffMax = v4.rollOffMax

    if s4 ~= "none" then
        Volume = v4.volume * getVolumeMultiplier(s4)
        local v6, v7 = getMuffledRollOff(s4, v4.rollOffMin, v4.rollOffMax)
        RollOffMin, RollOffMax = v6, v7
    end

    if b1 then
        v5.HighGain = HighGain
        v5.MidGain = MidGain
        v5.LowGain = LowGain
        u1.Volume = Volume
        u1.RollOffMinDistance = RollOffMin
        u1.RollOffMaxDistance = RollOffMax
    else
        TweenService:Create(
            v5,
            tweenInfo,
            { HighGain = HighGain, MidGain = MidGain, LowGain = LowGain }
        ):Play()
        TweenService:Create(
            u1,
            tweenInfo,
            { Volume = Volume, RollOffMinDistance = RollOffMin, RollOffMaxDistance = RollOffMax }
        ):Play()
    end
end

local function registerGhostSound(instance: userdata) -- line: 165
    -- upvalues: list (copy), fn (ref), v2 (ref)

    if not instance:IsA("Sound") or list[instance] then
        return
    end

    list[instance] = {
        volume = instance.Volume,
        rollOffMin = instance.RollOffMinDistance,
        rollOffMax = instance.RollOffMaxDistance
    }
    instance.Destroying:Once(function() -- line: 178
        -- upvalues: list (copy), instance (copy)

        list[instance] = nil
    end)
    task.defer(function() -- line: 182
        -- upvalues: instance (copy), list (copy), fn (ref), v2 (ref)

        if not instance.Parent or not list[instance] then
            return
        end

        list[instance] = {
            volume = instance.Volume,
            rollOffMin = instance.RollOffMinDistance,
            rollOffMax = instance.RollOffMaxDistance
        }
        fn(instance, v2, true)
    end)
end

local function onPotentialGhostSound(instance: userdata) -- line: 197
    -- upvalues: registerGhostSound (copy)

    if instance:IsA("Sound") then
        registerGhostSound(instance)
    end
end

local function connectFootListener(instance: userdata) -- line: 203
    -- upvalues: list_2 (copy), registerGhostSound (copy), list_1 (copy), onPotentialGhostSound (copy)

    if list_2[instance] then
        return
    end

    list_2[instance] = true

    for _, child in instance:GetChildren() do
        onPotentialGhostSound(child)
    end

    table.insert(list_1, instance.ChildAdded:Connect(onPotentialGhostSound))
end

local function connectFootListeners(instance: userdata) -- line: 216
    -- upvalues: list_3 (copy), connectFootListener (copy), list_1 (copy)

    for _, val in list_3 do
        local instance_1 = instance:FindFirstChild(val)

        if instance_1 and instance_1:IsA("BasePart") then
            connectFootListener(instance_1)
        end
    end

    table.insert(
        list_1,
        instance.DescendantAdded:Connect(function(descendant: Instance) -- line: 224
            -- upvalues: list_3 (copy), connectFootListener (copy)

            if descendant:IsA("BasePart") and table.find(list_3, descendant.Name) then
                connectFootListener(descendant)
            end
        end)
    )
end

local function trackGhostSounds(instance: userdata) -- line: 231
    -- upvalues: v1 (ref), list_1 (copy), list (copy), list_2 (copy), v3 (ref), registerGhostSound (copy), onPotentialGhostSound (copy), connectFootListeners (copy), Workspace (copy), disconnectGhostTracking (copy)

    if v1 == instance then
        return
    end

    disconnectGhostTracking()
    v1 = instance

    for _, descendant in instance:GetDescendants() do
        onPotentialGhostSound(descendant)
    end

    table.insert(list_1, instance.DescendantAdded:Connect(onPotentialGhostSound))
    connectFootListeners(instance)
    table.insert(
        list_1,
        instance.AncestryChanged:Connect(function(_: Instance, parent: Instance) -- line: 246
            -- upvalues: Workspace (copy), list_1 (copy), list (copy), list_2 (copy), v1 (ref), v3 (ref), disconnectGhostTracking (copy)

            if parent ~= Workspace then
                disconnectGhostTracking()
            end
        end)
    )
end

local function getRaycastParams(u2: userdata) -- line: 253
    -- upvalues: Workspace (copy), Character (ref), getMap (copy)

    local instance = getMap()
    local list = { Character, u2 }

    if instance then
        local Zones = instance:FindFirstChild("Zones")

        if Zones then
            table.insert(list, Zones)
        end

        for _, val in { "Lights", "Geometry", "InvisibleDecor", "Doors", "Particles" } do
            local firstChild = instance:FindFirstChild(val)

            if firstChild then
                table.insert(list, firstChild)
            end
        end
    end

    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = list
    raycastParams.RespectCanCollide = true

    return raycastParams
end

local function isGhostInLineOfSight(instance: userdata) -- line: 278
    -- upvalues: Character (ref), Workspace (copy), getRaycastParams (copy)

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    local Head = Character:FindFirstChild("Head")
    local HumanoidRootPart_1 = instance:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart or not HumanoidRootPart_1 then
        return false
    end

    local Position = if Head then Head.Position else HumanoidRootPart.Position
    local difference = HumanoidRootPart_1.Position - Position
    local Magnitude = difference.Magnitude

    if Magnitude <= 0 then
        return true
    end

    local raycastResult = Workspace:Raycast(Position, difference, (getRaycastParams(instance)))

    return not raycastResult or raycastResult.Distance >= Magnitude - 1
end

local function getGhostZone(instance: userdata) -- line: 297
    -- upvalues: Workspace (copy), getMap (copy)

    local Zone = instance:FindFirstChild("Zone")

    if not Zone then
        return nil
    end

    local instance = getMap()
    local instance_1 = instance and instance:FindFirstChild("Zones")

    if not instance_1 then
        return nil
    end

    if Zone:IsA("ObjectValue") and Zone.Value then
        return Zone.Value
    end

    if Zone:IsA("StringValue") and Zone.Value ~= "" then
        return instance_1:FindFirstChild(Zone.Value)
    end

    return nil
end

local function isInDifferentZone(u3: userdata) -- line: 318
    -- upvalues: LocalPlayer (copy), getGhostZone (copy)

    local Zone = LocalPlayer:FindFirstChild("Zone")

    if not Zone or not Zone.Value then
        return false
    end

    local v8 = getGhostZone(u3)

    return if v8 then Zone.Value ~= v8 else false
end

local function getDistanceToGhost(instance: userdata) -- line: 332
    -- upvalues: Character (ref)

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    local HumanoidRootPart_1 = instance:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart or not HumanoidRootPart_1 then
        return nil
    end

    return (HumanoidRootPart.Position - HumanoidRootPart_1.Position).Magnitude
end

local function getHorizontalDistance(instance: userdata) -- line: 341
    -- upvalues: Character (ref)

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    local HumanoidRootPart_1 = instance:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart or not HumanoidRootPart_1 then
        return nil
    end

    return (Vector3.new(HumanoidRootPart.Position.X, 0, HumanoidRootPart.Position.Z) - Vector3.new(
        HumanoidRootPart_1.Position.X,
        0,
        HumanoidRootPart_1.Position.Z
    )).Magnitude
end

local function isVerticallySeparated(instance: userdata) -- line: 353
    -- upvalues: Character (ref)

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    local HumanoidRootPart_1 = instance:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart or not HumanoidRootPart_1 then
        return false
    end

    return math.abs(HumanoidRootPart.Position.Y - HumanoidRootPart_1.Position.Y) >= 15
end

local function getMuffleMode(u4: userdata) -- line: 363
    -- upvalues: Character (ref), LocalPlayer (copy), getGhostZone (copy), isGhostInLineOfSight (copy), getHorizontalDistance (copy), isVerticallySeparated (copy), isInDifferentZone (copy), getDistanceToGhost (copy)

    if not u4.Parent then
        return "none"
    end

    local v9 = getDistanceToGhost(u4)

    if v9 and v9 < 14 then
        return "none"
    end

    if isVerticallySeparated(u4) then
        return "floor"
    end

    if not isInDifferentZone(u4) or isGhostInLineOfSight(u4) then
        return "none"
    end

    local v10 = getHorizontalDistance(u4)

    return if not v10 or v10 < 12 then "none" else "wall"
end

local function setMuffleMode(s5: string) -- line: 395
    -- upvalues: v2 (ref), v3 (ref), list (copy), fn (ref)

    v2 = s5

    if v3 == s5 then
        return
    end

    v3 = s5

    for key in list do
        if key.Parent then
            fn(key, s5, false)
        end
    end
end

local function updateGhostMuffle() -- line: 409
    -- upvalues: Workspace (copy), trackGhostSounds (copy), setMuffleMode (copy), getMuffleMode (copy), list_1 (copy), list (copy), list_2 (copy), v1 (ref), v3 (ref), disconnectGhostTracking (copy)

    local Ghost = Workspace:FindFirstChild("Ghost")

    if Ghost and Ghost:IsA("Model") then
        trackGhostSounds(Ghost)
        setMuffleMode((getMuffleMode(Ghost)))
    else
        disconnectGhostTracking()
    end
end

LocalPlayer.CharacterAdded:Connect(function(character: Model) -- line: 419
    -- upvalues: Character (ref), v3 (ref)

    Character = character
    v3 = nil
end)
Workspace.ChildAdded:Connect(function(child: Instance) -- line: 424
    -- upvalues: updateGhostMuffle (copy)

    if child.Name == "Ghost" and child:IsA("Model") then
        task.defer(updateGhostMuffle)
    end
end)
RunService.Heartbeat:Connect(function(deltaTime: number) -- line: 430
    -- upvalues: total (ref), Workspace (copy), trackGhostSounds (copy), setMuffleMode (copy), getMuffleMode (copy), list_1 (copy), list (copy), list_2 (copy), v1 (ref), v3 (ref), disconnectGhostTracking (copy)

    total += deltaTime

    if total < 0.15 then
        return
    end

    total = 0
    local Ghost = Workspace:FindFirstChild("Ghost")

    if Ghost and Ghost:IsA("Model") then
        trackGhostSounds(Ghost)
        setMuffleMode((getMuffleMode(Ghost)))
    else
        disconnectGhostTracking()
    end
end)
updateGhostMuffle()
