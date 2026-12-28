-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local Parent = script.Parent
local LocalPlayer = Players.LocalPlayer
local Zone = LocalPlayer:WaitForChild("Zone")
local Map = workspace:WaitForChild("Map")
local SurfaceGui = script.Parent:WaitForChild("Handle"):WaitForChild("Display"):WaitForChild(
    "SurfaceGui"
)
local TextLabel = SurfaceGui:WaitForChild("TextLabel")
local Enabled = false
local v1 = false
local subtrahend = 0
local subtrahend_1 = 0
local alternative = TeleportService:GetLocalPlayerTeleportData() or { Settings = {} }
local Handle = script.Parent:WaitForChild("Handle")
local InteractSFX = Handle:WaitForChild("InteractSFX")
local PitchShiftSoundEffect = InteractSFX:WaitForChild("PitchShiftSoundEffect")
local TemperatureUpdate = Parent:WaitForChild("TemperatureUpdate")
local PowerToggle = Parent:WaitForChild("PowerToggle")

local function isEquipped() -- line: 32
    -- upvalues: LocalPlayer (copy), Parent (copy)

    return LocalPlayer.Character ~= nil and Parent.Parent == LocalPlayer.Character
end

local function syncTemperatureToServer(b1: boolean?, n1: number?) -- line: 37
    -- upvalues: LocalPlayer (copy), Parent (copy), subtrahend_1 (ref), TemperatureUpdate (copy), TextLabel (copy), isEquipped (copy)

    if not isEquipped() then
        return
    end

    local clockTime = os.clock()

    if clockTime - subtrahend_1 < 0.25 then
        return
    end

    subtrahend_1 = clockTime
    TemperatureUpdate:FireServer(TextLabel.Text, TextLabel.TextColor3, b1, n1)
end

local function isFreezingObjectiveDone() -- line: 45
    -- upvalues: ReplicatedStorage (copy)

    local ReplicatedValues = ReplicatedStorage:FindFirstChild("ReplicatedValues")
    local instance = ReplicatedValues and ReplicatedValues:FindFirstChild("MatchObjectives")
    local conditional = instance and instance:FindFirstChild("Get under 5°C with a Thermometer")

    return conditional ~= nil and conditional.Value == true
end

local function formatReading(n2: number) -- line: 52
    -- upvalues: alternative (copy)

    local TemperatureUnit = (_G.Settings or alternative.Settings or {}).TemperatureUnit

    if TemperatureUnit == "F" or TemperatureUnit == "Fahrenheit" then
        return string.format("%.2f", n2 * 9 / 5 + 32) .. " °F"
    end

    if TemperatureUnit == "K" or TemperatureUnit == "Kelvin" then
        return string.format("%.2f", n2 + 273.15) .. " K"
    end

    return string.format("%.2f", n2) .. " °C"
end

local function getGhostWorldPosition(part) -- line: 63
    if not part or not part.Parent then
        return nil
    end

    if part:IsA("BasePart") then
        return part.Position
    end

    if part:IsA("Model") then
        do
            local HumanoidRootPart = part:FindFirstChild("HumanoidRootPart")

            if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
                return HumanoidRootPart.Position
            end
        end
        local PrimaryPart = part.PrimaryPart

        if PrimaryPart then
            return PrimaryPart.Position
        end

        local Success, Result = pcall(function() -- line: 79
            -- upvalues: part (copy)

            return part:GetPivot()
        end)

        if Success then
            return Result.Position
        end
    end

    do
        local HumanoidRootPart = part:FindFirstChild("HumanoidRootPart", true)

        if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
            return HumanoidRootPart.Position
        end
    end
    local BasePart = part:FindFirstChildWhichIsA("BasePart", true)

    if BasePart then
        return BasePart.Position
    end

    return nil
end

local TextColor3 = TextLabel.TextColor3

function Activated() -- line: 97
    -- upvalues: Enabled (ref), PitchShiftSoundEffect (copy), InteractSFX (copy), SurfaceGui (copy), PowerToggle (copy)

    if Enabled == false then
        Enabled = true
        PitchShiftSoundEffect.Enabled = false
        InteractSFX:Play()
    else
        Enabled = false
        PitchShiftSoundEffect.Enabled = true
        InteractSFX:Play()
    end

    SurfaceGui.Enabled = Enabled
    PowerToggle:FireServer(Enabled)
end

