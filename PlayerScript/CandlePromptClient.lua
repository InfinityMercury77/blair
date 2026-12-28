-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local LightCandle = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("LightCandle")

local function getHeldLitLighter() -- line: 26
    -- upvalues: LocalPlayer (copy)

    local Character = LocalPlayer.Character
    local instance = Character and Character:FindFirstChildOfClass("Tool")

    if not instance or instance.Name ~= "Lighter" then
        return nil
    end

    local Handle = instance:FindFirstChild("Handle")
    local instance_1 = Handle and Handle:FindFirstChild("IsIgnited")

    if instance_1 and instance_1:IsA("BoolValue") and instance_1.Value then
        return instance
    end

    return nil
end

local function isLivingPyromancer() -- line: 41
    -- upvalues: LocalPlayer (copy)

    local Kit = LocalPlayer:FindFirstChild("Kit")
    local Dead = LocalPlayer:FindFirstChild("Dead")

    return Kit ~= nil and Kit:IsA("StringValue") and Kit.Value == "The Pyromancer" and not (Dead and Dead:IsA(
        "BoolValue"
    ) and Dead.Value)
end

local function canLightCandles() -- line: 48
    -- upvalues: getHeldLitLighter (copy), isLivingPyromancer (copy)

    return getHeldLitLighter() ~= nil or isLivingPyromancer()
end

local function candleFromPrompt(u1: userdata) -- line: 53
    local Parent = u1.Parent

    if Parent and Parent.Name == "lightholder" then
        Parent = Parent.Parent
    end

    if Parent and Parent:FindFirstChild("IsIgnited") then
        return Parent
    end

    return nil
end

local function promptOf(instance: userdata) -- line: 64
    local IgniteCandlePrompt = instance:FindFirstChild("IgniteCandlePrompt")

    if not IgniteCandlePrompt then
        local Lightholder = instance:FindFirstChild("lightholder")
        IgniteCandlePrompt = Lightholder and Lightholder:FindFirstChild("IgniteCandlePrompt")
    end

    if IgniteCandlePrompt and IgniteCandlePrompt:IsA("ProximityPrompt") then
        return IgniteCandlePrompt
    end

    return nil
end

local function forEachCandle(callback: (...any) -> ...any) -- line: 76
    local Map = workspace:FindFirstChild("Map")
    local instance = Map and Map:FindFirstChild("Candles")

    if instance then
        for _, child in instance:GetChildren() do
            callback(child)
        end
    end

    for _, child in workspace:GetChildren() do
        if child.Name == "SummoningCircle" then
            for _, child in child:GetChildren() do
                if child.Name == "Candle" then
                    callback(child)
                end
            end
        end
    end
end

local function refreshPrompts() -- line: 95
    -- upvalues: LocalPlayer (copy), getHeldLitLighter (copy), isLivingPyromancer (copy), forEachCandle (copy), canLightCandles (copy)

    local Character = LocalPlayer.Character
    local conditional = Character and Character:FindFirstChildOfClass("Tool")

    if conditional and conditional.Name == "Trident" then
        return
    end

    local alternative = canLightCandles()
    forEachCandle(function(instance) -- line: 104
        -- upvalues: alternative (copy)

        local IgniteCandlePrompt = instance:FindFirstChild("IgniteCandlePrompt")

        if not IgniteCandlePrompt then
            local Lightholder = instance:FindFirstChild("lightholder")
            IgniteCandlePrompt = Lightholder and Lightholder:FindFirstChild("IgniteCandlePrompt")
        end

        local choice = if IgniteCandlePrompt and IgniteCandlePrompt:IsA("ProximityPrompt") then IgniteCandlePrompt else nil
        local IsIgnited = instance:FindFirstChild("IsIgnited")

        if choice and IsIgnited then
            local Enabled = alternative and IsIgnited.Value == false

            if choice.Enabled ~= Enabled then
                choice.Enabled = Enabled
            end
        end
    end)
end

ProximityPromptService.PromptTriggered:Connect(function(arg1) -- line: 116
    -- upvalues: getHeldLitLighter (copy), isLivingPyromancer (copy), LightCandle (copy), candleFromPrompt (copy), canLightCandles (copy)

    if arg1.Name ~= "IgniteCandlePrompt" or not canLightCandles() then
        return
    end

    local v1 = candleFromPrompt(arg1)

    if v1 then
        LightCandle:FireServer(v1)
    end
end)
local total = 0
RunService.Heartbeat:Connect(function(deltaTime: number) -- line: 130
    -- upvalues: total (ref), LocalPlayer (copy), getHeldLitLighter (copy), isLivingPyromancer (copy), forEachCandle (copy), canLightCandles (copy)

    total += deltaTime

    if total < 0.1 then
        return
    end

    total = 0
    local Character = LocalPlayer.Character
    local conditional = Character and Character:FindFirstChildOfClass("Tool")

    if conditional and conditional.Name == "Trident" then
        return
    end

    local alternative = canLightCandles()
    forEachCandle(function(instance) -- line: 104
        -- upvalues: alternative (copy)

        local IgniteCandlePrompt = instance:FindFirstChild("IgniteCandlePrompt")

        if not IgniteCandlePrompt then
            local Lightholder = instance:FindFirstChild("lightholder")
            IgniteCandlePrompt = Lightholder and Lightholder:FindFirstChild("IgniteCandlePrompt")
        end

        local choice = if IgniteCandlePrompt and IgniteCandlePrompt:IsA("ProximityPrompt") then IgniteCandlePrompt else nil
        local IsIgnited = instance:FindFirstChild("IsIgnited")

        if choice and IsIgnited then
            local Enabled = alternative and IsIgnited.Value == false

            if choice.Enabled ~= Enabled then
                choice.Enabled = Enabled
            end
        end
    end)
end)
