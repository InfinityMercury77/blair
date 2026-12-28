-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer
local dictionary = {
    [Enum.Material.Concrete] = 0.02,
    [Enum.Material.Asphalt] = 0.03,
    [Enum.Material.Brick] = 0.03,
    [Enum.Material.Cobblestone] = 0.04,
    [Enum.Material.Rock] = 0.03,
    [Enum.Material.Basalt] = 0.03,
    [Enum.Material.Limestone] = 0.03,
    [Enum.Material.Slate] = 0.02,
    [Enum.Material.Granite] = 0.01,
    [Enum.Material.Marble] = 0.01,
    [Enum.Material.CeramicTiles] = 0.01,
    [Enum.Material.ClayRoofTiles] = 0.03,
    [Enum.Material.Glass] = 0.04,
    [Enum.Material.Ice] = 0.02,
    [Enum.Material.Glacier] = 0.05,
    [Enum.Material.Metal] = 0.05,
    [Enum.Material.DiamondPlate] = 0.05,
    [Enum.Material.CorrodedMetal] = 0.06,
    [Enum.Material.Foil] = 0.05,
    [Enum.Material.Plaster] = 0.04,
    [Enum.Material.Plastic] = 0.05,
    [Enum.Material.SmoothPlastic] = 0.04,
    [Enum.Material.Neon] = 0.04,
    [Enum.Material.Wood] = 0.1,
    [Enum.Material.WoodPlanks] = 0.1,
    [Enum.Material.Cardboard] = 0.2,
    [Enum.Material.Leather] = 0.3,
    [Enum.Material.Carpet] = 0.45,
    [Enum.Material.Fabric] = 0.5,
    [Enum.Material.Rubber] = 0.3,
    [Enum.Material.Grass] = 0.4,
    [Enum.Material.LeafyGrass] = 0.45,
    [Enum.Material.Ground] = 0.25,
    [Enum.Material.Mud] = 0.2,
    [Enum.Material.Sand] = 0.3,
    [Enum.Material.Pebble] = 0.3,
    [Enum.Material.Snow] = 0.6,
    [Enum.Material.Salt] = 0.5,
    [Enum.Material.Water] = 0.02
}
local list = {}

for index = 0, 47 do
    local difference = 1 - (index + 0.5) / 48 * 2
    local squareRoot = math.sqrt(1 - difference * difference)
    local product = 2.399963229728653 * index
    table.insert(
        list,
        (Vector3.new(math.cos(product) * squareRoot, difference, math.sin(product) * squareRoot))
    )
end

local World = SoundService:WaitForChild("Settings_Master"):WaitForChild("Effects"):WaitForChild(
    "World"
)
local RoomReverb_ReverbSoundEffect = Instance.new("ReverbSoundEffect")
RoomReverb_ReverbSoundEffect.Name = "RoomReverb"
RoomReverb_ReverbSoundEffect.DryLevel = 0
RoomReverb_ReverbSoundEffect.WetLevel = -40
RoomReverb_ReverbSoundEffect.DecayTime = 0.5
RoomReverb_ReverbSoundEffect.Density = 0.5
RoomReverb_ReverbSoundEffect.Diffusion = 0.5
RoomReverb_ReverbSoundEffect.Parent = World
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.RespectCanCollide = true
raycastParams.IgnoreWater = true
local list_1 = {}

local function refreshFilter() -- line: 111
    -- upvalues: Players (copy), list_1 (copy), raycastParams (copy)

    local list = { workspace.CurrentCamera }

    for _, player in Players:GetPlayers() do
        if player.Character then
            table.insert(list, player.Character)
        end
    end

    local Ghost = workspace:FindFirstChild("Ghost")

    if Ghost then
        table.insert(list, Ghost)
    end

    for _, val in list_1 do
        if val.Parent then
            table.insert(list, val)
        end
    end

    raycastParams.FilterDescendantsInstances = list
end

local function watchPlayer(u1: userdata) -- line: 130
    -- upvalues: refreshFilter (copy)

    u1.CharacterAdded:Connect(refreshFilter)
    u1.CharacterRemoving:Connect(function() -- line: 132
        -- upvalues: refreshFilter (copy)

        task.defer(refreshFilter)
    end)