local function temperatureValue(instance: userdata?) -- line: 111
    local instance_1 = instance and (instance:FindFirstChild("Temperature") or instance:FindFirstChild(
        "_____Temperature"
    ))

    if instance_1 and instance_1:IsA("NumberValue") then
        return instance_1
    end

    return nil
end

local function zoneAt(vec1: Vector3) -- line: 120
    -- upvalues: Map (copy)

    local Zones = Map:FindFirstChild("Zones")

    if not Zones then
        return nil
    end

    for _, child in Zones:GetChildren() do
        if child:IsA("BasePart") then
            local v2 = child.CFrame:PointToObjectSpace(vec1)
            local quotient = child.Size / 2

            if
                math.abs(v2.X) <= quotient.X
                and math.abs(v2.Y) <= quotient.Y
                and math.abs(v2.Z) <= quotient.Z
            then
                return child
            end
        end
    end

    return nil
end

function UpdateTemperature() -- line: 134
    -- upvalues: Zone (copy), LocalPlayer (copy), Parent (copy), subtrahend (ref), ReplicatedStorage (copy), zoneAt (copy), TextLabel (copy), subtrahend_1 (ref), TemperatureUpdate (copy), Handle (copy), Map (copy), Players (copy), formatReading (copy), TextColor3 (copy), isFreezingObjectiveDone (copy), temperatureValue (copy), syncTemperatureToServer (copy), isEquipped (copy)

    local conditional = Zone and Zone.Value
    do
        local v3 = temperatureValue(conditional)

        if
            v3
            and v3.Value < 5
            and isEquipped()
            and os.clock() - subtrahend > 3
            and not isFreezingObjectiveDone()
        then
            subtrahend = os.clock()
            ReplicatedStorage.Remotes.FreezingTempatureObjective:FireServer()
        end
    end
    local conditional_1 = Parent:GetAttribute("LaserOn") == true and Parent:GetAttribute(
        "LaserPoint"
    )
    local alternative = typeof(conditional_1) == "Vector3" and zoneAt(conditional_1) or nil
    local alternative_1 = alternative or conditional
    local Value

    if alternative_1 then
        local v4 = temperatureValue(alternative_1)

        if not v4 then
            return
        end

        Value = v4.Value
    else
        TextLabel.Text = "-"
        syncTemperatureToServer()

        return
    end

    local alternative_1 = alternative and conditional_1 or (Handle.CFrame * CFrame.new(1, 0.5, 0)).Position
    local total = 0
    local v5 = false
    local v6
    local denominator = math.huge

    if Map and Map:FindFirstChild("Candles") then
        for _, child in ipairs(Map.Candles:GetChildren()) do
            local Attachment = child:FindFirstChildWhichIsA("Attachment", true)
            local IsIgnited = child:FindFirstChild("IsIgnited")

            if Attachment and IsIgnited and IsIgnited.Value then
                local Parent = Attachment.Parent

                if Parent:IsA("BasePart") then
                    local maximum = math.max((Parent.Position - alternative_1).Magnitude, 0.05)

                    if not (denominator <= maximum) then
                        v6 = Parent
                        denominator = maximum
                    end
                end
            end
        end

        if v6 and denominator <= 1.5 then
            total += 10 * (1.5 / denominator) + math.random(-30, 30) / 10

            if denominator <= 0.25 then
                total += 0.25 / denominator * 100
            end

            v5 = true
        end
    end

    local v7 = false

    for _, player in ipairs(Players:GetPlayers()) do
        if
            player ~= LocalPlayer
            and (not player:FindFirstChild("Dead") or not player.Dead.Value)
        then
            local Character = player.Character

            if Character then
                local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

                if
                    HumanoidRootPart
                    and (HumanoidRootPart.Position - alternative_1).Magnitude <= 1.5
                then
                    v7 = true
                end
            end
        end
    end

    if v7 and Value < 30 then
        total += math.random(355, 370) / 10 - (Value + total)
    end

    Value += total
    local Value_1 = Value < 0
    script.Parent.IsFreezing.Value = Value_1
    TextLabel.Text = formatReading(Value)
    TextLabel.TextColor3 = Value_1 and Color3.fromRGB(113, 210, 255) or TextColor3

    if not isEquipped() then
        return
    end

    local clockTime = os.clock()

    if clockTime - subtrahend_1 < 0.25 then
        return
    end

    subtrahend_1 = clockTime
    TemperatureUpdate:FireServer(TextLabel.Text, TextLabel.TextColor3, v5, Value)
end

