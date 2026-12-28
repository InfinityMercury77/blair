-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Look = require(script.Look)
local ArmAim = require(script.ArmAim)
local t1 = {}
local v1 = 14
local v2 = 80

local function readAttributes() -- line: 41
    -- upvalues: v1 (ref), v2 (ref)

    do
        local SmoothSpeed = script:GetAttribute("SmoothSpeed")
        v1 = if typeof(SmoothSpeed) == "number" then SmoothSpeed else 14
    end
    local MaxPitch = script:GetAttribute("MaxPitch")
    v2 = if typeof(MaxPitch) == "number" then MaxPitch else 80
end

readAttributes()
script.AttributeChanged:Connect(readAttributes)

local function isJoint(instance: userdata) -- line: 51
    return instance:IsA("Motor6D") or instance:IsA("AnimationConstraint")
end

local function findJoint(instance: userdata, t2: {[any]: any}) -- line: 55
    -- upvalues: isJoint (copy)

    for _, descendant in instance:GetDescendants() do
        if isJoint(descendant) and not descendant:FindFirstAncestorOfClass("Tool") then
            for _, val in t2 do
                if descendant.Name == val then
                    return descendant
                end
            end
        end
    end

    return nil
end

local function overlay(u1: userdata?, u2: CFrame) -- line: 68
    if not u1 or not u1.Parent then
        return
    end

    u1.Transform *= u2
end

function t1.viewPitchDegrees(part: userdata, part_1: userdata) -- line: 75
    return (math.deg(
        (math.asin((math.clamp(part.CFrame:VectorToObjectSpace(part_1.CFrame.LookVector).Y, -1, 1))))
    ))
end

function t1.attach(self: userdata) -- line: 80
    -- upvalues: findJoint (copy)

    local Humanoid = self:WaitForChild("Humanoid", 10)
    local HumanoidRootPart = self:WaitForChild("HumanoidRootPart", 10)

    if
        not Humanoid
        or not Humanoid:IsA("Humanoid")
        or not HumanoidRootPart
        or not HumanoidRootPart:IsA("BasePart")
    then
        return nil
    end

    if not (self:FindFirstChild("UpperTorso") or self:FindFirstChild("Torso") or self:WaitForChild(
        "UpperTorso",
        5
    )) then
        self:WaitForChild("Torso", 2)
    end

    return {
        humanoid = Humanoid,
        root = HumanoidRootPart,
        sign = if Humanoid.RigType == Enum.HumanoidRigType.R6 then -1 else 1,
        pitch = 0,
        armPitch = 0,
        neck = findJoint(self, { "Neck" }),
        waist = findJoint(self, { "Waist" }),
        rootJoint = findJoint(self, { "Root", "RootJoint" }),
        shoulder = findJoint(self, { "RightShoulder", "Right Shoulder" }),
        elbow = findJoint(self, { "RightElbow", "Right Elbow" }),
        wrist = findJoint(self, { "RightWrist" }),
        leftShoulder = findJoint(self, { "LeftShoulder" }),
        leftElbow = findJoint(self, { "LeftElbow" }),
        leftWrist = findJoint(self, { "LeftWrist" })
    }
end

local function holdArm(t3: {[any]: any}, b1: boolean) -- line: 115
    -- upvalues: ArmAim (copy)

    if not b1 or t3.humanoid.Health <= 0 then
        t3.heldShoulder = nil
        t3.heldElbow = nil
        t3.heldWrist = nil

        return
    end

    local Shoulder = t3.shoulder

    if not Shoulder or not Shoulder.Parent then
        return
    end

    local AssemblyLinearVelocity = t3.root.AssemblyLinearVelocity
    local matches = AssemblyLinearVelocity.X * AssemblyLinearVelocity.X + AssemblyLinearVelocity.Z * AssemblyLinearVelocity.Z > 1

    if ArmAim.actionOwnsArm(t3.humanoid) then
        return
    end

    if matches then
        if t3.heldShoulder then
            Shoulder.Transform = t3.heldShoulder

            if t3.elbow and t3.heldElbow then
                t3.elbow.Transform = t3.heldElbow
            end

            if t3.wrist and t3.heldWrist then
                t3.wrist.Transform = t3.heldWrist
            end
        end
    else
        t3.heldShoulder = Shoulder.Transform
        t3.heldElbow = if t3.elbow then t3.elbow.Transform else nil
        t3.heldWrist = if t3.wrist then t3.wrist.Transform else nil
    end
end

local function jointLocal(instance: userdata?) -- line: 158
    if not instance or not instance.Parent or not instance:IsA("Motor6D") then
        return nil
    end

    return instance.C0 * instance.Transform * instance.C1:Inverse()
