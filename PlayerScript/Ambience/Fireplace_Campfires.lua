-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Fireplace = ReplicatedStorage:WaitForChild("SFX"):FindFirstChild("Fireplace")

if not Fireplace or not Fireplace:IsA("Sound") then
    warn("[FireplaceEffects] ReplicatedStorage.SFX.Fireplace is missing")
    Fireplace = nil
end

ReplicatedStorage = {}

local function isFireplaceCandle(instance: userdata) -- line: 36
    return instance.Name == "Candle" and instance:IsA("Part")
end

local function collectLights(instance: userdata) -- line: 40
    local list = {}

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("Light") then
            table.insert(
                list,
                {
                    light = descendant,
                    brightness = descendant.Brightness,
                    range = descendant.Range,
                    seed = math.random() * 1000
                }
            )
        end
    end

    return list
end

local function getOrCreateSound(instance: userdata) -- line: 55
    -- upvalues: Fireplace (ref)

    if not Fireplace then
        return nil
    end

    do
        local FireplaceLoop = instance:FindFirstChild("FireplaceLoop")

        if FireplaceLoop and FireplaceLoop:IsA("Sound") then
            FireplaceLoop.Looped = true

            return FireplaceLoop
        end
    end
    local v1 = Fireplace:Clone()
    v1.Name = "FireplaceLoop"
    v1.Looped = true
    v1.Parent = instance

    return v1
end

local function restoreLights(t1: {[any]: any}) -- line: 73
    for _, val in t1.lights do
        if val.light.Parent then
            val.light.Brightness = val.brightness
            val.light.Range = val.range
        end
    end
end

local function setLit(t2: {[any]: any}, b1: boolean) -- line: 82
    -- upvalues: Fireplace (ref), restoreLights (copy), getOrCreateSound (copy)

    if b1 then
        if not t2.sound then
            t2.sound = getOrCreateSound(t2.part)
        end

        if t2.sound and not t2.sound.IsPlaying then
            t2.sound:Play()
        end
    else
        if t2.sound then
            t2.sound:Stop()
        end

        restoreLights(t2)
    end
end

local function unbindFireplace(u1: userdata) -- line: 98
    -- upvalues: ReplicatedStorage (copy), restoreLights (copy)

    local v2 = ReplicatedStorage[u1]

    if not v2 then
        return
    end

    for _, val in v2.connections do
        val:Disconnect()
    end

    if v2.sound then
        v2.sound:Stop()
    end

    restoreLights(v2)
    ReplicatedStorage[u1] = nil
end

local function bindFireplace(instance: userdata) -- line: 114
    -- upvalues: ReplicatedStorage (copy), collectLights (copy), setLit (copy), Workspace (copy), unbindFireplace (copy), Fireplace (ref), getOrCreateSound (copy), isFireplaceCandle (copy)

    if not isFireplaceCandle(instance) or ReplicatedStorage[instance] then
        return
    end

    local IsIgnited = instance:WaitForChild("IsIgnited", 10)

    if not IsIgnited or not IsIgnited:IsA("BoolValue") then
        return
    end

    local dictionary = {
        part = instance,
        lights = collectLights(instance),
        sound = nil,
        isIgnited = IsIgnited,
        connections = {}
    }
    table.insert(dictionary.connections, IsIgnited.Changed:Connect(function(arg1) -- line: 135
        -- upvalues: setLit (copy), dictionary (copy)

        setLit(dictionary, arg1)
    end))
    table.insert(dictionary.connections, instance.AncestryChanged:Connect(function() -- line: 138
        -- upvalues: instance (copy), Workspace (copy), unbindFireplace (copy)

        if not instance:IsDescendantOf(Workspace) then
            unbindFireplace(instance)
        end
    end))
    ReplicatedStorage[instance] = dictionary

    if IsIgnited.Value then
        if not dictionary.sound then
            dictionary.sound = getOrCreateSound(dictionary.part)
        end

        if dictionary.sound and not dictionary.sound.IsPlaying then
            dictionary.sound:Play()
        end
    end
end

local function bindCandlesFolder(instance: userdata) -- line: 151
    -- upvalues: bindFireplace (copy)

    for _, child in instance:GetChildren() do
        bindFireplace(child)
    end

    instance.ChildAdded:Connect(bindFireplace)
end

local function flickerLights(t3: {[any]: any}, n1: number) -- line: 158
    for _, val in t3.lights do
        local Light = val.light

        if Light.Parent then
            local Seed = val.seed
            local sum = math.sin(n1 * 2.1 + Seed) * 0.5 + 0.5
            local sum_1 = math.sin(n1 * 7.3 + Seed * 1.7) * 0.5 + 0.5
            local sum_2 = sum * 0.65 + sum_1 * 0.35
            Light.Brightness = val.brightness * (sum_2 * 0.4 + 0.72)
            Light.Range = val.range * (sum_2 * 0.25 + 0.85)
        end
    end
end

RunService.Heartbeat:Connect(function() -- line: 174
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy), flickerLights (copy)

    local Character = LocalPlayer.Character
    local part = Character and Character:FindFirstChild("HumanoidRootPart")
    local conditional = part and part.Position
    local clockTime = os.clock()

    for _, val in ReplicatedStorage do
        local v3 = if val.isIgnited.Value then 6 else 9

        if v3 == 6 then
            v3 = if conditional then 7 else 8
        end

        if v3 == 7 then
            local difference = val.part.Position - conditional
            v3 = if difference:Dot(difference) > 6400 then 9 else 8
        end

        if v3 == 8 then
            flickerLights(val, clockTime)
        end
    end
end)
bindCandlesFolder((Workspace:WaitForChild("Map"):WaitForChild("Candles")))
