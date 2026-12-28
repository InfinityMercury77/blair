-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local function GetDate() -- line: 1
    return os.date("*t")
end

local t1 = {}

function t1.IsDecember(_) -- line: 10
    -- upvalues: GetDate (copy)

    return GetDate().month == 12
end

function t1.IsWinter(_) -- line: 17
    -- upvalues: GetDate (copy)

    local v1 = GetDate()

    return v1.month == 12 or v1.month == 1 or v1.month == 2
end

function t1.IsSummer(_) -- line: 24
    -- upvalues: GetDate (copy)

    local v2 = GetDate()

    return v2.month == 6 or v2.month == 7 or v2.month == 8
end

function t1.IsBlairtober(_) -- line: 31
    -- upvalues: GetDate (copy)

    local v3 = GetDate()

    return v3.month == 10 and v3.day >= 10 or v3.month == 11 and v3.day <= 2
end

return t1
