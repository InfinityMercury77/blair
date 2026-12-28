-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local t1 = {}
local color = Color3.fromRGB(205, 42, 38)
local color_1 = Color3.fromRGB(226, 221, 234)
local color_2 = Color3.fromRGB(10, 6, 20)
local color_3 = Color3.fromRGB(205, 196, 255)
local dictionary = {
    KillImpact = "BellToll",
    KillRiser = "HorrorRiser",
    ReviveCountdown = "TickTock",
    PriestessChoir = "highPriestess/HighPriestess_HolyChoir",
    PriestessAmbience = "highPriestess/HighPriestess_Ambience",
    PriestessShimmer = {
        "highPriestess/HighPriestess_Shimmer1",
        "highPriestess/HighPriestess_Shimmer2"
    },
    PriestessWake = "highPriestess/HighPriestess_SoftShimmer"
}

local function findDeathSound(text: string) -- line: 83
    -- upvalues: ReplicatedStorage (copy)

    local SFX = ReplicatedStorage:FindFirstChild("SFX")
    local instance = SFX and SFX:FindFirstChild("Death")

    for _, part in string.split(text, "/") do
        instance = instance and instance:FindFirstChild(part)
    end

    if instance and instance:IsA("Sound") then
        return instance
    end

    return nil
end

local dictionary_1 = { KillImpact = 0.08 }
local ReverbType_ConcertHall = Enum.ReverbType.ConcertHall
local dictionary_2 = {
    Afterlife = "Your spirit lingers...",
    Revive = "...but something drags you back."
}
local array = { "KillImpact" }

