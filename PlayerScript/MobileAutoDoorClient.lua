-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
do
    local UserInputService = game:GetService("UserInputService")

    if UserInputService.KeyboardEnabled ~= false or UserInputService.TouchEnabled ~= true then
        return
    end
end
local LocalPlayer = Players.LocalPlayer
local LiveSettings = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
)
ReplicatedStorage = {}
local lookup = setmetatable({}, { __mode = "k" })

local function enabled() -- line: 28
    -- upvalues: LiveSettings (copy)

    return LiveSettings:Get("AutoOpenDoors") ~= false
end

local function doorsFolder() -- line: 32
    local Map = workspace:FindFirstChild("Map")

    return Map and Map:FindFirstChild("Doors")
end

local function isTrueBool(instance: userdata, s1: string) -- line: 37
    local instance_1 = instance:FindFirstChild(s1)

    return instance_1 ~= nil and instance_1:IsA("BoolValue") and instance_1.Value == true
end

local function doorFor(u1: userdata) -- line: 44
    local Map = workspace:FindFirstChild("Map")
    local conditional = Map and Map:FindFirstChild("Doors")

    if not conditional or not u1:IsDescendantOf(conditional) then
        return nil
    end

    local v1
    local Parent = u1.Parent

    while Parent and Parent ~= conditional do
        if Parent.Name ~= "ExitDoor" then
            local ExitDoor = Parent:FindFirstChild("ExitDoor")

            if ExitDoor == nil or not (ExitDoor:IsA("BoolValue") and ExitDoor.Value == true) then
                local PortalDoor = Parent:FindFirstChild("PortalDoor")

                if
                    PortalDoor ~= nil
                    and PortalDoor:IsA("BoolValue")
                    and PortalDoor.Value == true
                then
                    return nil
                end

                if
                    not v1
                    and (Parent:FindFirstChild("Open") or Parent:FindFirstChild("OpenVal"))
                then
                    v1 = Parent
                end
            else
                return nil
            end
        else
            return nil
        end

        Parent = Parent.Parent
    end

    return v1
end

local function isClosedAndUnlocked(instance: userdata) -- line: 63
    local instance_1 = instance:FindFirstChild("Open") or instance:FindFirstChild("OpenVal")

    if not instance_1 or not instance_1:IsA("BoolValue") or instance_1.Value then
        return false
    end

    local Locked = instance:FindFirstChild("Locked")

    return not (Locked ~= nil and Locked:IsA("BoolValue") and Locked.Value == true)
end

local function canUse() -- line: 71
    -- upvalues: LocalPlayer (copy)

    do
        local Dead = LocalPlayer:FindFirstChild("Dead")

        if
            Dead and Dead.Value
            or LocalPlayer:GetAttribute("dying")
            or LocalPlayer:GetAttribute("IsHiding")
        then
            return nil, nil
        end
    end
    local Character = LocalPlayer.Character
    local instance = Character and Character:FindFirstChild("HumanoidRootPart")
    local humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if
        not instance
        or not instance:IsA("BasePart")
        or not humanoid
        or not (humanoid.Health > 0)
    then
        return nil, nil
    end

    return instance, humanoid
end

local function tryOpen(u2: userdata, part: userdata, vec1: Vector3) -- line: 85
    -- upvalues: doorFor (copy), lookup (copy)

    if not u2.Enabled or u2.ActionText ~= "" or not u2.Parent then
        return
    end

    local instance = doorFor(u2)

    if instance then
        local instance_1 = instance:FindFirstChild("Open") or instance:FindFirstChild("OpenVal")
        local v2

        if not instance_1 or not instance_1:IsA("BoolValue") or instance_1.Value then
            v2 = false
        else
            local Locked = instance:FindFirstChild("Locked")
            v2 = not (Locked ~= nil and Locked:IsA("BoolValue") and Locked.Value == true)
        end

        if not v2 then
            return
        end

        local clockTime = os.clock()

        if lookup[instance] and clockTime - lookup[instance] < 2.5 then
            return
        end

        local Parent = u2.Parent
        local choice = if Parent:IsA("BasePart") then Parent.Position
            elseif Parent:IsA("Attachment") then Parent.WorldPosition
            else nil

        if not choice then
            return
        end

        local difference = choice - part.Position

        if math.abs(difference.Y) > 5 then
            return
        end

        local vec3 = Vector3.new(difference.X, 0, difference.Z)

        if vec3.Magnitude < 0.01 or vec3.Unit:Dot(vec1) < 0.55 then
            return
        end

        lookup[instance] = clockTime
        u2:InputHoldBegin()
        task.defer(function() -- line: 113
            -- upvalues: u2 (copy)

            u2:InputHoldEnd()
        end)

        return
    end
end

ProximityPromptService.PromptShown:Connect(function(inputType: userdata) -- line: 118
    -- upvalues: ReplicatedStorage (copy)

    if inputType.Name == "ProximityPrompt" then
        ReplicatedStorage[inputType] = true
    end
end)
ProximityPromptService.PromptHidden:Connect(function(prompt: userdata) -- line: 123
    -- upvalues: ReplicatedStorage (copy)

    ReplicatedStorage[prompt] = nil
end)

while true do
    task.wait(0.1)

    if not next(ReplicatedStorage) or LiveSettings:Get("AutoOpenDoors") == false then
        continue
    end

    local v3, v4 = canUse()

    if v3 and v4 then
        local MoveDirection = v4.MoveDirection
        local vec3 = Vector3.new(MoveDirection.X, 0, MoveDirection.Z)

        if vec3.Magnitude < 0.3 then
            continue
        end

        vec3 = vec3.Unit

        for key in ReplicatedStorage do
            if key.Parent then
                tryOpen(key, v3, vec3)
            else
                ReplicatedStorage[key] = nil
            end
        end
    end
end
