-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local WeatherSession = require(script.Parent.WeatherSession)
local t1 = {}

local function floorParams() -- line: 40
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Include
    local list = { workspace.Terrain }
    local Map = workspace:FindFirstChild("Map")

    if Map then
        table.insert(list, Map)
    end

    raycastParams.FilterDescendantsInstances = list
    raycastParams.RespectCanCollide = true

    return raycastParams
end

local function surfaceBelow(u1: userdata, n1: number, n2: number, n3: number) -- line: 54
    local v1 = n3

    for _ = 1, 6 do
        local raycastResult = workspace:Raycast(
            Vector3.new(n1, v1, n2),
            Vector3.new(0, -600, 0),
            u1
        )

        if not raycastResult then
            return nil
        end

        local part = raycastResult.Instance

        if part == workspace.Terrain or not part:IsA("BasePart") or part.Transparency < 0.95 then
            return raycastResult.Position.Y
        end

        v1 = raycastResult.Position.Y - 0.05
    end

    return nil
end

local function makeCellPart(Name: string, n4: number) -- line: 70
    local Part = Instance.new("Part")
    Part.Name = Name
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.AudioCanCollide = false
    Part.CastShadow = false
    Part.Transparency = 1
    Part.Size = Vector3.new(10, n4, 10)

    return Part
end

local dictionary = { Low = 3, Medium = 4, High = 5 }

