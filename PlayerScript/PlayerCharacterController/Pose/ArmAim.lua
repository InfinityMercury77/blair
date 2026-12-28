-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
local v1 = 0.8726646259971648
local factor = 1
local factor_1 = 0.45
local v2 = Vector3.new(0.45, -0.4, -1.2)
local v3 = 0.45

local function readNumber(s1: string, n1: number) -- line: 9
    local attribute = script:GetAttribute(s1)

    if typeof(attribute) == "number" then
        return attribute
    end

    return n1
end

local function readAttributes() -- line: 17
    -- upvalues: v1 (ref), factor (ref), factor_1 (ref), v2 (ref), v3 (ref), readNumber (copy)

    v1 = math.rad((readNumber("ArmMaxAngle", 50)))
    factor = readNumber("ArmPitchScale", 1)
    factor_1 = readNumber("ElbowFollow", 0.45)
    v2 = Vector3.new(
        readNumber("HandOffsetX", 0.45),
        readNumber("HandOffsetY", -0.4),
        (readNumber("HandOffsetZ", -1.2))
    )
    v3 = math.clamp(readNumber("HandBlend", 0.45), 0, 1)
end

readAttributes()
script.AttributeChanged:Connect(readAttributes)

function t1.allowed() -- line: 28
    local Settings = _G.Settings

    if typeof(Settings) ~= "table" then
        return true
    end

    return Settings.ToolAnimations ~= false
end

local dictionary = {
    [Enum.AnimationPriority.Core] = 0,
    [Enum.AnimationPriority.Idle] = 1,
    [Enum.AnimationPriority.Movement] = 2,
    [Enum.AnimationPriority.Action] = 3,
    [Enum.AnimationPriority.Action2] = 4,
    [Enum.AnimationPriority.Action3] = 5,
    [Enum.AnimationPriority.Action4] = 6
}

local function dominantRank(u1: userdata) -- line: 47
    -- upvalues: dictionary (copy)

    local Animator = u1:FindFirstChildOfClass("Animator")

    if not Animator then
        return nil
    end

    local v4

    for _, track in Animator:GetPlayingAnimationTracks() do
        if track.IsPlaying and track.WeightCurrent > 0.05 then
            local v5 = dictionary[track.Priority]

            if v5 and (v4 == nil or v4 < v5) then
                v4 = v5
            end
        end
    end

    return v4
end

function t1.actionOwnsArm(u2: userdata) -- line: 64
    -- upvalues: dominantRank (copy), dictionary (copy)

    local v6 = dominantRank(u2)

    return v6 ~= nil and v6 >= dictionary[Enum.AnimationPriority.Action]
end

local function movementOrHigher(u3: userdata) -- line: 69
    -- upvalues: dominantRank (copy), dictionary (copy)

    local v7 = dominantRank(u3)

    return v7 ~= nil and v7 >= dictionary[Enum.AnimationPriority.Movement]
end

function t1.cframes(n2: number, n3: number) -- line: 74
    -- upvalues: factor (ref), v1 (ref), factor_1 (ref)

    local clampedValue = math.clamp(math.rad(n2) * factor, -v1, v1)

    return
        CFrame.Angles(n3 * clampedValue, 0, 0),
        (CFrame.Angles(n3 * clampedValue * factor_1, 0, 0))
end

local function rotationBetween(vec1: Vector3, vec2: Vector3) -- line: 81
    if vec1.Magnitude < 0.0001 or vec2.Magnitude < 0.0001 then
        return CFrame.identity
    end

    local Unit = vec1.Unit
    local Unit_1 = vec2.Unit
    local clampedValue = math.clamp(Unit:Dot(Unit_1), -1, 1)

    if clampedValue > 0.9999 then
        return CFrame.identity
    end

    local v8 = Unit:Cross(Unit_1)

    if v8.Magnitude < 0.0001 then
        local v9 = Unit:Cross(Vector3.new(0, 1, 0))

        if v9.Magnitude < 0.0001 then
            v9 = Vector3.new(1, 0, 0)
        end

        return CFrame.fromAxisAngle(v9.Unit, 3.141592653589793)
    end

    return CFrame.fromAxisAngle(v8.Unit, (math.acos(clampedValue)))
