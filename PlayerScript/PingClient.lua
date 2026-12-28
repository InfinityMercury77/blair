-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = Workspace.CurrentCamera
local PlacePing = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("PlacePing")
local KeyCode_DPadDown = Enum.KeyCode.DPadDown
local subtrahend = 0
local lookup = {}

local function getPingRoot(character: userdata) -- line: 26
    if character:IsA("BasePart") then
        return character
    end

    if character:IsA("Model") then
        return character.PrimaryPart or character:FindFirstChildWhichIsA("BasePart", true)
    end

    return nil
end

local function findDistanceLabel(instance: userdata) -- line: 36
    for _, descendant in instance:GetDescendants() do
        if descendant.Name == "DistanceLabel" and descendant:IsA("TextLabel") then
            return descendant
        end
    end

    return nil
end

local function waitForDistanceLabel(u1: userdata) -- line: 45
    -- upvalues: findDistanceLabel (copy)

    local sum = os.clock() + 5

    while u1.Parent and sum > os.clock() do
        local v1 = findDistanceLabel(u1)

        if v1 then
            return v1
        end

        task.wait(0.1)
    end

    return (findDistanceLabel(u1))
end

local function formatDistance(n1: number) -- line: 57
    local quotient = math.round(n1 * 10) / 10

    return string.format("%.1f studs", quotient)
end

local function canPlacePing() -- line: 62
    -- upvalues: LocalPlayer (copy)

    if LocalPlayer:GetAttribute("AdminMode") then
        return false
    end

    do
        local Dead = LocalPlayer:FindFirstChild("Dead")

        if Dead and Dead.Value then
            return false
        end
    end
    local Character = LocalPlayer.Character

    if not Character then
        return false
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if not Humanoid or Humanoid.Health <= 0 then
        return false
    end

    return true
end

local function buildRaycastParams() -- line: 85
    -- upvalues: Workspace (copy), LocalPlayer (copy), Players (copy)

    local raycastParams = RaycastParams.new()
    local list = {}
    local Map = Workspace:FindFirstChild("Map")

    if Map then
        local Zones = Map:FindFirstChild("Zones")
        local Pings = Map:FindFirstChild("Pings")

        if Zones then
            table.insert(list, Zones)
        end

        if Pings then
            table.insert(list, Pings)
        end
    end

    if LocalPlayer.Character then
        table.insert(list, LocalPlayer.Character)
    end

    for _, player in Players:GetPlayers() do
        if player ~= LocalPlayer and player.Character then
            table.insert(list, player.Character)
        end
    end

    raycastParams.FilterDescendantsInstances = list
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude

    return raycastParams
end

local function raycastPingTarget(u2: Vector2?) -- line: 117
    -- upvalues: CurrentCamera (copy), Workspace (copy), buildRaycastParams (copy)

    if not CurrentCamera then
        return nil
    end

    local alternative = u2 or CurrentCamera.ViewportSize / 2
    local ray = CurrentCamera:ViewportPointToRay(alternative.X, alternative.Y)

    return Workspace:Raycast(ray.Origin, ray.Direction * 500, (buildRaycastParams()))
end

local LiveSettings = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
)
local lookup_1 = setmetatable({}, { __mode = "k" })

local function isOtherPlayersPing(u3: userdata) -- line: 131
    -- upvalues: LocalPlayer (copy)

    local OwnerUserId = u3:GetAttribute("OwnerUserId")

    return OwnerUserId ~= nil and OwnerUserId ~= LocalPlayer.UserId
end

