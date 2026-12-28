-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("Lighting")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local _ = workspace.CurrentCamera
local lookup = {}
local v1 = false
local list = {}
local v2 = script.VCDebug:Clone()
local AudioEmitter = Instance.new("AudioEmitter", ReplicatedStorage)
AudioEmitter.Name = `Emitter_{LocalPlayer.Name}`

local function wire(u1: userdata, TargetInstance: userdata) -- line: 32
    local Wire = Instance.new("Wire")
    Wire.SourceInstance = u1
    Wire.TargetInstance = TargetInstance
    Wire.Parent = u1

    return Wire
end

local function ensureVoiceListener() -- line: 41
    -- upvalues: wire (copy)

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera or CurrentCamera:FindFirstChildOfClass("AudioListener") then
        return
    end

    local AudioListener = Instance.new("AudioListener")
    AudioListener.Name = "AudioListener"
    local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
    AudioDeviceOutput.Name = "AudioDeviceOutput"
    AudioDeviceOutput.Parent = AudioListener
    wire(AudioListener, AudioDeviceOutput)
    AudioListener.Parent = CurrentCamera
end

local function silenceOwnVoiceEmitter() -- line: 61
    -- upvalues: LocalPlayer (copy)

    local Character = LocalPlayer.Character
    local instance = Character and Character:FindFirstChild("AudioEmitter")

    if not instance or not instance:IsA("AudioEmitter") then
        return
    end

    for _, child in instance:GetChildren() do
        if child:IsA("Wire") then
            child:Destroy()
        end
    end
end

local function getPoweredSpiritBoxHandle(instance: userdata) -- line: 73
    if not instance:IsA("Tool") or instance.Name ~= "Spirit Box" then
        return nil
    end

    local Handle = instance:FindFirstChild("Handle")
    local instance = Handle and Handle:FindFirstChild("Static")

    if instance and instance:IsA("Sound") and instance.Playing then
        return Handle
    end

    return nil
end

local function refreshPoweredSpiritBoxes() -- line: 86
    -- upvalues: list (copy), Players (copy), getPoweredSpiritBoxHandle (copy)

    table.clear(list)

    for _, player in Players:GetPlayers() do
        local Character = player.Character
        local conditional = Character and Character:FindFirstChildOfClass("Tool")
        local conditional_1 = conditional and getPoweredSpiritBoxHandle(conditional)

        if conditional_1 then
            table.insert(list, conditional_1)
        end
    end

    local Map = workspace:FindFirstChild("Map")
    local instance = Map and Map:FindFirstChild("Items")

    if instance then
        for _, child in instance:GetChildren() do
            local v3 = getPoweredSpiritBoxHandle(child)

            if v3 then
                table.insert(list, v3)
            end
        end
    end
end

local function findSpiritBoxNear(vec1: Vector3) -- line: 108
    -- upvalues: list (copy)

    local v4
    local v5 = 12

    for _, val in list do
        if val.Parent then
            local Magnitude = (val.Position - vec1).Magnitude

            if v5 >= Magnitude then
                v4 = val
                v5 = Magnitude
            end
        end
    end

    return v4
end

local function updateRadioGui() -- line: 121
    -- upvalues: LocalPlayer (copy), Players (copy), lookup (copy)

    local Radio = LocalPlayer.PlayerGui:FindFirstChild("Radio")

    if not Radio then
        return
    end

    local instance = Radio:FindFirstChild("RadioUI") or Radio:FindFirstChild("Root")
    local instance_1 = instance and instance:FindFirstChild("Footer")
    local instance = instance_1 and instance_1:FindFirstChild("VoicePlayers")

    if not instance then
        return
    end

    for _, player in Players:GetPlayers() do
        local v6 = instance:FindFirstChild(player.Name)

        if not v6 then
            v6 = instance.Template:Clone()
            v6.Name = player.Name
            v6.Visible = false
            v6.Avatar.Image = `https://www.roblox.com/headshot-thumbnail/image?userId={player.UserId}&width=420&height=420&format=png`
            v6.Parent = instance
        end

        v6.Visible = lookup[player] and lookup[player] > 0
    end
end