end

local function rotateAround(u4: CFrame, vec3: Vector3, u5: CFrame) -- line: 102
    return CFrame.new(vec3) * u5 * CFrame.new(-vec3) * u4
end

local function motorTransform(u6: userdata, u7: CFrame, u8: CFrame) -- line: 106
    return u6.C0:Inverse() * u8:Inverse() * u7 * u6.C1
end

local function jointPosition(u9: userdata) -- line: 110
    if not u9.Part0 then
        return nil
    end

    return (u9.Part0.CFrame * u9.C0 * u9.Transform).Position
end

local function solveElbow(vec4: Vector3, vec5: Vector3, n4: number, n5: number, vec6: Vector3) -- line: 117
    local v10 = vec5 - vec4

    if v10.Magnitude < 0.0001 then
        v10 = Vector3.new(0, 0, 1)
    end

    local sum = math.abs(n4 - n5) + 0.05
    local maximum = math.max(sum, n4 + n5 - 0.05)
    local clampedValue = math.clamp(v10.Magnitude, sum, maximum)
    local sum = vec4 + v10.Unit * clampedValue
    local v11 = v10.Unit:Cross(vec6)

    if v11.Magnitude < 0.0001 then
        v11 = v10.Unit:Cross(Vector3.new(0, 1, 0))
    end

    v11 = if v11.Magnitude < 0.0001 then Vector3.new(1, 0, 0) else v11.Unit
    local angle = math.acos(
        (math.clamp(
            (n4 * n4 + clampedValue * clampedValue - n5 * n5) / (n4 * 2 * clampedValue),
            -1,
            1
        ))
    )
    local product = CFrame.fromAxisAngle(v11, angle) * v10.Unit
    local product_1 = CFrame.fromAxisAngle(v11, -angle) * v10.Unit
    local sum_1 = vec4 + product * n4
    local sum_2 = vec4 + product_1 * n4

    if (sum_1 - vec6).Magnitude <= (sum_2 - vec6).Magnitude then
        return sum_1, sum
    end

    return sum_2, sum
end

function t1.reach(
    self: userdata?,
    instance: userdata?,
    instance_1: userdata?,
    part: userdata,
    u10: userdata,
    part_1: userdata
) -- line: 147
    -- upvalues: v3 (ref), v2 (ref), rotationBetween (copy), solveElbow (copy), dominantRank (copy), dictionary (copy), jointPosition (copy), movementOrHigher (copy), motorTransform (copy), rotateAround (copy)

    if v3 <= 0 then
        return true
    end

    if not self or not self:IsA("Motor6D") or not self.Part0 or not self.Part1 then
        return false
    end

    local Part1 = self.Part1
    local v12 = jointPosition(self)

    if not v12 or not Part1 then
        return false
    end

    local Position = (part_1.CFrame * CFrame.new(v2)).Position
    local difference = v12 + part.CFrame.RightVector * 2 - part.CFrame.LookVector
    local choice = if instance and instance:IsA("Motor6D") and instance.Part0 and instance.Part1 then instance else nil

    if not choice then
        local difference = Part1.Position - v12

        if difference.Magnitude < 0.0001 then
            return false
        end

        local v13 = rotationBetween(difference, Position - v12)
        local product = motorTransform(
            self,
            rotateAround(Part1.CFrame, v12, v13),
            self.Part0.CFrame
        )
        self.Transform = self.Transform:Lerp(product, v3)

        return true
    end

    local Part1_1 = choice.Part1
    local v14 = jointPosition(choice)

    if not Part1_1 or not v14 then
        return false
    end

    local part = Part1_1.Parent and Part1_1.Parent:FindFirstChild("RightHand")
    local Position_1 = if part and part:IsA("BasePart") then part.Position else Part1_1.Position
    local Magnitude = (v14 - v12).Magnitude
    local Magnitude_1 = (Position_1 - v14).Magnitude

    if Magnitude < 0.05 or Magnitude_1 < 0.05 then
        return false
    end

    local minuend, sum = solveElbow(v12, Position, Magnitude, Magnitude_1, difference)
    local factor = rotationBetween(v14 - v12, minuend - v12)
    local product = rotateAround(Part1.CFrame, v12, factor)
    local product_1 = rotateAround(Part1_1.CFrame, v12, factor)
    local sum_1 = v12 + factor * (v14 - v12)
    local product_2 = rotateAround(
        product_1,
        sum_1,
        (rotationBetween(v12 + factor * (Position_1 - v12) - sum_1, sum - sum_1))
    )
    local product_1 = motorTransform(self, product, self.Part0.CFrame)
    local product_3 = motorTransform(choice, product_2, product)
    self.Transform = self.Transform:Lerp(product_1, v3)
    choice.Transform = choice.Transform:Lerp(product_3, v3)

    if
        instance_1
        and instance_1:IsA("Motor6D")
        and instance_1.Part0
        and instance_1.Part1
        and not movementOrHigher(u10)
    then
        local Part1 = instance_1.Part1
        local v15 = rotationBetween(Part1.CFrame.LookVector, part_1.CFrame.LookVector)
        local product = motorTransform(
            instance_1,
            rotateAround(Part1.CFrame, Part1.Position, v15),
            product_2
        )
        instance_1.Transform = instance_1.Transform:Lerp(product, v3)
    end

    return true