local function setPartVisible(instance: userdata, b1: boolean) -- line: 136
    -- upvalues: lookup_1 (copy)

    local t1

    if instance:IsA("BasePart") then
        t1 = { "LocalTransparencyModifier" }
    elseif
        instance:IsA("LayerCollector")
        or instance:IsA("Light")
        or instance:IsA("ParticleEmitter")
        or instance:IsA("Beam")
        or instance:IsA("Trail")
        or instance:IsA("Highlight")
    then
        t1 = { "Enabled" }
    elseif instance:IsA("Sound") then
        t1 = { "Volume" }
    else
        return
    end

    if b1 then
        local v2 = lookup_1[instance]

        if v2 then
            for key, val in v2 do
                instance[key] = val
            end

            lookup_1[instance] = nil
        end
    else
        if not lookup_1[instance] then
            local lookup = {}

            for _, val in t1 do
                lookup[val] = instance[val]
            end

            lookup_1[instance] = lookup
        end

        for _, val in t1 do
            instance[val] = if val == "LocalTransparencyModifier" then 1 else val == "Volume" and 0
        end
    end
end

local function applyPingVisibility(instance: userdata) -- line: 169
    -- upvalues: LiveSettings (copy), LocalPlayer (copy), setPartVisible (copy)

    local v3 = true

    if LiveSettings:Get("TeammatePings") == false then
        local OwnerUserId = instance:GetAttribute("OwnerUserId")
        v3 = not (OwnerUserId ~= nil and OwnerUserId ~= LocalPlayer.UserId)
    end

    setPartVisible(instance, v3)

    for _, descendant in instance:GetDescendants() do
        setPartVisible(descendant, v3)
    end
end

local function trackPing(character: userdata) -- line: 177
    -- upvalues: lookup (copy), applyPingVisibility (copy), LiveSettings (copy), LocalPlayer (copy), setPartVisible (copy), findDistanceLabel (copy), waitForDistanceLabel (copy)

    if lookup[character] then
        return
    end

    applyPingVisibility(character)
    character.DescendantAdded:Connect(function(descendant: Instance) -- line: 183
        -- upvalues: LiveSettings (copy), character (copy), LocalPlayer (copy), setPartVisible (copy)

        if LiveSettings:Get("TeammatePings") == false then
            local OwnerUserId = character:GetAttribute("OwnerUserId")

            if OwnerUserId ~= nil and OwnerUserId ~= LocalPlayer.UserId then
                setPartVisible(descendant, false)
            end
        end
    end)
    lookup[character] = {
        root = if character:IsA("BasePart") then character
            elseif character:IsA("Model") then character.PrimaryPart or character:FindFirstChildWhichIsA(
                "BasePart",
                true
            )
            else nil,
        label = findDistanceLabel(character),
        lastText = nil
    }
    character.Destroying:Once(function() -- line: 195
        -- upvalues: lookup (copy), character (copy)

        lookup[character] = nil
    end)

    if lookup[character].label then
        return
    end

    task.spawn(function() -- line: 203
        -- upvalues: waitForDistanceLabel (copy), character (copy), lookup (copy)

        local label = waitForDistanceLabel(character)
        local v4 = lookup[character]

        if not v4 or not character.Parent then
            return
        end

        v4.label = label
        v4.root = v4.root or (if character:IsA("BasePart") then character
            elseif character:IsA("Model") then character.PrimaryPart or character:FindFirstChildWhichIsA(
                "BasePart",
                true
            )
            else nil)
    end)
end

local dictionary = {
    C = Enum.KeyCode.C,
    X = Enum.KeyCode.X,
    H = Enum.KeyCode.H,
    K = Enum.KeyCode.K,
    M = Enum.KeyCode.M
}
local dictionary_1 = {
    ["DPad Down"] = KeyCode_DPadDown,
    LB = Enum.KeyCode.ButtonL1,
    ["RB"] = Enum.KeyCode.ButtonR1
}

local function isPingInput(u4: userdata) -- line: 230
    -- upvalues: dictionary (copy), LiveSettings (copy), dictionary_1 (copy)

    if u4.UserInputType == Enum.UserInputType.MouseButton3 then
        return true
    end

    if u4.UserInputType == Enum.UserInputType.Keyboard then
        local v5 = dictionary[LiveSettings:Get("PingKey") or "C"]

        return v5 ~= nil and u4.KeyCode == v5
    end

    local v6 = dictionary_1[LiveSettings:Get("PingButton") or "DPad Down"]

    return v6 ~= nil and u4.KeyCode == v6
