-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
t1.SHOVE_DURATION = 3
t1.HALLUCINATION_DURATION = 14
t1.HALLUCINATION_WITNESS_DURATION = 5
local v1 = 0
local v2

function t1.activate(n1: number, n2: number?) -- line: 18
    -- upvalues: v1 (ref), v2 (ref)

    if n1 <= 0 then
        return
    end

    v1 = math.max(v1, os.clock() + n1)

    if n2 then
        v2 = math.max(v2 or n2, n2)
    end
end

function t1.isActive() -- line: 29
    -- upvalues: v1 (ref), v2 (ref)

    if os.clock() < v1 then
        return true
    end

    v2 = nil

    return false
end

function t1.getPlaybackSpeed() -- line: 37
    -- upvalues: v2 (ref)

    return v2 or 1.7
end

return t1
