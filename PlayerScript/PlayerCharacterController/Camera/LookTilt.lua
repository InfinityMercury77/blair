-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local UserInputService = game:GetService("UserInputService")
local t1 = {}
local v1 = 2.5
local v2 = 8
local total = 0

local function readAttributes() -- line: 9
    -- upvalues: v1 (ref), v2 (ref)

    do
        local LookTiltAngle = script:GetAttribute("LookTiltAngle")
        v1 = if typeof(LookTiltAngle) == "number" then LookTiltAngle else 2.5
    end
    local LookTiltSpeed = script:GetAttribute("LookTiltSpeed")
    v2 = if typeof(LookTiltSpeed) == "number" then LookTiltSpeed else 8
end

readAttributes()
script.AttributeChanged:Connect(readAttributes)

function t1.step(n1: number, b1: boolean) -- line: 19
    -- upvalues: UserInputService (copy), v1 (ref), v2 (ref), total (ref)

    local X = UserInputService:GetMouseDelta().X
    local choice = if b1 then math.clamp(X, -v1, v1) else 0
    local difference = 1 - math.exp(-v2 * n1)
    total += (choice - total) * difference

    return total
end

return t1