task.spawn(function() -- line: 222
    -- upvalues: v1 (ref)

    while true do
        if not v1 then
            UpdateTemperature()
        end

        task.wait(0.3)
    end
end)
task.defer(UpdateTemperature)

local function epilepsyMode() -- line: 234
    -- upvalues: alternative (copy)

    local alternative_1 = _G.Settings or alternative.Settings

    return alternative_1 ~= nil and alternative_1.EpilepsyMode == true
end

ReplicatedStorage.Disruption.Changed:Connect(function() -- line: 239
    -- upvalues: ReplicatedStorage (copy), getGhostWorldPosition (copy), Handle (copy), v1 (ref), alternative (copy), TextLabel (copy), LocalPlayer (copy), Parent (copy), subtrahend_1 (ref), TemperatureUpdate (copy), formatReading (copy), syncTemperatureToServer (copy), epilepsyMode (copy), isEquipped (copy)

    if not ReplicatedStorage.Disruption.Value then
        return
    end

    local total = 0

    while ReplicatedStorage.Disruption.Value do
        local Ghost = workspace:FindFirstChild("Ghost")

        if Ghost then
            local minuend = getGhostWorldPosition(Ghost)

            while ReplicatedStorage.Disruption.Value and Ghost.Parent and minuend and (minuend - Handle.Position).Magnitude < 30 do
                v1 = true

                if epilepsyMode() then
                    TextLabel.Text = "--.--"
                    TextLabel.TextTransparency = 0

                    if isEquipped() then
                        local clockTime = os.clock()

                        if not (clockTime - subtrahend_1 < 0.25) then
                            subtrahend_1 = clockTime
                            TemperatureUpdate:FireServer(
                                TextLabel.Text,
                                TextLabel.TextColor3,
                                nil,
                                nil
                            )
                        end
                    end
                else
                    if total == 0 then
                        total = math.random(2, 8)
                        local Text = formatReading(math.random(0, 3700) / 100)
                        TextLabel.Text = Text
                        syncTemperatureToServer()
                    end

                    TextLabel.TextTransparency = math.random(10, 100) / 100
                end

                total -= 1
                task.wait()
                minuend = getGhostWorldPosition(Ghost)
            end

            v1 = false
            TextLabel.TextTransparency = 0
        end

        task.wait()
    end

    v1 = false
    TextLabel.TextTransparency = 0
    UpdateTemperature()
end)
local UserInputService = game:GetService("UserInputService")
local LaserToggle = Parent:WaitForChild("LaserToggle")
local v8 = false
UserInputService.InputBegan:Connect(
    function(input: InputObject, gameProcessedEvent: boolean) -- line: 289
        -- upvalues: LocalPlayer (copy), Parent (copy), SurfaceGui (copy), v8 (ref), LaserToggle (copy), isEquipped (copy)

        if
            gameProcessedEvent
            or not isEquipped()
            or input.UserInputType ~= Enum.UserInputType.MouseButton2 and input.KeyCode ~= Enum.KeyCode.DPadUp
            or not SurfaceGui.Enabled
        then
            return
        end

        v8 = not v8
        Parent:SetAttribute("LaserOn", v8)
        LaserToggle:FireServer(v8)
    end
)
SurfaceGui:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 306
    -- upvalues: SurfaceGui (copy), v8 (ref), Parent (copy), LaserToggle (copy)

    if not SurfaceGui.Enabled and v8 then
        v8 = false
        Parent:SetAttribute("LaserOn", false)
        LaserToggle:FireServer(false)
    end
end)
Parent:GetAttributeChangedSignal("LaserOn"):Connect(function() -- line: 316
    -- upvalues: v8 (ref), SurfaceGui (copy), LocalPlayer (copy), Parent (copy), LaserToggle (copy), isEquipped (copy)

    local conditional = v8 and SurfaceGui.Enabled and isEquipped()

    if Parent:GetAttribute("LaserOn") ~= conditional then
        Parent:SetAttribute("LaserOn", conditional)

        if isEquipped() then
            LaserToggle:FireServer(conditional)
        end
    end
end)
Parent.Unequipped:Connect(function() -- line: 326
    -- upvalues: v8 (ref), Parent (copy)

    v8 = false
    Parent:SetAttribute("LaserOn", false)
end)
Parent.Activated:Connect(Activated)
Parent.Equipped:Connect(function() -- line: 333
    -- upvalues: PowerToggle (copy), Enabled (ref)

    PowerToggle:FireServer(Enabled)
end)
SurfaceGui.Enabled = false
