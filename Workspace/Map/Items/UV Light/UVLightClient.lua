-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local UVPartInteraction = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild(
    "UVPartInteraction"
)
local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character

if not Character then
    Character = LocalPlayer.CharacterAdded
    Character = Character:Wait()
end

local Parent = script.Parent
local v1 = false
local v2
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
LocalPlayer.CharacterAdded:Connect(function(character: Model) -- line: 19
    -- upvalues: Character (ref), v2 (ref)

    Character = character
    v2 = nil
end)

local function getLightRay() -- line: 24
    -- upvalues: Character (ref)

    do
        local LightPart = Character:FindFirstChild("LightPart")

        if LightPart then
            return LightPart.Position, LightPart.CFrame.LookVector
        end
    end
    local CurrentCamera = workspace.CurrentCamera

    return CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector
end

local function isUVLightActive() -- line: 34
    -- upvalues: Character (ref)

    if not Character:FindFirstChild("UV Light") then
        return false
    end

    local LightPart = Character:FindFirstChild("LightPart")

    if not LightPart then
        return false
    end

    local InnerLight = LightPart.InnerLight

    return InnerLight ~= nil and InnerLight.Enabled
end

local function getPrintsFolder() -- line: 48
    local Map = workspace:FindFirstChild("Map")

    return Map and Map:FindFirstChild("Prints")
end

local function isTrackedPrint(instance, arg1) -- line: 53
    return instance:IsA("BasePart") and instance:GetAttribute("IsUVPart") and instance:GetAttribute(
        "StartTime"
    ) and instance:IsDescendantOf(arg1)
end

local function findPrintNearSurfaceHit(instance, arg2) -- line: 60
    -- upvalues: isTrackedPrint (copy)

    local v3
    local v4 = 2

    for _, child in ipairs(instance:GetChildren()) do
        if isTrackedPrint(child, instance) then
            local Magnitude = (child.Position - arg2).Magnitude

            if v4 >= Magnitude then
                v4 = Magnitude
                v3 = child
            end
        end
    end

    return v3
end

local function findPrintInCone(arg3, arg4, instance) -- line: 77
    -- upvalues: isTrackedPrint (copy)

    local v5
    local v6 = 20

    for _, child in ipairs(instance:GetChildren()) do
        if isTrackedPrint(child, instance) then
            local difference = child.Position - arg3
            local Magnitude = difference.Magnitude

            if
                Magnitude <= 20
                and math.acos((math.clamp(arg4:Dot(difference.Unit), -1, 1))) <= 0.5890486225480862
                and v6 > Magnitude
            then
                v6 = Magnitude
                v5 = child
            end
        end
    end

    return v5
end

local function findIlluminatedPrint() -- line: 98
    -- upvalues: Character (ref), raycastParams (copy), findPrintNearSurfaceHit (copy), findPrintInCone (copy), getLightRay (copy), isUVLightActive (copy), isTrackedPrint (copy), getPrintsFolder (copy)

    if not isUVLightActive() then
        return nil
    end

    local conditional = getPrintsFolder()

    if not conditional then
        return nil
    end

    local v7, factor = getLightRay()
    raycastParams.FilterDescendantsInstances = { Character }
    local raycastResult = workspace:Raycast(v7, factor * 20, raycastParams)

    if raycastResult then
        local v8 = raycastResult.Instance

        if isTrackedPrint(v8, conditional) then
            return v8
        end

        local v9 = findPrintNearSurfaceHit(conditional, raycastResult.Position)

        if v9 then
            return v9
        end
    end

    return (findPrintInCone(v7, factor, conditional))
end

local function reportCurrentTarget(arg5) -- line: 127
    -- upvalues: v2 (ref), UVPartInteraction (copy)

    v2 = arg5
    UVPartInteraction:FireServer(arg5)
end

local function clearTarget() -- line: 132
    -- upvalues: v2 (ref), UVPartInteraction (copy)

    v2 = nil
    UVPartInteraction:FireServer(nil)
end

local function scanLoop() -- line: 137
    -- upvalues: v1 (ref), findIlluminatedPrint (copy), v2 (ref), UVPartInteraction (copy), reportCurrentTarget (copy), clearTarget (copy)

    while v1 do
        reportCurrentTarget((findIlluminatedPrint()))
        task.wait(0.1)
    end

    clearTarget()
end

local function onEquipped() -- line: 146
    -- upvalues: v1 (ref), scanLoop (copy)

    v1 = true
    task.spawn(scanLoop)
end

local function onUnequipped() -- line: 151
    -- upvalues: v1 (ref), v2 (ref), UVPartInteraction (copy), clearTarget (copy)

    v1 = false
    clearTarget()
end

Parent.Equipped:Connect(onEquipped)
Parent.Unequipped:Connect(onUnequipped)
