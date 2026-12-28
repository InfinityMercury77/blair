-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local RunService = game:GetService("RunService")
local tbl = {
    VanOpeningAllowed = true,
    ItemPickupAllowed = true,
    ["CursedObjectsAllowed"] = true,
    KitsAllowed = true
}
local t1 = {}

function t1.GetGamerules(_) -- line: 18
    -- upvalues: RunService (copy), tbl (copy)

    if RunService:IsClient() then
        return script.GetGamerules:InvokeServer()
    end

    return table.clone(tbl)
end

function t1.GetGamerule(_: {[any]: any}, s1: string) -- line: 28
    -- upvalues: RunService (copy), tbl (copy)

    if RunService:IsClient() then
        return script.GetGamerule:InvokeServer(s1)
    end

    return tbl[s1]
end

function t1.SetGamerule(_: {[any]: any}, s2: string, n1: number) -- line: 38
    -- upvalues: tbl (copy)

    tbl[s2] = n1 or false
end

return t1