end

local function jointLocal(u11: userdata) -- line: 228
    return u11.C0 * u11.Transform * u11.C1:Inverse()
end

local function rotationOnly(part: CFrame) -- line: 232
    return part - part.Position
end

local function motor(instance: userdata?) -- line: 236
    if instance and instance:IsA("Motor6D") and instance.Part0 and instance.Part1 then
        return instance
    end

    return nil
end

local function chain(arg1) -- line: 251
    -- upvalues: motor (copy)

    local rootJoint = motor(arg1.rootJoint)
    local waist = motor(arg1.waist)
    local shoulder = motor(arg1.shoulder)
    local elbow = motor(arg1.elbow)
    local wrist = motor(arg1.wrist)

    if
        not rootJoint
        or not waist
        or not shoulder
        or not elbow
        or not wrist
        or rootJoint.Part0 ~= arg1.root
        or waist.Part0 ~= rootJoint.Part1
        or shoulder.Part0 ~= waist.Part1
        or elbow.Part0 ~= shoulder.Part1
        or wrist.Part0 ~= elbow.Part1
    then
        return nil
    end

    return {
        rootJoint = rootJoint,
        waist = waist,
        shoulder = shoulder,
        elbow = elbow,
        wrist = wrist
    }
end

function t1.animatedArm(self) -- line: 272
    -- upvalues: chain (copy), motor (copy), jointLocal (copy)

    local v16 = chain(self)
    local v17 = motor(self.neck)

    if not v16 or not v17 or v17.Part0 ~= v16.waist.Part1 then
        return nil
    end

    local product = jointLocal(v16.rootJoint) * jointLocal(v16.waist)
    local product_1 = product * jointLocal(v16.shoulder)

    return {
        hand = product_1 * jointLocal(v16.elbow) * jointLocal(v16.wrist),
        elbow = (product_1 * v16.elbow.C0).Position,
        head = (product * jointLocal(v17)).Position,
        headPart = v17.Part1
    }
end

