-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local function rgb(s1: string) -- line: 5
    return Color3.fromHex(s1)
end

local t1 = {}
t1.Tiers = {
    {
        Id = "Visitor",
        Name = "Visitor",
        Code = "TEMPORARY PASS",
        MinLevel = 0,
        Bg = { rgb("#ddd0ad"), rgb("#cbb98e") },
        Ink = rgb("#2a241c"),
        Sub = rgb("#4e4332"),
        Accent = rgb("#7e2a1e"),
        AccentText = rgb("#7e2a1e"),
        Band = { rgb("#2a241c") },
        BandInk = rgb("#e6dcc0"),
        Frame = rgb("#f4efe2"),
        Photo = rgb("#8a8270"),
        Sig = rgb("#2b3a6b"),
        Grant = "ESCORT REQUIRED",
        GrantBg = rgb("#2a241c"),
        GrantInk = rgb("#e6dcc0"),
        Stamp = "PROBATION",
        Paper = true
    },
    {
        Id = "FieldInvestigator",
        Name = "Field Investigator",
        Code = "CLEARANCE I",
        MinLevel = 5,
        Bg = { rgb("#ebe7d2"), rgb("#d9d4bb") },
        Ink = rgb("#1d1d17"),
        Sub = rgb("#4a493d"),
        Accent = rgb("#4f5e33"),
        AccentText = rgb("#4f5e33"),
        Band = { rgb("#4f5e33") },
        BandInk = rgb("#ebe7d2"),
        Frame = rgb("#ffffff"),
        Photo = rgb("#8f9a86"),
        Chip = { rgb("#d9dcdf"), rgb("#9aa0a6") },
        Sig = rgb("#1f2f5c"),
        Grant = "ACCESS GRANTED",
        GrantBg = rgb("#4f5e33"),
        GrantInk = rgb("#ebe7d2"),
        Pin = true
    },
    {
        Id = "SeniorInvestigator",
        Name = "Senior Investigator",
        Code = "CLEARANCE II",
        MinLevel = 15,
        Bg = { rgb("#2c2d26"), rgb("#1d1d17") },
        Ink = rgb("#e6e1c7"),
        Sub = rgb("#aaa690"),
        Accent = rgb("#c0834a"),
        AccentText = rgb("#d4975c"),
        Band = { rgb("#c0834a") },
        BandInk = rgb("#1d1d17"),
        Frame = rgb("#e6e1c7"),
        Photo = rgb("#5c5f52"),
        Chip = { rgb("#e2a66c"), rgb("#9a5f2c") },
        Sig = rgb("#e6e1c7"),
        Grant = "ACCESS GRANTED",
        GrantBg = rgb("#c0834a"),
        GrantInk = rgb("#1d1d17"),
        Pin = true
    },
    {
        Id = "CaseLead",
        Name = "Case Lead",
        Code = "CLEARANCE III",
        MinLevel = 30,
        Bg = { rgb("#24332c"), rgb("#141d18") },
        Ink = rgb("#e3e6d8"),
        Sub = rgb("#a4ac9d"),
        Accent = rgb("#b9bfc6"),
        AccentText = rgb("#c9cfd6"),
        Band = { rgb("#b9bfc6") },
        BandInk = rgb("#141d18"),
        Frame = rgb("#d8dcd2"),
        Photo = rgb("#55625a"),
        Chip = { rgb("#eef0f2"), rgb("#8f969c") },
        Sig = rgb("#e3e6d8"),
        Grant = "ACCESS GRANTED",
        GrantBg = rgb("#b9bfc6"),
        GrantInk = rgb("#141d18"),
        Pin = true,
        Sheen = true
    },
    {
        Id = "OccultDivision",
        Name = "Occult Division",
        Code = "CLEARANCE IV",
        MinLevel = 50,
        Bg = { rgb("#361b1e"), rgb("#1e0e10") },
        Ink = rgb("#efe0d4"),
        Sub = rgb("#c2aaa0"),
        Accent = rgb("#c6e0ff"),
        AccentText = rgb("#c6e0ff"),
        Band = { rgb("#5a2228") },
        BandInk = rgb("#efe0d4"),
        Frame = rgb("#efe0d4"),
        Photo = rgb("#5d4646"),
        Chip = { rgb("#e7f1ff"), rgb("#8fa6c4") },
        Sig = rgb("#c6e0ff"),
        Grant = "ACCESS GRANTED",
        GrantBg = rgb("#c6e0ff"),
        GrantInk = rgb("#1e0e10"),
        Pin = true,
        Sigil = true,
        Sheen = true
    },
    {
        Id = "DirectorsOffice",
        Name = "Director's Office",
        Code = "CLEARANCE V",
        MinLevel = 100,
        Bg = { rgb("#1c1c1f"), rgb("#0e0e10") },
        Ink = rgb("#efe6d2"),
        Sub = rgb("#b3aa92"),
        Accent = rgb("#d4af37"),
        AccentText = rgb("#e0bd4e"),
        Band = { rgb("#b8912a"), rgb("#e6c766"), rgb("#b8912a") },
        BandInk = rgb("#0e0e10"),
        Frame = rgb("#d4af37"),
        Photo = rgb("#4a4740"),
        Chip = { rgb("#f3d77a"), rgb("#a9831f") },
        Sig = rgb("#e0bd4e"),
        Grant = "ACCESS GRANTED",
        GrantBg = rgb("#d4af37"),
        GrantInk = rgb("#0e0e10"),
        Pin = true,
        Engraved = true,
        Sheen = true
    },
    {
        Id = "BlackFile",
        Name = "Black File",
        Code = "EYES ONLY",
        MinLevel = 200,
        Bg = { rgb("#111114"), rgb("#08080a") },
        Ink = rgb("#e8e8ea"),
        Sub = rgb("#9c9ca3"),
        Accent = rgb("#66b6e8"),
        AccentText = rgb("#7cc2ee"),
        Band = { rgb("#08080a") },
        BandInk = rgb("#66b6e8"),
        Frame = rgb("#2a2a30"),
        Photo = rgb("#3a3d44"),
        Chip = { rgb("#3a3d44"), rgb("#15161a") },
        Sig = rgb("#7cc2ee"),
        Grant = "ACCESS GRANTED",
        GrantBg = rgb("#66b6e8"),
        GrantInk = rgb("#08080a"),
        Pin = true,
        Redact = true,
        Sheen = true,
        Glow = rgb("#66b6e8")
    },
    {
        Id = "Spectral",
        Name = "Spectral",
        Code = "CLEARANCE Ω",
        MinLevel = 500,
        Bg = { rgb("#1c1030"), rgb("#2d1640"), rgb("#140b22") },
        Ink = rgb("#f3ecff"),
        Sub = rgb("#c7b8df"),
        Accent = rgb("#4ce8de"),
        AccentText = rgb("#4ce8de"),
        Band = { rgb("#e9e4ff"), rgb("#c9a2ff"), rgb("#ff8ade") },
        BandInk = rgb("#1c1030"),
        Frame = rgb("#e9e4ff"),
        Photo = rgb("#4b3a66"),
        Chip = { rgb("#e9e4ff"), rgb("#9b7ad0") },
        Sig = rgb("#e0c8ff"),
        Grant = "ACCESS GRANTED",
        GrantBg = rgb("#4ce8de"),
        GrantInk = rgb("#1c1030"),
        Pin = true,
        Foil = true,
        Sheen = true,
        Aura = true,
        Glow = rgb("#c9a2ff")
    }
}
local lookup = {}

