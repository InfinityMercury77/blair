-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local LightingManager = require(ReplicatedStorage.ReplicatedModules.LightingManager)
local SFX = ReplicatedStorage:WaitForChild("SFX")

local function getDoorSfx(s1: string) -- line: 10
    -- upvalues: SFX (copy)

    local Doors = SFX:FindFirstChild("Doors")

    return Doors and Doors:FindFirstChild(s1) or SFX:FindFirstChild(s1)
end

local function getDefaultDoorOpenSfx() -- line: 15
    -- upvalues: SFX (copy), getDoorSfx (copy)

    local instance = getDoorSfx("DefaultDoor")
    local instance_1 = instance and instance:FindFirstChild("Open")

    if instance_1 then
        local children = instance_1:GetChildren()

        if #children > 0 then
            return children[math.random(1, #children)]
        end
    end

    return (getDoorSfx("DoorOpen"))
end

local LocalPlayer = Players.LocalPlayer
local v1
local FieldOfView
local v2 = false
local connection
Players = {}
local v3

local function isRestaurantDoor(instance: userdata) -- line: 40
    if instance.Name == "DoubleDoors" then
        local RestaurantDoor = instance:FindFirstChild("RestaurantDoor")

        if RestaurantDoor and RestaurantDoor:IsA("BoolValue") and RestaurantDoor.Value then
            return true
        end

        local LeftDoor = instance:FindFirstChild("LeftDoor")

        if LeftDoor then
            local RestaurantDoor = LeftDoor:FindFirstChild("RestaurantDoor")

            return RestaurantDoor ~= nil and RestaurantDoor:IsA("BoolValue") and RestaurantDoor.Value
        end

        return false
    end

    local RestaurantDoor = instance:FindFirstChild("RestaurantDoor")

    return RestaurantDoor ~= nil and RestaurantDoor:IsA("BoolValue") and RestaurantDoor.Value
end

local function playClientDoorOpenSfx(instance: userdata) -- line: 60
    -- upvalues: SFX (copy), isRestaurantDoor (copy), getDefaultDoorOpenSfx (copy), Debris (copy), getDoorSfx (copy)

    local track

    if instance.Name == "SlidingDoor" then
        local SlidingDoorPart = instance:FindFirstChild("SlidingDoorPart")
        local instance = getDoorSfx("DoorGlassOpen")

        if SlidingDoorPart and instance then
            track = instance:Clone()
            track.Parent = SlidingDoorPart
        end
    elseif instance.Name == "DoubleDoors" then
        local Center = instance:FindFirstChild("Center")
        local LeftDoor = instance:FindFirstChild("LeftDoor")

        if Center and LeftDoor then
            local instance_1

            if
                instance:FindFirstChild("HeavyDoor")
                and instance.HeavyDoor.Value
                and getDoorSfx("HeavyDoorOpen")
            then
                local Doors = SFX:FindFirstChild("Doors")
                instance_1 = Doors and Doors:FindFirstChild("HeavyDoorOpen") or SFX:FindFirstChild(
                    "HeavyDoorOpen"
                )
            elseif isRestaurantDoor(instance) and getDoorSfx("DoorOpenRestaurant") then
                local Doors = SFX:FindFirstChild("Doors")
                instance_1 = Doors and Doors:FindFirstChild("DoorOpenRestaurant") or SFX:FindFirstChild(
                    "DoorOpenRestaurant"
                )
            elseif
                LeftDoor:FindFirstChild("MetalDoor")
                and LeftDoor.MetalDoor.Value
                and getDoorSfx("MetalDoorOpen")
            then
                local Doors = SFX:FindFirstChild("Doors")
                instance_1 = Doors and Doors:FindFirstChild("MetalDoorOpen") or SFX:FindFirstChild(
                    "MetalDoorOpen"
                )
            elseif
                LeftDoor:FindFirstChild("WoodDoor")
                and LeftDoor.WoodDoor.Value
                and getDoorSfx("WoodDoorOpen")
            then
                local Doors = SFX:FindFirstChild("Doors")
                instance_1 = Doors and Doors:FindFirstChild("WoodDoorOpen") or SFX:FindFirstChild(
                    "WoodDoorOpen"
                )
            else
                instance_1 = getDefaultDoorOpenSfx()
            end

            if instance_1 then
                track = instance_1:Clone()
                track.Name = "DoorOpen"
                track.Parent = Center
            end
        end
    else
        local instance_1

        if isRestaurantDoor(instance) and getDoorSfx("DoorOpenRestaurant") then
            local Doors = SFX:FindFirstChild("Doors")
            instance_1 = Doors and Doors:FindFirstChild("DoorOpenRestaurant") or SFX:FindFirstChild(
                "DoorOpenRestaurant"
            )
        elseif
            instance:FindFirstChild("MetalDoor")
            and instance.MetalDoor.Value
            and getDoorSfx("MetalDoorOpen")
        then
            local Doors = SFX:FindFirstChild("Doors")
            instance_1 = Doors and Doors:FindFirstChild("MetalDoorOpen") or SFX:FindFirstChild(
                "MetalDoorOpen"
            )
        elseif
            instance:FindFirstChild("HatchDoor")
            and instance.HatchDoor.Value
            and getDoorSfx("DoorHatchOpen")
        then
            local Doors = SFX:FindFirstChild("Doors")
            instance_1 = Doors and Doors:FindFirstChild("DoorHatchOpen") or SFX:FindFirstChild(
                "DoorHatchOpen"
            )
        elseif
            instance:FindFirstChild("WoodDoor")
            and instance.WoodDoor.Value
            and getDoorSfx("WoodDoorOpen")
        then
            local Doors = SFX:FindFirstChild("Doors")
            instance_1 = Doors and Doors:FindFirstChild("WoodDoorOpen") or SFX:FindFirstChild(
                "WoodDoorOpen"
            )
        else
            instance_1 = getDefaultDoorOpenSfx()
        end

        if instance_1 then
            track = instance_1:Clone()
            track.Name = "DoorOpen"
            track.Parent = instance
        end
    end

    if not track then
        return
    end

    track.PlaybackSpeed = math.random(90, 110) / 100
    track:Play()
    Debris:AddItem(track, if track.TimeLength > 0 then track.TimeLength + 0.25 else 2.5)
end

local function getDoubleDoorGoals(part: userdata, part_1: userdata) -- line: 122
    local OriginalCFrame = part:GetAttribute("OriginalCFrame")
    local OriginalCFrame_1 = part_1:GetAttribute("OriginalCFrame")

    if typeof(OriginalCFrame) ~= "CFrame" then
        OriginalCFrame = part.CFrame
    end

    if typeof(OriginalCFrame_1) ~= "CFrame" then
        OriginalCFrame_1 = part_1.CFrame
    end

    local product = OriginalCFrame * CFrame.new(Vector3.new(-0, -0, 2.85))
    local product_1 = OriginalCFrame_1 * CFrame.new(Vector3.new(-0, -0, 2.85))

    return
        OriginalCFrame,
        OriginalCFrame_1,
        product * CFrame.Angles(0, 1.5533430342749532, 0) * CFrame.new(Vector3.new(0, 0, -2.85)),
        product_1 * CFrame.Angles(0, -1.5533430342749532, 0) * CFrame.new(Vector3.new(0, 0, -2.85))
end

local function buildDoorVisualTargets(instance: userdata) -- line: 143
    -- upvalues: getDoubleDoorGoals (copy)

    if instance.Name == "SlidingDoor" then
        local SlidingDoorPart = instance:FindFirstChild("SlidingDoorPart")

        if not SlidingDoorPart or not SlidingDoorPart:IsA("BasePart") then
            return nil
        end

        return {
            kind = "SlidingDoor",
            duration = 2,
            slidingPart = SlidingDoorPart,
            closedCFrame = SlidingDoorPart.CFrame,
            openCFrame = SlidingDoorPart.CFrame * CFrame.new(0, 0, 5.656)
        }
    end

    if instance.Name == "TentDoor" then
        local Left = instance:FindFirstChild("Left")
        local Right = instance:FindFirstChild("Right")

        if not Left or not Right then
            return nil
        end

        local Open = Left:FindFirstChild("Open")
        local Open_1 = Right:FindFirstChild("Open")
        local Closed = Left:FindFirstChild("Closed")
        local Closed_1 = Right:FindFirstChild("Closed")

        if not Open or not Open_1 or not Closed or not Closed_1 then
            return nil
        end

        return {
            kind = "TentDoor",
            duration = 2,
            leftPart = Left,
            rightPart = Right,
            leftClosed = Closed.Value,
            rightClosed = Closed_1.Value,
            leftOpen = Open.Value,
            rightOpen = Open_1.Value
        }
    end

    if instance.Name == "DoubleDoors" then
        local LeftDoor = instance:FindFirstChild("LeftDoor")
        local RightDoor = instance:FindFirstChild("RightDoor")

        if not LeftDoor or not RightDoor then
            return nil
        end

        local leftClosed, rightClosed, leftOpen, rightOpen = getDoubleDoorGoals(LeftDoor, RightDoor)

        return {
            kind = "DoubleDoors",
            duration = 2,
            leftDoor = LeftDoor,
            rightDoor = RightDoor,
            leftClosed = leftClosed,
            rightClosed = rightClosed,
            leftOpen = leftOpen,
            rightOpen = rightOpen
        }
    end

    local Hinge = instance:FindFirstChild("Hinge")
    local OpenPosition = instance:FindFirstChild("OpenPosition")
    local ClosedPosition = instance:FindFirstChild("ClosedPosition")

    if not Hinge or not OpenPosition then
        return nil
    end

    return {
        kind = "Hinge",
        duration = 2,
        hinge = Hinge,
        closedCFrame = ClosedPosition and ClosedPosition.Value or Hinge.CFrame,
        openCFrame = OpenPosition.Value
    }
end

local function applyDoorVisual(arg1, n1: number) -- line: 219
    local clampedValue = math.clamp(n1, 0, 1)

    if arg1.kind == "SlidingDoor" then
        arg1.slidingPart.CFrame = arg1.closedCFrame:Lerp(arg1.openCFrame, clampedValue)
    elseif arg1.kind == "TentDoor" then
        arg1.leftPart.CFrame = arg1.leftClosed:Lerp(arg1.leftOpen, clampedValue)
        arg1.rightPart.CFrame = arg1.rightClosed:Lerp(arg1.rightOpen, clampedValue)
    elseif arg1.kind == "DoubleDoors" then
        arg1.leftDoor.CFrame = arg1.leftClosed:Lerp(arg1.leftOpen, clampedValue)
        arg1.rightDoor.CFrame = arg1.rightClosed:Lerp(arg1.rightOpen, clampedValue)
    elseif arg1.kind == "Hinge" then
        arg1.hinge.CFrame = arg1.closedCFrame:Lerp(arg1.openCFrame, clampedValue)
    end
end

local function stopClientDoorVisual(u1: userdata?) -- line: 235
    -- upvalues: Players (copy)

    if not u1 then
        for key, val in Players do
            if val.renderConnection then
                val.renderConnection:Disconnect()
            end

            if val.progressTween then
                val.progressTween:Cancel()
            end

            if val.progress then
                val.progress:Destroy()
            end

            Players[key] = nil
        end

        return
    end

    local v4 = Players[u1]

    if not v4 then
        return
    end

    if v4.renderConnection then
        v4.renderConnection:Disconnect()
    end

    if v4.progressTween then
        v4.progressTween:Cancel()
    end

    if v4.progress then
        v4.progress:Destroy()
    end

    Players[u1] = nil
end

local function startClientDoorOpen(instance: userdata) -- line: 270
    -- upvalues: buildDoorVisualTargets (copy), stopClientDoorVisual (copy), playClientDoorOpenSfx (copy), TweenService (copy), RunService (copy), applyDoorVisual (copy), Players (copy)

    if not instance.Parent then
        return
    end

    local v5 = buildDoorVisualTargets(instance)

    if not v5 then
        return
    end

    stopClientDoorVisual(instance)
    playClientDoorOpenSfx(instance)
    local NumberValue = Instance.new("NumberValue")
    NumberValue.Value = 0
    local EasingStyle_Bounce = Enum.EasingStyle.Bounce
    local EasingDirection_Out = Enum.EasingDirection.Out

    if
        v5.kind == "DoubleDoors"
        and instance:FindFirstChild("HeavyDoor")
        and instance.HeavyDoor.Value
    then
        EasingStyle_Bounce = Enum.EasingStyle.Quart
        EasingDirection_Out = Enum.EasingDirection.InOut
    elseif v5.kind == "SlidingDoor" or v5.kind == "TentDoor" then
        EasingStyle_Bounce = Enum.EasingStyle.Quart
    end

    local track = TweenService:Create(
        NumberValue,
        TweenInfo.new(v5.duration, EasingStyle_Bounce, EasingDirection_Out),
        { Value = 1 }
    )
    Players[instance] = {
        progress = NumberValue,
        progressTween = track,
        renderConnection = RunService.RenderStepped:Connect(function() -- line: 301
            -- upvalues: instance (copy), stopClientDoorVisual (copy), applyDoorVisual (copy), v5 (copy), NumberValue (copy)

            if not instance.Parent then
                stopClientDoorVisual(instance)
            else
                applyDoorVisual(v5, NumberValue.Value)
            end
        end)
    }
    track:Play()
end

local function ensureCamShake() -- line: 319
    -- upvalues: v1 (ref), ReplicatedStorage (copy)

    if v1 then
        return v1
    end

    local CameraShaker = ReplicatedStorage:FindFirstChild("CameraShaker")

    if not CameraShaker then
        return nil
    end

    v1 = require(CameraShaker).new(Enum.RenderPriority.Camera.Value + 1, function(arg2) -- line: 330
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            CurrentCamera.CFrame *= arg2
        end
    end)
    v1:Start()

    return v1
end

local function setPortalFov(n2: number?) -- line: 340
    -- upvalues: FieldOfView (ref), v2 (ref), RunService (copy)

    FieldOfView = n2

    if n2 and not v2 then
        v2 = true
        RunService:BindToRenderStep(
            "PortalDoorFOV",
            Enum.RenderPriority.Camera.Value + 2,
            function() -- line: 345
                -- upvalues: FieldOfView (ref)

                local CurrentCamera = workspace.CurrentCamera

                if CurrentCamera and FieldOfView then
                    CurrentCamera.FieldOfView = FieldOfView
                end
            end
        )
    elseif not n2 and v2 then
        RunService:UnbindFromRenderStep("PortalDoorFOV")
        v2 = false
    end
end

local function stopFovTween() -- line: 357
    -- upvalues: connection (ref)

    if connection then
        connection:Disconnect()
        connection = nil
    end
end

local function tweenPortalFov(n3: number, n4: number, callback: ((...any) -> ...any)?) -- line: 364
    -- upvalues: connection (ref), setPortalFov (copy), FieldOfView (ref), RunService (copy), stopFovTween (copy)

    stopFovTween()
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera or n4 <= 0 then
        setPortalFov(n3)

        if callback then
            callback()
        end

        return
    end

    local alternative = FieldOfView or CurrentCamera.FieldOfView
    local total = 0
    setPortalFov(alternative)
    connection = RunService.RenderStepped:Connect(function(deltaTime: number) -- line: 380
        -- upvalues: total (ref), n4 (copy), setPortalFov (copy), alternative (copy), n3 (copy), connection (ref), callback (copy), stopFovTween (copy)

        total += deltaTime
        local clampedValue = math.clamp(total / n4, 0, 1)
        setPortalFov(alternative + (n3 - alternative) * clampedValue)

        if clampedValue >= 1 then
            stopFovTween()

            if callback then
                callback()
            end
        end
    end)
end

local function playGlitchSound() -- line: 394
    -- upvalues: SFX (copy), LocalPlayer (copy)

    local Glitch = SFX:FindFirstChild("Glitch")

    if not Glitch or not Glitch:IsA("Sound") then
        return
    end

    local track = Glitch:Clone()
    track.Parent = LocalPlayer:FindFirstChild("PlayerGui") or workspace
    track:Play()

    local function cleanup() -- line: 404
        -- upvalues: track (copy)

        if track.Parent then
            track:Destroy()
        end
    end

    track.Ended:Connect(cleanup)
    task.delay(track.TimeLength + 0.5, cleanup)
end

local function playBeginEffect(u2: userdata?) -- line: 414
    -- upvalues: v3 (ref), startClientDoorOpen (copy), playGlitchSound (copy), LightingManager (copy), ensureCamShake (copy), tweenPortalFov (copy)

    if u2 and u2.Parent then
        v3 = u2
        startClientDoorOpen(u2)
    end

    playGlitchSound()
    local CurrentCamera = workspace.CurrentCamera
    local alternative = CurrentCamera and CurrentCamera.FieldOfView or 85
    LightingManager.tweenScreenToBlack({ duration = 2 })
    local v6 = ensureCamShake()

    if v6 then
        v6:ShakeOnce(3, 6, 0.05, 2.15, Vector3.new(0.15, 0.15, 0.05), Vector3.new(1, 1, 0.6))
    end

    tweenPortalFov(alternative + 18, 1.7)
end

local function playEndEffect(u3: userdata?) -- line: 442
    -- upvalues: v3 (ref), stopClientDoorVisual (copy), LightingManager (copy), tweenPortalFov (copy), FieldOfView (ref), v2 (ref), RunService (copy), setPortalFov (copy)

    local alternative = u3 or v3

    if alternative then
        stopClientDoorVisual(alternative)
    end

    v3 = nil
    LightingManager.tweenScreenFromBlack({ duration = 0.55 })
    local CurrentCamera = workspace.CurrentCamera
    local difference = (CurrentCamera and CurrentCamera.FieldOfView or 85) - 18
    tweenPortalFov(if difference < 70 then 85 else difference, 0.55, function() -- line: 457
        -- upvalues: FieldOfView (ref), v2 (ref), RunService (copy), setPortalFov (copy)

        setPortalFov()
    end)
end

task.spawn(function() -- line: 462
    -- upvalues: ReplicatedStorage (copy), playBeginEffect (copy), playEndEffect (copy)

    local Remotes = ReplicatedStorage:WaitForChild("Remotes", 60)

    if not Remotes then
        return
    end

    local PortalDoor = Remotes:WaitForChild("PortalDoor", 60)

    if not PortalDoor or not PortalDoor:IsA("RemoteEvent") then
        return
    end

    PortalDoor.OnClientEvent:Connect(function(arg3, arg4) -- line: 473
        -- upvalues: playBeginEffect (copy), playEndEffect (copy)

        if arg3 == "Begin" then
            if typeof(arg4) == "Instance" then
                playBeginEffect(arg4)
            else
                playBeginEffect()
            end
        elseif arg3 == "End" then
            if typeof(arg4) == "Instance" then
                playEndEffect(arg4)
            else
                playEndEffect()
            end
        end
    end)
end)
