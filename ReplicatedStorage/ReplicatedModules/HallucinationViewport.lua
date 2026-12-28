-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local HeartbeatBoost = require(script.Parent.HeartbeatBoost)
local ScreenBlur = require(script.Parent.ScreenBlur)
local t1 = {}
local v1
local v2
local v3

local function getWitnessRemote() -- line: 61
    -- upvalues: v3 (ref), ReplicatedStorage (copy)

    if v3 then
        return v3
    end

    local Bindables = ReplicatedStorage:FindFirstChild("Bindables")
    local instance = Bindables and Bindables:FindFirstChild("GhostHallucinationWitness")

    if instance and instance:IsA("RemoteEvent") then
        v3 = instance
    end

    return v3
end

local function reportWitness(s1: string) -- line: 73
    -- upvalues: v3 (ref), ReplicatedStorage (copy), getWitnessRemote (copy)

    local remoteEvent = getWitnessRemote()

    if remoteEvent then
        remoteEvent:FireServer(s1)
    end
end

local function getSfx(s2: string) -- line: 80
    -- upvalues: ReplicatedStorage (copy)

    local SFX = ReplicatedStorage:FindFirstChild("SFX")

    return SFX and SFX:FindFirstChild(s2)
end

local function soundsIn(s3: string) -- line: 85
    -- upvalues: ReplicatedStorage (copy), getSfx (copy)

    local instance = getSfx(s3)
    local list = {}

    if instance then
        for _, child in instance:GetChildren() do
            if child:IsA("Sound") then
                table.insert(list, child)
            end
        end
    end

    return list
end

local function playAt(
    instance: userdata?,
    Parent: userdata,
    n1: number?,
    RollOffMaxDistance: number?
) -- line: 98
    -- upvalues: Debris (copy)

    if not instance or not Parent.Parent then
        return nil
    end

    local track = instance:Clone()

    if n1 then
        track.Volume *= n1
    end

    if RollOffMaxDistance then
        track.RollOffMinDistance = math.min(track.RollOffMinDistance, RollOffMaxDistance / 4)
        track.RollOffMaxDistance = RollOffMaxDistance
    end

    track.Parent = Parent
    track:Play()
    Debris:AddItem(track, math.max(track.TimeLength, 1) + 0.5)

    return track
end

local function playHuntBeginSFX(player: userdata) -- line: 116
    -- upvalues: ReplicatedStorage (copy), Debris (copy), getSfx (copy)

    local instance = getSfx("HuntBegin")

    if not instance or not instance:IsA("Sound") then
        return
    end

    local Character = player.Character
    local Parent = if Character then Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild(
        "Head"
    ) or workspace.CurrentCamera else workspace.CurrentCamera

    if Parent then
        if not Parent.Parent then
            return
        end

        local track = instance:Clone()
        track.Parent = Parent
        track:Play()
        Debris:AddItem(track, math.max(track.TimeLength, 1) + 0.5)
    end
end

local function playWitnessScareEffect() -- line: 129
    -- upvalues: ScreenBlur (copy), v1 (ref), TweenService (copy)

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local FieldOfView = CurrentCamera.FieldOfView
    local clampedValue = math.clamp(FieldOfView - 7, 50, 100)
    ScreenBlur.tweenIn(
        {
            instanceName = "HallucinationWitnessBlur",
            targetSize = 8,
            duration = 0.1,
            easingStyle = Enum.EasingStyle.Quad,
            easingDirection = Enum.EasingDirection.Out,
            onComplete = function() --[[ onComplete ]] -- line: 144
                -- upvalues: ScreenBlur (copy)

                ScreenBlur.tweenOut(
                    {
                        instanceName = "HallucinationWitnessBlur",
                        duration = 0.45,
                        easingStyle = Enum.EasingStyle.Quad,
                        easingDirection = Enum.EasingDirection.InOut
                    }
                )
            end
        }
    )

    if v1 then
        v1:Cancel()
        v1 = nil
    end

    local track = TweenService:Create(
        CurrentCamera,
        TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { FieldOfView = clampedValue }
    )
    v1 = track
    track:Play()
    track.Completed:Once(function() -- line: 166
        -- upvalues: TweenService (copy), CurrentCamera (copy), FieldOfView (copy), v1 (ref)

        local track = TweenService:Create(
            CurrentCamera,
            TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { FieldOfView = FieldOfView }
        )
        v1 = track
        track:Play()
        track.Completed:Once(function() -- line: 174
            -- upvalues: v1 (ref), CurrentCamera (copy), FieldOfView (copy)

            v1 = nil

            if CurrentCamera.Parent then
                CurrentCamera.FieldOfView = FieldOfView
            end
        end)
    end)
end

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Include

local function floorUnder(vec1: Vector3, n2: number?) -- line: 186
    -- upvalues: raycastParams (copy)

    do
        local Map = workspace:FindFirstChild("Map")

        if not Map then
            return nil
        end

        raycastParams.FilterDescendantsInstances = { Map }
    end
    local alternative = n2 or 3
    local raycastResult = workspace:Raycast(
        vec1 + Vector3.new(0, alternative, 0),
        Vector3.new(0, -(alternative + 10), 0),
        raycastParams
    )

    return raycastResult and raycastResult.Position or nil
end

local raycastParams_1 = RaycastParams.new()
raycastParams_1.FilterType = Enum.RaycastFilterType.Exclude
raycastParams_1.RespectCanCollide = true

local function ignoreList(tbl: {[any]: any}) -- line: 201
    -- upvalues: Players (copy)

    local list = table.clone(tbl)

    for _, player in Players:GetPlayers() do
        if player.Character then
            table.insert(list, player.Character)
        end
    end

    return list
end

local function hasLineOfSight(vec2: Vector3, vec3: Vector3, t2: {[any]: any}) -- line: 211
    -- upvalues: raycastParams_1 (copy), ignoreList (copy)

    raycastParams_1.FilterDescendantsInstances = ignoreList(t2)

    return workspace:Raycast(vec2, vec3 - vec2, raycastParams_1) == nil
end

local function flatLookOf(part: userdata, instance: userdata) -- line: 216
    local LookVector = part.CFrame.LookVector
    local vec3 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if vec3.Magnitude < 0.05 then
        local HumanoidRootPart = instance:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            vec3 = Vector3.new(
                HumanoidRootPart.CFrame.LookVector.X,
                0,
                HumanoidRootPart.CFrame.LookVector.Z
            )
        end
    end

    if vec3.Magnitude < 0.05 then
        return nil
    end

    return vec3.Unit
end

local function rotateFlat(vec4: Vector3, n3: number) -- line: 231
    return (CFrame.Angles(0, math.rad(n3), 0) * CFrame.new(vec4)).Position.Unit
