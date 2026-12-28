-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
local Players = game:GetService("Players")
local PathfindingService = game:GetService("PathfindingService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local EasingStyle_Quad = Enum.EasingStyle.Quad
local EasingDirection_InOut = Enum.EasingDirection.InOut
local dictionary
local track
local count = 0
local connection

local function getCamera(arg1) -- line: 28
    -- upvalues: Workspace (copy)

    return arg1 or Workspace.CurrentCamera
end

local function cancelActiveTween() -- line: 32
    -- upvalues: track (ref)

    if track then
        track:Cancel()
        track = nil
    end
end

local function invalidateNavChain() -- line: 39
    -- upvalues: count (ref)

    count += 1

    return count
end

function t1.buildLookAtCFrame(arg2, arg3, arg4) -- line: 45
    arg3 = arg3 or Vector3.new(0, 0, 0)
    local choice = if arg4 then arg2 + arg4:VectorToWorldSpace(arg3) else arg2 + arg3

    return CFrame.lookAt(choice, arg2)
end

function t1.buildGhostRoomViewCFrame(part, arg5) -- line: 57
    -- upvalues: t1 (copy)

    return t1.buildLookAtCFrame(part.Position, arg5 or Vector3.new(0, 6, 14), part)
end

function t1.resolveCFrame(part) -- line: 66
    local typeName = typeof(part)

    if typeName == "CFrame" then
        return part
    end

    if typeName == "Vector3" then
        return CFrame.new(part)
    end

    if typeof(part) == "Instance" and part:IsA("BasePart") then
        return part.CFrame
    end

    error("[CameraTween] Invalid target type: " .. tostring(typeName), 2)
end

local function makeRayParams(arg6) -- line: 80
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
    local list = {}

    if arg6 then
        table.insert(list, arg6)
    end

    raycastParams.FilterDescendantsInstances = list

    return raycastParams
end

local function projectToGroundRough(arg7, arg8) -- line: 91
    -- upvalues: Workspace (copy)

    local clampedValue = math.clamp(math.abs(arg7.Y) + 120, 140, 500)
    local raycastResult = Workspace:Raycast(
        Vector3.new(arg7.X, arg7.Y + clampedValue, arg7.Z),
        Vector3.new(0, -(clampedValue + 120), 0),
        arg8
    )

    if raycastResult then
        return raycastResult.Position
    end

    return (Vector3.new(arg7.X, arg7.Y, arg7.Z))
end

local function pruneClosePoints(arg9, arg10) -- line: 101
    if #arg9 == 0 then
        return arg9
    end

    local list = {}
    local subtrahend = arg9[1]
    table.insert(list, subtrahend)

    for index = 2, #arg9 do
        local minuend = arg9[index]

        if arg10 <= (minuend - subtrahend).Magnitude then
            table.insert(list, minuend)
            subtrahend = minuend
        end
    end

    return list
end

local function thinPoints(arg11, arg12) -- line: 118
    arg12 = arg12 or 16

    if arg12 >= #arg11 then
        return arg11
    end

    local ceiling = math.ceil(#arg11 / arg12)
    local list = {}

    for index = 1, #arg11, ceiling do
        table.insert(list, arg11[index])
    end

    if list[#list] ~= arg11[#arg11] then
        table.insert(list, arg11[#arg11])
    end

    return list
end

function t1.buildNavWaypointCFrames(part, part_1, arg13, arg14) -- line: 135
    -- upvalues: projectToGroundRough (copy), PathfindingService (copy), pruneClosePoints (copy), thinPoints (copy), makeRayParams (copy)

    local alternative = arg14 or {}
    local v1 = makeRayParams(arg13)
    local alternative_1 = type(alternative.cameraHeightAboveWaypoint) == "number" and alternative.cameraHeightAboveWaypoint or 10
    local WaypointSpacing = type(alternative.waypointSpacing) == "number" and alternative.waypointSpacing or 8
    local list = {}

    local fn = function(arg15) -- line: 143
        -- upvalues: projectToGroundRough (copy), v1 (copy), alternative_1 (copy), list (ref)

        local v2 = projectToGroundRough(arg15, v1)
        local vec3 = Vector3.new(v2.X, v2.Y + alternative_1, v2.Z)
        table.insert(list, vec3)
    end

    local Position = part.Position
    table.insert(list, Position)
    local addend = projectToGroundRough(part.Position, v1)
    local addend_1 = projectToGroundRough(part_1.Position, v1)
    local Magnitude = (Vector3.new(addend.X, 0, addend.Z) - Vector3.new(addend_1.X, 0, addend_1.Z)).Magnitude
    local v3
    local path = PathfindingService:CreatePath(
        {
            AgentRadius = 2,
            AgentHeight = 5,
            AgentCanJump = false,
            WaypointSpacing = WaypointSpacing
        }
    )

    if pcall(function() -- line: 166
        -- upvalues: path (copy), addend (copy), addend_1 (copy)

        path:ComputeAsync(addend + Vector3.new(0, 0.75, 0), addend_1 + Vector3.new(0, 0.75, 0))
    end) then
        local waypoints = path:GetWaypoints()

        if waypoints and #waypoints >= 2 then
            v3 = path
        end
    end

    if v3 then
        for _, waypoint in ipairs(v3:GetWaypoints()) do
            fn(waypoint.Position)
        end
    end

    if #list <= 2 and v3 == nil then
        local vec3 = Vector3.new(
            (Position.X + part_1.Position.X) * 0.5,
            math.max(Position.Y, part_1.Position.Y) + math.clamp(Magnitude / 35, 12, 40),
            (Position.Z + part_1.Position.Z) * 0.5
        )
        table.insert(list, vec3)
    end

    local Position = part_1.Position
    table.insert(list, Position)
    list = pruneClosePoints(list, 2.5)
    list = thinPoints(list, alternative.maxWaypointCount or 16)
    local list_1 = {}

    for index = 1, #list - 1 do
        local v4 = list[index]
        local v5 = list[index + 1]
        table.insert(list_1, CFrame.lookAt(v4, v5))
    end

    table.insert(list_1, part_1)

    return list_1
end

local function deriveLiveGoalCFrame(character, arg16) -- line: 208
    if not character or typeof(arg16) ~= "CFrame" then
        return arg16
    end

    local part = character:FindFirstChild("Head") or character.PrimaryPart

    if not part then
        return arg16
    end

    local v6, v7, v8 = arg16:ToOrientation()

    return CFrame.new(part.Position) * CFrame.Angles(v6, v7, v8)
end

local function tweenChainCFrames(arg17, arg18, arg19, arg20, arg21, callback) -- line: 221
    -- upvalues: count (ref), track (ref), TweenService (copy), cancelActiveTween (copy)

    if #arg18 == 0 then
        if callback then
            callback()
        end

        return
    end

    local alternative = arg20.easingStyleMid or Enum.EasingStyle.Sine
    local EasingDirection_InOut = Enum.EasingDirection.InOut
    local alternative_1 = arg20.easingStyleLast or Enum.EasingStyle.Quad
    local EasingDirection_Out = Enum.EasingDirection.Out
    local clampedValue = math.clamp(
        arg19 / math.max(#arg18, 1),
        arg20.minSegmentDuration or 0.06,
        arg19
    )
    local count_1 = 0

    local function playNext() -- line: 240
        -- upvalues: count_1 (ref), arg18 (copy), arg21 (copy), count (ref), alternative (copy), EasingDirection_InOut (copy), alternative_1 (copy), EasingDirection_Out (copy), track (ref), clampedValue (copy), TweenService (copy), arg17 (copy), callback (copy), playNext (copy), cancelActiveTween (copy)

        count_1 += 1
        local cFrame = arg18[count_1]

        if not cFrame or arg21 ~= count then
            return
        end

        local matches = count_1 == #arg18
        local v9 = alternative
        local v10 = EasingDirection_InOut

        if matches then
            v9 = alternative_1
            v10 = EasingDirection_Out
        end

        cancelActiveTween()
        track = TweenService:Create(
            arg17,
            TweenInfo.new(clampedValue, v9, v10),
            { CFrame = cFrame }
        )
        track:Play()
        track.Completed:Connect(function(playbackState: PlaybackState) -- line: 260
            -- upvalues: arg21 (copy), count (ref), track (ref), matches (copy), callback (copy), playNext (copy)

            if
                playbackState ~= nil and playbackState ~= Enum.PlaybackState.Completed
                or arg21 ~= count
            then
                return
            end

            track = nil

            if matches then
                if callback then
                    callback()
                end
            else
                playNext()
            end
        end)
    end

    playNext()
end

function t1.begin(arg22) -- line: 282
    -- upvalues: dictionary (ref), t1 (copy), Workspace (copy), count (ref), getCamera (copy), invalidateNavChain (copy)

    local alternative = arg22 or {}

    if dictionary then
        t1.cancel()
    end

    local part = getCamera(alternative.camera)
    dictionary = {
        camera = part,
        saved = {
            CFrame = part.CFrame,
            CameraType = part.CameraType,
            CameraSubject = part.CameraSubject,
            FieldOfView = part.FieldOfView
        },
        useViewingCameras = alternative.useViewingCameras ~= false
    }
    part.CameraType = Enum.CameraType.Scriptable
    part.CameraSubject = nil

    if dictionary.useViewingCameras then
        _G.ViewingCameras = true
    end

    invalidateNavChain()

    return dictionary
end

function t1.tweenTo(arg23, arg24) -- line: 314
    -- upvalues: t1 (copy), dictionary (ref), Workspace (copy), count (ref), track (ref), EasingStyle_Quad (copy), EasingDirection_InOut (copy), TweenService (copy), cancelActiveTween (copy), getCamera (copy), invalidateNavChain (copy)

    local alternative = arg24 or {}
    local cFrame = t1.resolveCFrame(arg23)
    local alternative_1 = dictionary and dictionary.camera or getCamera(alternative.camera)
    invalidateNavChain()
    cancelActiveTween()
    track = TweenService:Create(
        alternative_1,
        TweenInfo.new(
            alternative.duration or 1.25,
            alternative.easingStyle or EasingStyle_Quad,
            alternative.easingDirection or EasingDirection_InOut
        ),
        { CFrame = cFrame }
    )
    track:Play()
    track.Completed:Connect(function(playbackState: PlaybackState) -- line: 332
        -- upvalues: track (ref), alternative (ref)

        if playbackState ~= nil and playbackState ~= Enum.PlaybackState.Completed then
            return
        end

        track = nil

        if alternative.onComplete then
            alternative.onComplete()
        end
    end)

    return track
end

function t1.tweenToGhostRoom(arg25, arg26) -- line: 346
    -- upvalues: t1 (copy)

    local alternative = arg26 or {}
    local ghostRoomViewCFrame = t1.buildGhostRoomViewCFrame(arg25, alternative.offset)

    return t1.tweenTo(ghostRoomViewCFrame, alternative)
end

function t1.startOrbitAround(arg27, arg28) -- line: 353
    -- upvalues: Workspace (copy), t1 (copy), connection (ref), RunService (copy), getCamera (copy)

    local alternative = arg28 or {}
    local part = getCamera(alternative.camera)
    local alternative_1 = alternative.radius or 14
    local alternative_2 = alternative.height or 6
    local alternative_3 = alternative.degreesPerSecond or 8
    local ReferenceCFrame = alternative.referenceCFrame
    local OnUpdate = alternative.onUpdate
    local alternative_4 = alternative.startAngle or 0
    t1.stopOrbit()
    part.CameraType = Enum.CameraType.Scriptable
    part.CameraSubject = nil
    local clockTime = os.clock()

    local function update(arg29) -- line: 370
        -- upvalues: alternative_4 (copy), alternative_3 (copy), alternative_1 (copy), ReferenceCFrame (copy), arg27 (copy), alternative_2 (copy), part (copy), OnUpdate (copy)

        local sum = alternative_4 + math.rad(alternative_3) * arg29
        local vec3 = Vector3.new(math.sin(sum) * alternative_1, 0, math.cos(sum) * alternative_1)
        local choice = if ReferenceCFrame then ReferenceCFrame:VectorToWorldSpace(vec3) else vec3
        local vec3 = Vector3.new(choice.X, 0, choice.Z)

        if vec3.Magnitude > 0.001 then
            vec3 = vec3.Unit * alternative_1
        end

        local cframe = CFrame.lookAt(arg27 + vec3 + Vector3.new(0, alternative_2, 0), arg27)
        part.CFrame = cframe

        if OnUpdate then
            OnUpdate(cframe)
        end

        return cframe
    end

    update(0)
    connection = RunService.RenderStepped:Connect(function() -- line: 390
        -- upvalues: update (copy), clockTime (copy)

        update(os.clock() - clockTime)
    end)

    return t1.stopOrbit
end

function t1.stopOrbit() -- line: 397
    -- upvalues: connection (ref)

    if connection then
        connection:Disconnect()
        connection = nil
    end
end

function t1.startGhostRoomOrbit(part, arg30) -- line: 405
    -- upvalues: t1 (copy)

    local alternative = arg30 or {}
    local part_1 = t1.resolveCFrame(part.CFrame or part)
    local Size = part.Size
    local Radius = alternative.radius
    local Height = alternative.height

    if typeof(Size) == "Vector3" then
        Radius = Radius or math.clamp(math.max(Size.X, Size.Z) * 0.4, 8, 28)
        Height = Height or math.clamp(Size.Y * 0.35, 4, 14)
    end

    return t1.startOrbitAround(
        part_1.Position,
        {
            camera = alternative.camera,
            radius = Radius,
            height = Height,
            degreesPerSecond = alternative.degreesPerSecond,
            referenceCFrame = part_1,
            startAngle = alternative.startAngle,
            onUpdate = alternative.onUpdate
        }
    )
end

function t1.tweenToLookAt(arg31, arg32) -- line: 429
    -- upvalues: t1 (copy)

    local alternative = arg32 or {}
    local lookAtCFrame = t1.buildLookAtCFrame(
        arg31,
        alternative.offset,
        alternative.referenceCFrame
    )

    return t1.tweenTo(lookAtCFrame, alternative)
end

local function applySavedCameraState(arg33) -- line: 435
    local Camera = arg33.camera
    local Saved = arg33.saved
    Camera.CameraType = Saved.CameraType
    Camera.CFrame = Saved.CFrame
    Camera.CameraSubject = Saved.CameraSubject

    if Saved.FieldOfView then
        Camera.FieldOfView = Saved.FieldOfView
    end

    if arg33.useViewingCameras then
        _G.ViewingCameras = false
    end
end

function t1.restore(arg34) -- line: 452
    -- upvalues: dictionary (ref), count (ref), track (ref), Players (copy), deriveLiveGoalCFrame (copy), t1 (copy), tweenChainCFrames (copy), applySavedCameraState (copy), cancelActiveTween (copy), invalidateNavChain (copy)

    local alternative = arg34 or {}

    if not dictionary then
        if alternative.onComplete then
            alternative.onComplete()
        end

        return
    end

    local v11 = dictionary

    if alternative.immediate then
        invalidateNavChain()
        cancelActiveTween()
        applySavedCameraState(v11)
        dictionary = nil

        if alternative.onComplete then
            alternative.onComplete()
        end

        return
    end

    if alternative.followNavPath then
        local Camera = v11.camera
        local LocalPlayer = Players.LocalPlayer
        local alternative_1 = alternative.character or LocalPlayer and LocalPlayer.Character
        local part = deriveLiveGoalCFrame(alternative_1, v11.saved.CFrame)
        local alternative_2 = alternative.navOptions or {}
        local navWaypointCFrames = t1.buildNavWaypointCFrames(
            Camera.CFrame,
            part,
            alternative_1,
            alternative_2
        )
        local Magnitude = (Camera.CFrame.Position - part.Position).Magnitude
        local alternative_1 = alternative.pathDuration or alternative.duration
        local clampedValue = if typeof(alternative_1) ~= "number" then math.clamp(
            Magnitude / 12,
            alternative_2.minDuration or 4.5,
            alternative_2.maxDuration or 16
        ) else math.clamp(
            alternative_1,
            alternative_2.absoluteMinDuration or 2.5,
            alternative_2.absoluteMaxDuration or 24
        )
        local v12 = invalidateNavChain()
        cancelActiveTween()
        tweenChainCFrames(
            Camera,
            navWaypointCFrames,
            clampedValue,
            alternative,
            v12,
            function() -- line: 494
                -- upvalues: dictionary (ref), v11 (copy), v12 (copy), count (ref), alternative (ref), applySavedCameraState (copy)

                if not dictionary or dictionary ~= v11 or v12 ~= count then
                    return
                end

                applySavedCameraState(v11)
                dictionary = nil

                if alternative.onComplete then
                    alternative.onComplete()
                end
            end
        )

        return
    end

    t1.tweenTo(
        v11.saved.CFrame,
        {
            duration = alternative.duration,
            easingStyle = alternative.easingStyle,
            easingDirection = alternative.easingDirection,
            onComplete = function() --[[ onComplete ]] -- line: 514
                -- upvalues: dictionary (ref), v11 (copy), alternative (ref), applySavedCameraState (copy)

                if dictionary == v11 then
                    applySavedCameraState(v11)
                    dictionary = nil
                end

                if alternative.onComplete then
                    alternative.onComplete()
                end
            end
        }
    )
end

function t1.cancel() -- line: 527
    -- upvalues: count (ref), track (ref), t1 (copy), dictionary (ref), applySavedCameraState (copy), cancelActiveTween (copy), invalidateNavChain (copy)

    invalidateNavChain()
    cancelActiveTween()
    t1.stopOrbit()

    if dictionary then
        applySavedCameraState(dictionary)
        dictionary = nil
    end
end

function t1.isActive() -- line: 537
    -- upvalues: dictionary (ref)

    return dictionary ~= nil
end

function t1.isTweening() -- line: 541
    -- upvalues: track (ref)

    return track ~= nil
end

function t1.getSession() -- line: 545
    -- upvalues: dictionary (ref)

    return dictionary
end

return t1
