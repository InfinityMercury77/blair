-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
local factor = 0.85
local v1 = 1.2217304763960306
local factor_1 = 0.35
local v2 = 0.6981317007977318

local function readAttributes() -- line: 8
    -- upvalues: factor (ref), v1 (ref), factor_1 (ref), v2 (ref)

    do
        local NeckWeight = script:GetAttribute("NeckWeight")
        factor = if typeof(NeckWeight) == "number" then NeckWeight else 0.85
    end
    do
        local NeckMaxAngle = script:GetAttribute("NeckMaxAngle")
        v1 = math.rad(if typeof(NeckMaxAngle) == "number" then NeckMaxAngle else 70)
    end
    do
        local WaistWeight = script:GetAttribute("WaistWeight")
        factor_1 = if typeof(WaistWeight) == "number" then WaistWeight else 0.35
    end
    local WaistMaxAngle = script:GetAttribute("WaistMaxAngle")
    v2 = math.rad(if typeof(WaistMaxAngle) == "number" then WaistMaxAngle else 40)
end

readAttributes()
script.AttributeChanged:Connect(readAttributes)

function t1.neckCFrame(n1: number, n2: number, n3: number, n4: number) -- line: 22
    -- upvalues: factor (ref), v1 (ref)

    local clampedValue = math.clamp(math.rad(n1) * factor + n2, -v1, v1)

    return CFrame.Angles(n4 * clampedValue, n4 * n3, 0)
end

function t1.waistCFrame(n5: number, n6: number, n7: number, n8: number) -- line: 27
    -- upvalues: factor_1 (ref), v2 (ref)

    local clampedValue = math.clamp(math.rad(n5) * factor_1 + n6 * 0.5, -v2, v2)

    return CFrame.Angles(n8 * clampedValue, n8 * n7 * 0.5, 0)
end

return t1
