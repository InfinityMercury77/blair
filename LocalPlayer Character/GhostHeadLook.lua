-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Identity = CFrame.identity
local total = 0
local total_1 = 0
local total_2 = 0
local v1
local total_3 = 0
local list = {}
local list_1 = {}

local function applyOffset(u1: userdata, u2: CFrame) -- line: 39
    -- upvalues: list (copy), list_1 (copy)

    local v2 = list[u1]
    local choice = if v2 and u1.Transform == v2 then list_1[u1] else u1.Transform
    local Transform = choice * u2
    u1.Transform = Transform
    list[u1] = Transform
    list_1[u1] = choice
end

local function updateLean(instance: userdata, n1: number, n2: number) -- line: 48
    -- upvalues: total_3 (ref), list (copy), list_1 (copy), applyOffset (copy)

    local SightingLean = instance:GetAttribute("SightingLean")
    local choice = if typeof(SightingLean) == "number" then math.clamp(SightingLean, 0, 1) else 0
    local choice_1 = if choice > total_3 then n1 else n2
    total_3 += (choice - total_3) * choice_1

    if choice == 0 and total_3 < 0.01 then
        total_3 = 0
        table.clear(list)
        table.clear(list_1)

        return
    end

    local SightingLeanAngle = instance:GetAttribute("SightingLeanAngle")
    local SightingNeckAngle = instance:GetAttribute("SightingNeckAngle")
    local UpperTorso = instance:FindFirstChild("UpperTorso")
    local instance_1 = UpperTorso and UpperTorso:FindFirstChild("Waist")

    if instance_1 and instance_1:IsA("Motor6D") and typeof(SightingLeanAngle) == "number" then
        applyOffset(instance_1, (CFrame.Angles(0, 0, -SightingLeanAngle * total_3)))
    end

    local Head = instance:FindFirstChild("Head")
    local instance = Head and Head:FindFirstChild("Neck")

    if instance and instance:IsA("Motor6D") and typeof(SightingNeckAngle) == "number" then
        applyOffset(instance, (CFrame.Angles(0, 0, -SightingNeckAngle * total_3)))
    end
end

local function relativeGoal(u3: userdata, u4: CFrame, vec1: Vector3) -- line: 74
    local Part0 = u3.Part0

    if not Part0 then
        return CFrame.identity
    end

    local v3 = (Part0.CFrame * u3.C0 * u4):PointToObjectSpace(vec1)

    if v3.Magnitude < 0.2 then
        return CFrame.identity
    end

    local LookVector = u3.C1:Inverse().LookVector
    local Unit = v3.Unit
    local numerator = LookVector:Cross(Unit)
    local Magnitude = numerator.Magnitude

    if Magnitude < 0.0001 then
        return CFrame.identity
    end

    return CFrame.fromAxisAngle(
        numerator / Magnitude,
        (math.min(math.atan2(Magnitude, (LookVector:Dot(Unit))), 1.2217304763960306))
    )
end

local function updateRelativeLook(u5: userdata, vec2: Vector3, n3: number) -- line: 94
    -- upvalues: list (copy), list_1 (copy), Identity (ref), relativeGoal (copy)

    local v4 = list[u5]
    local choice = if v4 and u5.Transform == v4 then list_1[u5] else u5.Transform
    Identity = Identity:Lerp(relativeGoal(u5, choice, vec2), n3)
    local Transform = choice * Identity
    u5.Transform = Transform
    list[u5] = Transform
    list_1[u5] = choice
end

local function findGhost() -- line: 104
    -- upvalues: CollectionService (copy)

    local Ghost = workspace:FindFirstChild("Ghost")

    if Ghost and Ghost:IsA("Model") then
        return Ghost
    end

    for _, tagged in CollectionService:GetTagged("GhostModel") do
        if tagged:IsA("Model") and tagged:IsDescendantOf(workspace) then
            return tagged
        end
    end

    return nil
end

local function isHunting(instance: userdata) -- line: 117
    local Hunting = instance:FindFirstChild("Hunting")

    return Hunting ~= nil and Hunting:IsA("BoolValue") and Hunting.Value == true
end

local dictionary = { GhostCrawling = true, GhostCrawling2 = true }

local function isCrawling(u6: userdata) -- line: 122
    -- upvalues: dictionary (copy)

    local Humanoid = u6:FindFirstChildOfClass("Humanoid")
    local conditional = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

    if not conditional then
        return false
    end

    for _, track in conditional:GetPlayingAnimationTracks() do
        if track.IsPlaying then
            local Animation = track.Animation

            if dictionary[track.Name] or Animation and dictionary[Animation.Name] then
                return true
            end
        end
    end

    return false
end

local function targetHead(u7: userdata) -- line: 140
    -- upvalues: Players (copy)

    local HeadLookUserId = u7:GetAttribute("HeadLookUserId")

    if typeof(HeadLookUserId) ~= "number" then
        return nil
    end

    local player = Players:GetPlayerByUserId(HeadLookUserId)
    local instance = player and player.Character
    local instance_1 = instance and instance:FindFirstChild("Head")

    if instance_1 and instance_1:IsA("BasePart") and instance_1.Parent then
        return instance_1
    end

    return nil
