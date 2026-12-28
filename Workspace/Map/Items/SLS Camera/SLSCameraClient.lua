-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local ReplicatedModules = ReplicatedStorage:WaitForChild("ReplicatedModules")
local LightingManager = require(ReplicatedModules:WaitForChild("LightingManager"))
local GhostVisibility = require(ReplicatedModules:WaitForChild("GhostVisibility"))
local Bindables = ReplicatedStorage:WaitForChild("Bindables")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local Base = Parent:WaitForChild("Base")
local SurfaceGui = Base:WaitForChild("Screen"):WaitForChild("SurfaceGui")
local SLSCameraUi = SurfaceGui:WaitForChild("SLSCameraUi")
local Glitch = SurfaceGui:WaitForChild("Glitch")
local Noise = Parent:WaitForChild("Noise")
local SLSCameraUi_1 = Noise:WaitForChild("SLSCameraUi")
local Img = Noise:WaitForChild("img")
local Disruption = Noise:WaitForChild("disruption")
local AnomalyOverlay = SLSCameraUi_1:WaitForChild("AnomalyOverlay")
local FlavourText = AnomalyOverlay:WaitForChild("FlavourText")
local Template = FlavourText:WaitForChild("Template")
local Beep = Base:WaitForChild("Beep")
local DANGER = Base:WaitForChild("DANGER")
local color = Color3.fromRGB(60, 255, 90)
local color_1 = Color3.fromRGB(185, 235, 195)
local color_2 = Color3.fromRGB(70, 255, 110)
local color_3 = Color3.fromRGB(4, 14, 8)
local dictionary = { SLS_GHOST = true, SLS_Sitting = true, SLS_Standing = true }
local array = {
    "Head",
    "UpperTorso",
    "LowerTorso",
    "LeftUpperArm",
    "LeftLowerArm",
    "LeftHand",
    "RightUpperArm",
    "RightLowerArm",
    "RightHand",
    "LeftUpperLeg",
    "LeftLowerLeg",
    "LeftFoot",
    "RightUpperLeg",
    "RightLowerLeg",
    "RightFoot"
}
local array_1 = {
    { "Head", "UpperTorso" },
    { "UpperTorso", "LowerTorso" },
    { "UpperTorso", "LeftUpperArm" },
    { "LeftUpperArm", "LeftLowerArm" },
    { "LeftLowerArm", "LeftHand" },
    { "UpperTorso", "RightUpperArm" },
    { "RightUpperArm", "RightLowerArm" },
    { "RightLowerArm", "RightHand" },
    { "LowerTorso", "LeftUpperLeg" },
    { "LeftUpperLeg", "LeftLowerLeg" },
    { "LeftLowerLeg", "LeftFoot" },
    { "LowerTorso", "RightUpperLeg" },
    { "RightUpperLeg", "RightLowerLeg" },
    { "RightLowerLeg", "RightFoot" }
}
local array_2 = {
    "Anomaly coordinates: X: %s, Y: %s, Z: %s.",
    "Entity distance: %s meters. Exercise caution.",
    "Spectral frequency: %s Hz - within anomaly range.",
    "Electromagnetic interference at %s m range.",
    "Entity detected: calibrating frame alignment...",
    "Movement registered: analyzing velocity patterns.",
    "Structural anomaly: limb formation incomplete.",
    "WARNING: Non-human movement detected.",
    "Attempting skeletal reconstruction...",
    "Calibration offset: +3.1 degrees. Adjusting...",
    "ERROR: Data instability detected in frame.",
    "Temperature drop recorded near anomaly.",
    "Light refraction inconsistent - potential entity cloaking.",
    "Recording anomaly for further analysis...",
    "Presence confirmed: manifesting energy spike.",
    "Infrared response logged at anomaly site.",
    "Limb ratio exceeds expected norms.",
    "Field distortion stabilizing: anomaly still active.",
    "Shadow contrast exceeds ambient levels.",
    "Scanning anomaly motion trajectory...",
    "Residual energy: spiking past safe threshold.",
    "Analyzing kinetic model of detected form.",
    "Contact duration increasing - anomaly may be hostile.",
    "Anomaly signature matches prior event.",
    "ERROR: Skeletal match unavailable for comparison."
}

local function deviceProject(part: userdata, vec1: Vector3, u1: Vector2) -- line: 158
    local v1 = part.CFrame:PointToObjectSpace(vec1)
    local opposite = -v1.Z

    if opposite < 0.1 then
        return nil, nil
    end

    local quotient = u1.X / u1.Y
    local quotient_1 = v1.X / (opposite * 0.5773502691896257 * quotient)
    local quotient = v1.Y / (opposite * 0.5773502691896257)

    return (quotient_1 * 0.5 + 0.5) * u1.X, (0.5 - quotient * 0.5) * u1.Y
end

local function deviceRay(part: userdata, n1: number, n2: number, u2: Vector2) -- line: 170
    local quotient = u2.X / u2.Y
    local vec3 = Vector3.new(
        (n1 * 2 - 1) * 0.5773502691896257 * quotient,
        (1 - n2 * 2) * 0.5773502691896257,
        -1
    )

    return part.CFrame.Position, part.CFrame:VectorToWorldSpace(vec3.Unit)
end

local function viewfinderProject(u3: userdata, vec2: Vector3, _: Vector2) -- line: 177
    local viewportPoint = u3:WorldToViewportPoint(vec2)

    if viewportPoint.Z <= 0.1 then
        return nil, nil
    end

    return viewportPoint.X, viewportPoint.Y
end

local function viewfinderRay(u4: userdata, n3: number, n4: number, u5: Vector2) -- line: 185
    local ray = u4:ViewportPointToRay(n3 * u5.X, n4 * u5.Y)

    return ray.Origin, ray.Direction
end

local function newCanvas(Parent: userdata, u6: Color3?) -- line: 192
    local SLSFeed_Frame = Instance.new("Frame")
    SLSFeed_Frame.Name = "SLSFeed"
    SLSFeed_Frame.Size = UDim2.fromScale(1, 1)
    SLSFeed_Frame.BorderSizePixel = 0
    SLSFeed_Frame.BackgroundColor3 = u6 or Color3.new()
    SLSFeed_Frame.BackgroundTransparency = if u6 then 0 else 1
    SLSFeed_Frame.ClipsDescendants = true
    SLSFeed_Frame.ZIndex = 0
    SLSFeed_Frame.Visible = false
    SLSFeed_Frame.Parent = Parent

    return SLSFeed_Frame
