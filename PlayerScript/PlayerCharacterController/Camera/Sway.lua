-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
local v1 = true
local factor = 1
local factor_1 = 1
local total = 0
local total_1 = 0

local function readAttributes() -- line: 12
    -- upvalues: v1 (ref), factor (ref), factor_1 (ref)

    do
        local Sway = script:GetAttribute("Sway")
        v1 = typeof(Sway) ~= "boolean" or Sway
    end
    do
        local SwayStrength = script:GetAttribute("SwayStrength")
        factor = if typeof(SwayStrength) == "number" then SwayStrength else 1
    end
    local SwaySpeed = script:GetAttribute("SwaySpeed")
    factor_1 = if typeof(SwaySpeed) == "number" then SwaySpeed else 1
end

readAttributes()
script.AttributeChanged:Connect(readAttributes)

function t1.step(n1: number) -- line: 24
    -- upvalues: v1 (ref), factor (ref), factor_1 (ref), total (ref), total_1 (ref)

    local minuend = 0
    local minuend_1 = 0

    if v1 and factor ~= 0 then
        local clockTime = os.clock()
        minuend = math.cos(clockTime * 0.5 * math.random(5, 8)) * (math.random(25, 100) / 1000) * 0.5 * factor
        minuend_1 = math.cos(clockTime * 0.5 * math.random(3, 5)) * (math.random(10, 50) / 1000) * 0.5 * factor
    end

    local difference = 1 - math.exp(factor_1 * -1.5 * n1)
    total += (minuend - total) * difference
    total_1 += (minuend_1 - total_1) * difference

    return total, total_1, total_1 * 10
end

return t1