local function solveArm(
    u12: CFrame,
    u13: userdata,
    u14: userdata,
    u15: userdata,
    u16: CFrame,
    vec7: Vector3,
    n6: number
) -- line: 291
    -- upvalues: rotationBetween (copy), rotateAround (copy), jointLocal (copy), rotationOnly (copy)

    local Position = (u12 * u13.C0).Position
    local Magnitude = (u14.C0.Position - u13.C1.Position).Magnitude
    local Magnitude_1 = (u15.C0.Position - u14.C1.Position).Magnitude

    if Magnitude < 0.05 or Magnitude_1 < 0.05 then
        return false
    end

    local difference = (u16 * u15.C1).Position - Position

    if difference.Magnitude < 0.001 then
        return false
    end

    local Unit = difference.Unit
    local clampedValue = math.clamp(
        difference.Magnitude,
        math.abs(Magnitude - Magnitude_1) + 0.05,
        Magnitude + Magnitude_1 - 0.05
    )
    local sum = Position + Unit * clampedValue
    local difference = vec7 - Position
    local v18 = difference - Unit * difference:Dot(Unit)

    if v18.Magnitude < 0.001 then
        v18 = Unit:Cross(Vector3.new(1, 0, 0))

        if v18.Magnitude < 0.001 then
            v18 = Unit:Cross(Vector3.new(0, 1, 0))
        end
    end

    local Unit_1 = v18.Unit
    local angle = math.acos(
        (math.clamp(
            (Magnitude * Magnitude + clampedValue * clampedValue - Magnitude_1 * Magnitude_1) / (2 * Magnitude * clampedValue),
            -1,
            1
        ))
    )
    local sum_1 = Position + (Unit * math.cos(angle) + Unit_1 * math.sin(angle)) * Magnitude
    local factor = u12 * jointLocal(u13)
    local product = rotateAround(
        factor,
        Position,
        (rotationBetween((factor * u14.C0).Position - Position, sum_1 - Position))
    )
    factor = product * jointLocal(u14)
    local product_1 = rotateAround(
        factor,
        sum_1,
        (rotationBetween((factor * u15.C0).Position - sum_1, sum - sum_1))
    )
    local difference = rotationOnly(u13.C0:Inverse() * u12:Inverse() * product * u13.C1)
    local difference_1 = rotationOnly(u14.C0:Inverse() * product:Inverse() * product_1 * u14.C1)
    local product = rotationOnly(u15.C0):Inverse() * rotationOnly(product_1):Inverse() * rotationOnly(
        u16
    ) * rotationOnly(u15.C1)
    u13.Transform = u13.Transform:Lerp(difference, n6)
    u14.Transform = u14.Transform:Lerp(difference_1, n6)
    u15.Transform = u15.Transform:Lerp(product, n6)

    return true
end

function t1.frameHand(self, t2: {[any]: any}, part: userdata, n7: number) -- line: 337
    -- upvalues: chain (copy), solveArm (copy), jointLocal (copy)

    local v19 = chain(self)

    if not v19 then
        return false
    end

    local part_1 = self.root.CFrame:ToObjectSpace(part.CFrame)

    if part_1.Position.Magnitude > 4 then
        return false
    end

    local opposite = -part.CFrame:PointToObjectSpace(t2.headPart.Position)
    local product = part_1 * (CFrame.new(t2.head) * CFrame.new(opposite)):Inverse()
    local product_1 = product * t2.hand
    local product_2 = product * t2.elbow
    local minimum = math.min(1, (self.handWeight or 0) + n7 * 12)
    self.handWeight = minimum

    return (solveArm(
        jointLocal(v19.rootJoint) * jointLocal(v19.waist),
        v19.shoulder,
        v19.elbow,
        v19.wrist,
        product_1,
        product_2,
        minimum
    ))
end

