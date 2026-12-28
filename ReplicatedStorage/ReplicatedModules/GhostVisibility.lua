-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}

local function getCharacterViewpoint(instance: userdata) -- line: 17
    local Head = instance:FindFirstChild("Head")
    local HumanoidRootPart = instance:FindFirstChild("HumanoidRootPart")
    local part = if Head and Head:IsA("BasePart") then Head
        elseif HumanoidRootPart and HumanoidRootPart:IsA("BasePart") then HumanoidRootPart
        else nil

    if not part then
        return nil, nil
    end

    return part.Position, part.CFrame.LookVector
end

function t1.isGhostInRange(player: userdata, u1: userdata?, b1: boolean?) -- line: 29
    -- upvalues: getCharacterViewpoint (copy)

    local part = u1 or workspace.CurrentCamera

    if not (part or b1) then
        return false, nil
    end

    local Character = player.Character

    if not Character then
        return false, nil
    end

    local Map = workspace:FindFirstChild("Map")
    local Ghost = workspace:FindFirstChild("Ghost")

    if not Ghost then
        return false, nil
    end

    local HumanoidRootPart = Ghost:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return false, nil
    end

    local list = { Ghost, Character }

    if Map then
        local Zones = Map:FindFirstChild("Zones")
        do
            local Lights = Map:FindFirstChild("Lights")

            if Zones then
                table.insert(list, Zones)
            end

            if Lights then
                table.insert(list, Lights)
            end
        end
        local Geometry = Map:FindFirstChild("Geometry")

        if Geometry then
            table.insert(list, Geometry)
        end
    end

    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = list
    local Position = HumanoidRootPart.Position

    if b1 then
        local subtrahend, v1 = getCharacterViewpoint(Character)

        if not subtrahend or not v1 then
            return false, nil
        end

        local difference = Position - subtrahend
        local Magnitude = difference.Magnitude

        if
            Magnitude > 100
            or Magnitude > 0.001 and v1:Dot(difference.Unit) < 0.3420201433256688
        then
            return false, nil
        end

        if Magnitude <= 35 then
            return true, Magnitude
        end

        local raycastResult = workspace:Raycast(subtrahend, difference, raycastParams)

        if raycastResult and raycastResult.Instance then
            return false, nil
        end

        return true, Magnitude
    end

    if not part then
        return false, nil
    end

    local Position_1 = part.CFrame.Position
    local difference = Position - Position_1
    local Magnitude = difference.Magnitude
    local _, isOnScreen = part:WorldToScreenPoint(Position)

    if not isOnScreen or Magnitude > 100 then
        return false, nil
    end

    if Magnitude <= 35 then
        return true, Magnitude
    end

    local raycastResult = workspace:Raycast(Position_1, difference, raycastParams)

    if raycastResult and raycastResult.Instance then
        return false, nil
    end

    return true, Magnitude
end

return t1