for _, val in t1.Tiers do
    lookup[val.Id] = val
end

lookup.GuildChampion = {
    Id = "GuildChampion",
    Name = "Guild Champion",
    Code = "",
    MinLevel = math.huge,
    Bg = { rgb("#3b2515"), rgb("#1c1008") },
    Ink = rgb("#f1e6cf"),
    Sub = rgb("#d4c09a"),
    Accent = rgb("#d9b45e"),
    AccentText = rgb("#e8c977"),
    Band = { rgb("#7d5a20"), rgb("#c99d48"), rgb("#e8c977"), rgb("#c99d48"), rgb("#7d5a20") },
    BandInk = rgb("#1f130a"),
    Frame = rgb("#efe6d0"),
    Photo = rgb("#6b5640"),
    Sig = rgb("#e8c977"),
    Grant = "ACCESS GRANTED",
    GrantBg = rgb("#d9b45e"),
    GrantInk = rgb("#1f130a"),
    Pin = true,
    Guild = true
}

function t1.GuildChampionFromTitles(t2: {[any]: any}?) -- line: 101
    local dictionary

    for _, val in t2 or {} do
        if typeof(val) == "string" then
            local v1, Standing = string.match(val, "^Hunt S(%d+) (%a+)$")

            if v1 and (Standing == "Top" or Standing == "Elite") then
                local num = tonumber(v1)
                local Crown = dictionary ~= nil and dictionary.Crown or Standing == "Elite"

                if
                    not dictionary
                    or num > dictionary.Season
                    or num == dictionary.Season and Standing == "Elite"
                then
                    dictionary = { Season = num, Standing = Standing, Crown = Crown }
                else
                    dictionary.Crown = Crown
                end
            end
        end
    end

    return dictionary
end

function t1.Resolve(n1: number, s2: string?, list: {[any]: any}?) -- line: 120
    -- upvalues: t1 (copy), lookup (copy)

    local v2 = t1.Tiers[1]

    for _, val in t1.Tiers do
        if n1 >= val.MinLevel then
            v2 = val
        end
    end

    local conditional = s2 and lookup[s2]

    if
        conditional
        and (n1 >= conditional.MinLevel or list and table.find(list, conditional.Id))
    then
        return v2, conditional
    end

    return v2, v2
end

return t1
