-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local dictionary = {
    AreYouExploiting = "AreYouExploiting",
    BlairProfessional = "ProBlairian",
    DoingGreat = "DoingGreat",
    FasterThanARevenant = "FasterThanARevenant",
    ["KeepGoing"] = "KeepGoing",
    LikeLightning = "LikeLightning",
    TooFastBanned = "TooFastBanned",
    ThatWasFast = "ThatWasFast"
}

return function(n1: number, n2: number) -- line: 12
    -- upvalues: dictionary (copy)

    if n1 <= 60 and n2 >= 3 then
        local array = { "AreYouExploiting", "TooFastBanned" }

        return array[math.random(#array)]
    end

    if n1 <= 90 and n2 >= 3 then
        local array = { "LikeLightning", "FasterThanARevenant", dictionary.ProBlairian }

        return array[math.random(#array)]
    end

    if n1 <= 180 and n2 >= 3 then
        local array = { "ThatWasFast", "KeepGoing" }

        return array[math.random(#array)]
    end

    if n1 <= 240 and n2 == 2 then
        return "DoingGreat"
    end
end