end

local function newView(u7: userdata, arg1) -- line: 206
    -- upvalues: color_2 (copy)

    local dictionary = {
        Canvas = u7,
        Columns = arg1.Columns,
        Rows = arg1.Rows,
        Dots = {},
        DotSize = arg1.DotSize,
        DotNear = arg1.DotNear,
        DotFar = arg1.DotFar,
        LineThickness = arg1.LineThickness,
        JointSize = arg1.JointSize,
        Lines = {},
        JointDots = {},
        Project = arg1.Project,
        Ray = arg1.Ray
    }

    for index = 1, dictionary.Rows do
        for index_1 = 1, dictionary.Columns do
            local Dot_Frame = Instance.new("Frame")
            Dot_Frame.Name = "Dot"
            Dot_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
            Dot_Frame.Position = UDim2.fromScale(
                (index_1 - 0.5) / dictionary.Columns,
                (index - 0.5) / dictionary.Rows
            )
            Dot_Frame.Size = UDim2.fromOffset(dictionary.DotSize, dictionary.DotSize)
            Dot_Frame.BorderSizePixel = 0
            Dot_Frame.BackgroundColor3 = color_2
            Dot_Frame.BackgroundTransparency = 1
            local UICorner = Instance.new("UICorner")
            UICorner.CornerRadius = UDim.new(0.5, 0)
            UICorner.Parent = Dot_Frame
            Dot_Frame.Parent = u7
            table.insert(dictionary.Dots, Dot_Frame)
        end
    end

    return dictionary
end

local dictionary_1 = newView(
    newCanvas(SLSCameraUi, color_3),
    {
        Columns = 16,
        Rows = 11,
        DotSize = 3,
        DotNear = 0.95,
        DotFar = 0.18,
        LineThickness = 2,
        JointSize = 6,
        Project = deviceProject,
        Ray = deviceRay
    }
)
Glitch.ZIndex = 3
local AnomalyBox_Frame = Instance.new("Frame")
AnomalyBox_Frame.Name = "AnomalyBox"
AnomalyBox_Frame.BackgroundTransparency = 1
AnomalyBox_Frame.ZIndex = 2
AnomalyBox_Frame.Visible = false
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = color
UIStroke.Thickness = 1
UIStroke.Parent = AnomalyBox_Frame
AnomalyBox_Frame.Parent = dictionary_1.Canvas
local SLSFeed_Frame = Instance.new("Frame")
SLSFeed_Frame.Name = "SLSFeed"
SLSFeed_Frame.Size = UDim2.fromScale(1, 1)
SLSFeed_Frame.BorderSizePixel = 0
SLSFeed_Frame.BackgroundColor3 = Color3.new()
SLSFeed_Frame.BackgroundTransparency = 1
SLSFeed_Frame.ClipsDescendants = true
SLSFeed_Frame.ZIndex = 0
SLSFeed_Frame.Visible = false
SLSFeed_Frame.Parent = SLSCameraUi_1
local dictionary_2 = newView(
    SLSFeed_Frame,
    {
        Columns = 24,
        Rows = 14,
        DotSize = 4,
        DotNear = 0.45,
        DotFar = 0.06,
        LineThickness = 3,
        JointSize = 12,
        Project = viewfinderProject,
        Ray = viewfinderRay
    }
)

local function acquireLine(t1: {[any]: any}, n5: number) -- line: 282
    local v2 = t1.Lines[n5]

    if not v2 then
        v2 = Instance.new("Frame")
        v2.Name = "Bone"
        v2.AnchorPoint = Vector2.new(0.5, 0.5)
        v2.BorderSizePixel = 0
        v2.ZIndex = 1
        v2.Parent = t1.Canvas
        t1.Lines[n5] = v2
    end

    return v2
end

local function acquireJoint(t2: {[any]: any}, n6: number) -- line: 296
    local v3 = t2.JointDots[n6]

    if not v3 then
        v3 = Instance.new("ImageLabel")
        v3.Name = "Joint"
        v3.AnchorPoint = Vector2.new(0.5, 0.5)
        v3.BackgroundTransparency = 1
        v3.Image = "rbxassetid://133370831314987"
        v3.Size = UDim2.fromOffset(t2.JointSize, t2.JointSize)
        v3.ZIndex = 2
        v3.Parent = t2.Canvas
        t2.JointDots[n6] = v3
    end

    return v3
end

local function hideFrom(t3: {[any]: any}, n7: number) -- line: 312
    for index = n7, #t3 do
        local v4 = t3[index]

        if v4.Visible then
            v4.Visible = false
        end
    end
end

local function clearView(t4: {[any]: any}) -- line: 321
    local Lines = t4.Lines

    for index = 1, #Lines do
        local v5 = Lines[index]

        if v5.Visible then
            v5.Visible = false
        end
    end

    Lines = t4.JointDots

    for index = 1, #Lines do
        local v6 = Lines[index]

        if v6.Visible then
            v6.Visible = false
        end
    end

    for _, val in t4.Dots do
        val.BackgroundTransparency = 1
    end
end

local function findReadouts(instance: userdata) -- line: 331
    return {
        Status = instance:FindFirstChild("CameraStatusLabel", true),
        Lifetime = instance:FindFirstChild("CameraLifetimeLabel", true),
        Visibility = instance:FindFirstChild("VisibilityIcon", true),
        Flaky = instance:FindFirstChild("FlakyIcon", true)
    }
end

local array_3 = { findReadouts(SLSCameraUi), (findReadouts(SLSCameraUi_1)) }

local function setReadouts(
    Text: string,
    Text_1: string,
    ImageTransparency: number,
    ImageTransparency_1: number
) -- line: 342
    -- upvalues: array_3 (copy)

    for _, val in array_3 do
        if val.Status then
            val.Status.Text = Text
        end

        if val.Lifetime then
            val.Lifetime.Text = Text_1
        end

        if val.Visibility then
            val.Visibility.ImageTransparency = ImageTransparency
        end

        if val.Flaky then
            val.Flaky.ImageTransparency = ImageTransparency_1
        end
    end