end

local function horizontalDistance(vec5: Vector3, vec6: Vector3) -- line: 235
    return (Vector3.new(vec5.X, 0, vec5.Z) - Vector3.new(vec6.X, 0, vec6.Z)).Magnitude
end

local function viewOf(part: userdata, vec7: Vector3, t3: {[any]: any}) -- line: 240
    -- upvalues: raycastParams_1 (copy), ignoreList (copy), hasLineOfSight (copy)

    local difference = vec7 - part.CFrame.Position

    if difference.Magnitude < 0.05 then
        return 1, true
    end

    local v4 = part.CFrame.LookVector:Dot(difference.Unit)
    local _, isOnScreen = part:WorldToScreenPoint(vec7)

    if not isOnScreen then
        return v4, false
    end

    return v4, (hasLineOfSight(part.CFrame.Position, vec7, t3))
end

local function findVisibleFloorSpot(
    vec8: Vector3,
    vec9: Vector3,
    vec10: Vector3,
    t4: {[any]: any},
    t5: {[any]: any}
) -- line: 254
    -- upvalues: raycastParams (copy), raycastParams_1 (copy), ignoreList (copy), hasLineOfSight (copy)

    for _, val in t4 do
        local sum = vec8 + vec10 * val
        local Map = workspace:FindFirstChild("Map")
        local alternative

        if not Map then
            alternative = nil
        else
            raycastParams.FilterDescendantsInstances = { Map }
            local raycastResult = workspace:Raycast(
                sum + Vector3.new(0, 4, 0),
                Vector3.new(0, -14, 0),
                raycastParams
            )
            alternative = raycastResult and raycastResult.Position or nil
        end

        if
            alternative
            and math.abs(alternative.Y - vec8.Y) < 6
            and hasLineOfSight(vec9, alternative + Vector3.new(0, 3, 0), t5)
        then
            return alternative
        end
    end

    return nil
end

local function prepareFigure(character: userdata) -- line: 270
    for _, descendant in character:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            descendant.Anchored = true
        elseif
            descendant:IsA("Script")
            or descendant:IsA("LocalScript")
            or descendant:IsA("Sound")
            or descendant:IsA("Tool")
        then
            descendant:Destroy()
        end
    end

    local Humanoid = character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        Humanoid.NameDisplayDistance = 0
        Humanoid.AutoRotate = false
    end

    if not character:FindFirstChild("IsHallucination") then
        local IsHallucination_BoolValue = Instance.new("BoolValue")
        IsHallucination_BoolValue.Name = "IsHallucination"
        IsHallucination_BoolValue.Value = true
        IsHallucination_BoolValue.Parent = character
    end

    if not character.PrimaryPart then
        character.PrimaryPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChildWhichIsA(
            "BasePart",
            true
        )
    end
end

local function cloneFigureTemplate() -- line: 299
    -- upvalues: ReplicatedStorage (copy), prepareFigure (copy)

    local Assets = ReplicatedStorage:FindFirstChild("Assets")
    local instance = Assets and Assets:FindFirstChild("HallucinationFigure")

    if not instance or not instance:IsA("Model") then
        return nil
    end

    local instance_1 = instance:Clone()
    instance_1.Name = "LocalHallucination"
    prepareFigure(instance_1)
    local HumanoidRootPart = instance_1:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then
        for _, descendant in instance_1:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = descendant == HumanoidRootPart
            end
        end
    end

    return instance_1
end

local function pivotHeightOf(character: userdata) -- line: 321
    local Success, Result, v5 = pcall(function() -- line: 322
        -- upvalues: character (copy)

        local boundingCFrame, boundingSize = character:GetBoundingBox()

        return boundingCFrame, boundingSize
    end)

    if not Success or not Result then
        return 3
    end

    local difference = Result.Position.Y - v5.Y / 2

    return character:GetPivot().Position.Y - difference
end

local function setFigureTransparency(_: userdata, n4: number, t6: {[any]: any}) -- line: 333
    for key, val in t6 do
        if key.Parent then
            key.Transparency = val + (1 - val) * n4
        end
    end
end

local function snapshotTransparency(instance: userdata) -- line: 341
    local lookup = {}

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("BasePart") then
            lookup[descendant] = descendant.Transparency
        end
    end

    return lookup
end

local function fadeOut(instance: userdata, n5: number) -- line: 351
    -- upvalues: snapshotTransparency (copy)

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("Constraint") then
            descendant.Visible = false
        end
    end

    local v6 = snapshotTransparency(instance)
    local clockTime = os.clock()

    while instance.Parent and n5 > os.clock() - clockTime do
        local quotient = (os.clock() - clockTime) / n5

        for key, val in v6 do
            if key.Parent then
                key.Transparency = val + (1 - val) * quotient
            end
        end

        task.wait()
    end

    if instance.Parent then
        instance:Destroy()
    end
end

local function playLoopedAnimation(u1: userdata, t7: {[any]: any}, n6: number?) -- line: 369
    -- upvalues: ReplicatedStorage (copy)

    local Humanoid = u1:FindFirstChildOfClass("Humanoid")
    local Animations = ReplicatedStorage:FindFirstChild("Animations")

    if not Humanoid or not Animations then
        return nil
    end

    for _, val in t7 do
        local instance = Animations:FindFirstChild(val)

        if instance and instance:IsA("Animation") and instance.AnimationId ~= "" then
            local humanoid = Humanoid:FindFirstChildOfClass("Animator") or Humanoid
            local v7 = instance
            local Success, Result = pcall(function() -- line: 379
                -- upvalues: humanoid (copy), v7 (copy)

                return humanoid:LoadAnimation(v7)
            end)

            if Success and Result then
                Result.Priority = Enum.AnimationPriority.Action3
                Result.Looped = true
                Result:Play(0.2)

                if n6 then
                    Result:AdjustSpeed(n6)
                end

                return Result
            end
        end
    end

    return nil
end

local function newSession() -- line: 399
    -- upvalues: t1 (copy), v2 (ref)

    t1.stop()
    local dictionary = { alive = true, cleanup = {} }
    v2 = dictionary

    return dictionary
end

local function endSession(t8: {[any]: any}) -- line: 406
    -- upvalues: v2 (ref)

    if not t8.alive then
        return
    end

    t8.alive = false

    for _, val in t8.cleanup do
        pcall(val)
    end

    table.clear(t8.cleanup)

    if v2 == t8 then
        v2 = nil
    end
end

function t1.stop() -- line: 420
    -- upvalues: v2 (ref), endSession (copy)

    if v2 then
        endSession(v2)
    end
end