function t1.Start(n5: number, t2: {[any]: any}) -- line: 84
    -- upvalues: dictionary (copy), WeatherSession (copy), floorParams (copy), surfaceBelow (copy)

    local alternative = dictionary[t2.Quality or ""] or 4
    local absoluteValue = math.abs(t2.Drop.Acceleration.Y)
    local Keypoints = t2.Drop.Size.Keypoints
    local difference = 45 - math.max(Keypoints[1].Value, Keypoints[#Keypoints].Value) / 2
    local choice = if absoluteValue > 0 then math.sqrt(difference * 2 / absoluteValue) else 1
    local subtrahend = t2.Drop.Acceleration.X * choice * choice / 2
    local subtrahend_1 = t2.Drop.Acceleration.Z * choice * choice / 2
    local Y = t2.Drop.Acceleration.Y
    local Rate = (t2.SplashesPerStud or t2.DropsPerStud) * 100
    local list = {}
    local Parent = WeatherSession.Track(n5, Instance.new("Folder"))
    Parent.Name = "RainField"
    local list_1 = {}

    for index = -alternative, alternative do
        for index_1 = -alternative, alternative do
            local Drops_Part = Instance.new("Part")
            Drops_Part.Name = "Drops"
            Drops_Part.Anchored = true
            Drops_Part.CanCollide = false
            Drops_Part.CanQuery = false
            Drops_Part.CanTouch = false
            Drops_Part.AudioCanCollide = false
            Drops_Part.CastShadow = false
            Drops_Part.Transparency = 1
            Drops_Part.Size = Vector3.new(10, 0.2, 10)
            local v2 = t2.Drop:Clone()
            v2.Lifetime = NumberRange.new(choice)
            v2.Rate = t2.DropsPerStud * 100
            v2.Enabled = false
            v2.Parent = Drops_Part
            Drops_Part.Parent = Parent
            table.insert(list, { Emitter = v2, Rate = v2.Rate })
            local dictionary = {
                DropPart = Drops_Part,
                Drop = v2,
                Extras = {},
                Offset = Vector2.new(index, index_1)
            }

            if t2.Splash or t2.SplashExtras then
                local Splashes_Part = Instance.new("Part")
                Splashes_Part.Name = "Splashes"
                Splashes_Part.Anchored = true
                Splashes_Part.CanCollide = false
                Splashes_Part.CanQuery = false
                Splashes_Part.CanTouch = false
                Splashes_Part.AudioCanCollide = false
                Splashes_Part.CastShadow = false
                Splashes_Part.Transparency = 1
                Splashes_Part.Size = Vector3.new(10, 0.1, 10)

                if t2.Splash then
                    local v3 = t2.Splash:Clone()
                    v3.Rate = Rate
                    v3.Enabled = false
                    v3.Parent = Splashes_Part
                    dictionary.Splash = v3
                    table.insert(list, { Emitter = v3, Rate = Rate })
                end

                for _, val in t2.SplashExtras or {} do
                    local Emitter = val:Clone()
                    Emitter.Rate = val.Rate * 100
                    Emitter.Enabled = false
                    Emitter.Parent = Splashes_Part
                    table.insert(dictionary.Extras, Emitter)
                    table.insert(list, { Emitter = Emitter, Rate = Emitter.Rate })
                end

                Splashes_Part.Parent = Parent
                dictionary.SplashPart = Splashes_Part
            end

            table.insert(list_1, dictionary)
        end
    end

    Parent.Parent = workspace
    local v4 = floorParams()
    local lookup = {}

    local function cellFloor(n6: number, n7: number, n8: number) -- line: 147
        -- upvalues: lookup (copy), surfaceBelow (copy), v4 (copy)

        local formattedText = `{n6},{n7}`
        local v5 = lookup[formattedText]

        if v5 ~= nil then
            return if v5 == false then nil else v5
        end

        local product = n6 * 10
        local product_1 = n7 * 10
        local v6

        for _, val in {
            Vector2.zero,
            Vector2.new(4.5, 4.5),
            Vector2.new(-4.5, 4.5),
            Vector2.new(4.5, -4.5),
            Vector2.new(-4.5, -4.5)
        } do
            local v7 = surfaceBelow(v4, product + val.X, product_1 + val.Y, n8)

            if v7 and (not v6 or v6 < v7) then
                v6 = v7
            end
        end

        lookup[formattedText] = v6 or false

        return v6
    end

    local v8

    local function update() -- line: 167
        -- upvalues: v8 (ref), list_1 (copy), cellFloor (copy), subtrahend (ref), subtrahend_1 (ref)

        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        local Position = CurrentCamera.CFrame.Position
        local vec2 = Vector2.new(
            math.floor(Position.X / 10 + 0.5),
            (math.floor(Position.Z / 10 + 0.5))
        )

        if vec2 == v8 then
            return
        end

        v8 = vec2
        local sum = Position.Y + 300
        local list = {}
        local list_2 = {}

        for _, val in list_1 do
            local sum_1 = vec2.X + val.Offset.X
            local sum_2 = vec2.Y + val.Offset.Y
            local addend = cellFloor(sum_1, sum_2, sum)
            val.Drop.Enabled = addend ~= nil

            if val.Splash then
                val.Splash.Enabled = addend ~= nil
            end

            for _, val in val.Extras do
                val.Enabled = addend ~= nil
            end

            if addend then
                local product = sum_1 * 10
                local product_1 = sum_2 * 10
                table.insert(list, val.DropPart)
                table.insert(
                    list_2,
                    CFrame.new(product - subtrahend, addend + 45, product_1 - subtrahend_1)
                )

                if val.SplashPart then
                    table.insert(list, val.SplashPart)
                    table.insert(list_2, CFrame.new(product, addend + 0.05, product_1))
                end
            end
        end

        workspace:BulkMoveTo(list, list_2, Enum.BulkMoveMode.FireCFrameChanged)
    end

    task.spawn(function() -- line: 205
        -- upvalues: WeatherSession (copy), n5 (copy), update (copy)

        while WeatherSession.IsActive(n5) do
            update()
            task.wait(0.2)
        end
    end)

    return {
        SetWind = function(self: Vector3) --[[ SetWind ]] -- line: 213
            -- upvalues: Y (copy), list_1 (copy), subtrahend (ref), choice (copy), subtrahend_1 (ref), v8 (ref)

            local vec3 = Vector3.new(self.X, Y, self.Z)

            for _, val in list_1 do
                val.Drop.Acceleration = vec3
            end

            subtrahend = self.X * choice * choice / 2
            subtrahend_1 = self.Z * choice * choice / 2
            v8 = nil
        end,
        SetDensity = function(n9: number) --[[ SetDensity ]] -- line: 222
            -- upvalues: list (copy)

            for _, val in list do
                val.Emitter.Rate = val.Rate * n9
            end
        end
    }
end

return t1