end

local function formatLifetime(n8: number) -- line: 359
    local floorValue = math.floor(n8)

    return string.format(
        "%02d:%02d:%02d",
        floorValue // 3600,
        floorValue // 60 % 60,
        floorValue % 60
    )
end

local v7 = false
local v8 = false
local Visible = false
local v9 = false
local v10 = false
local v11 = false
local subtrahend = 0
local connection
SLSCameraUi = {}
local lookup = setmetatable({}, { __mode = "k" })
local lookup_1 = {}
local v12
local v13
local subtrahend_1 = 0
local v14 = false
local v15 = false
local total = 0
local total_1 = 0
local total_2 = 0
local total_3 = 0
local total_4 = 0
local LayoutOrder = 10000
local v16 = 1
local v17 = false
local v18
local Volume = DANGER.Volume
local dictionary_3 = {
    LightInfluence = SurfaceGui.LightInfluence,
    Brightness = SurfaceGui.Brightness
}
local v19 = false
local list = {}
local Enabled
local v20 = false
local v21 = false
local total_5 = 0
local v22 = 0
local suffix
local v23 = 0
local SLSShutter_Sound = Instance.new("Sound")
SLSShutter_Sound.Name = "SLSShutter"
SLSShutter_Sound.SoundId = "rbxassetid://8847859504"
SLSShutter_Sound.Volume = 0.5
SLSShutter_Sound.Parent = script
local PhotoFlash_Frame = Instance.new("Frame")
PhotoFlash_Frame.Name = "PhotoFlash"
PhotoFlash_Frame.Position = UDim2.fromOffset(-100, -100)
PhotoFlash_Frame.Size = UDim2.new(1, 200, 1, 200)
PhotoFlash_Frame.BorderSizePixel = 0
PhotoFlash_Frame.BackgroundColor3 = Color3.new(1, 1, 1)
PhotoFlash_Frame.BackgroundTransparency = 1
PhotoFlash_Frame.ZIndex = 10
PhotoFlash_Frame.Visible = false
PhotoFlash_Frame.Parent = Noise
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.RespectCanCollide = true

local function considerChild(instance: userdata) -- line: 426
    -- upvalues: dictionary (copy), lookup_1 (copy)

    if instance:IsA("Model") and dictionary[instance.Name] then
        lookup_1[instance] = true
    end
end

for _, child in workspace:GetChildren() do
    if child:IsA("Model") and dictionary[child.Name] then
        lookup_1[child] = true
    end
end

workspace.ChildAdded:Connect(considerChild)
workspace.ChildRemoved:Connect(function(child: Instance) -- line: 436
    -- upvalues: lookup_1 (copy)

    lookup_1[child] = nil
end)

local function refreshOcclusionFilter() -- line: 441
    -- upvalues: Players (copy), lookup_1 (copy), raycastParams (copy)

    local list = {}

    for _, player in Players:GetPlayers() do
        if player.Character then
            table.insert(list, player.Character)
        end
    end

    for key in lookup_1 do
        table.insert(list, key)
    end

    do
        local Ghost = workspace:FindFirstChild("Ghost")

        if Ghost then
            table.insert(list, Ghost)
        end
    end
    do
        local GhostNode = workspace:FindFirstChild("GhostNode")

        if GhostNode then
            table.insert(list, GhostNode)
        end
    end
    local Map = workspace:FindFirstChild("Map")
    local conditional = Map and Map:FindFirstChild("Zones")

    if conditional then
        table.insert(list, conditional)
    end

    raycastParams.FilterDescendantsInstances = list
end

local function keybindHintsHandler() -- line: 470
    -- upvalues: LocalPlayer (copy)

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local instance = PlayerGui and PlayerGui:FindFirstChild("KeybindHints")
    local conditional = instance and instance:FindFirstChild("KeybindHintsHandler")

    if not conditional then
        return nil
    end

    local Success, Result = pcall(require, conditional)

    return if Success then Result else nil
end

local function setViewfinderHint(b1: boolean) -- line: 481
    -- upvalues: UserInputService (copy), LocalPlayer (copy)

    if not (not UserInputService.TouchEnabled or UserInputService.KeyboardEnabled or UserInputService.GamepadEnabled) then
        return
    end

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local instance = PlayerGui and PlayerGui:FindFirstChild("KeybindHints")
    PlayerGui = instance and instance:FindFirstChild("KeybindHintsHandler")
    local choice

    if not PlayerGui then
        choice = nil
    else
        local Success, Result = pcall(require, PlayerGui)
        choice = if Success then Result else nil
    end

    if not choice then
        return
    end

    if b1 then
        choice:CreateHint("Viewfinder", Enum.KeyCode.DPadUp)
    else
        choice:RemoveHint("Viewfinder")
    end
end

local function setKeybindHintsShown(b2: boolean) -- line: 496
    -- upvalues: LocalPlayer (copy), Enabled (ref)

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local instance = PlayerGui and PlayerGui:FindFirstChild("KeybindHints")

    if not instance or not instance:IsA("ScreenGui") then
        return
    end

    if b2 then
        if Enabled ~= nil then
            instance.Enabled = Enabled
            Enabled = nil
        end
    else
        if Enabled == nil then
            Enabled = instance.Enabled
        end

        instance.Enabled = false
    end
end

local function setDisrupted(Visible: boolean) -- line: 517
    -- upvalues: v17 (ref), v18 (ref), DANGER (copy), Volume (copy), TweenService (copy), Glitch (copy), Disruption (copy)

    if v17 == Visible then
        return
    end

    v17 = Visible

    if v18 then
        v18:Cancel()
        v18 = nil
    end

    if Visible then
        DANGER.Volume = Volume

        if not DANGER.IsPlaying then
            DANGER:Play()
        end
    elseif DANGER.IsPlaying then
        local track = TweenService:Create(DANGER, TweenInfo.new(1), { Volume = 0 })
        v18 = track
        track.Completed:Connect(function(playbackState: PlaybackState) -- line: 534
            -- upvalues: v18 (ref), track (copy), DANGER (copy), Volume (copy)

            if v18 == track and playbackState == Enum.PlaybackState.Completed then
                v18 = nil
                DANGER:Stop()
                DANGER.Volume = Volume
            end
        end)
        track:Play()
    end

    Glitch.Visible = Visible
    Disruption.Visible = Visible
    Disruption.ImageTransparency = if Visible then 0.3 else 1