function t1.cloneCue(s1: string, Parent: userdata) -- line: 97
    -- upvalues: dictionary (copy), findDeathSound (copy), dictionary_1 (copy)

    local v1 = dictionary[s1]

    if v1 == nil then
        warn(`[DeathSequence] unknown sound cue {s1}`)

        return nil
    end

    local choice = if type(v1) == "table" then v1[math.random(1, #v1)] else v1
    local instance = findDeathSound(choice)

    if not instance then
        warn(`[DeathSequence] sound for cue {s1} missing: SFX.Death/{choice}`)

        return nil
    end

    local v2 = instance:Clone()
    v2.Looped = false
    v2.TimePosition = dictionary_1[s1] or 0
    v2.Parent = Parent

    return v2
end

function t1.playWhenLoaded(track: userdata) -- line: 121
    if track.IsLoaded then
        track:Play()
    else
        task.spawn(function() -- line: 126
            -- upvalues: track (copy)

            local sum = os.clock() + 5

            while not track.IsLoaded and track.Parent and sum > os.clock() do
                task.wait(0.05)
            end

            if track.Parent then
                track:Play()
            end
        end)
    end
end

function t1.playCue(s2: string, u1: userdata) -- line: 138
    -- upvalues: t1 (copy)

    local instance = t1.cloneCue(s2, u1)

    if not instance then
        return nil
    end

    instance.Ended:Once(function() -- line: 143
        -- upvalues: instance (copy)

        instance:Destroy()
    end)
    instance.Stopped:Once(function() -- line: 147
        -- upvalues: instance (copy)

        if instance.Parent then
            instance:Destroy()
        end
    end)
    task.delay(60, function() -- line: 153
        -- upvalues: instance (copy)

        if instance.Parent and not instance.IsPlaying then
            instance:Destroy()
        end
    end)
    t1.playWhenLoaded(instance)

    return instance
end

function t1.fadeOutSound(self: userdata?, n1: number) -- line: 163
    -- upvalues: TweenService (copy)

    if not self or not self.Parent then
        return
    end

    if n1 <= 0 then
        self:Destroy()
    else
        local track = TweenService:Create(
            self,
            TweenInfo.new(n1, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
            { Volume = 0 }
        )
        track.Completed:Once(function() -- line: 172
            -- upvalues: self (copy)

            if self.Parent then
                self:Destroy()
            end
        end)
        track:Play()
    end
end

local v3 = false

function t1.setKillActive(b1: boolean) -- line: 187
    -- upvalues: v3 (ref)

    v3 = b1
end

function t1.isKillActive() -- line: 191
    -- upvalues: v3 (ref)

    return v3
end

local dictionary
local count = 0
local v4
local list = {}

local function playCardTween(u2: userdata, u3: userdata, t2: {[any]: any}) -- line: 212
    -- upvalues: TweenService (copy), list (copy)

    local track = TweenService:Create(u2, u3, t2)
    table.insert(list, track)
    track:Play()

    return track
end

local function cancelCardTweens() -- line: 219
    -- upvalues: list (copy)

    for _, val in list do
        val:Cancel()
    end

    table.clear(list)
end

local function makeCardLabel(
    Parent: userdata,
    Name: string,
    arg1,
    TextColor3: Color3,
    MaxTextSize: number,
    Position: UDim2,
    Size: UDim2
) -- line: 226
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = Name
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = Position
    TextLabel.Size = Size
    TextLabel.BackgroundTransparency = 1
    TextLabel.FontFace = Font.new("rbxasset://fonts/families/Kalam.json", arg1)
    TextLabel.TextColor3 = TextColor3
    TextLabel.TextScaled = true
    TextLabel.TextTransparency = 1
    TextLabel.Text = ""
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
    UITextSizeConstraint.MaxTextSize = MaxTextSize
    UITextSizeConstraint.Parent = TextLabel
    TextLabel.Parent = Parent

    return TextLabel
end

local function ensureCard() -- line: 245
    -- upvalues: dictionary (ref), LocalPlayer (copy), makeCardLabel (copy), color (copy), color_1 (copy)

    if dictionary and dictionary.gui.Parent then
        return dictionary
    end

    local Parent = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild(
        "PlayerGui",
        8
    )

    if not Parent then
        return nil
    end

    local DeathCard_ScreenGui = Instance.new("ScreenGui")
    DeathCard_ScreenGui.Name = "DeathCard"
    DeathCard_ScreenGui.DisplayOrder = 1000001
    DeathCard_ScreenGui.IgnoreGuiInset = true
    DeathCard_ScreenGui.ResetOnSpawn = false
    DeathCard_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    DeathCard_ScreenGui.Enabled = false
    local v5 = makeCardLabel(
        DeathCard_ScreenGui,
        "Title",
        Enum.FontWeight.Bold,
        color,
        120,
        UDim2.fromScale(0.5, 0.45),
        UDim2.fromScale(0.8, 0.15)
    )
    v5.Text = "YOU DIED"
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = v5
    local Rule_Frame = Instance.new("Frame")
    Rule_Frame.Name = "Rule"
    Rule_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Rule_Frame.Position = UDim2.fromScale(0.5, 0.535)
    Rule_Frame.Size = UDim2.new(0, 0, 0, 2)
    Rule_Frame.BorderSizePixel = 0
    Rule_Frame.BackgroundColor3 = color
    Rule_Frame.BackgroundTransparency = 1
    do
        local UIGradient = Instance.new("UIGradient")
        UIGradient.Transparency = NumberSequence.new(
            {
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(1, 1)
            }
        )
        UIGradient.Parent = Rule_Frame
        Rule_Frame.Parent = DeathCard_ScreenGui
    end
    local subtitle = makeCardLabel(
        DeathCard_ScreenGui,
        "Subtitle",
        Enum.FontWeight.Regular,
        color_1,
        36,
        UDim2.fromScale(0.5, 0.585),
        UDim2.fromScale(0.7, 0.055)
    )
    DeathCard_ScreenGui.Parent = Parent
    dictionary = {
        gui = DeathCard_ScreenGui,
        title = v5,
        scale = UIScale,
        rule = Rule_Frame,
        subtitle = subtitle
    }

    return dictionary
end

function t1.showCard(s3: string) -- line: 293
    -- upvalues: ensureCard (copy), count (ref), list (copy), v4 (ref), dictionary_2 (copy), TweenService (copy), t1 (copy), playCardTween (copy), cancelCardTweens (copy)

    local v6 = ensureCard()

    if not v6 then
        return
    end

    count += 1
    local v7 = count
    cancelCardTweens()
    v4 = os.clock()
    v6.title.TextTransparency = 1
    v6.scale.Scale = 1.14
    v6.rule.Size = UDim2.new(0, 0, 0, 2)
    v6.rule.BackgroundTransparency = 1
    v6.subtitle.TextTransparency = 1
    v6.subtitle.Text = dictionary_2[s3] or "Your spirit lingers..."
    v6.gui.Enabled = true
    playCardTween(
        v6.title,
        TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { TextTransparency = 0 }
    )
    playCardTween(
        v6.scale,
        TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
        { Scale = 1 }
    )
    task.delay(0.45, function() -- line: 313
        -- upvalues: v7 (copy), count (ref), v6 (copy), TweenService (copy), list (copy), playCardTween (copy)

        if v7 ~= count then
            return
        end

        playCardTween(
            v6.rule,
            TweenInfo.new(1.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
            { Size = UDim2.new(0.3, 0, 0, 2), BackgroundTransparency = 0 }
        )
    end)
    task.delay(1.1, function() -- line: 322
        -- upvalues: v7 (copy), count (ref), v6 (copy), TweenService (copy), list (copy), playCardTween (copy)

        if v7 ~= count then
            return
        end

        playCardTween(
            v6.subtitle,
            TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { TextTransparency = 0 }
        )
    end)
    task.delay(16, function() -- line: 328
        -- upvalues: v7 (copy), count (ref), v4 (ref), t1 (copy)

        if v7 == count and v4 then
            t1.hideCard(1)
        end
    end)
end

function t1.hideCard(n2: number?) -- line: 335
    -- upvalues: dictionary (ref), v4 (ref), count (ref), list (copy), TweenService (copy), playCardTween (copy), cancelCardTweens (copy)

    local v8 = dictionary

    if not v8 or not v4 then
        return
    end

    count += 1
    local v9 = count
    v4 = nil
    cancelCardTweens()
    local alternative = n2 or 0.8

    if alternative <= 0 then
        v8.gui.Enabled = false

        return
    end

    local tweenInfo = TweenInfo.new(alternative, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    playCardTween(v8.title, tweenInfo, { TextTransparency = 1 })
    playCardTween(v8.subtitle, tweenInfo, { TextTransparency = 1 })
    playCardTween(v8.rule, tweenInfo, { BackgroundTransparency = 1 })
    task.delay(alternative, function() -- line: 354
        -- upvalues: v9 (copy), count (ref), v8 (copy)

        if v9 == count then
            v8.gui.Enabled = false
        end
    end)
end

function t1.isCardShowing() -- line: 361
    -- upvalues: v4 (ref)

    return v4 ~= nil
end

function t1.waitForCard(n3: number) -- line: 368
    -- upvalues: v4 (ref), v3 (ref)

    local sum = os.clock() + 5

    while not v4 and v3 and sum > os.clock() do
        task.wait(0.1)
    end

    local addend = v4

    if not addend then
        return
    end

    local difference = addend + n3 - os.clock()

    if difference > 0 then
        task.wait(difference)
    end
end

local color = Color3.fromRGB(236, 200, 140)
local vec2 = Vector2.new(0.07, 0.045)

function t1.showPriestessVision(Parent: userdata, n4: number) -- line: 413
    -- upvalues: ReplicatedStorage (copy), color (copy), vec2 (copy), RunService (copy), TweenService (copy)

    local Assets = ReplicatedStorage:FindFirstChild("Assets")
    local instance = Assets and Assets:FindFirstChild("Scenes")
    local instance_1 = instance and instance:FindFirstChild("TheHighPriestess")

    if not instance_1 or not instance_1:IsA("Model") then
        warn("[DeathSequence] ReplicatedStorage.Assets.Scenes.TheHighPriestess missing; no vision")

        return nil
    end

    local instance = instance_1:Clone()

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("Light") then
            descendant:Destroy()
        end
    end

    local _, boundingSize = instance:GetBoundingBox()

    if boundingSize.Y > 0 then
        instance:ScaleTo(instance:GetScale() * (14 / boundingSize.Y))
    end

    local Head = instance:FindFirstChild("Head")
    local choice = if Head and Head:IsA("BasePart") then Head.CFrame.LookVector else Vector3.new(0, 0, -1)
    local vec3 = Vector3.new(choice.X, 0, choice.Z)

    if vec3.Magnitude > 0.01 then
        vec3 = vec3.Unit
    else
        vec3 = Vector3.new(0, 0, -1)
    end

    local boundingCFrame, boundingSize = instance:GetBoundingBox()
    local Position = boundingCFrame.Position
    local product = boundingSize.Y * 0.5 / 0.36397023426620234 * 1.3

    local function makeLayer(Name: string, u4: userdata, n5: number, ZIndex: number) -- line: 446
        -- upvalues: color (copy)

        local ViewportFrame = Instance.new("ViewportFrame")
        ViewportFrame.Name = Name
        ViewportFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        ViewportFrame.Position = UDim2.fromScale(0.5, 0.5)
        ViewportFrame.Size = UDim2.fromScale(n5, n5)
        ViewportFrame.BackgroundTransparency = 1
        ViewportFrame.ZIndex = ZIndex
        ViewportFrame.ImageColor3 = color
        ViewportFrame.ImageTransparency = 1
        ViewportFrame.Ambient = Color3.fromRGB(200, 178, 145)
        ViewportFrame.LightColor = Color3.fromRGB(255, 232, 185)
        ViewportFrame.LightDirection = Vector3.new(-0.3, -1, -0.6)
        local Camera = Instance.new("Camera")
        Camera.FieldOfView = 40
        Camera.Parent = ViewportFrame
        ViewportFrame.CurrentCamera = Camera
        u4.Parent = ViewportFrame

        return ViewportFrame, Camera
    end

    local PriestessVision_Frame = Instance.new("Frame")
    PriestessVision_Frame.Name = "PriestessVision"
    PriestessVision_Frame.BackgroundTransparency = 1
    PriestessVision_Frame.Size = UDim2.fromScale(1, 1)
    PriestessVision_Frame.ZIndex = 30
    local part, part_1 = makeLayer("Figure", instance, 1, 31)
    local part_2, part_3 = makeLayer("Echo", instance:Clone(), 1.06, 30)
    part.Parent = PriestessVision_Frame
    part_2.Parent = PriestessVision_Frame
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Rotation = 25
    UIGradient.Transparency = NumberSequence.new(
        {
            NumberSequenceKeypoint.new(0, 0.45),
            NumberSequenceKeypoint.new(0.42, 0.4),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(0.58, 0.4),
            NumberSequenceKeypoint.new(1, 0.45)
        }
    )
    UIGradient.Offset = Vector2.new(-1, 0)
    UIGradient.Parent = part

    local function frameAt(n6: number) -- line: 491
        -- upvalues: vec3 (ref), boundingSize (copy), Position (copy), product (copy), part_1 (copy), part_3 (copy), vec2 (copy), part (copy), part_2 (copy)

        local product_1 = math.sin(n6 * 0.6) * 0.06981317007977318
        local factor = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), product_1):VectorToWorldSpace(
            vec3
        )
        local difference = 1.08 - math.min(n6 / 6, 1) * 0.08
        local vec3 = Vector3.new(0, math.sin(n6 * 0.9) * boundingSize.Y * 0.01, 0)
        do
            local cframe = CFrame.lookAt(Position + factor * product * difference + vec3, Position)
            part_1.CFrame = cframe
            part_3.CFrame = cframe
        end

        local function drift(n7: number) -- line: 503
            -- upvalues: vec2 (copy)

            local sum = math.sin(n7 * 0.42) * vec2.X + math.sin(n7 * 1.1) * vec2.X * 0.2
            local product = math.sin(n7 * 0.84 + 0.6) * vec2.Y

            return UDim2.fromScale(0.5 + sum, 0.5 + product), math.sin(n7 * 0.42 + 0.4) * 3
        end

        local Position, Rotation = drift(n6)
        local Position_1, Rotation_1 = drift(n6 - 0.45)
        part.Position = Position
        part.Rotation = Rotation
        part_2.Position = Position_1
        part_2.Rotation = Rotation_1
    end

    frameAt(0)
    local clockTime = os.clock()
    local RenderSteppedConnection
    RenderSteppedConnection = RunService.RenderStepped:Connect(function() -- line: 519
        -- upvalues: PriestessVision_Frame (copy), RenderSteppedConnection (ref), frameAt (copy), clockTime (copy)

        if not PriestessVision_Frame.Parent then
            RenderSteppedConnection:Disconnect()
        else
            frameAt(os.clock() - clockTime)
        end
    end)
    PriestessVision_Frame.Parent = Parent
    local list = {}

    local function play(u5: userdata, u6: userdata, t3: {[any]: any}) -- line: 529
        -- upvalues: TweenService (copy), list (copy)

        local track = TweenService:Create(u5, u6, t3)
        table.insert(list, track)
        track:Play()

        return track
    end

    local tweenInfo = TweenInfo.new(
        math.max(n4, 0.05),
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.Out
    )
    play(
        UIGradient,
        TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1),
        { Offset = Vector2.new(1, 0) }
    )
    local v10 = play(part, tweenInfo, { ImageTransparency = 0.78 })
    play(part_2, tweenInfo, { ImageTransparency = 0.9 })
    local v11 = false
    v10.Completed:Once(function(arg2) -- line: 542
        -- upvalues: v11 (ref), part (copy), TweenService (copy), list (copy), part_2 (copy), play (copy)

        if v11 or arg2 ~= Enum.PlaybackState.Completed then
            return
        end

        play(
            part,
            TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            { ImageTransparency = 0.86 }
        )
        play(
            part_2,
            TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            { ImageTransparency = 0.98, Size = UDim2.fromScale(1.1, 1.1) }
        )
    end)

    local function destroy() -- line: 556
        -- upvalues: RenderSteppedConnection (ref), PriestessVision_Frame (copy)

        RenderSteppedConnection:Disconnect()
        PriestessVision_Frame:Destroy()
    end

    return {
        fadeOut = function(n8: number) --[[ fadeOut ]] -- line: 562
            -- upvalues: v11 (ref), list (copy), PriestessVision_Frame (copy), RenderSteppedConnection (ref), TweenService (copy), part_2 (copy), part (copy), destroy (copy)

            if v11 then
                return
            end

            v11 = true

            for _, val in list do
                val:Cancel()
            end

            if n8 <= 0 or not PriestessVision_Frame.Parent then
                destroy()

                return
            end

            local tweenInfo = TweenInfo.new(n8, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            TweenService:Create(part_2, tweenInfo, { ImageTransparency = 1 }):Play()
            local track = TweenService:Create(part, tweenInfo, { ImageTransparency = 1 })
            track.Completed:Once(destroy)
            track:Play()
        end
    }
end

local instance
local list = {}
local list_1 = {}
local count = 0
local instance_1
local connection
local instance_2
local AmbientReverb

local function cancelVeilTweens() -- line: 596
    -- upvalues: list_1 (copy)

    for _, val in list_1 do
        val:Cancel()
    end

    table.clear(list_1)
end

local function playVeilTween(u7: userdata, u8: userdata, t4: {[any]: any}) -- line: 603
    -- upvalues: TweenService (copy), list_1 (copy)

    local track = TweenService:Create(u7, u8, t4)
    table.insert(list_1, track)
    track:Play()

    return track
end

local function makeEdge(
    Parent: userdata,
    Name: string,
    AnchorPoint: Vector2,
    Position: UDim2,
    Size: UDim2,
    Rotation: number
) -- line: 612
    -- upvalues: color_2 (copy)

    local Frame = Instance.new("Frame")
    Frame.Name = Name
    Frame.AnchorPoint = AnchorPoint
    Frame.Position = Position
    Frame.Size = Size
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = color_2
    Frame.BackgroundTransparency = 1
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Rotation = Rotation
    UIGradient.Transparency = NumberSequence.new(
        {
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.5, 0.72),
            NumberSequenceKeypoint.new(1, 1)
        }
    )
    UIGradient.Parent = Frame
    Frame.Parent = Parent

    return Frame
end

local function destroyVeilGui() -- line: 633
    -- upvalues: instance (ref), list (copy)

    if instance then
        instance:Destroy()
    end

    instance = nil
    table.clear(list)
end

local function stopMotes() -- line: 641
    -- upvalues: connection (ref), instance_1 (ref)

    if connection then
        connection:Disconnect()
        connection = nil
    end

    if instance_1 then
        instance_1:Destroy()
        instance_1 = nil
    end
end

local function startMotes() -- line: 653
    -- upvalues: connection (ref), instance_1 (ref), ReplicatedStorage (copy), color_3 (copy), RunService (copy), stopMotes (copy)

    stopMotes()
    local Assets = ReplicatedStorage:FindFirstChild("Assets")
    local instance = Assets and Assets:FindFirstChild("Particles")
    local instance_2 = instance and instance:FindFirstChild("Orb")

    if not instance_2 or not instance_2:IsA("ParticleEmitter") then
        return
    end

    local AfterlifeMotes_Part = Instance.new("Part")
    AfterlifeMotes_Part.Name = "AfterlifeMotes"
    AfterlifeMotes_Part.Anchored = true
    AfterlifeMotes_Part.CanCollide = false
    AfterlifeMotes_Part.CanQuery = false
    AfterlifeMotes_Part.CanTouch = false
    AfterlifeMotes_Part.CastShadow = false
    AfterlifeMotes_Part.Transparency = 1
    AfterlifeMotes_Part.Size = Vector3.new(28, 14, 28)
    do
        local part = instance_2:Clone()
        part.Name = "Motes"
        part.Shape = Enum.ParticleEmitterShape.Box
        part.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
        part.Rate = 9
        part.Lifetime = NumberRange.new(5, 8)
        part.Speed = NumberRange.new(0.15, 0.5)
        part.SpreadAngle = Vector2.new(180, 180)
        part.Acceleration = Vector3.new(0, 0.12, 0)
        part.Drag = 0.4
        part.RotSpeed = NumberRange.new(-20, 20)
        part.Size = NumberSequence.new(
            {
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.25, 0.14),
                NumberSequenceKeypoint.new(1, 0.05)
            }
        )
        part.Transparency = NumberSequence.new(
            {
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.3, 0.35),
                NumberSequenceKeypoint.new(0.75, 0.5),
                NumberSequenceKeypoint.new(1, 1)
            }
        )
        part.Color = ColorSequence.new(color_3)
        part.LightEmission = 1
        part.LightInfluence = 0
        part.LockedToPart = false
        part.Enabled = true
        part.Parent = AfterlifeMotes_Part
    end
    local CurrentCamera = workspace.CurrentCamera
    AfterlifeMotes_Part.CFrame = CFrame.new(CurrentCamera.CFrame.Position)
    AfterlifeMotes_Part.Parent = CurrentCamera
    instance_1 = AfterlifeMotes_Part
    connection = RunService.RenderStepped:Connect(function() -- line: 705
        -- upvalues: AfterlifeMotes_Part (copy)

        AfterlifeMotes_Part.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position)
    end)
