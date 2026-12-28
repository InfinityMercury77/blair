-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character

if not Character then
    Character = LocalPlayer.CharacterAdded
    Character = Character:Wait()
end

local Drop = script.Parent.Parent.Remote.Drop
local Parent = script.Parent.Parent
local part = ReplicatedStorage.Assets.Objects.Salt:Clone()
local mouse = LocalPlayer:GetMouse()
local _ = workspace.CurrentCamera
local v1
local v2
local SaltFrame = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Objectives"):WaitForChild(
    "SaltFrame"
)
local SaltCount = SaltFrame:WaitForChild("SaltCount")
local Capacity = SaltFrame:FindFirstChild("Capacity")
local instance = SaltFrame:FindFirstChild("FireIcon") or SaltFrame:FindFirstChildWhichIsA(
    "ImageLabel"
)
local v3
SaltFrame.Visible = false

local function getRemainingUses() -- line: 25
    -- upvalues: Parent (copy)

    local Capacity = Parent:GetAttribute("Capacity")

    if typeof(Capacity) == "number" then
        return Capacity
    end

    return 3
end

local function updateSaltHud(arg1) -- line: 33
    -- upvalues: Parent (copy), Capacity (copy), SaltCount (copy), instance (copy), getRemainingUses (copy)

    local num = tonumber(arg1)

    if num == nil then
        num = getRemainingUses()
    end

    if Capacity and Capacity:IsA("ValueBase") then
        Capacity.Value = num
    end

    SaltCount.Text = tostring(num)

    if instance and instance:IsA("GuiObject") then
        instance.Visible = true
    end

    SaltCount.Visible = true
end

local function getPlaceSaltAnimationTrack() -- line: 48
    -- upvalues: LocalPlayer (copy), v3 (ref), ReplicatedStorage (copy)

    local Character = LocalPlayer.Character

    if Character == nil then
        return nil
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid == nil then
        return nil
    end

    local humanoid = Humanoid:FindFirstChildOfClass("Animator") or Humanoid:FindFirstChild(
        "Animator"
    )

    if humanoid == nil then
        return nil
    end

    if v3 ~= nil then
        return v3
    end

    local PlaceSalt = ReplicatedStorage:WaitForChild("Animations"):FindFirstChild("PlaceSalt", true)

    if PlaceSalt == nil or not PlaceSalt:IsA("Animation") then
        return nil
    end

    v3 = humanoid:LoadAnimation(PlaceSalt)
    v3.Priority = Enum.AnimationPriority.Action

    return v3
end

local function playPlaceSaltAnimation() -- line: 78
    -- upvalues: getPlaceSaltAnimationTrack (copy)

    local track = getPlaceSaltAnimationTrack()

    if track then
        track:Play()
    end

    return track
end

local function waitForPlaceSaltAnimation() -- line: 86
    -- upvalues: getPlaceSaltAnimationTrack (copy), playPlaceSaltAnimation (copy)

    local v4 = playPlaceSaltAnimation()

    if v4 then
        v4.Ended:Wait()
    else
        task.wait(0.5)
    end
end

local function requestDropEmptySaltTool() -- line: 96
    -- upvalues: Drop (copy)

    Drop:FireServer()
end

LocalPlayer.CharacterAdded:Connect(function(character: Model) -- line: 100
    -- upvalues: Character (ref), v3 (ref)

    Character = character
    v3 = nil
end)

local function GetAllCharacters() -- line: 106
    -- upvalues: LocalPlayer (copy)

    local list = {}

    for _, player in game:GetService("Players"):GetPlayers() do
        if player ~= LocalPlayer then
            table.insert(list, player.Character)
        end
    end

    return list
end

local array = {
    Character,
    part,
    workspace:FindFirstChild("Map"):WaitForChild("Elevators", 1),
    workspace:FindFirstChild("Map").Zones,
    workspace:FindFirstChild("Map").Items,
    workspace:FindFirstChild("Map"):WaitForChild("Environment", 1)
}

local function getToolColor() -- line: 128
    -- upvalues: Parent (copy)

    do
        local SaltColor = Parent:FindFirstChild("SaltColor")

        if SaltColor and SaltColor:IsA("Color3Value") then
            local Handle = Parent:FindFirstChild("Handle")
            local alternative = Handle and Handle.Material or Enum.Material.Plastic

            return SaltColor.Value, alternative
        end
    end
    do
        local SaltColor = game:GetService("ReplicatedStorage"):FindFirstChild("SaltColor")

        if SaltColor and SaltColor:IsA("Color3Value") then
            local Handle = Parent:FindFirstChild("Handle")
            local alternative = Handle and Handle.Material or Enum.Material.Plastic

            return SaltColor.Value, alternative
        end
    end
    local Handle = Parent:FindFirstChild("Handle")

    if Handle and Handle:IsA("BasePart") then
        local SurfaceAppearance = Handle:FindFirstChild("SurfaceAppearance")

        if SurfaceAppearance then
            return SurfaceAppearance.Color, Handle.Material
        end

        return Handle.Color, Handle.Material
    end

    return Color3.fromRGB(237, 234, 234), Enum.Material.Plastic