end

local function stopDisruptionNow() -- line: 548
    -- upvalues: setDisrupted (copy), v18 (ref), DANGER (copy), Volume (copy)

    setDisrupted(false)

    if v18 then
        v18:Cancel()
        v18 = nil
    end

    DANGER:Stop()
    DANGER.Volume = Volume
end

local function isDisruptionEnabled() -- line: 558
    -- upvalues: ReplicatedStorage (copy)

    local Disruption = ReplicatedStorage:FindFirstChild("Disruption")

    return Disruption ~= nil and Disruption:IsA("BoolValue") and Disruption.Value
end

local function ghostDistance() -- line: 563
    -- upvalues: LocalPlayer (copy)

    local Ghost = workspace:FindFirstChild("Ghost")
    local part = Ghost and Ghost:FindFirstChild("HumanoidRootPart")
    local Character = LocalPlayer.Character
    local part_1 = Character and Character:FindFirstChild("HumanoidRootPart")

    if not part or not part_1 then
        return nil
    end

    return (part.Position - part_1.Position).Magnitude
end

local function clearFlavour() -- line: 576
    -- upvalues: FlavourText (copy), Template (copy), AnomalyOverlay (copy)

    for _, child in FlavourText:GetChildren() do
        if child:IsA("TextLabel") and child ~= Template then
            child:Destroy()
        end
    end

    AnomalyOverlay.Visible = false
end

local function setToolHidden(b3: boolean) -- line: 585
    -- upvalues: Parent (copy), list (copy)

    if b3 then
        for _, descendant in Parent:GetDescendants() do
            if descendant:IsA("BasePart") then
                if list[descendant] == nil then
                    list[descendant] = descendant.LocalTransparencyModifier
                end

                descendant.LocalTransparencyModifier = 1
            end
        end
    else
        for key, val in list do
            if key.Parent then
                key.LocalTransparencyModifier = val
            end
        end

        table.clear(list)
    end
end

local function enterViewfinder() -- line: 605
    -- upvalues: LocalPlayer (copy), Noise (copy), Img (copy), dictionary_2 (copy), dictionary_1 (copy), SurfaceGui (copy), setToolHidden (copy), Enabled (ref), Bindables (copy), v9 (ref), v19 (ref), LightingManager (copy), total_1 (ref)

    do
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if PlayerGui then
            Noise.Parent = PlayerGui
        end

        Noise.Enabled = true
        Img.Image = "rbxassetid://108344280940304"
        Img.Size = UDim2.fromScale(4, 4)
        Img.ImageTransparency = 0.82
        dictionary_2.Canvas.Visible = true
        dictionary_1.Canvas.Visible = false
        SurfaceGui.Enabled = false
        setToolHidden(true)
    end
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local instance = PlayerGui and PlayerGui:FindFirstChild("KeybindHints")

    if instance and instance:IsA("ScreenGui") then
        if Enabled == nil then
            Enabled = instance.Enabled
        end

        instance.Enabled = false
    end

    _G.NightVisionDisabled = true
    Bindables.ClientDisableNightVision:Fire()
    task.defer(function() -- line: 624
        -- upvalues: v9 (ref), v19 (ref), LightingManager (copy)

        if v9 and not v19 then
            LightingManager.applyEffect("SLSCamera")
            v19 = true
        end
    end)
    total_1 = 0
end

local function exitViewfinder() -- line: 633
    -- upvalues: Noise (copy), Parent (copy), dictionary_2 (copy), clearFlavour (copy), SurfaceGui (copy), list (copy), LocalPlayer (copy), Enabled (ref), PhotoFlash_Frame (copy), v19 (ref), LightingManager (copy), dictionary_1 (copy), Visible (ref), total_1 (ref)

    Noise.Parent = Parent
    dictionary_2.Canvas.Visible = false
    local Lines = dictionary_2.Lines

    for index = 1, #Lines do
        local v24 = Lines[index]

        if v24.Visible then
            v24.Visible = false
        end
    end

    Lines = dictionary_2.JointDots

    for index = 1, #Lines do
        local v25 = Lines[index]

        if v25.Visible then
            v25.Visible = false
        end
    end

    for _, val in dictionary_2.Dots do
        val.BackgroundTransparency = 1
    end

    clearFlavour()
    SurfaceGui.Enabled = Parent:GetAttribute("SLSOn") == true

    for key, val in list do
        if key.Parent then
            key.LocalTransparencyModifier = val
        end
    end

    table.clear(list)
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    Lines = PlayerGui and PlayerGui:FindFirstChild("KeybindHints")

    if Lines and Lines:IsA("ScreenGui") and Enabled ~= nil then
        Lines.Enabled = Enabled
        Enabled = nil
    end

    PhotoFlash_Frame.Visible = false

    if v19 then
        LightingManager.removeEffect()
        v19 = false
    end

    _G.NightVisionDisabled = false
    dictionary_1.Canvas.Visible = Visible
    total_1 = 0
end

local function recordFor(Model: userdata, IsAnomaly: boolean) -- line: 653
    -- upvalues: lookup (copy)

    local v26 = lookup[Model]

    if not v26 then
        v26 = {
            Model = Model,
            IsAnomaly = IsAnomaly,
            Distance = math.huge,
            Parts = {},
            InSight = {},
            Screen = {}
        }
        lookup[Model] = v26
    end

    return v26
end

local function track(character: userdata, b4: boolean, vec3: Vector3) -- line: 669
    -- upvalues: recordFor (copy), array (copy), raycastParams (copy), SLSCameraUi (copy)

    local part = character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart

    if not part or not part:IsA("BasePart") then
        return
    end

    local Magnitude = (part.Position - vec3).Magnitude

    if Magnitude > 15 then
        return
    end

    local v27 = recordFor(character, b4)
    v27.Distance = Magnitude

    for _, val in array do
        local part = character:FindFirstChild(val)

        if part and part:IsA("BasePart") then
            v27.Parts[val] = part
            v27.InSight[val] = workspace:Raycast(vec3, part.Position - vec3, raycastParams) == nil
        else
            v27.Parts[val] = nil
            v27.InSight[val] = false
        end
    end

    table.insert(SLSCameraUi, v27)