local function shouldAbort(instance: userdata) -- line: 426
    if workspace:FindFirstChild("Ghost") then
        return true
    end

    local Dead = instance:FindFirstChild("Dead")

    return Dead ~= nil and Dead.Value == true
end

local function witnessed(u2: userdata, s4: string, s5: string) -- line: 434
    -- upvalues: playWitnessScareEffect (copy), HeartbeatBoost (copy), playHuntBeginSFX (copy), v3 (ref), ReplicatedStorage (copy), reportWitness (copy)

    if s5 == "Scare" then
        playWitnessScareEffect()
        HeartbeatBoost.activate(HeartbeatBoost.HALLUCINATION_WITNESS_DURATION, 1.7)
        playHuntBeginSFX(u2)
    elseif s5 == "Soft" then
        HeartbeatBoost.activate(
            math.max(2, HeartbeatBoost.HALLUCINATION_WITNESS_DURATION * 0.5),
            1.3
        )
    end

    reportWitness(s4)
end

local function collectNearbyLights(vec11: Vector3, n7: number) -- line: 450
    local Map = workspace:FindFirstChild("Map")
    local instance = Map and Map:FindFirstChild("Lights")

    if not instance then
        return {}
    end

    Map = {}

    for _, descendant in instance:GetDescendants() do
        if
            (descendant:IsA("SpotLight") or descendant:IsA("PointLight") or descendant:IsA(
                "SurfaceLight"
            ))
            and descendant.Enabled
        then
            local BasePart = descendant:FindFirstAncestorWhichIsA("BasePart")

            if BasePart and n7 >= (BasePart.Position - vec11).Magnitude then
                table.insert(Map, { light = descendant, brightness = descendant.Brightness })
            end
        end
    end

    return Map
end

local function setLightMultiplier(t9: {[any]: any}, n8: number) -- line: 468
    for _, val in t9 do
        if val.light.Parent then
            local product = val.brightness * n8
            val.light.Brightness = product
            val.applied = product
        end
    end
end

local function restoreLights(t10: {[any]: any}) -- line: 479
    for _, val in t10 do
        if
            val.light.Parent
            and (val.applied == nil or math.abs(val.light.Brightness - val.applied) < 0.001)
        then
            val.light.Brightness = val.brightness
        end
    end
end

