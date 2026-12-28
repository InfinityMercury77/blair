-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local instance = {}
instance.GROUND_Y = -12.15
instance.SPEED = 55
local color = Color3.fromRGB(34, 34, 36)
local color_1 = Color3.fromRGB(196, 186, 150)
local color_2 = Color3.fromRGB(30, 34, 24)
local color_3 = Color3.fromRGB(38, 32, 28)
local color_4 = Color3.fromRGB(58, 50, 42)
local color_5 = Color3.fromRGB(255, 186, 118)

local function newPart(Parent: userdata, Size: Vector3, Color: Color3, Material, Shape) -- line: 31
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Size = Size
    Part.Color = Color
    Part.Material = Material
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth

    if Shape then
        Part.Shape = Shape
    end

    Part.Parent = Parent

    return Part
end

function instance.Build(pivot: CFrame) -- line: 49
    -- upvalues: instance (copy), color (copy), color_1 (copy), color_2 (copy), color_4 (copy), color_5 (copy), color_3 (copy)

    local VanIntroRoad_Model = Instance.new("Model")
    VanIntroRoad_Model.Name = "VanIntroRoad"
    local movers = {}
    local rng = Random.new(1931)

    local function static(part: userdata, u1: CFrame) -- line: 55
        -- upvalues: pivot (copy)

        part.CFrame = pivot * u1
    end

    local function mover(part: userdata, n1: number, rest: CFrame) -- line: 60
        -- upvalues: movers (copy)

        table.insert(movers, { part = part, x = n1, rest = rest })
    end

    local GROUNDY = instance.GROUND_Y
    local Material_Asphalt = Enum.Material.Asphalt
    local Part = Instance.new("Part")
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Size = Vector3.new(1024, 1, 30)
    Part.Color = color
    Part.Material = Material_Asphalt
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.Parent = VanIntroRoad_Model
    static(Part, (CFrame.new(0, GROUNDY - 0.5, -7)))

    for _, val in { -1, 1 } do
        local Material_SmoothPlastic = Enum.Material.SmoothPlastic
        local Part = Instance.new("Part")
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Size = Vector3.new(1024, 0.05, 0.5)
        Part.Color = color_1
        Part.Material = Material_SmoothPlastic
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = VanIntroRoad_Model
        static(Part, (CFrame.new(0, GROUNDY + 0.02, -7 + val * 13.8)))
        local Material_Grass = Enum.Material.Grass
        Part = Instance.new("Part")
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Size = Vector3.new(1024, 1, 140)
        Part.Color = color_2
        Part.Material = Material_Grass
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = VanIntroRoad_Model
        static(Part, (CFrame.new(0, GROUNDY - 0.7, -7 + val * 85)))
    end

    for index = -320, 319, 24 do
        local Material_SmoothPlastic = Enum.Material.SmoothPlastic
        local Part = Instance.new("Part")
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Size = Vector3.new(9, 0.05, 0.45)
        Part.Color = color_1
        Part.Material = Material_SmoothPlastic
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = VanIntroRoad_Model
        mover(Part, index, (CFrame.new(0, GROUNDY + 0.02, -7)))
    end

    for index = -320, 319, 128 do
        local Material_Wood = Enum.Material.Wood
        local Part = Instance.new("Part")
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Size = Vector3.new(0.9, 26, 0.9)
        Part.Color = color_4
        Part.Material = Material_Wood
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = VanIntroRoad_Model
        mover(Part, index, (CFrame.new(0, GROUNDY + 13, 11)))
        local Material_Wood = Enum.Material.Wood
        Part = Instance.new("Part")
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Size = Vector3.new(0.5, 0.5, 9)
        Part.Color = color_4
        Part.Material = Material_Wood
        Part.TopSurface = Enum.SurfaceType.Smooth
        Part.BottomSurface = Enum.SurfaceType.Smooth
        Part.Parent = VanIntroRoad_Model
        mover(Part, index, (CFrame.new(0, GROUNDY + 25.5, 6.5)))
        Part = Color3.fromRGB(255, 214, 160)
        local Material_Neon = Enum.Material.Neon
        local Part_1 = Instance.new("Part")
        Part_1.Anchored = true
        Part_1.CanCollide = false
        Part_1.CanQuery = false
        Part_1.CanTouch = false
        Part_1.Size = Vector3.new(1.2, 0.5, 2.2)
        Part_1.Color = Part
        Part_1.Material = Material_Neon
        Part_1.TopSurface = Enum.SurfaceType.Smooth
        Part_1.BottomSurface = Enum.SurfaceType.Smooth
        Part_1.Parent = VanIntroRoad_Model
        local SpotLight = Instance.new("SpotLight")
        SpotLight.Face = Enum.NormalId.Bottom
        SpotLight.Color = color_5
        SpotLight.Brightness = 5
        SpotLight.Range = 50
        SpotLight.Angle = 110
        SpotLight.Shadows = true
        SpotLight.Parent = Part_1
        mover(Part_1, index, (CFrame.new(0, GROUNDY + 25.1, 2.5)))
    end

    for _, val in { -1, 1 } do
        local total = -320

        while total < 320 do
            local sum = -7 + val * 23 + val * rng:NextNumber(0, 46)
            local factor = rng:NextNumber(18, 34)
            local factor_1 = rng:NextNumber(1.2, 2.4)
            local cframe = CFrame.Angles(
                rng:NextNumber(-0.08, 0.08),
                0,
                rng:NextNumber(-0.08, 0.08)
            )
            local product = CFrame.new(0, GROUNDY + factor * 0.5 - 0.5, sum) * cframe
            local vec3 = Vector3.new(factor_1, factor, factor_1)
            local Material_Wood = Enum.Material.Wood
            local Part = Instance.new("Part")
            Part.Anchored = true
            Part.CanCollide = false
            Part.CanQuery = false
            Part.CanTouch = false
            Part.Size = vec3
            Part.Color = color_3
            Part.Material = Material_Wood
            Part.TopSurface = Enum.SurfaceType.Smooth
            Part.BottomSurface = Enum.SurfaceType.Smooth
            Part.Parent = VanIntroRoad_Model
            mover(Part, total, product)

            for _ = 1, rng:NextInteger(2, 4) do
                local product_1 = rng:NextNumber(0.1, 0.45) * factor
                local factor = rng:NextNumber(5, 11)
                local product_2 = product * CFrame.new(0, product_1, 0) * CFrame.Angles(
                    0,
                    rng:NextNumber(0, 6.283185307179586),
                    0
                ) * CFrame.Angles(rng:NextNumber(0.6, 1.1), 0, 0) * CFrame.new(0, factor * 0.5, 0)
                local vec3 = Vector3.new(factor_1 * 0.45, factor, factor_1 * 0.45)
                local Material_Wood = Enum.Material.Wood
                local Part = Instance.new("Part")
                Part.Anchored = true
                Part.CanCollide = false
                Part.CanQuery = false
                Part.CanTouch = false
                Part.Size = vec3
                Part.Color = color_3
                Part.Material = Material_Wood
                Part.TopSurface = Enum.SurfaceType.Smooth
                Part.BottomSurface = Enum.SurfaceType.Smooth
                Part.Parent = VanIntroRoad_Model
                mover(Part, total, product_2)
            end

            total += 16 * rng:NextNumber(0.5, 1.5)
        end
    end

    VanIntroRoad_Model.Parent = workspace
    local dictionary = {
        model = VanIntroRoad_Model,
        pivot = pivot,
        movers = movers,
        parts = {},
        cframes = {}
    }

    for key, val in movers do
        dictionary.parts[key] = val.part
    end

    instance.Step(dictionary, 0)

    return dictionary
end

function instance.Step(self: {[any]: any}, n2: number) -- line: 132
    -- upvalues: instance (copy)

    local remainder = n2 * instance.SPEED % 640
    local Pivot = self.pivot
    local Cframes = self.cframes

    for key, val in self.movers do
        local difference = (val.x - remainder + 320) % 640 - 320
        Cframes[key] = Pivot * CFrame.new(difference, 0, 0) * val.rest
    end

    workspace:BulkMoveTo(self.parts, Cframes, Enum.BulkMoveMode.FireCFrameChanged)
end

function instance.Destroy(self: {[any]: any}?) -- line: 144
    if self then
        self.model:Destroy()
    end
end

return instance