end

local function refreshTargets(part: userdata) -- line: 693
    -- upvalues: SLSCameraUi (copy), refreshOcclusionFilter (copy), lookup_1 (copy), track (copy), GhostVisibility (copy), LocalPlayer (copy), Players (copy)

    table.clear(SLSCameraUi)
    refreshOcclusionFilter()
    local Position = part.CFrame.Position

    for key in lookup_1 do
        if key.Parent then
            track(key, true, Position)
        end
    end

    local Ghost = workspace:FindFirstChild("Ghost")

    if Ghost and Ghost:IsA("Model") and GhostVisibility.isGhostInRange(LocalPlayer, part) then
        track(Ghost, true, Position)
    end

    for _, player in Players:GetPlayers() do
        if
            not (player == LocalPlayer or player:GetAttribute("AdminMode") or player:GetAttribute(
                "Stalking"
            ))
            and player.Character
        then
            track(player.Character, false, Position)
        end
    end
end

local function placeLine(
    part: userdata,
    u8: Vector2,
    u9: Vector2,
    n9: number,
    BackgroundColor3: Color3
) -- line: 719
    local difference = u9 - u8
    part.Position = UDim2.fromOffset((u8.X + u9.X) * 0.5, (u8.Y + u9.Y) * 0.5)
    part.Size = UDim2.fromOffset(difference.Magnitude, n9)
    part.Rotation = math.deg((math.atan2(difference.Y, difference.X)))
    part.BackgroundColor3 = BackgroundColor3
    part.Visible = true
end

local function drawBodies(t5: {[any]: any}, u10: userdata) -- line: 730
    -- upvalues: SLSCameraUi (copy), array (copy), color (copy), color_1 (copy), array_1 (copy), placeLine (copy), acquireJoint (copy)

    local AbsoluteSize = t5.Canvas.AbsoluteSize

    if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
        return nil, nil, nil
    end

    local count = 0
    local count_1 = 0
    local v28

    for _, val in SLSCameraUi do
        local count_2 = 0

        for _, val_1 in array do
            local part = val.Parts[val_1]
            local v29 = false

            if part and val.InSight[val_1] then
                local v30, v31 = t5.Project(u10, part.Position, AbsoluteSize)

                if v30 and v31 then
                    v29 = Vector2.new(v30, v31)

                    if
                        v30 >= 0
                        and v30 <= AbsoluteSize.X
                        and v31 >= 0
                        and v31 <= AbsoluteSize.Y
                    then
                        count_2 += 1
                    end
                end
            end

            val.Screen[val_1] = v29
        end

        local ImageColor3 = if val.IsAnomaly then color else color_1

        for _, val_1 in array_1 do
            local v32 = val.Screen[val_1[1]]
            local v33 = val.Screen[val_1[2]]

            if v32 and v33 then
                count += 1
                local v34 = t5.Lines[count]

                if not v34 then
                    v34 = Instance.new("Frame")
                    v34.Name = "Bone"
                    v34.AnchorPoint = Vector2.new(0.5, 0.5)
                    v34.BorderSizePixel = 0
                    v34.ZIndex = 1
                    v34.Parent = t5.Canvas
                    t5.Lines[count] = v34
                end

                placeLine(v34, v32, v33, t5.LineThickness, ImageColor3)
            end
        end

        for _, val_1 in array do
            local v35 = val.Screen[val_1]

            if v35 then
                count_1 += 1
                local part = acquireJoint(t5, count_1)
                part.Position = UDim2.fromOffset(v35.X, v35.Y)
                part.ImageColor3 = ImageColor3
                part.Visible = true
            end
        end

        if val.IsAnomaly and count_2 >= 4 and (not v28 or val.Distance < v28.Distance) then
            v28 = val
        end
    end

    local Lines = t5.Lines

    for index = count + 1, #Lines do
        local v36 = Lines[index]

        if v36.Visible then
            v36.Visible = false
        end
    end

    Lines = t5.JointDots

    for index = count_1 + 1, #Lines do
        local v37 = Lines[index]

        if v37.Visible then
            v37.Visible = false
        end
    end

    if not v28 then
        return nil, nil, nil
    end

    local vec2 = Vector2.new(math.huge, math.huge)
    local vec2_1 = Vector2.new(-math.huge, -math.huge)

    for _, val in v28.Screen do
        if val then
            vec2 = vec2:Min(val)
            vec2_1 = vec2_1:Max(val)
        end
    end

    return v28, vec2, vec2_1
end

local function refreshDots(t6: {[any]: any}, u11: userdata) -- line: 794
    -- upvalues: raycastParams (copy)

    local AbsoluteSize = t6.Canvas.AbsoluteSize

    if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
        return
    end

    local count = 0

    for index = 1, t6.Rows do
        for index_1 = 1, t6.Columns do
            count += 1
            local v38 = t6.Dots[count]
            local v39, factor = t6.Ray(
                u11,
                (index_1 - 0.5) / t6.Columns,
                (index - 0.5) / t6.Rows,
                AbsoluteSize
            )
            local raycastResult = workspace:Raycast(v39, factor * 24, raycastParams)

            if raycastResult then
                local difference = 1 - raycastResult.Distance / 24
                v38.BackgroundTransparency = 1 - (t6.DotFar + (t6.DotNear - t6.DotFar) * difference)
                local maximum = math.max(1, (math.round(t6.DotSize * (0.6 + 0.6 * difference))))
                v38.Size = UDim2.fromOffset(maximum, maximum)
            else
                v38.BackgroundTransparency = 1
            end
        end
    end
end

