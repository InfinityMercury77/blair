-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local CollectionService = game:GetService("CollectionService")
local HapticService = game:GetService("HapticService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local color = Color3.fromRGB(255, 255, 255)
local color_1 = Color3.fromRGB(190, 220, 255)
local tbl = {}
local Disruption = ReplicatedStorage:WaitForChild("Disruption", 10)

local function randomFrequency() -- line: 46
    return (tostring(math.random(160, 216) / 2))
end

local function isPowered(t1: {[any]: any}) -- line: 50
    return t1.Static.Playing and t1.Screen.Material == Enum.Material.Neon
end

local function findSpiritVoice(instance: userdata) -- line: 54
    -- upvalues: Players (copy)

    for _, child in instance:GetChildren() do
        if child:IsA("AudioEmitter") and string.sub(child.Name, 1, 12) == "SpiritVoice_" then
            local substring = string.sub(child.Name, 13)
            local instance = Players:FindFirstChild(substring)

            if instance and instance:IsA("Player") then
                return instance.DisplayName
            end

            return substring
        end
    end

    return nil
end

local function setTint(t2: {[any]: any}, TextColor3: Color3?) -- line: 65
    if TextColor3 then
        t2.Tune.TextColor3 = TextColor3
        t2.Tinted = true
    elseif t2.Tinted then
        t2.Tune.TextColor3 = t2.BaseColor
        t2.Tinted = false
    end
end

local function rumbleIfHolding(t3: {[any]: any}) -- line: 75
    -- upvalues: LocalPlayer (copy), UserInputService (copy), HapticService (copy)

    local Character = LocalPlayer.Character

    if
        not Character
        or t3.Tool.Parent ~= Character
        or not string.find(UserInputService:GetLastInputType().Name, "Gamepad", 1, true)
    then
        return
    end

    local UserInputType_Gamepad1 = Enum.UserInputType.Gamepad1

    if not HapticService:IsMotorSupported(UserInputType_Gamepad1, Enum.VibrationMotor.Small) then
        return
    end

    HapticService:SetMotor(UserInputType_Gamepad1, Enum.VibrationMotor.Small, 0.5)
    task.delay(0.3, function() -- line: 88
        -- upvalues: HapticService (copy), UserInputType_Gamepad1 (copy)

        HapticService:SetMotor(UserInputType_Gamepad1, Enum.VibrationMotor.Small, 0)
    end)
end

local function onAnswer(t4: {[any]: any}) -- line: 93
    -- upvalues: color (copy), rumbleIfHolding (copy), setTint (copy)

    local clockTime = os.clock()
    local SBAnswer = t4.Tool:GetAttribute("SBAnswer")
    t4.AnswerUntil = clockTime + (tonumber(t4.Tool:GetAttribute("SBAnswerLength")) or 3)
    t4.BurstUntil = t4.AnswerUntil + 0.35
    t4.Static.Volume = 0
    t4.Static.PlaybackSpeed = 1

    if typeof(SBAnswer) == "string" and SBAnswer ~= "" then
        t4.Tune.Text = SBAnswer
        setTint(t4, color)
    end

    rumbleIfHolding(t4)
end

local function getInterference(vec1: Vector3, part: userdata?, b1: boolean) -- line: 110
    if not b1 or not part then
        return 0
    end

    local Magnitude = (part.Position - vec1).Magnitude

    if Magnitude > 35 then
        return 0
    end

    return 1 - Magnitude / 35
end

local function updateBox(t5: {[any]: any}, n1: number, u1: userdata?, b2: boolean) -- line: 121
    -- upvalues: findSpiritVoice (copy), color_1 (copy), setTint (copy), getInterference (copy), isPowered (copy), randomFrequency (copy)

    if not isPowered(t5) then
        if t5.Tinted then
            t5.Tune.TextColor3 = t5.BaseColor
            t5.Tinted = false
        end

        return
    end

    if n1 < t5.AnswerUntil then
        t5.Static.Volume = 0

        return
    end

    if n1 < t5.BurstUntil then
        t5.Static.Volume = t5.BaseVolume * 2.2
        t5.Static.PlaybackSpeed = 0.8

        return
    end

    do
        local v1 = findSpiritVoice(t5.Handle)

        if v1 then
            if n1 >= t5.NextStep then
                t5.NextStep = n1 + 1.5
                t5.Tune.Text = if t5.Tune.Text == "SIGNAL" then v1 else "SIGNAL"
            end

            setTint(t5, color_1)
            t5.Static.Volume = t5.BaseVolume * 0.6
            t5.Static.PlaybackSpeed = 1

            return
        end

        if t5.Tinted then
            t5.Tune.TextColor3 = t5.BaseColor
            t5.Tinted = false
        end

        if n1 < t5.NextStep then
            return
        end
    end
    local v2 = getInterference(t5.Handle.Position, u1, b2)

    if v2 > 0 then
        t5.Tune.Text = if math.random() < v2 * 0.4 + 0.33 then "???" else randomFrequency()
        t5.Static.PlaybackSpeed = 1 + (math.random() - 0.5) * (v2 + 0.5)
        t5.Static.Volume = t5.BaseVolume * (2 + v2 * 2 * math.random())
        t5.NextStep = n1 + 0.12 - v2 * 0.1
    else
        t5.Tune.Text = randomFrequency()
        t5.Static.PlaybackSpeed = 1
        t5.Static.Volume = t5.BaseVolume
        t5.NextStep = n1 + 0.238
    end
end

local function removeBox(u2: userdata) -- line: 169
    -- upvalues: tbl (copy)

    local v3 = tbl[u2]

    if not v3 then
        return
    end

    tbl[u2] = nil

    for _, val in v3.Connections do
        val:Disconnect()
    end
end

local function addBox(instance: userdata) -- line: 180
    -- upvalues: tbl (copy), onAnswer (copy)

    if not instance:IsA("Tool") or tbl[instance] then
        return
    end

    task.spawn(function() -- line: 185
        -- upvalues: instance (copy), tbl (copy), onAnswer (copy)

        local Handle = instance:WaitForChild("Handle", 10)
        local Screen = instance:WaitForChild("Screen", 10)
        local Static = Handle and Handle:WaitForChild("Static", 10)
        local instance_1 = Screen and Screen:WaitForChild("SurfaceGUI", 10)
        local instance_2 = instance_1 and instance_1:WaitForChild("Display", 10)
        local instance_1 = instance_2 and instance_2:WaitForChild("Frame", 10)
        local Tune = instance_1 and instance_1:WaitForChild("Tune", 10)

        if
            not Handle
            or not Screen
            or not Static
            or not Tune
            or tbl[instance]
            or not instance:HasTag("SpiritBox")
        then
            return
        end

        local dictionary = {
            Tool = instance,
            Handle = Handle,
            Screen = Screen,
            Static = Static,
            Tune = Tune,
            BaseColor = Tune.TextColor3,
            BaseVolume = Static.Volume,
            NextStep = 0,
            AnswerUntil = 0,
            BurstUntil = 0,
            Tinted = false,
            Connections = {}
        }
        tbl[instance] = dictionary
        table.insert(
            dictionary.Connections,
            instance:GetAttributeChangedSignal("SBAnswerId"):Connect(function() -- line: 213
                -- upvalues: onAnswer (copy), dictionary (copy)

                onAnswer(dictionary)
            end)
        )
        table.insert(
            dictionary.Connections,
            instance.AncestryChanged:Connect(function() -- line: 216
                -- upvalues: instance (copy), tbl (copy)

                if not instance:IsDescendantOf(game) then
                    local v4 = tbl[instance]

                    if not v4 then
                        return
                    end

                    tbl[instance] = nil

                    for _, val in v4.Connections do
                        val:Disconnect()
                    end
                end
            end)
        )
    end)
end

CollectionService:GetInstanceAddedSignal("SpiritBox"):Connect(addBox)
CollectionService:GetInstanceRemovedSignal("SpiritBox"):Connect(function(instance) -- line: 225
    -- upvalues: tbl (copy)

    if instance:IsA("Tool") then
        local v5 = tbl[instance]

        if not v5 then
            return
        end

        tbl[instance] = nil

        for _, val in v5.Connections do
            val:Disconnect()
        end
    end
end)

for _, tagged in CollectionService:GetTagged("SpiritBox") do
    addBox(tagged)
end

RunService.Heartbeat:Connect(function() -- line: 234
    -- upvalues: tbl (copy), Disruption (copy), updateBox (copy)

    if next(tbl) == nil then
        return
    end

    local clockTime = os.clock()
    local Ghost = workspace:FindFirstChild("Ghost")
    local alternative
    local v6 = false

    if Ghost and Ghost:IsA("Model") then
        alternative = Ghost.PrimaryPart or Ghost:FindFirstChild("HumanoidRootPart")
        local Hunting = Ghost:FindFirstChild("Hunting")
        v6 = Hunting ~= nil and Hunting:IsA("BoolValue") and Hunting.Value or Disruption ~= nil and Disruption.Value
    end

    for _, val in tbl do
        if
            val.Tool:GetAttribute("SBClientDisplay") == true
            and val.Tool:IsDescendantOf(workspace)
        then
            updateBox(val, clockTime, alternative, v6)
        end
    end
end)