end

Parent.Equipped:Connect(function() -- line: 163
    -- upvalues: v1 (ref), SaltFrame (copy), Parent (copy), Capacity (copy), SaltCount (copy), instance (copy), part (copy), updateSaltHud (copy), getRemainingUses (copy)

    v1 = true
    SaltFrame.Visible = true
    updateSaltHud((getRemainingUses()))
    part.Parent = workspace
end)
Parent.Unequipped:Connect(function() -- line: 172
    -- upvalues: SaltFrame (copy), part (copy), ReplicatedStorage (copy), v1 (ref), v3 (ref)

    SaltFrame.Visible = false
    part.Parent = ReplicatedStorage
    v1 = false
    v3 = nil
end)
Parent.Activated:Connect(function() -- line: 181
    -- upvalues: v1 (ref), v2 (ref), Parent (copy), Drop (copy), getRemainingUses (copy)

    if v1 and v2 and getRemainingUses() > 0 then
        Drop:FireServer(v2)
    end
end)
Drop.OnClientEvent:Connect(function(arguments) -- line: 187
    -- upvalues: SaltCount (copy), Parent (copy), Capacity (copy), instance (copy), v2 (ref), part (copy), getPlaceSaltAnimationTrack (copy), Drop (copy), updateSaltHud (copy), waitForPlaceSaltAnimation (copy), playPlaceSaltAnimation (copy), requestDropEmptySaltTool (copy)

    local num = tonumber(SaltCount.Text)
    local alternative = tonumber(arguments) or arguments
    updateSaltHud(arguments)

    if num and alternative and num > alternative then
        if alternative <= 0 then
            v2 = nil
            part.Transparency = 1
            task.spawn(function() -- line: 198
                -- upvalues: getPlaceSaltAnimationTrack (copy), Drop (copy), waitForPlaceSaltAnimation (copy), requestDropEmptySaltTool (copy)

                waitForPlaceSaltAnimation()
                requestDropEmptySaltTool()
            end)
        else
            playPlaceSaltAnimation()
        end
    end
end)
game:GetService("RunService").RenderStepped:Connect(function() -- line: 208
    -- upvalues: v1 (ref), mouse (copy), array (copy), GetAllCharacters (copy), Character (ref), part (copy), v2 (ref), getToolColor (copy)

    if v1 then
        local UnitRay = mouse.UnitRay
        local raycastParams = RaycastParams.new()
        do
            local list = {}

            for _, val in array do
                table.insert(list, val)
            end

            for _, val in GetAllCharacters() do
                table.insert(list, val)
            end

            raycastParams.FilterDescendantsInstances = list
            raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        end
        local raycastResult = workspace:Raycast(
            UnitRay.Origin,
            UnitRay.Direction * 10000,
            raycastParams
        )

        if raycastResult then
            local Position = raycastResult.Position
            local difference = math.clamp(
                Character.HumanoidRootPart.Position.Y - Position.Y,
                Character.HumanoidRootPart.Position.Y - 5,
                Character.HumanoidRootPart.Position.Y - 1
            ) - Position.Y
            part.CanCollide = false

            if
                difference < -2.2
                or (Character.HumanoidRootPart.Position - Position).Magnitude > 8.5
                or _G.VideoCamera
            then
                part.CFrame = CFrame.new(Position.X, mouse.Hit.Position.Y, Position.Z)
                part.BrickColor = BrickColor.new("Really red")
                local SurfaceAppearance = part:FindFirstChild("SurfaceAppearance")

                if SurfaceAppearance then
                    SurfaceAppearance.Color = Color3.fromRGB(247, 75, 82)
                end

                v2 = nil

                return
            end

            part.CFrame = CFrame.new(Position.X, mouse.Hit.Position.Y, Position.Z)
            local Color, Material = getToolColor()
            part.Color = Color
            part.Material = Material
            local SurfaceAppearance = part:FindFirstChild("SurfaceAppearance")

            if SurfaceAppearance then
                SurfaceAppearance.Color = Color
            end

            v2 = part.CFrame
            part.Transparency = 0.4
        end
    end
end)
