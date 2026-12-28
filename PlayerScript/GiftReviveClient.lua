-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local DeathSequence = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("DeathSequence")
)
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local Particles = ReplicatedStorage:WaitForChild("Assets"):WaitForChild("Particles")
local GiftReviveEffects_Folder = Instance.new("Folder")
GiftReviveEffects_Folder.Name = "GiftReviveEffects"
GiftReviveEffects_Folder.Parent = workspace

local function floorBelow(vec1: Vector3) -- line: 41
    -- upvalues: GiftReviveEffects_Folder (copy), Players (copy)

    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    local list = { GiftReviveEffects_Folder }

    for _, player in Players:GetPlayers() do
        if player.Character then
            table.insert(list, player.Character)
        end
    end

    local Map = workspace:FindFirstChild("Map")
    local conditional = Map and Map:FindFirstChild("BodyFolder")

    if conditional then
        table.insert(list, conditional)
    end

    raycastParams.FilterDescendantsInstances = list
    local raycastResult = workspace:Raycast(
        vec1 + Vector3.new(0, 1, 0),
        Vector3.new(0, -12, 0),
        raycastParams
    )

    return if raycastResult then raycastResult.Position else vec1 - Vector3.new(0, 2.5, 0)
end

local function tween(u1: userdata, n1: number, t1: {[any]: any}, arg1) -- line: 60
    -- upvalues: TweenService (copy)

    TweenService:Create(
        u1,
        TweenInfo.new(n1, arg1 or Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
        t1
    ):Play()
end

local function play(u2: userdata) -- line: 64
    -- upvalues: Particles (copy), floorBelow (copy), GiftReviveEffects_Folder (copy), RunService (copy), CurrentCamera (copy), LocalPlayer (copy), DeathSequence (copy), TweenService (copy), tween (copy)

    local GiftRevivePos = u2:GetAttribute("GiftRevivePos")
    local GiftRevive = Particles:FindFirstChild("GiftRevive")

    if typeof(GiftRevivePos) ~= "Vector3" then
        return
    end

    if not GiftRevive then
        warn("[GiftRevive] ReplicatedStorage.Assets.Particles.GiftRevive missing; effect skipped")

        return
    end

    local character = GiftRevive:Clone()
    character:PivotTo(CFrame.new((floorBelow(GiftRevivePos))))
    local Anchor = character:FindFirstChild("Anchor")
    local Shaft = Anchor:FindFirstChild("Shaft")
    local Glow = Anchor:FindFirstChild("Glow")
    local Motes = Anchor:FindFirstChild("Motes")
    local Burst = Anchor:FindFirstChild("Burst")
    local Top = Anchor:FindFirstChild("Top")
    local conditional = Top and Top:FindFirstChild("Falling")
    local Priestess = character:FindFirstChild("Priestess")
    local Width0 = Shaft.Width0
    local Width1 = Shaft.Width1
    Shaft.Width0, Shaft.Width1 = 0, 0
    Shaft.Enabled = true
    local list = {}
    local list_1 = {}
    local pivot

    if Priestess then
        pivot = Priestess:GetPivot()

        for _, descendant in Priestess:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Transparency = 1
                table.insert(list, descendant)
            elseif descendant:IsA("PointLight") then
                descendant.Brightness = 0
                table.insert(list_1, descendant)
            end
        end
    end

    character.Parent = GiftReviveEffects_Folder
    local clockTime = os.clock()
    local RenderSteppedConnection = RunService.RenderStepped:Connect(function() -- line: 110
        -- upvalues: Priestess (copy), pivot (ref), clockTime (copy), CurrentCamera (copy)

        if not Priestess or not pivot or not Priestess.Parent then
            return
        end

        local difference = os.clock() - clockTime
        local Position = pivot.Position
        local sum = math.min(difference / 3.8, 1) * 0.6 + math.sin(difference * 1.6) * 0.2
        local Position_1 = CurrentCamera.CFrame.Position
        local vec3 = Vector3.new(Position_1.X, Position.Y, Position_1.Z)
        local sum_1 = Position + Vector3.new(0, sum, 0)

        if (vec3 - Position).Magnitude > 0.1 then
            Priestess:PivotTo(
                CFrame.lookAt(sum_1, (Vector3.new(Position_1.X, sum_1.Y, Position_1.Z)))
            )
        else
            Priestess:PivotTo(CFrame.new(sum_1))
        end
    end)
    local GiftReviveSound_Part = Instance.new("Part")
    GiftReviveSound_Part.Name = "GiftReviveSound"
    GiftReviveSound_Part.Anchored = true
    GiftReviveSound_Part.CanCollide = false
    GiftReviveSound_Part.CanQuery = false
    GiftReviveSound_Part.CanTouch = false
    GiftReviveSound_Part.Transparency = 1
    GiftReviveSound_Part.Size = Vector3.new(1, 1, 1)
    GiftReviveSound_Part.CFrame = Anchor.CFrame
    GiftReviveSound_Part.Parent = GiftReviveEffects_Folder
    task.delay(20, function() -- line: 139
        -- upvalues: GiftReviveSound_Part (copy)

        GiftReviveSound_Part:Destroy()
    end)
    local matches = u2 == LocalPlayer

    if not matches then
        DeathSequence.playCue("PriestessChoir", GiftReviveSound_Part)
    end

    TweenService:Create(
        Shaft,
        TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
        { Width0 = Width0, Width1 = Width1 }
    ):Play()
    TweenService:Create(
        Glow,
        TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
        { Brightness = 3 }
    ):Play()
    Motes.Enabled = true

    if conditional then
        task.delay(conditional:GetAttribute("EmitDelay") or 0.4, function() -- line: 153
            -- upvalues: conditional (copy)

            if conditional.Parent then
                conditional.Enabled = true
            end
        end)
    end

    task.delay(0.3, function() -- line: 161
        -- upvalues: list (copy), TweenService (copy), list_1 (copy)

        for _, val in list do
            local dictionary = { Transparency = val:GetAttribute("RestTransparency") or 0 }
            TweenService:Create(
                val,
                TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                dictionary
            ):Play()
        end

        for _, val in list_1 do
            local dictionary = { Brightness = val:GetAttribute("RestBrightness") or 1 }
            TweenService:Create(
                val,
                TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                dictionary
            ):Play()
        end
    end)
    task.delay(Burst:GetAttribute("EmitDelay") or 1.6, function() -- line: 171
        -- upvalues: Burst (copy), matches (copy), DeathSequence (copy), GiftReviveSound_Part (copy)

        if not Burst.Parent then
            return
        end

        Burst.Enabled = true

        if not matches then
            DeathSequence.playCue("PriestessShimmer", GiftReviveSound_Part)
        end

        task.delay(Burst:GetAttribute("EmitWindow") or 0.35, function() -- line: 179
            -- upvalues: Burst (copy)

            Burst.Enabled = false
        end)
    end)
    task.delay(3.8, function() -- line: 185
        -- upvalues: Motes (copy), conditional (copy), Shaft (copy), TweenService (copy), Glow (copy), list (copy), list_1 (copy), matches (copy), DeathSequence (copy), GiftReviveSound_Part (copy), tween (copy)

        Motes.Enabled = false

        if conditional then
            conditional.Enabled = false
        end

        tween(Shaft, 1.2, { Width0 = 0, Width1 = 0 }, Enum.EasingStyle.Quad)
        tween(Glow, 1.2, { Brightness = 0 }, Enum.EasingStyle.Quad)

        for _, val in list do
            tween(val, 1.2, { Transparency = 1 }, Enum.EasingStyle.Quad)
        end

        for _, val in list_1 do
            tween(val, 1.2, { Brightness = 0 }, Enum.EasingStyle.Quad)
        end

        if not matches then
            DeathSequence.playCue("PriestessWake", GiftReviveSound_Part)
        end
    end)
    task.delay(7.5, function() -- line: 204
        -- upvalues: RenderSteppedConnection (copy), character (copy)

        RenderSteppedConnection:Disconnect()
        character:Destroy()
    end)
end

local function watch(u3: userdata) -- line: 210
    -- upvalues: play (copy)

    u3:GetAttributeChangedSignal("GiftRevive"):Connect(function() -- line: 211
        -- upvalues: play (copy), u3 (copy)

        play(u3)
    end)
end

for _, player in Players:GetPlayers() do
    watch(player)
end

Players.PlayerAdded:Connect(watch)