end

local function clearWakeBlur() -- line: 710
    -- upvalues: instance_2 (ref)

    if instance_2 then
        instance_2:Destroy()
        instance_2 = nil
    end
end

function t1.applyVeil(self: {[any]: any}?) -- line: 719
    -- upvalues: count (ref), list_1 (copy), instance (ref), list (copy), LocalPlayer (copy), makeEdge (copy), TweenService (copy), startMotes (copy), AmbientReverb (ref), SoundService (copy), ReverbType_ConcertHall (copy), instance_2 (ref), Lighting (copy), playVeilTween (copy), cancelVeilTweens (copy), destroyVeilGui (copy), clearWakeBlur (copy)

    local alternative = self and self.fade or 2
    local conditional = self and self.wake == true
    count += 1
    local v12 = count
    cancelVeilTweens()
    destroyVeilGui()
    local Parent = LocalPlayer:FindFirstChild("PlayerGui") or LocalPlayer:WaitForChild(
        "PlayerGui",
        8
    )

    if not Parent or v12 ~= count then
        return
    end

    do
        local AfterlifeVeil_ScreenGui = Instance.new("ScreenGui")
        AfterlifeVeil_ScreenGui.Name = "AfterlifeVeil"
        AfterlifeVeil_ScreenGui.DisplayOrder = 1
        AfterlifeVeil_ScreenGui.IgnoreGuiInset = true
        AfterlifeVeil_ScreenGui.ResetOnSpawn = false
        AfterlifeVeil_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        table.insert(
            list,
            (makeEdge(
                AfterlifeVeil_ScreenGui,
                "Top",
                Vector2.new(0, 0),
                UDim2.fromScale(0, 0),
                UDim2.fromScale(1, 0.34),
                90
            ))
        )
        table.insert(
            list,
            (makeEdge(
                AfterlifeVeil_ScreenGui,
                "Bottom",
                Vector2.new(0, 1),
                UDim2.fromScale(0, 1),
                UDim2.fromScale(1, 0.34),
                270
            ))
        )
        table.insert(
            list,
            (makeEdge(
                AfterlifeVeil_ScreenGui,
                "Left",
                Vector2.new(0, 0),
                UDim2.fromScale(0, 0),
                UDim2.fromScale(0.255, 1),
                0
            ))
        )
        table.insert(
            list,
            (makeEdge(
                AfterlifeVeil_ScreenGui,
                "Right",
                Vector2.new(1, 0),
                UDim2.fromScale(1, 0),
                UDim2.fromScale(0.255, 1),
                180
            ))
        )
        AfterlifeVeil_ScreenGui.Parent = Parent
        instance = AfterlifeVeil_ScreenGui
    end
    local tweenInfo = TweenInfo.new(
        math.max(alternative, 0.05),
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.Out
    )
    local tweenInfo_1 = TweenInfo.new(
        4.5,
        Enum.EasingStyle.Sine,
        Enum.EasingDirection.InOut,
        -1,
        true
    )

    for _, val in list do
        playVeilTween(val, tweenInfo, { BackgroundTransparency = 0.12 })
    end

    task.delay(alternative, function() -- line: 752
        -- upvalues: v12 (copy), count (ref), list (copy), tweenInfo_1 (copy), TweenService (copy), list_1 (copy), playVeilTween (copy)

        if v12 ~= count then
            return
        end

        for _, val in list do
            if val.Parent then
                playVeilTween(val, tweenInfo_1, { BackgroundTransparency = 0.4 })
            end
        end
    end)
    startMotes()

    if AmbientReverb == nil then
        AmbientReverb = SoundService.AmbientReverb
    end

    SoundService.AmbientReverb = ReverbType_ConcertHall
    clearWakeBlur()

    if conditional then
        local AfterlifeWakeBlur_BlurEffect = Instance.new("BlurEffect")
        AfterlifeWakeBlur_BlurEffect.Name = "AfterlifeWakeBlur"
        AfterlifeWakeBlur_BlurEffect.Size = 22
        AfterlifeWakeBlur_BlurEffect.Parent = Lighting
        instance_2 = AfterlifeWakeBlur_BlurEffect
        playVeilTween(
            AfterlifeWakeBlur_BlurEffect,
            TweenInfo.new(alternative + 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { Size = 0 }
        ).Completed:Once(function() -- line: 778
            -- upvalues: instance_2 (ref), AfterlifeWakeBlur_BlurEffect (copy), clearWakeBlur (copy)

            if instance_2 == AfterlifeWakeBlur_BlurEffect then
                clearWakeBlur()
            end
        end)
    end
end

function t1.removeVeil(self: {[any]: any}?) -- line: 787
    -- upvalues: count (ref), list_1 (copy), connection (ref), instance_1 (ref), instance_2 (ref), AmbientReverb (ref), SoundService (copy), instance (ref), list (copy), TweenService (copy), playVeilTween (copy), stopMotes (copy), cancelVeilTweens (copy), destroyVeilGui (copy), clearWakeBlur (copy)

    local alternative = self and self.fade or 0.8
    count += 1
    local v13 = count
    cancelVeilTweens()
    stopMotes()
    clearWakeBlur()

    if AmbientReverb ~= nil then
        SoundService.AmbientReverb = AmbientReverb
        AmbientReverb = nil
    end

    if not instance then
        return
    end

    if alternative <= 0 then
        destroyVeilGui()
    else
        local tweenInfo = TweenInfo.new(alternative, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

        for _, val in list do
            playVeilTween(val, tweenInfo, { BackgroundTransparency = 1 })
        end

        task.delay(alternative, function() -- line: 811
            -- upvalues: v13 (copy), count (ref), instance (ref), list (copy), destroyVeilGui (copy)

            if v13 == count then
                destroyVeilGui()
            end
        end)
    end
end

task.defer(function() -- line: 820
    -- upvalues: array (copy), t1 (copy), SoundService (copy)

    for _, val in array do
        local v14 = t1.cloneCue(val, SoundService)

        if v14 then
            v14.Name = `DeathCueWarm_{val}`
            v14.Volume = 0
        end
    end
end)

return t1
