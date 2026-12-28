-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
local factor = 4
local v1 = 6
local total = 0

local function readAttributes() -- line: 7
    -- upvalues: factor (ref), v1 (ref)

    do
        local LeanAngle = script:GetAttribute("LeanAngle")
        factor = if typeof(LeanAngle) == "number" then LeanAngle else 4
    end
    local LeanSpeed = script:GetAttribute("LeanSpeed")
    v1 = if typeof(LeanSpeed) == "number" then LeanSpeed else 6
end

readAttributes()
script.AttributeChanged:Connect(readAttributes)

function t1.step(n1: number, part: userdata?, u1: userdata?, b1: boolean) -- line: 17
    -- upvalues: factor (ref), v1 (ref), total (ref)

    local minuend = 0

    if b1 and part and u1 then
        local MoveDirection = u1.MoveDirection

        if MoveDirection.X ~= 0 or MoveDirection.Y ~= 0 or MoveDirection.Z ~= 0 then
            minuend = math.clamp(
                -part.CFrame:VectorToObjectSpace(MoveDirection).X * factor,
                -factor,
                factor
            )
        end
    end

    local difference = 1 - math.exp(-v1 * n1)
    total += (minuend - total) * difference

    return total
end

return t1