local function flickerBurst(t11: {[any]: any}, t12: {[any]: any}, Parent: userdata?) -- line: 487
    -- upvalues: soundsIn (copy), Debris (copy), setLightMultiplier (copy)

    if #t12 == 0 then
        return
    end

    local array = { 0, 0.25, 0.5, 1 }

    for _ = 1, math.random(2, 4) do
        if not t11.alive then
            break
        end

        setLightMultiplier(t12, array[math.random(1, #array)])
        task.wait(math.random() * 0.06 + 0.02)
    end

    setLightMultiplier(t12, 1)
    local v8 = soundsIn("LightbulbFlicker")

    if Parent and #v8 > 0 then
        local instance = v8[math.random(1, #v8)]

        if instance then
            if not Parent.Parent then
                return
            end

            local track = instance:Clone()
            track.Volume *= 0.35
            track.Parent = Parent
            track:Play()
            Debris:AddItem(track, math.max(track.TimeLength, 1) + 0.5)
        end
    end
end

local function runStalk(player: userdata, humanoid: {[any]: any}) -- line: 509
    -- upvalues: cloneFigureTemplate (copy), pivotHeightOf (copy), raycastParams (copy), findVisibleFloorSpot (copy), HeartbeatBoost (copy), playLoopedAnimation (copy), t1 (copy), v2 (ref), soundsIn (copy), collectNearbyLights (copy), restoreLights (copy), flickerBurst (copy), endSession (copy), playWitnessScareEffect (copy), playHuntBeginSFX (copy), v3 (ref), ReplicatedStorage (copy), fadeOut (copy), RunService (copy), raycastParams_1 (copy), ignoreList (copy), Debris (copy), viewOf (copy), flatLookOf (copy), reportWitness (copy), getWitnessRemote (copy), shouldAbort (copy), rotateFlat (copy), horizontalDistance (copy), newSession (copy)

    local Character = player.Character
    local CurrentCamera = workspace.CurrentCamera
    local part = Character and Character:FindFirstChild("HumanoidRootPart")
    local part_1 = Character and Character:FindFirstChild("Head")

    if not Character or not CurrentCamera or not part or not part_1 then
        return
    end

    local v9 = flatLookOf(CurrentCamera, Character)

    if not v9 then
        return
    end

    local character = cloneFigureTemplate()

    if not character or not character.PrimaryPart then
        return
    end

    local addend = pivotHeightOf(character)
    local alternative = tonumber(humanoid.SpawnYaw) or 0
    local alternative_1 = tonumber(humanoid.SpawnDistance) or 24
    local Position = part.Position
    local Map = workspace:FindFirstChild("Map")
    local v10

    if not Map then
        v10 = nil
    else
        raycastParams.FilterDescendantsInstances = { Map }
        local raycastResult = workspace:Raycast(
            Position + Vector3.new(0, 1, 0),
            Vector3.new(0, -11, 0),
            raycastParams
        )
        v10 = raycastResult and raycastResult.Position or nil
    end

    if not v10 then
        v10 = part.Position - Vector3.new(0, 3, 0)
    end

    local v11

    for _, val in { alternative, alternative * 0.5, -alternative, 0 } do
        local v12 = rotateFlat(-v9, val)
        v11 = findVisibleFloorSpot(
            v10,
            part_1.Position,
            v12,
            { alternative_1, alternative_1 * 0.75, alternative_1 * 0.55 },
            { character }
        )

        if v11 then
            break
        end
    end

    if not v11 then
        character:Destroy()

        return
    end

    local alternative = humanoid.Style or "CrabWalk"
    local alternative_1 = tonumber(humanoid.WalkSpeed) or 4
    local alternative_2 = tonumber(humanoid.ChargeSpeed) or 9
    local alternative_3 = tonumber(humanoid.StopDistance) or 4
    local alternative_4 = humanoid.Outcome or "Scare"
    local alternative_5 = tonumber(humanoid.Duration) or HeartbeatBoost.HALLUCINATION_DURATION
    local total = 0

    local function standAt(vec12: Vector3, vec13: Vector3) -- line: 555
        -- upvalues: addend (copy), total (ref), character (copy)

        local sum = vec12 + Vector3.new(0, addend + total, 0)
        character:PivotTo(CFrame.lookAt(sum, (Vector3.new(vec13.X, sum.Y, vec13.Z))))

        if character.Parent then
            local Success, Result, v13 = pcall(character.GetBoundingBox, character)

            if Success and Result then
                local difference = vec12.Y - (Result.Position.Y - v13.Y / 2)

                if difference > 0.05 then
                    total += difference
                    character:PivotTo(character:GetPivot() + Vector3.new(0, difference, 0))
                end
            end
        end
    end

    standAt(v11, part.Position)
    character.Parent = workspace
    local track = playLoopedAnimation(
        character,
        if alternative == "RandomSpeed" or alternative == "FreezeOnGaze" then { "GhostCrawl" } else {
            "CreepyCrawlWalk",
            "GhostCrawl"
        },
        (math.clamp(alternative_1 / 4, 0.6, 1.4))
    )
    local dictionary = newSession()
    table.insert(dictionary.cleanup, function() -- line: 576
        -- upvalues: track (copy), character (copy)

        if track then
            track:Stop(0)
        end

        if character.Parent then
            character:Destroy()
        end
    end)
    local sum = os.clock() + alternative_5
    local v14 = soundsIn("GhostFootsteps")
    local subtrahend = 0
    local total = 0
    local total_1 = 0
    local v15 = false
    local addend = v11
    local raycastParams_2 = RaycastParams.new()
    raycastParams_2.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams_2.RespectCanCollide = true

    if humanoid.FlickerLights then
        local v16 = collectNearbyLights(part.Position, 25)
        table.insert(dictionary.cleanup, function() -- line: 598
            -- upvalues: restoreLights (copy), v16 (copy)

            restoreLights(v16)
        end)
        task.spawn(function() -- line: 601
            -- upvalues: dictionary (copy), sum (copy), flickerBurst (copy), v16 (copy), character (copy)

            while dictionary.alive and os.clock() < sum do
                flickerBurst(dictionary, v16, character.PrimaryPart)
                task.wait(math.random() * 1.2 + 0.8)
            end
        end)
    end

    local function resolveSeen() -- line: 609
        -- upvalues: alternative_4 (copy), endSession (copy), dictionary (copy), player (copy), playWitnessScareEffect (copy), HeartbeatBoost (copy), playHuntBeginSFX (copy), v3 (ref), ReplicatedStorage (copy), track (copy), fadeOut (copy), character (copy), reportWitness (copy), getWitnessRemote (copy)

        if alternative_4 == "Scare" then
            endSession(dictionary)
            playWitnessScareEffect()
            HeartbeatBoost.activate(HeartbeatBoost.HALLUCINATION_WITNESS_DURATION, 1.7)
            playHuntBeginSFX(player)
            local remoteEvent = getWitnessRemote()

            if remoteEvent then
                remoteEvent:FireServer("Stalk")
            end
        else
            if alternative_4 == "Fade" then
                if track then
                    track:AdjustSpeed(0)
                end

                dictionary.alive = false
                HeartbeatBoost.activate(
                    math.max(2, HeartbeatBoost.HALLUCINATION_WITNESS_DURATION * 0.5),
                    1.3
                )
                reportWitness("Stalk")
                task.spawn(function() -- line: 619
                    -- upvalues: fadeOut (copy), character (copy), dictionary (copy), endSession (copy)

                    fadeOut(character, 0.6)
                    dictionary.alive = true
                    endSession(dictionary)
                end)

                return
            end

            if track then
                track:AdjustSpeed(0)
            end

            dictionary.alive = false
            HeartbeatBoost.activate(
                math.max(2, HeartbeatBoost.HALLUCINATION_WITNESS_DURATION * 0.5),
                1.3
            )
            reportWitness("Stalk")
            task.delay(1 + math.random(), function() -- line: 631
                -- upvalues: dictionary (copy), endSession (copy)

                dictionary.alive = true
                endSession(dictionary)
            end)
        end
    end

    local HeartbeatConnection
    HeartbeatConnection = RunService.Heartbeat:Connect(function(deltaTime: number) -- line: 639
        -- upvalues: dictionary (copy), HeartbeatConnection (ref), sum (copy), player (copy), character (copy), part (copy), endSession (copy), raycastParams_1 (copy), ignoreList (copy), resolveSeen (copy), alternative_1 (copy), alternative (copy), alternative_2 (copy), track (copy), v15 (ref), alternative_3 (copy), total_1 (ref), standAt (copy), addend (ref), raycastParams_2 (copy), raycastParams (copy), total (ref), fadeOut (copy), subtrahend (ref), v14 (copy), Debris (copy), viewOf (copy), shouldAbort (copy), horizontalDistance (copy)

        if not dictionary.alive then
            HeartbeatConnection:Disconnect()

            return
        end

        if os.clock() >= sum or shouldAbort(player) or not character.Parent or not part.Parent then
            HeartbeatConnection:Disconnect()
            endSession(dictionary)

            return
        end

        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        local Position = character:GetPivot().Position
        local v17, v18 = viewOf(CurrentCamera, Position, { character })
        local v19: Vector3 = horizontalDistance(CurrentCamera.CFrame.Position, Position)

        if v18 and v17 > 0.35 and v19 <= 10 then
            HeartbeatConnection:Disconnect()
            resolveSeen()

            return
        end

        local conditional = v18 and v17 > 0.3 and v19 <= 40
        local v20 = alternative_1
        local v21 = false

        if alternative == "GazeCharge" then
            v20 = if conditional then alternative_2 else alternative_1
        elseif alternative == "FreezeOnGaze" then
            v21 = conditional
        end

        if track then
            if v21 and not v15 then
                track:AdjustSpeed(0)
                v15 = true
            elseif not v21 and v15 then
                track:AdjustSpeed((math.clamp(v20 / 4, 0.6, 1.4)))
                v15 = false
            end
        end

        local vec3 = Vector3.new(part.Position.X - Position.X, 0, part.Position.Z - Position.Z)
        local Magnitude = vec3.Magnitude

        if Magnitude <= alternative_3 then
            total_1 += deltaTime
            standAt(addend, part.Position)

            if alternative ~= "UntilLook" and total_1 > 1.6 then
                HeartbeatConnection:Disconnect()
                endSession(dictionary)
            end

            return
        end

        total_1 = 0

        if v21 or v20 <= 0 then
            return
        end

        local minimum = math.min(v20 * deltaTime, Magnitude - alternative_3)
        local Unit = vec3.Unit
        raycastParams_2.FilterDescendantsInstances = ignoreList({ character })
        local alternative

        if workspace:Raycast(
            addend + Vector3.new(0, 2.5, 0),
            Unit * (minimum + 1.2),
            raycastParams_2
        ) then
            alternative = nil
        else
            local sum = addend + Unit * minimum
            local Map = workspace:FindFirstChild("Map")

            if not Map then
                alternative = nil
            else
                raycastParams.FilterDescendantsInstances = { Map }
                local raycastResult = workspace:Raycast(
                    sum + Vector3.new(0, 2.5, 0),
                    Vector3.new(0, -12.5, 0),
                    raycastParams
                )
                alternative = raycastResult and raycastResult.Position or nil
            end
        end

        if not alternative or math.abs(alternative.Y - addend.Y) > 2.5 then
            total += deltaTime
            standAt(addend, part.Position)

            if total > 2 then
                HeartbeatConnection:Disconnect()
                dictionary.alive = false
                task.spawn(function() -- line: 712
                    -- upvalues: fadeOut (copy), character (copy), dictionary (copy), endSession (copy)

                    fadeOut(character, 0.8)
                    dictionary.alive = true
                    endSession(dictionary)
                end)
            end

            return
        end

        total = 0
        addend = alternative
        standAt(addend, part.Position)

        if os.clock() - subtrahend >= 0.42 and #v14 > 0 then
            subtrahend = os.clock()
            local instance = v14[math.random(1, #v14)]
            local PrimaryPart = character.PrimaryPart

            if instance then
                if not PrimaryPart.Parent then
                    return
                end

                local track = instance:Clone()
                track.RollOffMinDistance = math.min(track.RollOffMinDistance, 16)
                track.RollOffMaxDistance = 64
                track.Parent = PrimaryPart
                track:Play()
                Debris:AddItem(track, math.max(track.TimeLength, 1) + 0.5)
            end
        end
    end)
    table.insert(dictionary.cleanup, function() -- line: 729
        -- upvalues: HeartbeatConnection (ref)

        HeartbeatConnection:Disconnect()
    end)
end

local function runStillFigure(
    player: userdata,
    t13: {[any]: any},
    character: userdata,
    s6: string,
    n9: number,
    n10: number
) -- line: 735
    -- upvalues: raycastParams (copy), findVisibleFloorSpot (copy), pivotHeightOf (copy), playLoopedAnimation (copy), t1 (copy), v2 (ref), RunService (copy), endSession (copy), raycastParams_1 (copy), ignoreList (copy), HeartbeatBoost (copy), v3 (ref), ReplicatedStorage (copy), viewOf (copy), flatLookOf (copy), getWitnessRemote (copy), shouldAbort (copy), rotateFlat (copy), horizontalDistance (copy), newSession (copy)

    local Character = player.Character
    local CurrentCamera = workspace.CurrentCamera
    local part = Character and Character:FindFirstChild("HumanoidRootPart")
    local part_1 = Character and Character:FindFirstChild("Head")

    if not Character or not CurrentCamera or not part or not part_1 then
        character:Destroy()

        return
    end

    local v22 = flatLookOf(CurrentCamera, Character)

    if not v22 then
        character:Destroy()

        return
    end

    local alternative = tonumber(t13.Distance) or 22
    local Position = part.Position
    local Map = workspace:FindFirstChild("Map")
    local v23

    if not Map then
        v23 = nil
    else
        raycastParams.FilterDescendantsInstances = { Map }
        local raycastResult = workspace:Raycast(
            Position + Vector3.new(0, 1, 0),
            Vector3.new(0, -11, 0),
            raycastParams
        )
        v23 = raycastResult and raycastResult.Position or nil
    end

    if not v23 then
        v23 = part.Position - Vector3.new(0, 3, 0)
    end

    local t14

    if t13.Ahead then
        t14 = { 0, 10, -10, 20, -20 }
    else
        local alternative = tonumber(t13.Side) or 1
        local alternative_1 = tonumber(t13.Angle) or 45
        t14 = {
            alternative * alternative_1,
            alternative * (alternative_1 + 15),
            -alternative * alternative_1,
            alternative * (alternative_1 - 15)
        }
    end

    local addend

    for _, val in t14 do
        addend = findVisibleFloorSpot(
            v23,
            part_1.Position,
            rotateFlat(v22, val),
            { alternative, alternative * 0.8, alternative * 0.6 },
            { character }
        )

        if addend then
            break
        end
    end

    if not addend then
        character:Destroy()

        return
    end

    local sum = addend + Vector3.new(0, pivotHeightOf(character), 0)
    character:PivotTo(CFrame.lookAt(sum, (Vector3.new(part.Position.X, sum.Y, part.Position.Z))))
    character.Parent = workspace
    local track = if s6 == "Glimpse" then playLoopedAnimation(character, { "GhostIdle" }) else nil
    local dictionary = newSession()
    table.insert(dictionary.cleanup, function() -- line: 779
        -- upvalues: track (copy), character (copy)

        if track then
            track:Stop(0)
        end

        if character.Parent then
            character:Destroy()
        end
    end)
    local sum = os.clock() + (tonumber(t13.Duration) or 6)
    local total = 0
    local HeartbeatConnection
    HeartbeatConnection = RunService.Heartbeat:Connect(function(deltaTime: number) -- line: 791
        -- upvalues: dictionary (copy), HeartbeatConnection (ref), sum (copy), player (copy), part (copy), endSession (copy), character (copy), raycastParams_1 (copy), ignoreList (copy), n9 (copy), total (ref), n10 (copy), s6 (copy), HeartbeatBoost (copy), v3 (ref), ReplicatedStorage (copy), viewOf (copy), getWitnessRemote (copy), shouldAbort (copy), horizontalDistance (copy)

        if not dictionary.alive then
            HeartbeatConnection:Disconnect()

            return
        end

        if os.clock() >= sum or shouldAbort(player) or not part.Parent then
            HeartbeatConnection:Disconnect()
            endSession(dictionary)

            return
        end

        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        local Position = character:GetPivot().Position

        if horizontalDistance(part.Position, Position) < 7 then
            HeartbeatConnection:Disconnect()
            endSession(dictionary)

            return
        end

        local v24, v25 = viewOf(CurrentCamera, Position, { character })

        if v25 and v24 >= n9 then
            total += deltaTime

            if total >= n10 then
                HeartbeatConnection:Disconnect()
                endSession(dictionary)
                HeartbeatBoost.activate(
                    math.max(2, HeartbeatBoost.HALLUCINATION_WITNESS_DURATION * 0.5),
                    1.3
                )
                local remoteEvent = getWitnessRemote()

                if remoteEvent then
                    remoteEvent:FireServer(s6)
                end
            end
        else
            total = 0
        end
    end)
    table.insert(dictionary.cleanup, function() -- line: 824
        -- upvalues: HeartbeatConnection (ref)

        HeartbeatConnection:Disconnect()
    end)
end

local function runGlimpse(u3: userdata, t15: {[any]: any}) -- line: 829
    -- upvalues: cloneFigureTemplate (copy), runStillFigure (copy)

    local character = cloneFigureTemplate()

    if not character or not character.PrimaryPart then
        return
    end

    runStillFigure(u3, t15, character, "Glimpse", 0.94, 0)
end

local function runDoppelganger(u4: userdata, player: {[any]: any}) -- line: 837
    -- upvalues: Players (copy), prepareFigure (copy), runStillFigure (copy)

    local player_1 = Players:GetPlayerByUserId(tonumber(player.UserId) or 0)
    local instance = player_1 and player_1.Character

    if not instance then
        return
    end

    local Archivable = instance.Archivable
    instance.Archivable = true
    local Success, Result = pcall(function() -- line: 845
        -- upvalues: instance (copy)

        return instance:Clone()
    end)
    instance.Archivable = Archivable

    if not Success or not Result then
        return
    end

    Result.Name = "LocalHallucination"
    prepareFigure(Result)
    runStillFigure(u4, player, Result, "Doppelganger", 0.9, 0.35)
end

local function makeEmitter(Position: Vector3) -- line: 857
    local LocalHallucinationSound_Part = Instance.new("Part")
    LocalHallucinationSound_Part.Name = "LocalHallucinationSound"
    LocalHallucinationSound_Part.Size = Vector3.new(0.5, 0.5, 0.5)
    LocalHallucinationSound_Part.Transparency = 1
    LocalHallucinationSound_Part.Anchored = true
    LocalHallucinationSound_Part.CanCollide = false
    LocalHallucinationSound_Part.CanQuery = false
    LocalHallucinationSound_Part.CanTouch = false
    LocalHallucinationSound_Part.CastShadow = false
    LocalHallucinationSound_Part.Position = Position
    LocalHallucinationSound_Part.Parent = workspace

    return LocalHallucinationSound_Part
end

local function runFootsteps(player: userdata, t16: {[any]: any}) -- line: 872
    -- upvalues: soundsIn (copy), raycastParams (copy), t1 (copy), v2 (ref), Debris (copy), playAt (copy), endSession (copy), flatLookOf (copy), shouldAbort (copy), rotateFlat (copy), newSession (copy)

    local Character = player.Character
    local CurrentCamera = workspace.CurrentCamera
    local part = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Character or not CurrentCamera or not part then
        return
    end

    local v26 = flatLookOf(CurrentCamera, Character)
    local v27 = soundsIn("GhostFootsteps")

    if not v26 or #v27 == 0 then
        return
    end

    local alternative = tonumber(t16.StartDistance) or 16
    local alternative_1 = tonumber(t16.StopDistance) or 4
    local alternative_2 = tonumber(t16.Steps) or 8
    local alternative_3 = tonumber(t16.Interval) or 0.45
    local Position = part.Position
    local Map = workspace:FindFirstChild("Map")
    local addend

    if not Map then
        addend = nil
    else
        raycastParams.FilterDescendantsInstances = { Map }
        local raycastResult = workspace:Raycast(
            Position + Vector3.new(0, 1, 0),
            Vector3.new(0, -11, 0),
            raycastParams
        )
        addend = raycastResult and raycastResult.Position or nil
    end

    if not addend then
        addend = part.Position - Vector3.new(0, 3, 0)
    end

    local Position = addend + rotateFlat(-v26, (math.random(-40, 40))) * alternative + Vector3.new(0, 0.5, 0)
    local LocalHallucinationSound_Part = Instance.new("Part")
    LocalHallucinationSound_Part.Name = "LocalHallucinationSound"
    LocalHallucinationSound_Part.Size = Vector3.new(0.5, 0.5, 0.5)
    LocalHallucinationSound_Part.Transparency = 1
    LocalHallucinationSound_Part.Anchored = true
    LocalHallucinationSound_Part.CanCollide = false
    LocalHallucinationSound_Part.CanQuery = false
    LocalHallucinationSound_Part.CanTouch = false
    LocalHallucinationSound_Part.CastShadow = false
    LocalHallucinationSound_Part.Position = Position
    LocalHallucinationSound_Part.Parent = workspace
    local dictionary = newSession()
    table.insert(dictionary.cleanup, function() -- line: 896
        -- upvalues: Debris (copy), LocalHallucinationSound_Part (copy)

        Debris:AddItem(LocalHallucinationSound_Part, 3)
    end)
    task.spawn(function() -- line: 900
        -- upvalues: alternative_2 (copy), dictionary (copy), player (copy), part (copy), LocalHallucinationSound_Part (copy), alternative_1 (copy), alternative (copy), raycastParams (copy), v27 (copy), Debris (copy), alternative_3 (copy), t16 (copy), soundsIn (copy), playAt (copy), endSession (copy), shouldAbort (copy)

        for _ = 1, alternative_2 do
            if not dictionary.alive or shouldAbort(player) or not part.Parent then
                break
            end

            local vec3 = Vector3.new(
                part.Position.X - LocalHallucinationSound_Part.Position.X,
                0,
                part.Position.Z - LocalHallucinationSound_Part.Position.Z
            )

            if vec3.Magnitude <= alternative_1 then
                break
            end

            local minimum = math.min(
                (alternative - alternative_1) / alternative_2 + 0.3,
                vec3.Magnitude - alternative_1
            )
            local sum = LocalHallucinationSound_Part.Position + vec3.Unit * minimum
            local Map = workspace:FindFirstChild("Map")
            local alternative

            if not Map then
                alternative = nil
            else
                raycastParams.FilterDescendantsInstances = { Map }
                local raycastResult = workspace:Raycast(
                    sum + Vector3.new(0, 2, 0),
                    Vector3.new(0, -12, 0),
                    raycastParams
                )
                alternative = raycastResult and raycastResult.Position or nil
            end

            LocalHallucinationSound_Part.Position = if alternative then alternative + Vector3.new(0, 0.5, 0) else sum
            local instance = v27[math.random(1, #v27)]

            if instance and LocalHallucinationSound_Part.Parent then
                local track = instance:Clone()
                track.RollOffMinDistance = math.min(track.RollOffMinDistance, 16)
                track.RollOffMaxDistance = 64
                track.Parent = LocalHallucinationSound_Part
                track:Play()
                Debris:AddItem(track, math.max(track.TimeLength, 1) + 0.5)
            end

            task.wait(alternative_3 * (0.9 + math.random() * 0.2))
        end

        if dictionary.alive and t16.EndWithWhisper then
            local v28 = soundsIn("Whisper")

            if #v28 > 0 then
                playAt(v28[math.random(1, #v28)], LocalHallucinationSound_Part, 0.7, 24)
                task.wait(2)
            end
        end

        endSession(dictionary)
    end)
end

local function runWhisper(player: userdata, t17: {[any]: any}) -- line: 927
    -- upvalues: ReplicatedStorage (copy), soundsIn (copy), t1 (copy), v2 (ref), endSession (copy), RunService (copy), playAt (copy), shouldAbort (copy), getSfx (copy), newSession (copy)

    local Character = player.Character
    local CurrentCamera = workspace.CurrentCamera

    if not Character or not CurrentCamera then
        return
    end

    local v29

    if t17.Giggle then
        local instance = getSfx("GhostGiggle")
        v29 = if instance and instance:IsA("Sound") then instance else nil
    end

    if not v29 then
        local v30 = soundsIn("Whisper")
        v29 = if #v30 > 0 then v30[math.random(1, #v30)] else nil
    end

    if not v29 then
        return
    end

    local alternative = tonumber(t17.Side) or 1
    local Position = CurrentCamera.CFrame.Position
    local LocalHallucinationSound_Part = Instance.new("Part")
    LocalHallucinationSound_Part.Name = "LocalHallucinationSound"
    LocalHallucinationSound_Part.Size = Vector3.new(0.5, 0.5, 0.5)
    LocalHallucinationSound_Part.Transparency = 1
    LocalHallucinationSound_Part.Anchored = true
    LocalHallucinationSound_Part.CanCollide = false
    LocalHallucinationSound_Part.CanQuery = false
    LocalHallucinationSound_Part.CanTouch = false
    LocalHallucinationSound_Part.CastShadow = false
    LocalHallucinationSound_Part.Position = Position
    LocalHallucinationSound_Part.Parent = workspace
    local dictionary = newSession()
    table.insert(dictionary.cleanup, function() -- line: 949
        -- upvalues: LocalHallucinationSound_Part (copy)

        LocalHallucinationSound_Part:Destroy()
    end)
    task.spawn(function() -- line: 953
        -- upvalues: t17 (copy), dictionary (copy), player (copy), endSession (copy), RunService (copy), LocalHallucinationSound_Part (copy), alternative (copy), playAt (copy), v29 (ref), shouldAbort (copy)

        task.wait(tonumber(t17.Delay) or 0)

        if not dictionary.alive or shouldAbort(player) then
            endSession(dictionary)

            return
        end

        local RenderSteppedConnection = RunService.RenderStepped:Connect(function() -- line: 960
            -- upvalues: LocalHallucinationSound_Part (copy), alternative (copy)

            local CurrentCamera = workspace.CurrentCamera

            if CurrentCamera then
                LocalHallucinationSound_Part.CFrame = CurrentCamera.CFrame * CFrame.new(
                    alternative * 2.2,
                    -0.3,
                    1.6
                )
            end
        end)
        table.insert(dictionary.cleanup, function() -- line: 966
            -- upvalues: RenderSteppedConnection (copy)

            RenderSteppedConnection:Disconnect()
        end)
        local v31 = playAt(v29, LocalHallucinationSound_Part, 0.8, 18)
        local alternative = v31 and math.max(v31.TimeLength, 1.5) or 2
        task.wait(alternative + 0.2)
        endSession(dictionary)
    end)
end

local function getDoorSoundPart(character: userdata) -- line: 976
    if character.Name == "SlidingDoor" then
        local SlidingDoorPart = character:FindFirstChild("SlidingDoorPart")

        if SlidingDoorPart and SlidingDoorPart:IsA("BasePart") then
            return SlidingDoorPart
        end

        return nil
    end

    if character.Name == "DoubleDoors" then
        local instance = character:FindFirstChild("Center") or character:FindFirstChild("LeftDoor")

        if instance and instance:IsA("BasePart") then
            return instance
        end

        return nil
    end

    if character:IsA("BasePart") then
        return character
    end

    local instance = character:FindFirstChild("Door") or character:FindFirstChild("Hinge") or character:IsA(
        "Model"
    ) and character.PrimaryPart

    if instance and instance:IsA("BasePart") then
        return instance
    end

    return nil
end

local function runKnock(player: userdata, t18: {[any]: any}) -- line: 992
    -- upvalues: getDoorSoundPart (copy), soundsIn (copy), t1 (copy), v2 (ref), playAt (copy), endSession (copy), shouldAbort (copy), horizontalDistance (copy), newSession (copy)

    local Character = player.Character
    local part = Character and Character:FindFirstChild("HumanoidRootPart")
    local Map = workspace:FindFirstChild("Map")

    if not part or not Map then
        return
    end

    local list = {}
    local Doors = Map:FindFirstChild("Doors")

    if Doors then
        for _, child in Doors:GetChildren() do
            local part_1 = getDoorSoundPart(child)

            if part_1 then
                local v32: Vector3 = horizontalDistance(part_1.Position, part.Position)

                if v32 >= 9 and v32 <= 32 and math.abs(part_1.Position.Y - part.Position.Y) < 8 then
                    table.insert(list, { Part = part_1, Folder = "DoorKnock" })
                end
            end
        end
    end

    if #list == 0 then
        local Windows = Map:FindFirstChild("Windows")

        if Windows then
            for _, child in Windows:GetChildren() do
                if child:IsA("BasePart") then
                    local v33: Vector3 = horizontalDistance(child.Position, part.Position)

                    if
                        v33 >= 6
                        and v33 <= 30
                        and math.abs(child.Position.Y - part.Position.Y) < 8
                    then
                        table.insert(list, { Part = child, Folder = "WindowKnock" })
                    end
                end
            end
        end
    end

    if #list == 0 then
        return
    end

    local v34 = list[math.random(1, #list)]
    local fn = soundsIn
    fn = fn(v34.Folder)

    if #fn == 0 then
        return
    end

    if v34.Folder == "DoorKnock" then
        list = {}

        for _, val in fn do
            local matches = val.Name == "Scratching"

            if t18.Scratch and matches or not (t18.Scratch or matches or val.Name == "Bang") then
                table.insert(list, val)
            end
        end

        if #list > 0 then
            fn = list
        end
    end

    local dictionary = newSession()
    task.spawn(function() -- line: 1049
        -- upvalues: t18 (copy), dictionary (copy), player (copy), playAt (copy), fn (ref), v34 (copy), endSession (copy), shouldAbort (copy)

        for _ = 1, tonumber(t18.Knocks) or 1 do
            if not dictionary.alive or shouldAbort(player) then
                break
            end

            local v35 = playAt(fn[math.random(1, #fn)], v34.Part, 0.85, 60)
            task.wait((v35 and math.max(v35.TimeLength, 0.4) or 0.6) + 0.5 + math.random() * 0.6)
        end

        endSession(dictionary)
    end)
end

local function runLights(player: userdata, t19: {[any]: any}) -- line: 1061
    -- upvalues: collectNearbyLights (copy), t1 (copy), v2 (ref), restoreLights (copy), flickerBurst (copy), endSession (copy), shouldAbort (copy), setLightMultiplier (copy), newSession (copy)

    local Character = player.Character
    local part = Character and Character:FindFirstChild("HumanoidRootPart")

    if not part then
        return
    end

    local v36 = collectNearbyLights(part.Position, tonumber(t19.Radius) or 24)

    if #v36 == 0 then
        return
    end

    local dictionary = newSession()
    table.insert(dictionary.cleanup, function() -- line: 1072
        -- upvalues: restoreLights (copy), v36 (copy)

        restoreLights(v36)
    end)
    local BasePart = v36[1].light:FindFirstAncestorWhichIsA("BasePart")
    task.spawn(function() -- line: 1077
        -- upvalues: flickerBurst (copy), dictionary (copy), v36 (copy), BasePart (copy), player (copy), t19 (copy), endSession (copy), shouldAbort (copy), setLightMultiplier (copy)

        flickerBurst(dictionary, v36, BasePart)

        if dictionary.alive and not shouldAbort(player) then
            setLightMultiplier(v36, 0)
            local sum = os.clock() + (tonumber(t19.OutFor) or 2.5)

            while dictionary.alive and sum > os.clock() and not shouldAbort(player) do
                task.wait(0.1)
            end

            if dictionary.alive then
                flickerBurst(dictionary, v36, BasePart)
            end
        end

        endSession(dictionary)
    end)
end

local dictionary = {
    [1] = {
        Distance = 45,
        VolumeScale = 0.9,
        RollOffMin = 20,
        HighGain = -24,
        MidGain = -6,
        Decay = 4,
        Wet = -2
    },
    [2] = {
        Distance = 18,
        VolumeScale = 1.1,
        RollOffMin = 14,
        HighGain = -10,
        MidGain = -2,
        Decay = 2.5,
        Wet = -6
    },
    [3] = {
        Distance = 0,
        VolumeScale = 1.4,
        RollOffMin = 6,
        HighGain = 0,
        MidGain = 0,
        Decay = 1,
        Wet = -14
    }
}

local function runWail(player: userdata, t20: {[any]: any}) -- line: 1101
    -- upvalues: dictionary (copy), soundsIn (copy), t1 (copy), v2 (ref), RunService (copy), endSession (copy), newSession (copy)

    local CurrentCamera = workspace.CurrentCamera

    if not player.Character or not CurrentCamera then
        return
    end

    local alternative = dictionary[tonumber(t20.Stage) or 1] or dictionary[1]
    local list = {}

    for _, val in soundsIn("Wails") do
        if val.Name:find("^Wail") then
            table.insert(list, val)
        end
    end

    if #list == 0 then
        return
    end

    local track = list[math.random(1, #list)]:Clone()
    track.Volume *= alternative.VolumeScale
    track.RollOffMode = Enum.RollOffMode.InverseTapered
    track.RollOffMinDistance = alternative.RollOffMin
    track.RollOffMaxDistance = 200
    do
        local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")
        EqualizerSoundEffect.LowGain = 0
        EqualizerSoundEffect.MidGain = alternative.MidGain
        EqualizerSoundEffect.HighGain = alternative.HighGain
        EqualizerSoundEffect.Parent = track
    end
    do
        local ReverbSoundEffect = Instance.new("ReverbSoundEffect")
        ReverbSoundEffect.DecayTime = alternative.Decay
        ReverbSoundEffect.WetLevel = alternative.Wet
        ReverbSoundEffect.Parent = track
    end
    local alternative_1 = tonumber(t20.Side) or 1
    local radians = math.rad(tonumber(t20.Yaw) or 0)
    local Position = CurrentCamera.CFrame.Position
    local LocalHallucinationSound_Part = Instance.new("Part")
    LocalHallucinationSound_Part.Name = "LocalHallucinationSound"
    LocalHallucinationSound_Part.Size = Vector3.new(0.5, 0.5, 0.5)
    LocalHallucinationSound_Part.Transparency = 1
    LocalHallucinationSound_Part.Anchored = true
    LocalHallucinationSound_Part.CanCollide = false
    LocalHallucinationSound_Part.CanQuery = false
    LocalHallucinationSound_Part.CanTouch = false
    LocalHallucinationSound_Part.CastShadow = false
    LocalHallucinationSound_Part.Position = Position
    LocalHallucinationSound_Part.Parent = workspace
    local dictionary = newSession()
    table.insert(dictionary.cleanup, function() -- line: 1136
        -- upvalues: LocalHallucinationSound_Part (copy)

        LocalHallucinationSound_Part:Destroy()
    end)

    local function place() -- line: 1141
        -- upvalues: alternative (copy), LocalHallucinationSound_Part (copy), radians (copy), alternative_1 (copy)

        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        if alternative.Distance > 0 then
            LocalHallucinationSound_Part.CFrame = CFrame.new(CurrentCamera.CFrame.Position) * CFrame.Angles(
                0,
                radians,
                0
            ) * CFrame.new(0, 0, alternative.Distance)
        else
            LocalHallucinationSound_Part.CFrame = CurrentCamera.CFrame * CFrame.new(
                alternative_1 * 2,
                -0.2,
                1.8
            )
        end
    end

    place()
    local RenderSteppedConnection = RunService.RenderStepped:Connect(place)
    table.insert(dictionary.cleanup, function() -- line: 1154
        -- upvalues: RenderSteppedConnection (copy)

        RenderSteppedConnection:Disconnect()
    end)
    track.Parent = LocalHallucinationSound_Part
    track:Play()
    task.spawn(function() -- line: 1160
        -- upvalues: track (copy), endSession (copy), dictionary (copy)

        task.wait(math.max(track.TimeLength, 3) + 0.3)
        endSession(dictionary)
    end)
end

local dictionary = {
    Stalk = runStalk,
    Glimpse = runGlimpse,
    Doppelganger = runDoppelganger,
    Footsteps = runFootsteps,
    Whisper = runWhisper,
    Knock = runKnock,
    Lights = runLights,
    Wail = runWail
}

function t1.show(player: userdata, t21: {[any]: any}) -- line: 1177
    -- upvalues: Players (copy), dictionary (copy), t1 (copy), shouldAbort (copy)

    if
        player ~= Players.LocalPlayer
        or typeof(t21) ~= "table"
        or shouldAbort(player)
        or not player.Character
    then
        return
    end

    local alternative = t21.Kind or (if t21.Mode == "stalk" then "Stalk" else nil)
    local callback = alternative and dictionary[alternative]

    if not callback then
        return
    end

    local Success, Result = pcall(callback, player, t21)

    if not Success then
        warn("[Hallucination]: " .. tostring(alternative) .. " failed:", Result)
        t1.stop()
    end
end

return t1
