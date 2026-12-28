-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local Crew = require(script.Parent.Crew)
local Road = require(script.Parent.Road)
local track = {}
local array = {
    {
        name = "side_tracking",
        seconds = 6.5,
        inside = false,
        fov = 50,
        from = { Vector3.new(-6, -6.5, 36), Vector3.new(2, -3, 0) },
        to = { Vector3.new(10, -6, 34), Vector3.new(12, -3, 0) }
    },
    {
        name = "cab_wide",
        seconds = 6,
        inside = true,
        fov = 70,
        from = { Vector3.new(12.2, 4.9, 1.2), Vector3.new(-12, -1.2, -0.8) },
        to = { Vector3.new(10.6, 4.5, 0.9), Vector3.new(-12, -1.5, -0.8) }
    },
    { name = "close_up", seconds = 5, inside = true, fov = 45, closeUp = true },
    {
        name = "windscreen",
        seconds = 5.5,
        inside = false,
        fov = 62,
        from = { Vector3.new(21.5, 3.2, -2.4), Vector3.new(80, -2, -4) },
        to = { Vector3.new(22.2, 3.3, -2.2), Vector3.new(80, -1.5, -5) }
    },
    {
        name = "low_side",
        seconds = 5.5,
        inside = true,
        fov = 62,
        from = { Vector3.new(8, -2.4, 5.2), Vector3.new(-2, -0.6, -4) },
        to = { Vector3.new(4, -2.2, 5.2), Vector3.new(-6, -0.6, -4) }
    },
    {
        name = "chase",
        seconds = 5.5,
        inside = false,
        fov = 55,
        from = { Vector3.new(-60, -5, 4), Vector3.new(10, -3, -1) },
        to = { Vector3.new(-50, -4.5, 2), Vector3.new(10, -3, -1) }
    },
    {
        name = "rear_doors",
        seconds = 5.5,
        inside = true,
        fov = 66,
        from = { Vector3.new(-15.5, 3.4, 3.4), Vector3.new(10, -0.4, -1.5) },
        to = { Vector3.new(-14.2, 3, 2.6), Vector3.new(10, -0.6, -2) }
    },
    { name = "close_up", seconds = 5, inside = true, fov = 45, closeUp = true }
}

local function ease(n1: number) -- line: 74
    return 0.5 - math.cos(3.141592653589793 * math.clamp(n1, 0, 1)) * 0.5
end

local quotient = 128 / Road.SPEED

function track.Start(pivot: CFrame, road, crew) -- line: 78
    local VanIntroLampSweep_Part = Instance.new("Part")
    VanIntroLampSweep_Part.Name = "VanIntroLampSweep"
    VanIntroLampSweep_Part.Anchored = true
    VanIntroLampSweep_Part.CanCollide = false
    VanIntroLampSweep_Part.CanQuery = false
    VanIntroLampSweep_Part.CanTouch = false
    VanIntroLampSweep_Part.Transparency = 1
    VanIntroLampSweep_Part.Size = Vector3.new(0.2, 0.2, 0.2)
    do
        local PointLight = Instance.new("PointLight")
        PointLight.Color = Color3.fromRGB(255, 190, 128)
        PointLight.Range = 14
        PointLight.Brightness = 0
        PointLight.Shadows = false
        PointLight.Parent = VanIntroLampSweep_Part
        VanIntroLampSweep_Part.Parent = workspace
    end
    local clockTime = os.clock()

    return {
        pivot = pivot,
        road = road,
        crew = crew,
        started = clockTime,
        shotIndex = 1,
        shotStarted = clockTime,
        closeUpTurn = 0,
        closeUpFrom = nil,
        closeUpTo = nil,
        nextBump = clockTime + 2.5,
        bumpAt = -math.huge,
        sweep = VanIntroLampSweep_Part,
        stopped = false
    }
end