end

local function aimAngles(part: userdata, vec3: Vector3, vec4: Vector3) -- line: 154
    local difference = part.CFrame:PointToObjectSpace(vec4) - part.CFrame:PointToObjectSpace(vec3)
    local squareRoot = math.sqrt(difference.X * difference.X + difference.Z * difference.Z)

    if squareRoot * squareRoot + difference.Y * difference.Y < 0.04000000000000001 then
        return nil, nil
    end

    return
        math.clamp(
            math.atan2(-difference.X, -difference.Z),
            -1.3089969389957472,
            1.3089969389957472
        ),
        (math.clamp(math.atan2(difference.Y, squareRoot), -0.6981317007977318, 0.6981317007977318))
end

local function lookTransform(u8: userdata, n4: number, n5: number) -- line: 166
    local Part0 = u8.Part0

    if not Part0 then
        return nil
    end

    local LookVector = (CFrame.Angles(0, n4, 0) * CFrame.Angles(n5, 0, 0)).LookVector
    local product = Part0.CFrame.Rotation * LookVector

    if math.abs((product:Dot(Part0.CFrame.UpVector))) > 0.98 then
        return nil
    end

    local Position = (Part0.CFrame * u8.C0 * u8.Transform).Position
    local cframe = CFrame.lookAt(Position, Position + product, Part0.CFrame.UpVector)

    return u8.C0:Inverse() * Part0.CFrame:Inverse() * cframe
end

RunService.PreSimulation:Connect(function(deltaTimeSim: number) -- line: 183
    -- upvalues: findGhost (copy), total (ref), total_1 (ref), total_2 (ref), v1 (ref), total_3 (ref), list (copy), list_1 (copy), isCrawling (copy), Identity (ref), relativeGoal (copy), targetHead (copy), aimAngles (copy), updateLean (copy), lookTransform (copy), updateRelativeLook (copy), isHunting (copy)

    local clampedValue = math.clamp(
        if typeof(deltaTimeSim) == "number" then deltaTimeSim else 0,
        0,
        0.1
    )
    local difference = 1 - math.exp(clampedValue * -9)
    local instance = findGhost()
    local instance_1 = instance and instance:FindFirstChild("Head")
    local instance_2 = instance_1 and instance_1:FindFirstChild("Neck")

    if
        not instance
        or not instance_2
        or not instance_2:IsA("Motor6D")
        or not instance_2.Part0
        or not instance_2.Part1
    then
        total = 0
        total_1 = 0
        total_2 = 0
        v1 = nil
        total_3 = 0
        table.clear(list)
        table.clear(list_1)

        return
    end

    if instance_2 ~= v1 then
        v1 = instance_2
        total = 0
        total_1 = 0
        total_2 = 0
    end

    local v5 = isCrawling(instance)
    local minuend = 0
    local minuend_1 = 0
    local v6 = false
    local matches = instance:GetAttribute("SightingLook") == true

    if matches and instance:GetAttribute("SightingLookMode") == "Relative" then
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            updateRelativeLook(instance_2, CurrentCamera.CFrame.Position, difference)
        end

        return
    end

    Identity = CFrame.identity

    if (isHunting(instance) or matches) and not v5 then
        local CurrentCamera = workspace.CurrentCamera
        local Position

        if matches and CurrentCamera then
            Position = CurrentCamera.CFrame.Position
        else
            local part = targetHead(instance)
            Position = part and part.Position
        end

        local Part0 = instance_2.Part0

        if Position and Part0 then
            local v7, v8 = aimAngles(Part0, (Part0.CFrame * instance_2.C0).Position, Position)

            if v7 and v8 then
                minuend = v7
                minuend_1 = v8
                v6 = true
            end
        end
    end

    if v5 then
        total = 0
        total_1 = 0
        total_2 = 0

        return
    end

    total += (minuend - total) * difference
    total_1 += (minuend_1 - total_1) * difference
    total_2 += ((if v6 then 1 else 0) - total_2) * difference
    local difference = 1 - math.exp(clampedValue * -5)
    local difference_1 = 1 - math.exp(clampedValue * -16)

    if not v6 and total_2 < 0.02 then
        total = 0
        total_1 = 0
        total_2 = 0
        updateLean(instance, difference, difference_1)

        return
    end

    local factor = 0

    if matches then
        local _
        _, _, factor = instance_2.Transform:ToEulerAnglesXYZ()
    end

    local v9 = lookTransform(instance_2, total, total_1)

    if v9 then
        instance_2.Transform = instance_2.Transform:Lerp(v9, total_2)

        if factor ~= 0 then
            instance_2.Transform *= CFrame.Angles(0, 0, factor * total_2)
        end
    end

    updateLean(instance, difference, difference_1)
end)