end

for _, player in Players:GetPlayers() do
    watchPlayer(player)
end

Players.PlayerAdded:Connect(watchPlayer)
Players.PlayerRemoving:Connect(function() -- line: 140
    -- upvalues: refreshFilter (copy)

    task.defer(refreshFilter)
end)
workspace.ChildAdded:Connect(function(child: Instance) -- line: 143
    -- upvalues: refreshFilter (copy)

    if child.Name == "Ghost" then
        refreshFilter()
    end
end)
refreshFilter()

local function cast(vec1: Vector3, vec2: Vector3) -- line: 150
    -- upvalues: raycastParams (copy), list_1 (copy)

    for _ = 1, 3 do
        local raycastResult = workspace:Raycast(vec1, vec2 * 160, raycastParams)

        if not raycastResult then
            return nil
        end

        local part = raycastResult.Instance

        if part:IsA("BasePart") and part ~= workspace.Terrain and part.Transparency >= 0.95 then
            table.insert(list_1, part)
            raycastParams:AddToFilter(part)
        else
            return raycastResult
        end
    end

    return nil
end

local dictionary_1 = {
    origin = Vector3.new(0, 0, 0),
    index = 1,
    distance = table.create(48, 0),
    incidence = table.create(48, 1),
    absorption = table.create(48, 1),
    escaped = table.create(48, false)
}
local array = table.create(48, 0)

local function resetProbe(origin: Vector3) -- line: 179
    -- upvalues: dictionary_1 (copy)

    dictionary_1.origin = origin
    dictionary_1.index = 1
end

local function traceRay(n1: number) -- line: 184
    -- upvalues: list (copy), cast (copy), dictionary_1 (copy), dictionary (copy)

    local v1 = list[n1]
    local v2 = cast(dictionary_1.origin, v1)

    if v2 then
        dictionary_1.distance[n1] = math.max(v2.Distance, 0.5)
        dictionary_1.incidence[n1] = math.max(math.abs((v1:Dot(v2.Normal))), 0.25)
        dictionary_1.absorption[n1] = dictionary[v2.Material] or 0.05
        dictionary_1.escaped[n1] = false
    else
        dictionary_1.distance[n1] = 160
        dictionary_1.incidence[n1] = 1
        dictionary_1.absorption[n1] = 1
        dictionary_1.escaped[n1] = true
    end
end

local dictionary = { DecayTime = 0.5, WetLevel = -40, Density = 0.5, Diffusion = 0.5 }

