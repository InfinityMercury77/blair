-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.IgnoreWater = true
local lookup = {}

local function makeDot() -- line: 37
    local ThermometerLaserDot_Part = Instance.new("Part")
    ThermometerLaserDot_Part.Name = "ThermometerLaserDot"
    ThermometerLaserDot_Part.Shape = Enum.PartType.Ball
    ThermometerLaserDot_Part.Material = Enum.Material.Neon
    ThermometerLaserDot_Part.Size = Vector3.new(0.08, 0.08, 0.08)
    ThermometerLaserDot_Part.Anchored = true
    ThermometerLaserDot_Part.CanCollide = false
    ThermometerLaserDot_Part.CanQuery = false
    ThermometerLaserDot_Part.CanTouch = false
    ThermometerLaserDot_Part.CastShadow = false
    ThermometerLaserDot_Part.Transparency = 1
    local Attachment = Instance.new("Attachment")
    Attachment.Position = Vector3.new(0, 0.024, 0)
    Attachment.Parent = ThermometerLaserDot_Part
    local Attachment_1 = Instance.new("Attachment")
    Attachment_1.Position = Vector3.new(0, -0.024, 0)
    Attachment_1.Parent = ThermometerLaserDot_Part
    local Trail = Instance.new("Trail")
    Trail.Attachment0 = Attachment
    Trail.Attachment1 = Attachment_1
    Trail.Lifetime = 0.12
    Trail.MinLength = 0
    Trail.FaceCamera = true
    Trail.LightEmission = 1
    Trail.Transparency = NumberSequence.new(0.2, 1)
    Trail.Enabled = false
    Trail.Parent = ThermometerLaserDot_Part
    local PointLight = Instance.new("PointLight")
    PointLight.Brightness = 0.3
    PointLight.Range = 2
    PointLight.Shadows = false
    PointLight.Enabled = false
    PointLight.Parent = ThermometerLaserDot_Part
    ThermometerLaserDot_Part.Parent = workspace

    return ThermometerLaserDot_Part, Trail, PointLight
end

local function track(instance: userdata) -- line: 79
    -- upvalues: lookup (copy)

    if instance:IsA("Tool") and not lookup[instance] then
        lookup[instance] = { Shown = false }
    end
end

local function untrack(u1: userdata) -- line: 85
    -- upvalues: lookup (copy)

    local v1 = lookup[u1]

    if not v1 then
        return
    end

    if v1.Dot then
        v1.Dot:Destroy()
    end

    lookup[u1] = nil
end

CollectionService:GetInstanceAddedSignal("ThermometerLaser"):Connect(track)
CollectionService:GetInstanceRemovedSignal("ThermometerLaser"):Connect(untrack)

for _, tagged in CollectionService:GetTagged("ThermometerLaser") do
    track(tagged)
end

local function isPlayerPart(u2: userdata) -- line: 102
    -- upvalues: Players (copy)

    local Model = u2:FindFirstAncestorOfClass("Model")

    return Model ~= nil and Players:GetPlayerFromCharacter(Model) ~= nil
end

local function cast(vec1: Vector3, vec2: Vector3, u3: userdata) -- line: 108
    -- upvalues: raycastParams (copy), Players (copy), isPlayerPart (copy)

    local Map = workspace:FindFirstChild("Map")
    local list = { u3, workspace.CurrentCamera }
    do
        local Ghost = workspace:FindFirstChild("Ghost")

        if Ghost then
            table.insert(list, Ghost)
        end
    end
    local conditional = Map and Map:FindFirstChild("Zones")

    if conditional then
        table.insert(list, conditional)
    end

    raycastParams.FilterDescendantsInstances = list

    for _ = 1, 4 do
        local raycastResult = workspace:Raycast(vec1, vec2 * 60, raycastParams)

        if not raycastResult then
            return nil
        end

        local part = raycastResult.Instance

        if part.Transparency < 0.9 and (part.CanCollide or isPlayerPart(part)) then
            return raycastResult
        end

        raycastParams:AddToFilter(part)
    end

    return nil
end

