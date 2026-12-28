-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local track = {}

local function findMotor(instance: userdata, s1: string, s2: string) -- line: 35
    local instance_1 = instance:FindFirstChild(s1)
    local instance = instance_1 and instance_1:FindFirstChild(s2)

    if instance and instance:IsA("Motor6D") then
        return instance
    end

    return nil
end

local function joints(t1: {[any]: any}) -- line: 43
    -- upvalues: findMotor (copy)

    for _, val in {
        { "Neck", "Head", "Neck" },
        { "Waist", "UpperTorso", "Waist" },
        { "Root", "LowerTorso", "Root" }
    } do
        local key = val[1]
        local v1 = val[2]
        local v2 = val[3]
        local v3 = t1.joints[key]

        if not v3 or not v3.motor.Parent then
            local motor = findMotor(t1.model, v1, v2)
            t1.joints[key] = if motor then { motor = motor, base = motor.C0 } else nil
        end
    end

    return t1.joints
end

local array = { "dozing", "nervous", "reading", "looking" }

local function newMember(model: userdata, n1: number, clone: boolean) -- line: 55
    -- upvalues: array (copy)

    return {
        model = model,
        habit = array[(n1 - 1) % #array + 1],
        seed = n1 * 17.3,
        joints = {},
        glance = 0,
        yaw = 0,
        nextGlance = 0,
        clone = clone
    }
end

local array = { Color3.fromRGB(70, 80, 62), Color3.fromRGB(96, 68, 48), Color3.fromRGB(56, 62, 80) }
local array_1 = {
    Color3.fromRGB(226, 178, 140),
    Color3.fromRGB(152, 104, 74),
    Color3.fromRGB(96, 64, 46)
}
local color = Color3.fromRGB(40, 40, 44)
local dictionary = {
    UpperTorso = true,
    LowerTorso = true,
    LeftUpperArm = true,
    LeftLowerArm = true,
    RightUpperArm = true,
    RightLowerArm = true
}
local dictionary_1 = { Head = true, LeftHand = true, RightHand = true }

local function dressPreview(instance: userdata, n2: number) -- line: 76
    -- upvalues: array (copy), array_1 (copy), dictionary (copy), dictionary_1 (copy), color (copy)

    local v4 = array[(n2 - 1) % #array + 1]
    local v5 = array_1[(n2 * 2 - 1) % #array_1 + 1]

    for _, descendant in instance:GetDescendants() do
        if
            descendant:IsA("Accessory")
            or descendant:IsA("Clothing")
            or descendant:IsA("ShirtGraphic")
            or descendant:IsA("BodyColors")
        then
            descendant:Destroy()
        end
    end

    for _, child in instance:GetChildren() do
        if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" then
            if child:IsA("MeshPart") and child.Name ~= "Head" then
                child.TextureID = ""
            end

            child.Color = if dictionary[child.Name] then v4
                elseif dictionary_1[child.Name] then v5
                else color
        end
    end
end

local function isDummy(instance: userdata) -- line: 94
    return instance:IsA("Model") and instance:FindFirstChildOfClass("Humanoid") ~= nil and instance.Name:find(
        "R15"
    ) ~= nil
end

function track.Start(character: userdata) -- line: 98
    -- upvalues: newMember (copy), Players (copy), dressPreview (copy), isDummy (copy)

    local dictionary = { members = {}, clones = {}, lurch = 0, lurchAt = 0 }
    local list = {}

    for _, child in character:GetChildren() do
        if isDummy(child) then
            table.insert(list, child)
        end
    end

    for key, val in list do
        table.insert(dictionary.members, (newMember(val, key, false)))
    end

    local matches = Players.LocalPlayer:GetAttribute("VanIntroFillCrew") ~= false
    local instance = list[1]

    if matches and instance then
        local VanIntroPreviewCrew_Folder = Instance.new("Folder")
        VanIntroPreviewCrew_Folder.Name = "VanIntroPreviewCrew"
        VanIntroPreviewCrew_Folder.Parent = workspace
        local list_1 = {}
        local pivot = character:GetPivot()
        local index = 0

        while true do
            index += 1
            local attribute = character:GetAttribute(`ExpSeat{index}`)

            if typeof(attribute) ~= "CFrame" then
                break
            end

            table.insert(
                list_1,
                {
                    index = index,
                    cframe = attribute,
                    x = pivot:PointToObjectSpace(attribute.Position).X
                }
            )
        end

        table.sort(list_1, function(arg1, arg2) -- line: 129
            return arg1.x < arg2.x
        end)

        for _, val in list_1 do
            if #dictionary.members >= 4 then
                break
            end

            local Index = val.index
            local Cframe = val.cframe
            local v6 = false

            for _, val in list do
                local difference = val:GetPivot().Position - Cframe.Position

                if Vector2.new(difference.X, difference.Z).Magnitude < 2.2 then
                    v6 = true
                end
            end

            if not v6 then
                instance.Archivable = true
                local character_1 = instance:Clone()
                do
                    local InactiveHighlight = character_1:FindFirstChild("InactiveHighlight")

                    if InactiveHighlight then
                        InactiveHighlight:Destroy()
                    end

                    dressPreview(character_1, #dictionary.clones + 1)
                    character_1:PivotTo(Cframe)
                    character_1.Parent = VanIntroPreviewCrew_Folder
                end
                local attribute = character:GetAttribute(`ExpSeatAnim{Index}`)
                local Humanoid = character_1:FindFirstChildOfClass("Humanoid")
                local humanoid = Humanoid and (Humanoid:FindFirstChildOfClass("Animator") or Instance.new(
                    "Animator",
                    Humanoid
                ))

                if humanoid and typeof(attribute) == "string" then
                    for _, track in humanoid:GetPlayingAnimationTracks() do
                        track:Stop(0)
                    end

                    local Animation = Instance.new("Animation")
                    Animation.AnimationId = attribute
                    local animationTrack = humanoid:LoadAnimation(Animation)
                    animationTrack.Looped = true
                    animationTrack.Priority = Enum.AnimationPriority.Action
                    animationTrack:Play(0)
                end

                table.insert(dictionary.clones, character_1)
                table.insert(
                    dictionary.members,
                    (newMember(character_1, #dictionary.members + 1, true))
                )
            end
        end

        if #dictionary.clones == 0 then
            VanIntroPreviewCrew_Folder:Destroy()
        end
    end

    return dictionary
end

function track.Lurch(self: {[any]: any}, lurch: number) -- line: 180
    self.lurch = lurch
    self.lurchAt = os.clock()
end

function track.Step(self: {[any]: any}, n3: number, n4: number) -- line: 187
    -- upvalues: joints (copy)

    local difference = os.clock() - self.lurchAt
    local product = self.lurch * math.exp(-3.2 * difference) * math.sin(
        math.min(difference * 7, 1.5707963267948966) + difference * 1.5
    )

    for _, val in self.members do
        if val.model.Parent then
            local v7 = joints(val)
            local Seed = val.seed
            local product_1 = math.sin(n3 * 1.7 + Seed) * 0.024434609527920613
            local product_2 = math.noise(n3 * 0.35, Seed, 0) * 0.05235987755982989
            local v8 = 0
            local v9 = 0
            local v10

            if val.habit == "dozing" then
                v10 = math.sin(n3 * 0.45 + Seed) * 0.06981317007977318 + -0.4188790204786391 + n4 * 0.24434609527920614
                v9 = math.noise(n3 * 0.2, Seed, 1) * 0.17453292519943295
            elseif val.habit == "nervous" then
                if n3 >= val.nextGlance then
                    val.glance = math.rad(math.noise(n3, Seed, 2) * 2 * 45)
                    val.nextGlance = n3 + 1.2 + (math.noise(n3, Seed, 3) + 1) * 1.4
                end

                val.yaw += (val.glance - val.yaw) * 0.18
                v8 = val.yaw
                v10 = 0.06981317007977318 + math.noise(n3 * 2.5, Seed, 4) * 0.05235987755982989
            elseif val.habit == "reading" then
                v10 = math.sin(n3 * 0.3 + Seed) * 0.03490658503988659 + -0.2792526803190927
                v8 = math.sin(n3 * 0.22 + Seed) * 0.13962634015954636
            else
                v8 = math.noise(n3 * 0.18, Seed, 5) * 0.8726646259971648
                v10 = math.noise(n3 * 0.15, Seed, 6) * 0.17453292519943295
            end

            local Neck = v7.Neck

            if Neck then
                Neck.motor.C0 = Neck.base * CFrame.Angles(v10, v8, v9)
            end

            local Waist = v7.Waist

            if Waist then
                Waist.motor.C0 = Waist.base * CFrame.Angles(
                    product_1 + product * 0.2792526803190927,
                    0,
                    product_2
                )
            end

            local Root = v7.Root

            if Root then
                Root.motor.C0 = Root.base * CFrame.new(0, n4 * 0.12, 0) * CFrame.Angles(
                    product * 0.10471975511965978,
                    0,
                    product_2 * 0.5
                )
            end
        end
    end
end

function track.Heads(self: {[any]: any}) -- line: 236
    local list = {}

    for _, val in self.members do
        local Head = val.model:FindFirstChild("Head")

        if Head and Head:IsA("BasePart") and val.model.Parent then
            table.insert(list, Head)
        end
    end

    return list
end

function track.Stop(self: {[any]: any}?) -- line: 247
    if not self then
        return
    end

    for _, val in self.members do
        for _, val in val.joints do
            if val.motor.Parent then
                val.motor.C0 = val.base
            end
        end
    end

    for _, val in self.clones do
        val:Destroy()
    end

    local VanIntroPreviewCrew = workspace:FindFirstChild("VanIntroPreviewCrew")

    if VanIntroPreviewCrew then
        VanIntroPreviewCrew:Destroy()
    end
end

return track