local function onLocalCharacterAdded() -- line: 147
    -- upvalues: LocalPlayer (copy), AudioEmitter (copy)

    local Character = LocalPlayer.Character

    if not Character then
        return
    end

    local Head = Character:WaitForChild("Head")

    if Head == AudioEmitter.Parent then
        print("WARNING: Same parent")
    end

    AudioEmitter.Parent = Head
end

local function onPlayerAdded(player: userdata) -- line: 161
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy), v2 (copy), v1 (ref), findSpiritBoxNear (copy), lookup (copy), AudioEmitter (copy), wire (copy)

    local Dead = LocalPlayer:WaitForChild("Dead", math.huge)
    local Dead_1 = player:WaitForChild("Dead", math.huge)
    local AudioDeviceInput = player:WaitForChild("AudioDeviceInput")
    local AudioAnalyzer = Instance.new("AudioAnalyzer")
    AudioAnalyzer.Parent = ReplicatedStorage
    local AudioEqualizer = Instance.new("AudioEqualizer")
    AudioEqualizer.Parent = ReplicatedStorage
    AudioEqualizer.HighGain = -40
    AudioEqualizer.LowGain = -40
    AudioEqualizer.MidGain = 10
    local v7 = v2.Container.Template:Clone()
    v7.Name = player.Name
    v7.Visible = true
    v7.Username.Text = player.Name
    v7.Parent = v2.Container
    wire(AudioDeviceInput, AudioAnalyzer)
    local instance
    local instance_1
    local instance_2
    local subtrahend = 0

    local function destroySpiritVoice() -- line: 191
        -- upvalues: instance_2 (ref)

        if instance_2 then
            instance_2:Destroy()
            instance_2 = nil
        end
    end

    local function routeSpiritVoice(Parent: userdata) -- line: 198
        -- upvalues: instance_2 (ref), player (copy), AudioDeviceInput (copy)

        if instance_2 then
            if instance_2.Parent ~= Parent then
                instance_2.Parent = Parent
            end

            return
        end

        local AudioEmitter = Instance.new("AudioEmitter")
        AudioEmitter.Name = `SpiritVoice_{player.Name}`
        local AudioDistortion = Instance.new("AudioDistortion")
        AudioDistortion.Level = 0.45
        AudioDistortion.Parent = AudioEmitter
        local AudioEqualizer = Instance.new("AudioEqualizer")
        AudioEqualizer.LowGain = -30
        AudioEqualizer.MidGain = 6
        AudioEqualizer.HighGain = -30
        AudioEqualizer.MidRange = NumberRange.new(400, 3000)
        AudioEqualizer.Parent = AudioEmitter
        local AudioFader = Instance.new("AudioFader")
        AudioFader.Volume = 1.2
        AudioFader.Parent = AudioEmitter

        for _, val in {
            { AudioDeviceInput, AudioDistortion },
            { AudioDistortion, AudioEqualizer },
            { AudioEqualizer, AudioFader },
            { AudioFader, AudioEmitter }
        } do
            local Wire = Instance.new("Wire")
            Wire.SourceInstance = val[1]
            Wire.TargetInstance = val[2]
            Wire.Parent = AudioEmitter
        end

        AudioEmitter.Parent = Parent
        instance_2 = AudioEmitter
    end

    local function updateVoiceRouting() -- line: 234
        -- upvalues: player (copy), LocalPlayer (copy), subtrahend (ref), Dead (copy), Dead_1 (copy), v1 (ref), findSpiritBoxNear (copy), AudioDeviceInput (copy), routeSpiritVoice (copy), instance_2 (ref), destroySpiritVoice (copy)

        if player == LocalPlayer then
            return
        end

        subtrahend = os.clock()
        local Value = Dead.Value
        local Value_1 = Dead_1.Value
        local Stalking = LocalPlayer:GetAttribute("Stalking")
        local v8

        if v1 and Value_1 and not Value and not Stalking and player.Parent then
            local part = player.Character and player.Character:FindFirstChild("HumanoidRootPart")

            if part and part:IsA("BasePart") then
                v8 = findSpiritBoxNear(part.Position)
            end
        end

        if Value_1 and not Stalking then
            AudioDeviceInput.Muted = not Value and v8 == nil
        else
            AudioDeviceInput.Muted = false
        end

        if v1 then
            local instance = player.Character and player.Character:FindFirstChild("AudioEmitter")

            if instance and instance:IsA("AudioEmitter") then
                local AudioInteractionGroup = if v8 then "SpiritBoxMuted" else ""

                if instance.AudioInteractionGroup ~= AudioInteractionGroup then
                    instance.AudioInteractionGroup = AudioInteractionGroup
                end
            end
        end

        if v8 then
            routeSpiritVoice(v8)
        else
            destroySpiritVoice()
        end
    end

    player.AncestryChanged:Connect(function() -- line: 276
        -- upvalues: player (copy), instance_2 (ref), destroySpiritVoice (copy)

        if not player.Parent then
            destroySpiritVoice()
        end
    end)

    local function onChanged() -- line: 280
        -- upvalues: player (copy), LocalPlayer (copy), Dead_1 (copy), updateVoiceRouting (copy), instance (ref), v7 (copy), AudioDeviceInput (copy), AudioEqualizer (copy), wire (copy)

        if player == LocalPlayer then
            return
        end

        local Value = Dead_1.Value
        local RadioActive = player:GetAttribute("RadioActive")
        updateVoiceRouting()

        if RadioActive and not Value then
            if not instance then
                v7.Radio.TextColor3 = Color3.new(0, 1, 0)
                instance = wire(AudioDeviceInput, AudioEqualizer)
            end
        elseif instance then
            v7.Radio.TextColor3 = Color3.new(1, 0, 0)
            instance:Destroy()
            instance = nil
        end
    end

    Dead:GetPropertyChangedSignal("Value"):Connect(onChanged)
    LocalPlayer:GetAttributeChangedSignal("Stalking"):Connect(onChanged)
    Dead_1:GetPropertyChangedSignal("Value"):Connect(onChanged)
    player:GetAttributeChangedSignal("RadioActive"):Connect(onChanged)
    onChanged()
    lookup[player] = 0

    while true do
        local conditional = LocalPlayer == player and LocalPlayer.RadioActive.Value
        v7.Level.Text = `{math.floor(AudioAnalyzer.PeakLevel * 1000)}`

        if (instance or conditional) and AudioAnalyzer.PeakLevel * 1000 > 7 then
            lookup[player] = 20
        end

        if lookup[player] > 0 then
            lookup[player] -= 1
        end

        if player ~= LocalPlayer and os.clock() - subtrahend >= 0.25 then
            updateVoiceRouting()
        end

        if player ~= LocalPlayer then
            local part = player.Character and player.Character.PrimaryPart
            local choice = if part then (part.Position - workspace.CurrentCamera.CFrame.Position).Magnitude else math.huge

            if choice > 16 and not instance_1 then
                local Faraway = v7.Faraway
                local color = Color3.new(0, 1, 0)
                Faraway.TextColor3 = color
                instance_1 = wire(AudioEqualizer, AudioEmitter)
            elseif choice <= 16 and instance_1 then
                v7.Faraway.TextColor3 = Color3.new(1, 0, 0)
                instance_1:Destroy()
                instance_1 = nil
            end
        end

        task.wait()
    end
end

local function enableCustomVoiceGraph() -- line: 359
    -- upvalues: v1 (ref), ReplicatedStorage (copy), ensureVoiceListener (copy), silenceOwnVoiceEmitter (copy)

    if v1 or not ReplicatedStorage:GetAttribute("CustomVoiceGraph") then
        return
    end

    v1 = true
    ensureVoiceListener()
    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(ensureVoiceListener)
    silenceOwnVoiceEmitter()
end

ReplicatedStorage:GetAttributeChangedSignal("CustomVoiceGraph"):Connect(enableCustomVoiceGraph)
enableCustomVoiceGraph()

if LocalPlayer.Character then
    task.spawn(onLocalCharacterAdded)
end

LocalPlayer.CharacterAdded:Connect(onLocalCharacterAdded)

for _, player in Players:GetPlayers() do
    task.spawn(onPlayerAdded, player)
end

Players.PlayerAdded:Connect(onPlayerAdded)

while true do
    updateRadioGui()

    if v1 then
        silenceOwnVoiceEmitter()
        refreshPoweredSpiritBoxes()
    end

    task.wait(0.2)
end