end

local function tryPlacePing(u5: Vector2?) -- line: 243
    -- upvalues: LocalPlayer (copy), subtrahend (ref), CurrentCamera (copy), Workspace (copy), buildRaycastParams (copy), PlacePing (copy)

    local v7

    if LocalPlayer:GetAttribute("AdminMode") then
        v7 = false
    else
        local Dead = LocalPlayer:FindFirstChild("Dead")
        local Character, Humanoid

        if Dead then
            if Dead.Value then
                v7 = false
            else
                Character = LocalPlayer.Character

                if not Character then
                    v7 = false
                else
                    Humanoid = Character:FindFirstChildOfClass("Humanoid")
                    v7 = if Humanoid then not (Humanoid.Health <= 0) else false
                end
            end
        else
            Character = LocalPlayer.Character

            if not Character then
                v7 = false
            else
                Humanoid = Character:FindFirstChildOfClass("Humanoid")
                v7 = if Humanoid then not (Humanoid.Health <= 0) else false
            end
        end
    end

    if not v7 then
        return
    end

    local now = tick()

    if now - subtrahend < 2 then
        return
    end

    local part

    if not CurrentCamera then
        part = nil
    else
        local alternative = u5 or CurrentCamera.ViewportSize / 2
        local ray = CurrentCamera:ViewportPointToRay(alternative.X, alternative.Y)
        part = Workspace:Raycast(ray.Origin, ray.Direction * 500, (buildRaycastParams()))
    end

    if not part then
        return
    end

    subtrahend = now
    PlacePing:FireServer(part.Position, part.Normal, part.Instance)
end

local function onPingInput(u6: userdata, b2: boolean) -- line: 262
    -- upvalues: isPingInput (copy), LocalPlayer (copy), subtrahend (ref), CurrentCamera (copy), Workspace (copy), buildRaycastParams (copy), PlacePing (copy)

    if b2 or not isPingInput(u6) then
        return
    end

    local minuend

    if LocalPlayer:GetAttribute("AdminMode") then
        minuend = false
    else
        local Dead = LocalPlayer:FindFirstChild("Dead")
        local Character, Humanoid

        if Dead then
            if Dead.Value then
                minuend = false
            else
                Character = LocalPlayer.Character

                if not Character then
                    minuend = false
                else
                    Humanoid = Character:FindFirstChildOfClass("Humanoid")
                    minuend = if Humanoid then not (Humanoid.Health <= 0) else false
                end
            end
        else
            Character = LocalPlayer.Character

            if not Character then
                minuend = false
            else
                Humanoid = Character:FindFirstChildOfClass("Humanoid")
                minuend = if Humanoid then not (Humanoid.Health <= 0) else false
            end
        end
    end

    if not minuend then
        return
    end

    minuend = tick()

    if minuend - subtrahend < 2 then
        return
    end

    local part

    if not CurrentCamera then
        part = nil
    else
        local quotient = CurrentCamera.ViewportSize / 2
        local ray = CurrentCamera:ViewportPointToRay(quotient.X, quotient.Y)
        part = Workspace:Raycast(ray.Origin, ray.Direction * 500, (buildRaycastParams()))
    end

    if not part then
        return
    end

    subtrahend = minuend
    PlacePing:FireServer(part.Position, part.Normal, part.Instance)
end