local function frameCloseUp(t1: {[any]: any}) -- line: 115
    -- upvalues: Crew (copy)

    local v1 = Crew.Heads(t1.crew)

    if #v1 == 0 then
        t1.closeUpFrom, t1.closeUpTo = nil, nil

        return
    end

    t1.closeUpTurn = t1.closeUpTurn % #v1 + 1
    local part = v1[t1.closeUpTurn]
    local addend = t1.pivot:PointToObjectSpace(part.Position)
    local v2 = t1.pivot:VectorToObjectSpace(part.CFrame.LookVector)
    local vec3 = Vector3.new(v2.X, 0, v2.Z)

    if vec3.Magnitude > 0.1 then
        vec3 = vec3.Unit
    else
        vec3 = Vector3.new(0, 0, 1)
    end

    local vec3_1 = Vector3.new(-vec3.Z, 0, vec3.X)
    local sum = addend + vec3 * 5.2 + vec3_1 * 1.6 + Vector3.new(0, 0.2, 0)
    local sum_1 = addend + Vector3.new(0, -0.35, 0)
    t1.closeUpFrom = { sum, sum_1 }
    t1.closeUpTo = { addend + vec3 * 4.4 + vec3_1 * 1.3 + Vector3.new(0, 0.15, 0), sum_1 }
end

local function bumpAmount(t2: {[any]: any}, n2: number) -- line: 135
    local difference = n2 - t2.bumpAt

    if difference < 0 or difference > 1.2 then
        return 0
    end

    return math.exp(difference * -6) * math.sin(difference * 22)
end

function track.Step(self: {[any]: any}) -- line: 144
    -- upvalues: Road (copy), Crew (copy), quotient (copy), array (copy), frameCloseUp (copy), Players (copy), bumpAmount (copy), ease (copy)

    local clockTime = os.clock()
    local difference = clockTime - self.started

    if clockTime >= self.nextBump then
        self.bumpAt = clockTime
        self.nextBump = clockTime + 3.5 + math.random() * 4.5
    end

    local factor = bumpAmount(self, clockTime)
    Road.Step(self.road, difference)
    Crew.Step(self.crew, difference, factor)
    local quotient_1 = difference % quotient / quotient
    local difference_1 = 14 - quotient_1 * 36
    self.sweep.CFrame = self.pivot * CFrame.new(difference_1, 5.8, 0)
    do
        local PointLight = self.sweep:FindFirstChildOfClass("PointLight")

        if PointLight then
            PointLight.Brightness = math.sin(math.clamp(quotient_1, 0, 1) * 3.141592653589793) * 1.1
        end
    end
    local v3 = array[self.shotIndex]
    local v4 = (clockTime - self.shotStarted) / v3.seconds

    if v4 >= 1 then
        self.shotIndex = self.shotIndex % #array + 1
        self.shotStarted = clockTime
        v3 = array[self.shotIndex]
        v4 = 0

        if v3.closeUp then
            frameCloseUp(self)
        end

        Players.LocalPlayer:SetAttribute("VanIntroShot", v3.name)
    end

    if v3.closeUp and not self.closeUpFrom then
        frameCloseUp(self)
    end

    local lookup = if v3.closeUp then self.closeUpFrom else v3.from
    local lookup_1 = if v3.closeUp then self.closeUpTo else v3.to

    if not lookup or not lookup_1 then
        lookup = array[2].from
        lookup_1 = array[2].to
    end

    local difference_1 = ease(v4)
    local v5 = lookup[1]:Lerp(lookup_1[1], difference_1)
    local v6 = lookup[2]:Lerp(lookup_1[2], difference_1)
    local product = Vector3.new(
        math.noise(difference * 0.4, 1, 0),
        math.noise(difference * 0.4, 2, 0),
        0
    ) * 0.06
    local factor_1 = CFrame.lookAt(v5, v6) * CFrame.new(product)

    if v3.inside then
        local sum = math.sin(difference * 2.3) * 0.025 + math.noise(difference * 1.3, 3, 0) * 0.03
        factor_1 = CFrame.new(0, sum + factor * 0.16, 0) * factor_1 * CFrame.Angles(
            factor * 0.013962634015954637,
            0,
            math.noise(difference * 0.5, 4, 0) * 0.010471975511965976
        )
    end

    return self.pivot * factor_1, v3.fov
end

function track.Framing(s1: string) -- line: 205
    -- upvalues: array (copy)

    for _, val in array do
        if val.name == s1 and val.from then
            return CFrame.lookAt(val.from[1], val.from[2])
        end
    end

    return nil
end

function track.Stop(self: {[any]: any}?) -- line: 214
    if self and not self.stopped then
        self.stopped = true
        self.sweep:Destroy()
    end
end

return track
