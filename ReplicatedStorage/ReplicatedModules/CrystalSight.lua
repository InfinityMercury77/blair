-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
t1.LINGER_SHARE = 0.6
t1.RECOVER_SECONDS = 40
t1.DEFAULT_LINGER = 3

local function number(u1: userdata, s1: string, n1: number) -- line: 15
    local attribute = u1:GetAttribute(s1)

    return if typeof(attribute) == "number" then attribute else n1
end

function t1.Level(u2: userdata, n2: number?) -- line: 20
    -- upvalues: t1 (copy), number (copy)

    local choice = number(u2, "CrystalSight", 0)

    if choice <= 0 then
        return 0
    end

    local subtrahend = number(u2, "CrystalSightAt", 0)
    local maximum = math.max(0, (n2 or workspace:GetServerTimeNow()) - subtrahend)
    subtrahend = number(u2, "CrystalSightLinger", t1.DEFAULT_LINGER)
    local choice_1 = number(u2, "CrystalSightRate", 0)
    local minimum = math.min(maximum, subtrahend)

    return (math.clamp(
        math.min(1, choice + choice_1 * t1.LINGER_SHARE * minimum) - math.max(
            0,
            maximum - subtrahend
        ) / t1.RECOVER_SECONDS,
        0,
        1
    ))
end

function t1.Set(self: userdata, n3: number, n4: number, n5: number?) -- line: 36
    -- upvalues: t1 (copy)

    self:SetAttribute("CrystalSight", (math.clamp(n3, 0, 1)))
    self:SetAttribute("CrystalSightAt", workspace:GetServerTimeNow())
    self:SetAttribute("CrystalSightRate", (math.max(0, n4)))
    self:SetAttribute("CrystalSightLinger", n5 or t1.DEFAULT_LINGER)
end

return t1