local function updatePingDistances() -- line: 274
    -- upvalues: LocalPlayer (copy), lookup (copy), findDistanceLabel (copy)

    local Character = LocalPlayer.Character
    local part = Character and Character:FindFirstChild("HumanoidRootPart")

    if not part then
        return
    end

    local Position = part.Position

    for key, val in lookup do
        if not key or not key.Parent then
            lookup[key] = nil
        else
            local Label = val.label

            if not Label or not Label.Parent then
                Label = findDistanceLabel(key)
                val.label = Label
            end

            if Label then
                local part = val.root or (if key:IsA("BasePart") then key
                    elseif key:IsA("Model") then key.PrimaryPart or key:FindFirstChildWhichIsA(
                        "BasePart",
                        true
                    )
                    else nil)
                val.root = part

                if part then
                    local quotient = math.round((Position - part.Position).Magnitude * 10) / 10
                    local formattedText = string.format("%.1f studs", quotient)

                    if val.lastText ~= formattedText then
                        Label.Text = formattedText
                        val.lastText = formattedText
                    end
                end
            end
        end
    end
end

local function bindPingsFolder(instance: userdata) -- line: 314
    -- upvalues: trackPing (copy)

    for _, child in instance:GetChildren() do
        trackPing(child)
    end

    instance.ChildAdded:Connect(function(child: Instance) -- line: 319
        -- upvalues: trackPing (copy)

        trackPing(child)
    end)
end

UserInputService.InputBegan:Connect(onPingInput)
task.spawn(function() -- line: 328
    -- upvalues: LocalPlayer (copy), subtrahend (ref), CurrentCamera (copy), Workspace (copy), buildRaycastParams (copy), PlacePing (copy)

    LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MobileUI"):WaitForChild("PingButton").Activated:Connect(
        function() -- line: 331
            -- upvalues: LocalPlayer (copy), subtrahend (ref), CurrentCamera (copy), Workspace (copy), buildRaycastParams (copy), PlacePing (copy)

            local minuend

            if LocalPlayer:GetAttribute("AdminMode") then
                minuend = false
            else
                local Dead = LocalPlayer:FindFirstChild("Dead")
                local Character, Humanoid

                if Dead then
                    if Dead.Value then
                        minuend = false
                    else
                        Character = LocalPlayer.Character

                        if not Character then
                            minuend = false
                        else
                            Humanoid = Character:FindFirstChildOfClass("Humanoid")
                            minuend = if Humanoid then not (Humanoid.Health <= 0) else false
                        end
                    end
                else
                    Character = LocalPlayer.Character

                    if not Character then
                        minuend = false
                    else
                        Humanoid = Character:FindFirstChildOfClass("Humanoid")
                        minuend = if Humanoid then not (Humanoid.Health <= 0) else false
                    end
                end
            end

            if not minuend then
                return
            end

            minuend = tick()

            if minuend - subtrahend < 2 then
                return
            end

            local part

            if not CurrentCamera then
                part = nil
            else
                local quotient = CurrentCamera.ViewportSize / 2
                local ray = CurrentCamera:ViewportPointToRay(quotient.X, quotient.Y)
                part = Workspace:Raycast(ray.Origin, ray.Direction * 500, (buildRaycastParams()))
            end

            if not part then
                return
            end

            subtrahend = minuend
            PlacePing:FireServer(part.Position, part.Normal, part.Instance)
        end
    )
end)
RunService.RenderStepped:Connect(updatePingDistances)

local function connectPingsFolder(instance: userdata) -- line: 337
    -- upvalues: bindPingsFolder (copy)

    local Pings = instance:FindFirstChild("Pings")

    if Pings and Pings:IsA("Folder") then
        bindPingsFolder(Pings)
    end

    instance.ChildAdded:Connect(function(child: Instance) -- line: 343
        -- upvalues: bindPingsFolder (copy)

        if child.Name == "Pings" and child:IsA("Folder") then
            bindPingsFolder(child)
        end
    end)
end

task.spawn(function() -- line: 350
    -- upvalues: connectPingsFolder (copy), Workspace (copy)

    connectPingsFolder(Workspace:WaitForChild("Map"))
end)
LiveSettings.Changed:Connect(function(s1: string) -- line: 354
    -- upvalues: lookup (copy), applyPingVisibility (copy)

    if s1 ~= "TeammatePings" then
        return
    end

    for key in lookup do
        applyPingVisibility(key)
    end
end)