function t1.cradle(self, instance: userdata, part: userdata?, n8: number) -- line: 374
    -- upvalues: chain (copy), t1 (copy), solveArm (copy), jointLocal (copy)

    local v20 = chain(self)
    local Handle = instance:FindFirstChild("Handle")
    local part_1 = Handle and Handle:FindFirstChild("BallCenter")

    if
        not v20
        or not Handle
        or not Handle:IsA("BasePart")
        or not part_1
        or not part_1:IsA("Attachment")
        or t1.actionOwnsArm(self.humanoid)
    then
        self.cradleWeight = 0

        return false
    end

    local RightGrip = v20.wrist.Part1:FindFirstChild("RightGrip")

    if not RightGrip or not RightGrip:IsA("Weld") or RightGrip.Part1 ~= Handle then
        self.cradleWeight = 0

        return false
    end

    local CradleState = instance:GetAttribute("CradleState")

    if CradleState ~= self.cradleState then
        self.cradleState = CradleState

        if CradleState == "Flinch" or CradleState == "Shatter" then
            self.cradleKick = if CradleState == "Shatter" then 1.6 else 1
        end
    end

    local cradleRaise = self.cradleRaise or 0
    cradleRaise += ((if CradleState == "Gaze" or CradleState == "Flinch" then 1
        elseif CradleState == "Shatter" then 1.2
        else 0) - cradleRaise) * (1 - math.exp(n8 * -6))
    self.cradleRaise = cradleRaise
    local maximum = math.max(0, (self.cradleKick or 0) - n8 * 3)
    self.cradleKick = maximum
    local Strain = instance:GetAttribute("Strain")
    local sum = 0.006 + (if typeof(Strain) == "number" then Strain else 0) * 0.035
    local clockTime = os.clock()
    local vec3 = Vector3.new(
        math.noise(clockTime * 13, 0.3) * sum,
        math.noise(clockTime * 11, 7.1) * sum,
        0
    )
    local vec3_1 = Vector3.new(
        math.noise(clockTime * 40, 2.2) * 0.08 * maximum,
        maximum * 0.22,
        maximum * 0.3
    )
    local Root = self.root
    local product = jointLocal(v20.rootJoint) * jointLocal(v20.waist)
    local part_2 = if part then Root.CFrame:ToObjectSpace(part.CFrame) else nil
    local factor

    if part_2 and part_2.Position.Magnitude <= 4 then
        local addend = (Vector3.new(0, -0.5, -1.35)):Lerp(
            Vector3.new(0, -0.18, -0.95),
            (math.min(cradleRaise, 1))
        )
        factor = part_2 * CFrame.new(addend + vec3 + vec3_1)
    else
        local addend = (Vector3.new(0, 0.05, -1.45)):Lerp(
            Vector3.new(0, 0.6, -1.25),
            (math.min(cradleRaise, 1))
        )
        local product_1 = math.rad((math.clamp(self.pitch or 0, -40, 40))) * 0.5
        factor = product * CFrame.Angles(product_1, 0, 0) * CFrame.new(addend + vec3 + vec3_1)
    end

    local product_1 = factor * part_1.CFrame:Inverse() * RightGrip.C1 * RightGrip.C0:Inverse()
    local sum = (product * v20.shoulder.C0).Position + Vector3.new(1.5, -1.5, 0.5)
    local minimum = math.min(1, (self.cradleWeight or 0) + n8 * 12)
    self.cradleWeight = minimum

    return (solveArm(product, v20.shoulder, v20.elbow, v20.wrist, product_1, sum, minimum))
end

function t1.leftHand(self, instance: userdata?, n9: number) -- line: 436
    -- upvalues: chain (copy), t1 (copy), solveArm (copy), motor (copy), jointLocal (copy)

    if self.leftTool ~= instance then
        self.leftTool = instance
        self.leftTarget = instance and instance:FindFirstChild("LeftGripAttachment", true)
    end

    local LeftTarget = self.leftTarget

    if LeftTarget and not LeftTarget:IsDescendantOf(instance) then
        self.leftTool = nil
        LeftTarget = nil
    end

    local part = instance and instance:FindFirstChild("Handle")
    local v21 = chain(self)
    local v22 = motor(self.leftShoulder)
    local v23 = motor(self.leftElbow)
    local v24 = motor(self.leftWrist)

    if
        not LeftTarget
        or not LeftTarget:IsA("Attachment")
        or not part
        or not part:IsA("BasePart")
        or not v21
        or not v22
        or not v23
        or not v24
        or v22.Part0 ~= v21.waist.Part1
        or v23.Part0 ~= v22.Part1
        or v24.Part0 ~= v23.Part1
        or t1.actionOwnsArm(self.humanoid)
    then
        self.leftWeight = 0

        return false
    end

    local RightGrip = v21.wrist.Part1:FindFirstChild("RightGrip")

    if not RightGrip or not RightGrip:IsA("Weld") or RightGrip.Part1 ~= part then
        self.leftWeight = 0

        return false
    end

    local product = jointLocal(v21.rootJoint) * jointLocal(v21.waist)
    local product_1 = product * jointLocal(v21.shoulder) * jointLocal(v21.elbow) * jointLocal(
        v21.wrist
    ) * RightGrip.C0 * RightGrip.C1:Inverse() * part.CFrame:ToObjectSpace(LeftTarget.WorldCFrame)
    local sum = (product * v22.C0).Position + Vector3.new(-1.5, -1.5, 0.5)
    local minimum = math.min(1, (self.leftWeight or 0) + n9 * 12)
    self.leftWeight = minimum

    return (solveArm(product, v22, v23, v24, product_1, sum, minimum))
end

return t1