end

local function partInRoot(t4: {[any]: any}, u3: userdata?) -- line: 166
    -- upvalues: jointLocal (copy)

    if u3 == t4.root then
        return CFrame.identity
    end

    for _, val in { t4.waist, t4.rootJoint } do
        if val and val:IsA("Motor6D") and val.Part1 == u3 and val.Part0 then
            local factor = if val.Part0 == t4.root then CFrame.identity else nil

            if not factor then
                local RootJoint = t4.rootJoint

                if RootJoint and RootJoint:IsA("Motor6D") and RootJoint.Part1 == val.Part0 then
                    factor = jointLocal(RootJoint)
                end
            end

            local factor_1 = jointLocal(val)

            if factor and factor_1 then
                return factor * factor_1
            end
        end
    end

    return nil
end

local dictionary = { Full = 1, Reduced = 0.5, Off = 0 }

local function followCamera(t5: {[any]: any}, n1: number) -- line: 188
    -- upvalues: dictionary (copy), partInRoot (copy)

    local Settings = _G.Settings
    local alternative = dictionary[Settings and Settings.HeadBob] or 1
    local Shoulder = t5.shoulder

    if alternative >= 1 or not Shoulder or not Shoulder.Parent or not Shoulder:IsA("Motor6D") then
        t5.smoothedShoulder = nil

        return
    end

    local factor = partInRoot(t5, Shoulder.Part0)

    if not factor then
        t5.smoothedShoulder = nil

        return
    end

    local part = factor * Shoulder.C0
    local Position = part.Position
    local SmoothedShoulder = t5.smoothedShoulder
    local smoothedShoulder = if SmoothedShoulder then SmoothedShoulder:Lerp(
        Position,
        (math.min(1, n1 * 6))
    ) else Position
    t5.smoothedShoulder = smoothedShoulder
    local product = (smoothedShoulder - Position) * (1 - alternative)

    if product.Magnitude > 2 then
        t5.smoothedShoulder = Position
    else
        Shoulder.Transform = CFrame.new(part:VectorToObjectSpace(product)) * Shoulder.Transform
    end
end

function t1.step(
    self: {[any]: any},
    n2: number,
    n3: number,
    b2: boolean,
    n4: number,
    n5: number,
    u4: userdata?
) -- line: 214
    -- upvalues: v2 (ref), v1 (ref), ArmAim (copy), holdArm (copy), Look (copy), followCamera (copy), overlay (copy)

    local clampedValue = math.clamp(n2, -v2, v2)
    local difference = 1 - math.exp(-v1 * n3)
    self.pitch += (clampedValue - self.pitch) * difference
    local choice = if b2 and ArmAim.allowed() then self.pitch else 0
    self.armPitch += (choice - self.armPitch) * difference
    holdArm(self, b2)
    local choice = if u4 and self.sign == 1 and ArmAim.allowed() and not ArmAim.actionOwnsArm(
        self.humanoid
    ) then ArmAim.animatedArm(self) else nil
    local Sign = self.sign
    overlay(self.neck, (Look.neckCFrame(self.pitch, n4, n5, Sign)))
    overlay(self.waist, (Look.waistCFrame(self.pitch, n4, n5, Sign)))
    local choice_1 = if b2 and self.sign == 1 then self.humanoid.Parent and self.humanoid.Parent:FindFirstChildWhichIsA(
        "Tool"
    ) else nil
    local choice_2 = if choice_1 and choice_1:GetAttribute("CradleHold") == true and ArmAim.allowed() then choice_1 else nil

    if choice_2 and ArmAim.cradle(self, choice_2, u4, n3) then
        self.handWeight = 0
        self.smoothedShoulder = nil
    elseif choice and u4 and ArmAim.frameHand(self, choice, u4, n3) then
        self.smoothedShoulder = nil
    else
        self.handWeight = 0

        if math.abs(self.armPitch) > 0.05 then
            local v3, v4 = ArmAim.cframes(self.armPitch, Sign)
            overlay(self.shoulder, v3)
            overlay(self.elbow, v4)
        end

        if u4 then
            followCamera(self, n3)
        else
            self.smoothedShoulder = nil
        end
    end

    if not choice_2 then
        self.cradleWeight = 0
    end

    if choice_1 and (not choice_2 or choice_2:GetAttribute("CradleState") ~= "Shatter") then
        ArmAim.leftHand(self, choice_1, n3)
    else
        self.leftWeight = 0
        self.leftTool = nil
    end

    return self.pitch
end

return t1
