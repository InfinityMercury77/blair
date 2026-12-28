-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Parent = script.Parent
local Humanoid = Parent:WaitForChild("Humanoid")
local HumanoidRootPart = Parent:WaitForChild("HumanoidRootPart")
Parent:WaitForChild("Head")
local playerFromCharacter = Players:GetPlayerFromCharacter(Parent)
local PlayerGui = playerFromCharacter:WaitForChild("PlayerGui")
local mouse = playerFromCharacter:GetMouse()
local tbl = {
    PlayerGui:WaitForChild("MobileUI"),
    PlayerGui:WaitForChild("KeybindHints"),
    PlayerGui:WaitForChild("Radio")
}
local t1 = {}
local instance = PlayerGui:WaitForChild("Cutscene")
local Black = instance:WaitForChild("Black")
local Label = instance:WaitForChild("Label")
local Type = instance:WaitForChild("Type")
local CurrentCamera = workspace.CurrentCamera
local v1 = true
local v2 = false

function Cutscene(instance_1) -- line: 28
    -- upvalues: instance (copy), v1 (ref), v2 (ref), Label (copy), UserInputService (copy), mouse (copy), tbl (copy), t1 (copy), Type (copy), Debris (copy), CurrentCamera (copy), TweenService (copy), Black (copy)

    local v3 = false
    instance.Enabled = true
    local t2 = {}

    local function DisconnectAll() -- line: 33
        -- upvalues: t2 (copy)

        for _, val in pairs(t2) do
            val:Disconnect()
        end
    end

    local function OnSkip() -- line: 39
        -- upvalues: v1 (ref), v2 (ref), Label (copy), t2 (copy), DisconnectAll (copy)

        if v1 == true then
            v1 = false
            v2 = true
            Label.Text = ""
            DisconnectAll()
        end
    end

    local function OnInputBegan(arg1, _) -- line: 48
        -- upvalues: v1 (ref), v2 (ref), Label (copy), t2 (copy), OnSkip (copy)

        if arg1.KeyCode == Enum.KeyCode.ButtonA then
            OnSkip()
        end
    end

    local InputBeganConnection = UserInputService.InputBegan:Connect(OnInputBegan)
    local TouchTapConnection = UserInputService.TouchTap:Connect(OnSkip)
    do
        local Button1DownConnection = mouse.Button1Down:Connect(OnSkip)
        table.insert(t2, InputBeganConnection)
        table.insert(t2, TouchTapConnection)
        table.insert(t2, Button1DownConnection)

        for _, val in pairs(tbl) do
            if val.Enabled == true then
                val.Enabled = false
                table.insert(t1, val)
            end
        end
    end

    local function PlayTypeSFX() -- line: 69
        -- upvalues: Type (copy), instance (copy), Debris (copy)

        local track = Type:Clone()
        track.Parent = instance
        track:Play()
        Debris:AddItem(track, track.TimeLength)
    end

    local RealName = workspace:WaitForChild("Map"):GetAttribute("RealName")
    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    do
        local part = instance_1:WaitForChild("1")
        CurrentCamera.CFrame = CFrame.lookAt(part.Position, part:WaitForChild("LookAt").Position)
    end
    local track = workspace:WaitForChild("Map"):WaitForChild("CutsceneMusic"):Clone()
    track.Parent = instance
    local Volume = track.Volume
    track.Volume = 0
    track:Play()
    task.spawn(function() -- line: 88
        -- upvalues: v2 (ref), v3 (ref), TweenService (copy), track (copy)

        repeat
            task.wait()
        until v2 or v3

        TweenService:Create(
            track,
            TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            { Volume = 0 }
        ):Play()
    end)
    TweenService:Create(
        track,
        TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
        { Volume = Volume }
    ):Play()
    Label.Text = ""
    Label.Visible = true
    TweenService:Create(
        Label,
        TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
        { TextTransparency = 0 }
    ):Play()
    TweenService:Create(
        Black,
        TweenInfo.new(8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
        { BackgroundTransparency = 1 }
    ):Play()
    task.delay(2, function() -- line: 115
        -- upvalues: v2 (ref), Label (copy), RealName (copy), Type (copy), instance (copy), Debris (copy), PlayTypeSFX (copy)

        if v2 == true then
            Label.Text = ""

            return
        end

        for index = 1, string.len(RealName) do
            if v2 == true then
                break
            end

            Label.Text = string.sub(RealName, 1, index)
            PlayTypeSFX()
            task.wait(0.3)
        end

        task.wait(3)

        if v2 == true then
            return
        end

        PlayTypeSFX()
        Label.Text = ""
    end)

    for index = 1, #instance_1:GetChildren() do
        if index == #instance_1:GetChildren() or v2 == true then
            break
        end

        local Magnitude = (instance_1:WaitForChild(index).Position - instance_1:WaitForChild(
            index + 1
        ).Position).Magnitude
        local cframe = CFrame.lookAt(
            instance_1:WaitForChild(index + 1).Position,
            instance_1[index + 1]:WaitForChild("LookAt").Position
        )
        local track = TweenService:Create(
            CurrentCamera,
            TweenInfo.new(
                Magnitude / 2,
                Enum.EasingStyle.Linear,
                Enum.EasingDirection.Out,
                0,
                false,
                0
            ),
            { CFrame = cframe }
        )
        track:Play()

        for _ = Magnitude / 2, 0, -0.1 do
            if v2 == true then
                track:Cancel()
                break
            end

            task.wait(0.1)
        end
    end

    TweenService:Create(
        Black,
        TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
        { BackgroundTransparency = 0 }
    ):Play()

    if v2 == false then
        task.wait(1)
    end

    v3 = true
    task.delay(1, function() -- line: 167
        -- upvalues: TweenService (copy), Black (copy), track (copy), Debris (copy), t1 (copy)

        TweenService:Create(
            Black,
            TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            { BackgroundTransparency = 1 }
        ):Play()
        TweenService:Create(
            track,
            TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
            { Volume = 0 }
        ):Play()
        Debris:AddItem(track, 5)
        task.wait(1)

        for _, val in pairs(t1) do
            val.Enabled = true
        end
    end)
end

do
    local CameraPoints = workspace:WaitForChild("Map"):FindFirstChild("CameraPoints")

    if
        not (not CameraPoints or playerFromCharacter:GetAttribute("CutsceneActive") or playerFromCharacter:GetAttribute(
            "CutsceneFinished"
        ) == true or RunService:IsStudio())
        and (not _G.Settings or not _G.Settings.SkipCutscenes)
    then
        playerFromCharacter:SetAttribute("CutsceneActive", true)
        Cutscene(CameraPoints)
    end

    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    playerFromCharacter:SetAttribute("CutsceneActive", false)
    playerFromCharacter:SetAttribute("CutsceneFinished", true)
end
local math_abs = math.abs
local math_rad = math.rad
local _ = math.deg
_G.VideoCamera = false
local dictionary = {
    Enabled = true,
    UpperTorso = nil,
    LeftUpperArm = nil,
    RightUpperArm = nil,
    CurrentTorsoRotation = 0,
    TargetTorsoRotation = 0,
    CurrentArmRotation = 0,
    TargetArmRotation = 0,
    RotationSmoothing = 0.15,
    MaxTorsoRotation = 45,
    MaxArmRotation = 60,
    RootJoint = nil,
    LeftShoulder = nil,
    RightShoulder = nil,
    OriginalRootC0 = nil,
    OriginalLeftShoulderC0 = nil,
    OriginalRightShoulderC0 = nil
}
local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

if not Remotes then
    Remotes = Instance.new("Folder")
    Remotes.Name = "Remotes"
    Remotes.Parent = ReplicatedStorage
end

local BodyRotation = Remotes:FindFirstChild("BodyRotation")

if not BodyRotation then
    BodyRotation = Instance.new("RemoteEvent")
    BodyRotation.Name = "BodyRotation"
    BodyRotation.Parent = Remotes
end

task.spawn(function() -- line: 242
    -- upvalues: Parent (copy), dictionary (copy), HumanoidRootPart (copy)

    repeat
        task.wait(0.1)
    until Parent:FindFirstChild("UpperTorso") or Parent:FindFirstChild("Torso")

    dictionary.UpperTorso = Parent:FindFirstChild("UpperTorso")

    if not dictionary.UpperTorso then
        dictionary.UpperTorso = Parent:FindFirstChild("Torso")
    end

    if dictionary.UpperTorso then
        dictionary.RootJoint = HumanoidRootPart:FindFirstChild("RootJoint") or HumanoidRootPart:FindFirstChild(
            "Root"
        ) or Parent:FindFirstChild("RootJoint") or Parent:FindFirstChild("Root")

        if dictionary.RootJoint and dictionary.RootJoint:IsA("Motor6D") then
            dictionary.OriginalRootC0 = dictionary.RootJoint.C0
        else
            warn("[BodyRotation] RootJoint not found!")
        end

        dictionary.LeftUpperArm = Parent:FindFirstChild("LeftUpperArm")
        dictionary.RightUpperArm = Parent:FindFirstChild("RightUpperArm")

        if not dictionary.LeftUpperArm then
            dictionary.LeftUpperArm = Parent:FindFirstChild("Left Arm")
        end

        if not dictionary.RightUpperArm then
            dictionary.RightUpperArm = Parent:FindFirstChild("Right Arm")
        end

        if dictionary.LeftUpperArm then
            dictionary.LeftShoulder = dictionary.UpperTorso:FindFirstChild("LeftShoulder") or dictionary.LeftUpperArm:FindFirstChild(
                "LeftShoulder"
            ) or Parent:FindFirstChild("LeftShoulder")

            if dictionary.LeftShoulder and dictionary.LeftShoulder:IsA("Motor6D") then
                dictionary.OriginalLeftShoulderC0 = dictionary.LeftShoulder.C0
            end
        end

        if dictionary.RightUpperArm then
            dictionary.RightShoulder = dictionary.UpperTorso:FindFirstChild("RightShoulder") or dictionary.RightUpperArm:FindFirstChild(
                "RightShoulder"
            ) or Parent:FindFirstChild("RightShoulder")

            if dictionary.RightShoulder and dictionary.RightShoulder:IsA("Motor6D") then
                dictionary.OriginalRightShoulderC0 = dictionary.RightShoulder.C0
            end
        end
    end
end)
local tbl = {
    Enabled = true,
    WalkingSpeed = 6,
    BackwardsSpeed = 4,
    SidewaysSpeed = 5,
    DiagonalSpeed = 5,
    RunningSpeed = 11,
    RunningFOV = 90
}
local dictionary_1 = { Allowed = true, ActiviationKey = Enum.KeyCode.Home }
local denominator = 0.2
local factor = denominator
local v4 = 85
local cframe = CFrame.new(0, 0.7, 0)
local v5 = 3
local total = v5
local v6 = false
local subtrahend

function WaitForMap() -- line: 328
    repeat
        task.wait()
    until workspace:FindFirstChild("Map"):FindFirstChild("Van"):FindFirstChild("Misc"):FindFirstChild(
        "FloorHitbox"
    )
end

WaitForMap()
local v7 = false

function ApplyWimp() -- line: 335
    -- upvalues: v7 (ref), v5 (ref), tbl (ref)

    if v7 == false then
        v7 = true
        v5 = 6
        tbl = {
            Enabled = true,
            WalkingSpeed = 6,
            BackwardsSpeed = 4,
            SidewaysSpeed = 5,
            DiagonalSpeed = 5,
            RunningSpeed = 12.5,
            RunningFOV = 90
        }
    end
end

local Kit = playerFromCharacter:WaitForChild("Kit")
Kit.Changed:Connect(function(_) -- line: 353
    -- upvalues: Kit (copy)

    if Kit.Value == "The Wimp" then
        ApplyWimp()
    end
end)

if Kit.Value == "The Wimp" then
    ApplyWimp()
end

function ApplyChallenge() -- line: 363
    -- upvalues: tbl (ref), v4 (ref), Humanoid (copy)

    warn("Applying challenge")
    tbl.WalkingSpeed /= 1.5
    tbl.DiagonalSpeed /= 1.5
    tbl.BackwardsSpeed /= 1.5
    tbl.SidewaysSpeed /= 1.5
    tbl.RunningSpeed = tbl.WalkingSpeed
    tbl.RunningFOV = v4
    Humanoid.WalkSpeed = tbl.walkingspeed
end

if ReplicatedStorage.ActiveChallenges:FindFirstChild("slowPlayer") then
    ApplyChallenge()
end

ReplicatedStorage.ActiveChallenges.ChildAdded:Connect(function(child: Instance) -- line: 379
    if child.Name == "slowPlayer" then
        ApplyChallenge()
    end
end)

local function applyadmin() -- line: 385
    -- upvalues: tbl (ref)

    tbl.WalkingSpeed = 20
    tbl.BackwardsSpeed = 15
    tbl.DiagonalSpeed = 15
    tbl.SidewaysSpeed = 15
    tbl.RunningSpeed = 50
end

playerFromCharacter:GetAttributeChangedSignal("AdminMode"):Connect(applyadmin)

if playerFromCharacter:GetAttribute("AdminMode") then
    applyadmin()
end

local function applydeath() -- line: 398
    -- upvalues: playerFromCharacter (copy), tbl (ref)

    if playerFromCharacter.Dead.Value and not playerFromCharacter:GetAttribute("AdminMode") then
        tbl.WalkingSpeed = 15
        tbl.BackwardsSpeed = 12
        tbl.DiagonalSpeed = 12
        tbl.SidewaysSpeed = 12
        tbl.RunningSpeed = 20
    end
end

playerFromCharacter:WaitForChild("Dead").Changed:Connect(applydeath)

if playerFromCharacter.Dead.Value then
    applydeath()
end

local copy = table.clone(tbl)
ReplicatedStorage.Bindables.ChangeStaminaDuration.OnClientEvent:Connect(
    function(arguments: number) -- line: 416
        -- upvalues: total (ref), v5 (ref)

        total = math.min(total, arguments)
        v5 = arguments
    end
)
ReplicatedStorage.Bindables.DrainSprintStamina.OnClientEvent:Connect(function() -- line: 421
    -- upvalues: total (ref), subtrahend (ref)

    total = 0
    subtrahend = tick()
end)
playerFromCharacter:GetAttributeChangedSignal("speed"):Connect(function() -- line: 426
    -- upvalues: playerFromCharacter (copy), tbl (ref), copy (ref), applydeath (copy)

    local Speed = playerFromCharacter:GetAttribute("speed")

    if not Speed then
        tbl = copy

        if playerFromCharacter.Dead.Value then
            applydeath()
        end

        return
    end

    tbl.WalkingSpeed = Speed
    tbl.RunningSpeed = Speed + 5
    tbl.DiagonalSpeed = math.clamp(Speed - 1, 0, 100)
    tbl.SidewaysSpeed = math.clamp(Speed - 1, 0, 100)
    tbl.BackwardsSpeed = math.clamp(Speed - 2, 0, 100)
end)

function UpdateCharacter() -- line: 443
    -- upvalues: Parent (copy)

    for _, child in pairs(Parent:GetChildren()) do
        if child.Name == "Head" then
            child.Transparency = 1
            child.CanCollide = false
            local Face = child:FindFirstChild("face")

            if Face then
                Face.Transparency = 1
            end
        end

        if child.Name == "HeadCam" then
            for _, child in pairs(child:GetChildren()) do
                if child:IsA("BasePart") then
                    child.Transparency = 1
                end
            end
        end

        if child:IsA("Accessory") then
            local Handle = child:FindFirstChild("Handle")

            if Handle then
                Handle.Transparency = 1
                Handle.CanCollide = false
            end
        end

        if child:IsA("Hat") then
            local Handle = child:FindFirstChild("Handle")

            if Handle then
                Handle.Transparency = 1
                Handle.CanCollide = false
            end
        end
    end
end

function lerp(arg2, arg3, arg4) -- line: 489
    return arg2 * (1 - arg4) + arg3 * arg4
end

ReplicatedStorage = { AngleX = 0, AngleY = 0 }
local subtrahend_1 = 0

local function UpdateBodyRotation(arg5, AngleY) -- line: 498
    -- upvalues: dictionary (copy), playerFromCharacter (copy), math_rad (copy), subtrahend_1 (ref), ReplicatedStorage (copy), BodyRotation (ref)

    if not dictionary.Enabled or not dictionary.UpperTorso or playerFromCharacter.Dead.Value then
        return
    end

    local clampedValue = math.clamp(arg5, -dictionary.MaxTorsoRotation, dictionary.MaxTorsoRotation)
    dictionary.TargetTorsoRotation = clampedValue
    dictionary.CurrentTorsoRotation = lerp(
        dictionary.CurrentTorsoRotation,
        dictionary.TargetTorsoRotation,
        dictionary.RotationSmoothing
    )

    if dictionary.RootJoint and dictionary.OriginalRootC0 then
        local cframe = CFrame.Angles(math_rad(dictionary.CurrentTorsoRotation), 0, 0)
        dictionary.RootJoint.C0 = dictionary.OriginalRootC0 * cframe
    end

    if dictionary.LeftUpperArm and dictionary.RightUpperArm then
        dictionary.TargetArmRotation = clampedValue * 1.1
        dictionary.CurrentArmRotation = lerp(
            dictionary.CurrentArmRotation,
            dictionary.TargetArmRotation,
            dictionary.RotationSmoothing
        )
        local clampedValue = math.clamp(
            dictionary.CurrentArmRotation,
            -dictionary.MaxArmRotation,
            dictionary.MaxArmRotation
        )

        if dictionary.LeftShoulder and dictionary.OriginalLeftShoulderC0 then
            local cframe = CFrame.Angles(math_rad(clampedValue * 0.3), 0, 0)
            dictionary.LeftShoulder.C0 = dictionary.OriginalLeftShoulderC0 * cframe
        end

        if dictionary.RightShoulder and dictionary.OriginalRightShoulderC0 then
            local cframe = CFrame.Angles(math_rad(clampedValue * 0.3), 0, 0)
            dictionary.RightShoulder.C0 = dictionary.OriginalRightShoulderC0 * cframe
        end
    end

    local now = tick()

    if
        now - subtrahend_1 >= 0.05
        and math.abs(clampedValue - ReplicatedStorage.AngleX) + math.abs(
            AngleY - ReplicatedStorage.AngleY
        ) > 0.5
    then
        BodyRotation:FireServer(clampedValue, AngleY)
        ReplicatedStorage.AngleX = clampedValue
        ReplicatedStorage.AngleY = AngleY
        subtrahend_1 = now
    end
end

function CameraSetup() -- line: 565
    -- upvalues: v4 (ref), denominator (ref), math_abs (copy), UserInputService (copy), dictionary_1 (copy), playerFromCharacter (copy), Parent (copy), math_rad (copy), cframe (copy), HumanoidRootPart (copy), UpdateBodyRotation (copy), tbl (ref), Humanoid (copy), subtrahend (ref), total (ref), v5 (ref), v6 (ref), factor (copy), RunService (copy)

    repeat
        task.wait()
    until workspace.CurrentCamera

    local CurrentCamera = workspace.CurrentCamera
    local total_1
    local minuend
    local total_2 = 0
    local minuend_1 = 0
    local v8 = 0
    local minuend_2 = 0
    local v9 = false
    _G.freemouse = false
    local v10 = false
    local v11 = false
    local v12 = false
    local v13 = false
    local v14 = false
    local count = 0

    local function OnInputChanged(part, arg6) -- line: 580
        -- upvalues: denominator (ref), minuend_1 (ref), minuend_2 (ref), math_abs (copy), count (ref)

        if arg6 == true then
            return
        end

        if part.UserInputType == Enum.UserInputType.MouseMovement then
            local product = Vector2.new(part.Delta.X / denominator, part.Delta.Y / denominator) * 0.025
            local difference = minuend_1 - product.Y
            minuend_1 = if difference >= 80 then 80
                elseif difference <= -80 then -80
                else difference
            minuend_2 = (minuend_2 - product.X) % 360
        elseif part.UserInputType == Enum.UserInputType.Gamepad1 then
            local X = part.Delta.X
            local Y = part.Delta.Y
            local X_1 = part.Position.X
            local opposite = -part.Position.Y

            if math_abs(X_1) < 0.3 and math_abs(opposite) < 0.3 then
                return
            end

            count += 1
            local v15 = count

            if (not (part.Position.X > 0) or not (X < 0)) and part.Position.X < 0 and X > 0 then
            end

            if (not (part.Position.Y > 0) or not (Y < 0)) and part.Position.Y < 0 and Y > 0 then
            end

            local product = Vector2.new(X_1 / denominator, opposite / denominator) * 0.025 * 0.585 * 50

            repeat
                local difference = minuend_1 - product.Y
                minuend_1 = if difference >= 80 then 80
                    elseif difference <= -80 then -80
                    else difference
                minuend_2 = (minuend_2 - product.X) % 360
                task.wait()
            until count ~= v15 or math_abs(part.Position.X) < 0.05 and math_abs(part.Position.Y) < 0.05
        elseif part.UserInputType == Enum.UserInputType.Touch and arg6 == false then
            local product = Vector2.new(part.Delta.X / denominator, part.Delta.Y / denominator) * 0.025 * 5
            local difference = minuend_1 - product.Y
            minuend_1 = if difference >= 80 then 80
                elseif difference <= -80 then -80
                else difference
            minuend_2 = (minuend_2 - product.X) % 360
        end
    end

    local v16 = v4
    UserInputService.InputChanged:Connect(OnInputChanged)

    local function OnInputBegan(arg7, _) -- line: 639
        -- upvalues: v10 (ref), v14 (ref), dictionary_1 (copy), v11 (ref), v12 (ref), v13 (ref)

        if arg7.KeyCode == Enum.KeyCode.ButtonL3 then
            if v10 == false then
                v10 = true
            end

            v14 = true
        end

        if
            arg7.UserInputType == Enum.UserInputType.Keyboard
            and arg7.KeyCode == dictionary_1.ActiviationKey
        then
            if dictionary_1.Allowed and _G.freemouse == false then
                _G.freemouse = true
            else
                _G.freemouse = false
            end
        end

        if arg7.KeyCode == Enum.KeyCode.W then
            v10 = true
        end

        if arg7.KeyCode == Enum.KeyCode.A then
            v11 = true
        end

        if arg7.KeyCode == Enum.KeyCode.S then
            v12 = true
        end

        if arg7.KeyCode == Enum.KeyCode.D then
            v13 = true
        end

        if arg7.KeyCode == Enum.KeyCode.LeftShift then
            v14 = true
        end
    end

    UserInputService.InputBegan:Connect(OnInputBegan)

    local function OnInputEnded(arg8, _) -- line: 680
        -- upvalues: v14 (ref), v10 (ref), v11 (ref), v12 (ref), v13 (ref)

        if arg8.KeyCode == Enum.KeyCode.ButtonL3 then
            v14 = false
        end

        if arg8.KeyCode == Enum.KeyCode.W then
            v10 = false
        end

        if arg8.KeyCode == Enum.KeyCode.A then
            v11 = false
        end

        if arg8.KeyCode == Enum.KeyCode.S then
            v12 = false
        end

        if arg8.KeyCode == Enum.KeyCode.D then
            v13 = false
        end

        if arg8.KeyCode == Enum.KeyCode.LeftShift then
            v14 = false
        end
    end

    UserInputService.InputEnded:Connect(OnInputEnded)

    local function MobileCheck() -- line: 708
        -- upvalues: UserInputService (copy), playerFromCharacter (copy), v14 (ref)

        if UserInputService.KeyboardEnabled == false and UserInputService.TouchEnabled == true then
            local SprintButton = playerFromCharacter:WaitForChild("PlayerGui"):WaitForChild(
                "MobileUI"
            ):WaitForChild("SprintButton")

            local function OnMouseDown() -- line: 713
                -- upvalues: v14 (ref)

                v14 = true
            end

            SprintButton.MouseButton1Down:Connect(OnMouseDown)

            local function OnMouseUp() -- line: 719
                -- upvalues: v14 (ref)

                v14 = false
            end

            SprintButton.MouseButton1Up:Connect(OnMouseUp)
        end
    end

    task.spawn(MobileCheck)

    local function OnRenderStepped(arg9) -- line: 729
        -- upvalues: total_1 (ref), minuend (ref), CurrentCamera (copy), total_2 (ref), minuend_1 (ref), minuend_2 (ref), v8 (ref), math_abs (copy), Parent (copy), math_rad (copy), cframe (copy), HumanoidRootPart (copy), UpdateBodyRotation (copy), v9 (ref), UserInputService (copy), dictionary_1 (copy), v4 (ref), tbl (ref), v10 (ref), v12 (ref), v14 (ref), v16 (copy), Humanoid (copy), v11 (ref), v13 (ref), subtrahend (ref), total (ref), v5 (ref), playerFromCharacter (copy), v6 (ref)

        if _G.VideoCamera == true then
            return
        end

        UpdateCharacter()
        total_1, minuend = CurrentCamera.CFrame.Position, CurrentCamera.CFrame.Position
        total_1 += (minuend - total_1) * 0.28
        total_2 += (minuend_1 - total_2) * 0.35
        local difference = minuend_2 - v8
        local alternative = math_abs(difference) > 180 and difference - difference / math_abs(
            difference
        ) * 360 or difference
        v8 = (v8 + alternative * 0.35) % 360
        CurrentCamera.CameraType = Enum.CameraType.Scriptable
        local Head = Parent:FindFirstChild("Head")

        if Head then
            CurrentCamera.CFrame = CFrame.new(Head.Position) * CFrame.Angles(0, math_rad(v8), 0) * CFrame.Angles(
                math_rad(total_2),
                0,
                0
            ) * cframe
            HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(
                0,
                math_rad(v8),
                0
            )
            UpdateBodyRotation(total_2, v8)
        end

        if (CurrentCamera.Focus.Position - CurrentCamera.CFrame.Position).Magnitude < 1 then
            v9 = false
        else
            v9 = true

            if _G.freemouse == true then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            else
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            end
        end

        if not dictionary_1.Allowed then
            _G.freemouse = false
        end

        CurrentCamera.FieldOfView = v4

        if tbl.Enabled then
            if v10 and v12 then
                return
            end

            if v10 and not v14 then
                v4 = lerp(v4, v16, 0.1)
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.WalkingSpeed, 0.1)
            elseif v10 and v11 then
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.DiagonalSpeed, 0.1)
            elseif v10 and v13 then
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.DiagonalSpeed, 0.1)
            elseif v12 then
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.BackwardsSpeed, 0.1)
            elseif v12 and v11 then
                Humanoid.WalkSpeed = lerp(
                    Humanoid.WalkSpeed,
                    tbl.BackwardsSpeed - (tbl.DiagonalSpeed - tbl.BackwardsSpeed),
                    0.1
                )
            elseif v12 and v13 then
                Humanoid.WalkSpeed = lerp(
                    Humanoid.WalkSpeed,
                    tbl.BackwardsSpeed - (tbl.DiagonalSpeed - tbl.BackwardsSpeed),
                    0.1
                )
            elseif v13 then
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.SidewaysSpeed, 0.1)
            elseif v11 then
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.SidewaysSpeed, 0.1)
            elseif not v14 then
                v4 = lerp(v4, v16, 0.1)
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.WalkingSpeed, 0.1)
            end

            local Magnitude = (Humanoid.MoveDirection - HumanoidRootPart.CFrame.LookVector.Unit * 100).Magnitude

            if subtrahend then
                local difference = tick() - subtrahend

                if total >= 2 and difference >= 1 then
                    total = v5
                elseif total >= 1 and difference >= 2.5 then
                    total = v5
                elseif total > 0 and difference >= 4 then
                    total = v5
                end
            end

            if Magnitude < 100 and v14 and total > 0 then
                total -= arg9
                subtrahend = tick()

                if playerFromCharacter.Dead.Value then
                    total = v5
                end

                v4 = lerp(v4, tbl.RunningFOV, 0.1)
                Humanoid.WalkSpeed = lerp(
                    Humanoid.WalkSpeed,
                    Humanoid.WalkSpeed + (tbl.RunningSpeed - Humanoid.WalkSpeed),
                    0.1
                )
            elseif total <= 0 or Magnitude >= 100 then
                v4 = lerp(v4, v16, 0.1)
                Humanoid.WalkSpeed = lerp(Humanoid.WalkSpeed, tbl.WalkingSpeed, 0.1)

                if v6 == false then
                    v6 = true
                    task.delay(4.5, function() -- line: 831
                        -- upvalues: total (ref), v5 (ref), v6 (ref)

                        total = v5
                        v6 = false
                    end)
                end
            end
        end
    end

    local GameSettings = UserSettings().GameSettings

    local function ReverseValue(arg10) -- line: 842
        return 4.1 - arg10
    end

    local function InitiateSettings() -- line: 846
        -- upvalues: UserInputService (copy), GameSettings (copy), factor (copy), denominator (ref)

        if UserInputService.MouseEnabled == true then
            denominator = factor * GameSettings.MouseSensitivity
        end

        if UserInputService.GamepadEnabled == true then
            denominator = factor * GameSettings.GamepadCameraSensitivity
        end
    end

    InitiateSettings()

    local function OnGameSettingsChanged(s1: string) -- line: 862
        -- upvalues: GameSettings (copy), factor (copy), denominator (ref)

        local Success, Result = pcall(function() -- line: 863
            -- upvalues: GameSettings (copy), s1 (copy)

            return GameSettings[s1]
        end)

        if Success then
            if s1 == "MouseSensitivity" then
                denominator = factor * Result
            elseif s1 == "GamepadCameraSensitivity" then
                local product = factor * Result
                denominator = product
                print("Setting Sensitivity to:", product, "from a setting of:", Result)
            end
        end
    end

    GameSettings.Changed:Connect(OnGameSettingsChanged)
    RunService:BindToRenderStep("CameraSystem", Enum.RenderPriority.Camera.Value, OnRenderStepped)
end

CameraSetup()