local function solveProbe() -- line: 203
    -- upvalues: dictionary_1 (copy), array (copy), list (copy), dictionary (copy), RoomReverb_ReverbSoundEffect (copy)

    local count = 0

    for index = 1, 48 do
        if not dictionary_1.escaped[index] then
            count += 1
            array[count] = dictionary_1.distance[index]
        end
    end

    local factor = 160

    if count > 0 then
        local list = table.move(array, 1, count, 1, {})
        table.sort(list)
        factor = list[math.max(1, (math.ceil(count / 2)))]
    end

    local maximum = math.max(factor * 2.5, 12)
    local total = 0
    local total_1 = 0
    local total_2 = 0
    local total_3 = 0
    local count_1 = 0
    local total_4 = 0
    local total_5 = 0
    local count_2 = 0
    local count_3 = 0

    for index = 1, 48 do
        local v3 = dictionary_1.distance[index]
        local matches = list[index].Y > 0.35

        if matches then
            count_2 += 1
        end

        if dictionary_1.escaped[index] then
            local minimum = math.min(maximum, 160)
            total += minimum ^ 3
            total_3 += 0.2617993877991494 * minimum * minimum

            if matches then
                count_3 += 1
            end
        elseif v3 > maximum then
            total += maximum ^ 3
            local product = 0.2617993877991494 * maximum * maximum
            total_1 += product
            total_2 += product * 0.6
        else
            local quotient = 0.2617993877991494 * v3 * v3 / dictionary_1.incidence[index]
            total += v3 ^ 3
            total_1 += quotient
            total_2 += quotient * dictionary_1.absorption[index]
            count_1 += 1
            total_4 += v3
            total_5 += v3 * v3
        end
    end

    local product = 0.08726646259971647 * total
    local sum = total_1 + total_3
    local quotient = count / 48
    local choice = if count_2 > 0 then count_3 / count_2 else 0
    local choice_1 = if total_1 > 0 then total_2 / total_1 else 1
    local clampedValue = math.clamp(if sum > 0 then (total_2 + total_3) / sum else 1, 0.01, 0.99)
    local product_1 = product * 0.021952000000000006
    local product_2 = math.max(sum, 1) * 0.07840000000000001
    local quotient_1 = 0.161 * product_1 / (-product_2 * math.log(1 - clampedValue))
    dictionary.DecayTime = math.clamp(quotient_1 * 0.8, 0.2, 5)
    local difference = 1 - choice_1
    dictionary.WetLevel = math.clamp(quotient * (1 - choice * 0.7), 0, 1) ^ 1.5 * difference * 36 + -40
    dictionary.Density = math.clamp(1.2 - (if sum > 0 then 4 * product / sum else 160) / 40, 0.3, 1)

    if count_1 > 1 then
        local quotient = total_4 / count_1
        dictionary.Diffusion = math.clamp(
            math.sqrt((math.max(total_5 / count_1 - quotient * quotient, 0))) / quotient + 0.4,
            0.4,
            1
        )
    else
        dictionary.Diffusion = 0.4
    end

    RoomReverb_ReverbSoundEffect:SetAttribute("RoomVolume", (math.floor(product)))
    RoomReverb_ReverbSoundEffect:SetAttribute("Enclosure", math.floor(quotient * 100) / 100)
    RoomReverb_ReverbSoundEffect:SetAttribute("Sky", math.floor(choice * 100) / 100)
    RoomReverb_ReverbSoundEffect:SetAttribute("Absorption", math.floor(clampedValue * 1000) / 1000)
    RoomReverb_ReverbSoundEffect:SetAttribute("RT60", math.floor(quotient_1 * 100) / 100)
end

local function isDead() -- line: 292
    -- upvalues: LocalPlayer (copy)

    local Dead = LocalPlayer:FindFirstChild("Dead")

    return Dead ~= nil and Dead.Value == true
end

local total = 0.25
local v4 = false
RunService.Heartbeat:Connect(function(deltaTime: number) -- line: 300
    -- upvalues: LocalPlayer (copy), RoomReverb_ReverbSoundEffect (copy), v4 (ref), total (ref), dictionary_1 (copy), traceRay (copy), solveProbe (copy), dictionary (copy), isDead (copy), resetProbe (copy)

    if isDead() then
        RoomReverb_ReverbSoundEffect.Enabled = false
        v4 = false

        return
    end

    RoomReverb_ReverbSoundEffect.Enabled = true

    if not v4 then
        total += deltaTime

        if total >= 0.25 then
            total = 0
            v4 = true
            resetProbe(workspace.CurrentCamera.CFrame.Position)
        end
    end

    if v4 then
        local minimum = math.min(dictionary_1.index + 12 - 1, 48)

        for index = dictionary_1.index, minimum do
            traceRay(index)
        end

        dictionary_1.index = minimum + 1

        if dictionary_1.index > 48 then
            v4 = false
            solveProbe()
        end
    end

    local difference = 1 - math.exp(-deltaTime / 0.6)
    RoomReverb_ReverbSoundEffect.DecayTime += (dictionary.DecayTime - RoomReverb_ReverbSoundEffect.DecayTime) * difference
    RoomReverb_ReverbSoundEffect.WetLevel += (dictionary.WetLevel - RoomReverb_ReverbSoundEffect.WetLevel) * difference
    RoomReverb_ReverbSoundEffect.Density += (dictionary.Density - RoomReverb_ReverbSoundEffect.Density) * difference
    RoomReverb_ReverbSoundEffect.Diffusion += (dictionary.Diffusion - RoomReverb_ReverbSoundEffect.Diffusion) * difference
end)

if not isDead() then
    SoundService.AmbientReverb = Enum.ReverbType.NoReverb
end