local LocalPlayer = Players.LocalPlayer

local function setLaserPoint(u4: userdata, vec3: Vector3?) -- line: 139
    -- upvalues: LocalPlayer (copy)

    if u4.Parent == LocalPlayer.Character and u4:GetAttribute("LaserPoint") ~= vec3 then
        u4:SetAttribute("LaserPoint", vec3)
    end
end

local function hide(t1: {[any]: any}) -- line: 145
    if not t1.Shown then
        return
    end

    t1.Shown = false

    if t1.Beam then
        t1.Beam.Enabled = false
    end

    if t1.Dot then
        t1.Dot.Transparency = 1
        t1.Trail.Enabled = false
        t1.Light.Enabled = false
    end
end

local function resolve(instance: userdata, t2: {[any]: any}) -- line: 160
    local Handle = instance:FindFirstChild("Handle")

    if not t2.Start or t2.Start.Parent ~= Handle then
        t2.Start = Handle and Handle:FindFirstChild("LaserStart")
        t2.End = Handle and Handle:FindFirstChild("LaserEnd")
        t2.DirLocal = nil
    end

    if not t2.Beam then
        local Attachments = instance:FindFirstChild("Attachments")
        local instance = Attachments and Attachments:FindFirstChild("Beams")
        t2.Beam = instance and instance:FindFirstChild("Laser")
    end

    if not t2.Start or not t2.End or not t2.Beam then
        return false
    end

    if not t2.DirLocal then
        local difference = t2.End.Position - t2.Start.Position

        if difference.Magnitude < 0.001 then
            return false
        end

        t2.DirLocal = difference.Unit
    end

    return true
end

RunService.RenderStepped:Connect(function() -- line: 186
    -- upvalues: lookup (copy), resolve (copy), cast (copy), LocalPlayer (copy), makeDot (copy), setLaserPoint (copy)

    for key, val in lookup do
        local Parent = key.Parent

        if
            key:GetAttribute("LaserOn") ~= true
            or Parent == nil
            or not Parent:IsA("Model")
            or Parent:FindFirstChildOfClass("Humanoid") == nil
            or not resolve(key, val)
        then
            if key:GetAttribute("LaserPoint") ~= nil then
                key:SetAttribute("LaserPoint", nil)
            end

            if val.Shown then
                val.Shown = false

                if val.Beam then
                    val.Beam.Enabled = false
                end

                if val.Dot then
                    val.Dot.Transparency = 1
                    val.Trail.Enabled = false
                    val.Light.Enabled = false
                end
            end
        else
            local Start = val.Start
            local Beam = val.Beam
            local Parent_1 = Start.Parent
            local WorldPosition = Start.WorldPosition
            local factor = Parent_1.CFrame:VectorToWorldSpace(val.DirLocal)
            local part = cast(WorldPosition, factor, Parent)
            local WorldPosition_1 = part and part.Position or WorldPosition + factor * 60
            val.End.WorldPosition = WorldPosition_1
            setLaserPoint(key, part and WorldPosition_1 + part.Normal * 0.5 or nil)
            local color

            if key:GetAttribute("LaserRainbow") == true then
                color = Color3.fromHSV(os.clock() * 0.25 % 1, 1, 1)
                Beam.Color = ColorSequence.new(color)
            else
                color = Beam.Color.Keypoints[1].Value
            end

            if not val.Shown then
                val.Shown = true
                Beam.Enabled = true
            end

            if not val.Dot then
                val.Dot, val.Trail, val.Light = makeDot()
            end

            local Dot = val.Dot
            local Trail = val.Trail
            local Light = val.Light

            if part then
                Dot.CFrame = CFrame.new(WorldPosition_1 + part.Normal * 0.02)

                if Dot.Color ~= color then
                    Dot.Color = color
                    Trail.Color = ColorSequence.new(color)
                    Light.Color = color
                end

                Dot.Transparency = 0
                Trail.Enabled = true
                Light.Enabled = true
            else
                Dot.Transparency = 1
                Trail.Enabled = false
                Light.Enabled = false
            end
        end
    end
end)
