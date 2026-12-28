-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local LocalPlayer = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local math_sin = math.sin
local math_cos = math.cos
local math_rad = math.rad
local math_random = math.random
local factor = 55
local total = 1
local total_1 = 0
local list = {}
local lookup = {}
local lookup_1 = {}
local list_1 = {}
local instance
local part
local subtrahend = 0

local function removePart(arg1) -- line: 52
    -- upvalues: list (copy), lookup (copy), lookup_1 (copy)

    for index = #list, 1, -1 do
        if list[index] == arg1 then
            table.remove(list, index)
            break
        end
    end

    lookup[arg1] = nil
    lookup_1[arg1] = nil
end

local function setupPart(part: userdata) -- line: 64
    -- upvalues: list (copy), lookup (copy), lookup_1 (copy), math_random (copy), removePart (copy)

    if not part:IsA("MeshPart") or not part:IsDescendantOf(workspace) then
        return
    end

    for _, val in ipairs(list) do
        if val == part then
            return
        end
    end

    table.insert(list, part)
    lookup[part] = part.CFrame
    lookup_1[part] = { seed = math_random() * 1000, speed = 0.5 + math_random() }
    part.AncestryChanged:Connect(function() -- line: 82
        -- upvalues: part (copy), removePart (copy)

        if not part.Parent then
            removePart(part)
        end
    end)
end

local function removeSpinInstance(arg2) -- line: 89
    -- upvalues: list_1 (copy)

    for index = #list_1, 1, -1 do
        if list_1[index] == arg2 then
            table.remove(list_1, index)

            return
        end
    end
end

local function setupSpinInstance(instance) -- line: 98
    -- upvalues: list_1 (copy), removeSpinInstance (copy)

    if
        not (instance:IsA("BasePart") or instance:IsA("Model"))
        or not instance:IsDescendantOf(workspace)
    then
        return
    end

    for _, val in ipairs(list_1) do
        if val == instance then
            return
        end
    end

    table.insert(list_1, instance)
    instance.AncestryChanged:Connect(function() -- line: 108
        -- upvalues: instance (copy), removeSpinInstance (copy)

        if not instance.Parent then
            removeSpinInstance(instance)
        end
    end)
end

for _, tagged in ipairs(CollectionService:GetTagged("TreeShake")) do
    setupPart(tagged)
end

for _, tagged in ipairs(CollectionService:GetTagged("SpinEffect")) do
    setupSpinInstance(tagged)
end

CollectionService:GetInstanceAddedSignal("TreeShake"):Connect(setupPart)
CollectionService:GetInstanceRemovedSignal("TreeShake"):Connect(removePart)
CollectionService:GetInstanceAddedSignal("SpinEffect"):Connect(setupSpinInstance)
CollectionService:GetInstanceRemovedSignal("SpinEffect"):Connect(removeSpinInstance)

if Workspace:FindFirstChild("GlobalWind") then
    local GlobalWind = Workspace.GlobalWind

    if GlobalWind:IsA("NumberValue") or GlobalWind:IsA("IntValue") then
        GlobalWind:GetPropertyChangedSignal("Value"):Connect(function() -- line: 132
            -- upvalues: factor (ref), GlobalWind (copy)

            factor = GlobalWind.Value
        end)
        factor = GlobalWind.Value
    end
end

local cframe = CFrame.Angles(0, 0, 0.01)
local cframe_1 = CFrame.Angles(0, 0.01, 0)
local cframe_2 = CFrame.Angles(0.01, 0, 0)

local function getSpinRotation(arg3, n1: number) -- line: 164
    -- upvalues: cframe_1 (copy), cframe_2 (copy), cframe (copy)

    local SpinAxis = arg3:GetAttribute("SpinAxis")

    if SpinAxis == "Y" then
        if n1 == 0.01 then
            return cframe_1
        end

        return CFrame.Angles(0, n1, 0)
    end

    if SpinAxis == "X" then
        if n1 == 0.01 then
            return cframe_2
        end

        return CFrame.Angles(n1, 0, 0)
    end

    if n1 == 0.01 then
        return cframe
    end

    return CFrame.Angles(0, 0, n1)
end