local function spawnFlavour(t7: {[any]: any}) -- line: 819
    -- upvalues: array_2 (copy), Template (copy), LayoutOrder (ref), FlavourText (copy)

    local part = t7.Parts.UpperTorso or t7.Model.PrimaryPart
    local choice = if part then part.Position else Vector3.new(0, 0, 0)
    local str = tostring(math.round(t7.Distance * 2.8) / 10)
    local randomValue = math.random(1, #array_2)
    local Text = array_2[randomValue]

    if randomValue == 1 then
        Text = string.format(
            Text,
            math.round(choice.X),
            math.round(choice.Y),
            (math.round(choice.Z))
        )
    elseif randomValue == 2 or randomValue == 4 then
        Text = string.format(Text, str)
    elseif randomValue == 3 then
        Text = string.format(Text, math.random(65, 75))
    end

    local instance = Template:Clone()
    instance.Name = "message"
    instance.LayoutOrder = LayoutOrder
    LayoutOrder -= 1
    instance.Text = Text
    instance.Visible = true
    instance.Parent = FlavourText
    task.delay(3, function() -- line: 840
        -- upvalues: instance (copy)

        if instance.Parent then
            instance:Destroy()
        end
    end)
end

local function placeOverlay(u12: Vector2, u13: Vector2) -- line: 847
    -- upvalues: AnomalyOverlay (copy), FlavourText (copy)

    local vec2 = Vector2.new(18, 18)
    local v40 = (u13 - u12 + vec2 * 2):Max(Vector2.new(70, 110))
    local product = (u12 + u13) * 0.5
    AnomalyOverlay.Size = UDim2.fromOffset(v40.X, v40.Y)
    AnomalyOverlay.Position = UDim2.fromOffset(product.X, product.Y)
    AnomalyOverlay.Visible = true
    FlavourText.AnchorPoint = Vector2.zero
    FlavourText.Size = UDim2.new(0, 240, 1, 0)

    if product.X - v40.X * 0.5 < 260 then
        FlavourText.Position = UDim2.new(1, 6, 0, 0)
    else
        FlavourText.Position = UDim2.new(0, -246, 0, 0)
    end
end

local function placeDeviceBox(u14: Vector2, u15: Vector2) -- line: 864
    -- upvalues: AnomalyBox_Frame (copy)

    local vec2 = Vector2.new(5, 5)
    local difference = u14 - vec2
    local sum = u15 - u14 + vec2 * 2
    AnomalyBox_Frame.Position = UDim2.fromOffset(difference.X, difference.Y)
    AnomalyBox_Frame.Size = UDim2.fromOffset(sum.X, sum.Y)
    AnomalyBox_Frame.Visible = true
end

local function onFocus(t8: {[any]: any}?) -- line: 874
    -- upvalues: v13 (ref), Bindables (copy), subtrahend_1 (ref), Beep (copy), ReplicatedStorage (copy), v14 (ref), v15 (ref)

    local conditional = t8 and t8.Model

    if conditional ~= v13 then
        v13 = conditional

        if conditional then
            Bindables.ObjectiveComplete:Fire("Detect the Paranormal using an SLS Camera")
        end
    end

    if not conditional then
        return
    end

    local clockTime = os.clock()

    if clockTime - subtrahend_1 >= 1 then
        subtrahend_1 = clockTime
        Beep:Play()
    end

    if conditional.Name == "SLS_GHOST" then
        local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

        if not v14 then
            local remoteEvent = Remotes and Remotes:FindFirstChild("PlayerDiscoveredSLSAnomaly")

            if remoteEvent then
                remoteEvent:FireServer()
                v14 = true
            end
        end

        if not v15 and conditional:GetAttribute("LeavingRoom") then
            local remoteEvent = Remotes and Remotes:FindFirstChild("PlayerSawSLSLeaveRoom")

            if remoteEvent then
                remoteEvent:FireServer()
                v15 = true
            end
        end
    end
end

local function updateReadouts() -- line: 911
    -- upvalues: subtrahend (ref), suffix (ref), v23 (ref), setReadouts (copy), v17 (ref), v16 (ref), v12 (ref), SLSCameraUi (copy)

    local floorValue = math.floor(os.clock() - subtrahend)
    local formattedText = string.format(
        "%02d:%02d:%02d",
        floorValue // 3600,
        floorValue // 60 % 60,
        floorValue % 60
    )

    if suffix and os.clock() < v23 then
        setReadouts("STATUS: " .. suffix, formattedText, 0, 0.7)
    elseif v17 then
        local joinedText = string.sub("ERROR", 1, v16 - 1) .. "#" .. string.sub("ERROR", v16 + 1)
        v16 = v16 % 5 + 1
        setReadouts("STATUS: " .. joinedText, formattedText, 0.7, if v16 % 2 == 0 then 0 else 0.5)
    elseif v12 then
        setReadouts(
            "STATUS: ANOMALY",
            formattedText,
            if math.floor(os.clock() * 4) % 2 == 0 then 0 else 0.4,
            0.7
        )
    elseif #SLSCameraUi > 0 then
        setReadouts("STATUS: TRACKING", formattedText, 0.25, 0.7)
    else
        setReadouts("STATUS: SCANNING", formattedText, 0.7, 0.7)
    end
end

local function showResult(s1: string?) -- line: 929
    -- upvalues: suffix (ref), v23 (ref), updateReadouts (copy)

    suffix = s1
    v23 = os.clock() + 1.5
    updateReadouts()
end

local function playPhotoFlash() -- line: 935
    -- upvalues: PhotoFlash_Frame (copy), TweenService (copy)

    local Settings = _G.Settings

    if type(Settings) == "table" and Settings.EpilepsyMode == true then
        return
    end

    PhotoFlash_Frame.BackgroundTransparency = 0.15
    PhotoFlash_Frame.Visible = true
    local track = TweenService:Create(
        PhotoFlash_Frame,
        TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { BackgroundTransparency = 1 }
    )
    track.Completed:Once(function() -- line: 943
        -- upvalues: PhotoFlash_Frame (copy)

        PhotoFlash_Frame.Visible = false
    end)
    track:Play()
end

local v41

local function getCaptureRemote() -- line: 950
    -- upvalues: v41 (ref), ReplicatedStorage (copy)

    if v41 and v41.Parent then
        return v41
    end

    local PhotoCameraService = ReplicatedStorage:FindFirstChild("PhotoCameraService")
    local instance = PhotoCameraService and PhotoCameraService:FindFirstChild("Events")
    local instance_1 = instance and instance:FindFirstChild("CaptureSLSPhoto")

    if instance_1 and instance_1:IsA("RemoteFunction") then
        v41 = instance_1
    end

    return v41
end

local function capturePhoto() -- line: 964
    -- upvalues: getCaptureRemote (copy), v20 (ref), v21 (ref), SLSShutter_Sound (copy), playPhotoFlash (copy), suffix (ref), v23 (ref), updateReadouts (copy), v22 (ref), total_5 (ref)

    local CurrentCamera = workspace.CurrentCamera
    local remoteFunction = getCaptureRemote()

    if not CurrentCamera or not remoteFunction then
        return
    end

    v20 = true
    local Success, Result, v42 = pcall(
        remoteFunction.InvokeServer,
        remoteFunction,
        CurrentCamera.CFrame
    )

    if Success and Result == true then
        v21 = true
        game:GetService("SoundService"):PlayLocalSound(SLSShutter_Sound)
        playPhotoFlash()
        suffix = "PHOTO SAVED"
        v23 = os.clock() + 1.5
        updateReadouts()
    elseif Success and v42 == "Duplicate" then
        v21 = true
        suffix = "ALREADY REGISTERED"
        v23 = os.clock() + 1.5
        updateReadouts()
    elseif Success and v42 == "Full" then
        v21 = true
    end

    v22 = os.clock() + 3
    total_5 = 0
    v20 = false
end

local function updateAutoCapture(part: userdata, t9: {[any]: any}?, n10: number) -- line: 989
    -- upvalues: v21 (ref), v20 (ref), v17 (ref), array (copy), total_5 (ref), v22 (ref), capturePhoto (copy)

    if v21 or v20 or v17 then
        return
    end

    local v43 = false

    if t9 and t9.Model.Name == "SLS_GHOST" then
        local part_1 = part.CFrame

        for _, val in array do
            local part = t9.Parts[val]

            if part and t9.InSight[val] then
                local difference = part.Position - part_1.Position

                if
                    difference.Magnitude > 0
                    and part_1.LookVector:Dot(difference.Unit) >= 0.984807753012208
                then
                    v43 = true
                    break
                end
            end
        end
    end

    if not v43 then
        total_5 = 0
    else
        total_5 += n10

        if total_5 >= 0.5 and os.clock() >= v22 then
            task.spawn(capturePhoto)
        end
    end
end

local function step(n11: number) -- line: 1019
    -- upvalues: v9 (ref), dictionary_2 (copy), dictionary_1 (copy), total (ref), refreshTargets (copy), total_1 (ref), refreshDots (copy), drawBodies (copy), v12 (ref), updateAutoCapture (copy), AnomalyBox_Frame (copy), placeOverlay (copy), total_4 (ref), spawnFlavour (copy), placeDeviceBox (copy), AnomalyOverlay (copy), clearFlavour (copy), setToolHidden (copy), total_2 (ref), LocalPlayer (copy), setDisrupted (copy), ReplicatedStorage (copy), onFocus (copy), updateReadouts (copy), total_3 (ref), Img (copy), v17 (ref), Disruption (copy), Glitch (copy)

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local choice = if v9 then dictionary_2 else dictionary_1
    total -= n11

    if total <= 0 then
        total = 0.06666666666666667
        refreshTargets(CurrentCamera)
    end

    total_1 -= n11

    if total_1 <= 0 then
        total_1 = 0.1
        refreshDots(choice, CurrentCamera)
    end

    local v44, v45, v46 = drawBodies(choice, CurrentCamera)
    v12 = v44
    updateAutoCapture(CurrentCamera, v44, n11)

    if v44 and v45 and v46 then
        if v9 then
            AnomalyBox_Frame.Visible = false
            placeOverlay(v45, v46)
            total_4 -= n11

            if total_4 <= 0 then
                total_4 = math.random(12, 30) / 100
                spawnFlavour(v44)
            end
        else
            placeDeviceBox(v45, v46)
        end
    else
        AnomalyBox_Frame.Visible = false

        if AnomalyOverlay.Visible then
            clearFlavour()
        end
    end

    if v9 then
        setToolHidden(true)
    end

    total_2 -= n11

    if total_2 <= 0 then
        total_2 = 0.1
        local Ghost = workspace:FindFirstChild("Ghost")
        local part = Ghost and Ghost:FindFirstChild("HumanoidRootPart")
        Ghost = LocalPlayer.Character
        local part_1 = Ghost and Ghost:FindFirstChild("HumanoidRootPart")
        local choice = if part and part_1 then (part.Position - part_1.Position).Magnitude else nil
        local Disruption = ReplicatedStorage:FindFirstChild("Disruption")
        setDisrupted(
            Disruption ~= nil and Disruption:IsA("BoolValue") and Disruption.Value and choice ~= nil and choice <= 25
        )
        onFocus(v12)
        updateReadouts()
    end

    total_3 -= n11

    if total_3 <= 0 then
        total_3 = 0.05

        if v9 then
            Img.Position = UDim2.fromScale(
                0.5 + math.random(-75, 75) / 100,
                0.5 + math.random(-75, 75) / 100
            )
        end

        if v17 then
            Disruption.Position = UDim2.fromScale(
                0.5 + math.random(-75, 75) / 100,
                0.5 + math.random(-75, 75) / 100
            )
            Disruption.ImageTransparency = math.random(20, 40) / 100
            Glitch.ImageTransparency = math.random(30, 60) / 100
        end
    end
end

local refresh

local function onViewAction(_, arg2) -- line: 1092
    -- upvalues: v11 (ref), refresh (ref)

    if arg2 == Enum.UserInputState.Begin then
        v11 = not v11
        task.defer(refresh)
    end

    return Enum.ContextActionResult.Sink
end

local function startCamera() -- line: 1100
    -- upvalues: subtrahend (ref), total (ref), total_1 (ref), total_2 (ref), total_3 (ref), total_4 (ref), SurfaceGui (copy), dictionary_1 (copy), UserInputService (copy), LocalPlayer (copy), ContextActionService (copy), onViewAction (copy), connection (ref), RunService (copy), step (copy)

    subtrahend = os.clock()
    total, total_1, total_2, total_3, total_4 = 0, 0, 0, 0, 0
    SurfaceGui.LightInfluence = 0
    SurfaceGui.Brightness = 1.6
    dictionary_1.Canvas.Visible = true

    if
        not UserInputService.TouchEnabled
        or UserInputService.KeyboardEnabled
        or UserInputService.GamepadEnabled
    then
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local instance = PlayerGui and PlayerGui:FindFirstChild("KeybindHints")
        PlayerGui = instance and instance:FindFirstChild("KeybindHintsHandler")
        local choice

        if not PlayerGui then
            choice = nil
        else
            local Success, Result = pcall(require, PlayerGui)
            choice = if Success then Result else nil
        end

        if choice then
            choice:CreateHint("Viewfinder", Enum.KeyCode.DPadUp)
        end
    end

    ContextActionService:BindAction("SLSViewfinder", onViewAction, true, Enum.KeyCode.DPadUp)
    ContextActionService:SetTitle("SLSViewfinder", "VIEW")

    if connection then
        connection:Disconnect()
    end

    connection = RunService.RenderStepped:Connect(step)
end

local function stopCamera() -- line: 1115
    -- upvalues: connection (ref), ContextActionService (copy), UserInputService (copy), LocalPlayer (copy), v11 (ref), setDisrupted (copy), v18 (ref), DANGER (copy), Volume (copy), dictionary_1 (copy), AnomalyBox_Frame (copy), SLSCameraUi (copy), v12 (ref), v13 (ref), SurfaceGui (copy), dictionary_3 (copy), setReadouts (copy)

    if connection then
        connection:Disconnect()
        connection = nil
    end

    ContextActionService:UnbindAction("SLSViewfinder")

    if
        not UserInputService.TouchEnabled
        or UserInputService.KeyboardEnabled
        or UserInputService.GamepadEnabled
    then
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local instance = PlayerGui and PlayerGui:FindFirstChild("KeybindHints")
        PlayerGui = instance and instance:FindFirstChild("KeybindHintsHandler")
        local choice

        if not PlayerGui then
            choice = nil
        else
            local Success, Result = pcall(require, PlayerGui)
            choice = if Success then Result else nil
        end

        if choice then
            choice:RemoveHint("Viewfinder")
        end
    end

    v11 = false
    setDisrupted(false)

    if v18 then
        v18:Cancel()
        v18 = nil
    end

    DANGER:Stop()
    DANGER.Volume = Volume
    dictionary_1.Canvas.Visible = false
    AnomalyBox_Frame.Visible = false
    local Lines = dictionary_1.Lines

    for index = 1, #Lines do
        local v47 = Lines[index]

        if v47.Visible then
            v47.Visible = false
        end
    end

    Lines = dictionary_1.JointDots

    for index = 1, #Lines do
        local v48 = Lines[index]

        if v48.Visible then
            v48.Visible = false
        end
    end

    for _, val in dictionary_1.Dots do
        val.BackgroundTransparency = 1
    end

    table.clear(SLSCameraUi)
    v12 = nil
    v13 = nil
    SurfaceGui.LightInfluence = dictionary_3.LightInfluence
    SurfaceGui.Brightness = dictionary_3.Brightness
    setReadouts("STATUS: OK", "00:00:00", 0.25, 0.25)
end

function refresh() -- line: 1135
    -- upvalues: LocalPlayer (copy), v7 (ref), v8 (ref), Parent (copy), v10 (ref), v11 (ref), v9 (ref), exitViewfinder (copy), Visible (ref), startCamera (copy), stopCamera (copy), enterViewfinder (copy)

    local Character = LocalPlayer.Character
    local conditional = v7 and not v8 and Parent:GetAttribute("SLSOn") == true and _G.ViewingCameras ~= true and Character ~= nil and Parent.Parent == Character
    local conditional_1 = conditional and (v10 or v11)

    if v9 and not conditional_1 then
        v9 = false
        exitViewfinder()
    end

    if conditional ~= Visible then
        Visible = conditional

        if conditional then
            startCamera()
        else
            stopCamera()
        end
    end

    if conditional_1 and not v9 then
        v9 = true
        enterViewfinder()
    end
end

Parent:GetAttributeChangedSignal("SLSOn"):Connect(function() -- line: 1163
    -- upvalues: v8 (ref), refresh (ref)

    v8 = false
    refresh()
end)
Bindables:WaitForChild("ClientDisableSLSCamera").Event:Connect(function() -- line: 1168
    -- upvalues: v8 (ref), refresh (ref)

    v8 = true
    refresh()
end)

local function isViewfinderToggle() -- line: 1174
    local Settings = _G.Settings

    return type(Settings) == "table" and Settings.ToggleViewfinder == true
end

UserInputService.InputBegan:Connect(
    function(input: InputObject, gameProcessedEvent: boolean) -- line: 1179
        -- upvalues: v7 (ref), Visible (ref), v11 (ref), v10 (ref), refresh (ref)

        if
            input.UserInputType == Enum.UserInputType.MouseButton2
            and v7
            and not gameProcessedEvent
        then
            local Settings = _G.Settings

            if type(Settings) == "table" and Settings.ToggleViewfinder == true then
                if Visible then
                    v11 = not v11
                end
            else
                v10 = true
                v11 = false
            end

            refresh()
        end
    end
)
UserInputService.InputEnded:Connect(function(input: InputObject) -- line: 1193
    -- upvalues: v10 (ref), refresh (ref)

    if input.UserInputType == Enum.UserInputType.MouseButton2 and v10 then
        v10 = false
        refresh()
    end
end)

local function release() -- line: 1200
    -- upvalues: v7 (ref), v10 (ref), v11 (ref), refresh (ref), Noise (copy), Parent (copy)

    v7 = false
    v10 = false
    v11 = false
    refresh()
    Noise.Parent = Parent
end

Parent.Equipped:Connect(function() -- line: 1208
    -- upvalues: v7 (ref), v8 (ref), refresh (ref)

    v7 = true
    v8 = false
    refresh()
end)
Parent.Unequipped:Connect(release)

local function watchCharacter(instance: userdata) -- line: 1216
    -- upvalues: release (copy)

    local Humanoid = instance:WaitForChild("Humanoid", 10)

    if Humanoid and Humanoid:IsA("Humanoid") then
        Humanoid.Died:Connect(release)
    end
end

if LocalPlayer.Character then
    task.spawn(watchCharacter, LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(watchCharacter)
LocalPlayer.CharacterRemoving:Connect(release)
task.spawn(function() -- line: 1230
    -- upvalues: Parent (copy), refresh (ref)

    local v49 = false

    while Parent.Parent do
        local matches = _G.ViewingCameras == true

        if matches ~= v49 then
            v49 = matches
            refresh()
        end

        task.wait(0.5)
    end
end)