RunService.Heartbeat:Connect(function(deltaTime: number) -- line: 185
    -- upvalues: subtrahend (ref), instance (ref), LocalPlayer (copy), part (ref), UserGameSettings (copy), list_1 (copy), removeSpinInstance (copy), getSpinRotation (copy), list (copy), lookup (copy), Workspace (copy), total (ref), factor (ref), total_1 (ref), removePart (copy), lookup_1 (copy), math_sin (copy), math_cos (copy), math_rad (copy)

    do
        local now = tick()

        if now - subtrahend >= 0.5 then
            subtrahend = now
            instance = LocalPlayer.Character

            if instance then
                part = instance:FindFirstChild("HumanoidRootPart")
            else
                part = nil
            end
        end
    end
    local choice = if part then part.Position else nil
    local matches = UserGameSettings.SavedQualityLevel.Value >= 9

    for index = #list_1, 1, -1 do
        local part = list_1[index]

        if not part or not part.Parent then
            removeSpinInstance(part)
        else
            local SpinDelta = part:GetAttribute("SpinDelta")

            if typeof(SpinDelta) ~= "number" then
                SpinDelta = 0.01
            end

            local factor = getSpinRotation(part, SpinDelta)

            if part:IsA("BasePart") then
                part.CFrame *= factor
            elseif part:IsA("Model") then
                part:PivotTo(part:GetPivot() * factor)
            end
        end
    end

    if not matches then
        for index = 1, #list do
            local part = list[index]

            if part and part.Parent then
                local cFrame = lookup[part]

                if cFrame then
                    part.CFrame = cFrame
                end
            end
        end

        return
    end

    do
        local WeatherWind = Workspace:GetAttribute("WeatherWind")

        if typeof(WeatherWind) ~= "number" then
            WeatherWind = 1
        end

        total += (WeatherWind - total) * math.min(deltaTime * 1.5, 1)
    end
    local factor_1 = total

    if factor <= 0 then
        local length = #list
        local step = 1

        for index = 1, length, step do
            repeat
                local part = list[index]

                if part and part.Parent then
                    local cFrame = lookup[part]

                    if cFrame then
                        part.CFrame = cFrame
                    end
                end

                index += step
                local v1 = false

                for _ = index, length, step do
                    v1 = true
                    break
                end
            until not v1

            return
        end
    else
        local product = factor * 0.1
        total_1 += deltaTime * product * ((total - 1) * 0.6 + 1)

        for index = #list, 1, -1 do
            local part = list[index]

            if not part or not part.Parent then
                removePart(part)
            else
                local v2 = lookup_1[part]
                local cFrame = lookup[part]

                if v2 and cFrame then
                    local v3 = true

                    if choice then
                        local Position = part.Position
                        local difference = Position.X - choice.X
                        local difference_1 = Position.Y - choice.Y
                        local difference_2 = Position.Z - choice.Z

                        if difference * difference + difference_1 * difference_1 + difference_2 * difference_2 > 10000 then
                            v3 = false
                            part.CFrame = cFrame
                        end
                    end

                    if v3 then
                        local sum = total_1 * v2.speed + v2.seed
                        local product = sum * 1.5
                        local product_1 = sum * 0.7
                        local product_2 = sum * 1.2
                        local product_3 = sum * 0.9
                        local product_4 = sum * 1.3
                        local product_5 = sum * 0.8
                        local sum = math_sin(product) * 0.6 + math_sin(product_1) * 0.4
                        local sum_1 = math_cos(product_2) * 0.4 + math_sin(product_3) * 0.6
                        local sum_2 = math_sin(product_4) * 0.5 + math_cos(product_5) * 0.5
                        local v4 = math_rad(sum_1 * 0.8 * factor_1)
                        local v5 = math_rad(sum * 0.5 * factor_1)
                        local v6 = math_rad(sum * 0.6 * factor_1)
                        local cframe = CFrame.Angles(v4, v5, v6)
                        local vec3 = Vector3.new(
                            sum * 0.03 * factor_1,
                            sum_1 * 0.02 * factor_1,
                            sum_2 * 0.03 * factor_1
                        )
                        part.CFrame = cFrame * cframe + vec3
                    end
                end
            end
        end
    end
end)
