-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Workspace = game:GetService("Workspace")
local t1 = {}
t1.MaxStack = 999
t1.TestPlaceIds = { [7194374509] = true, [16302816097] = true, [7200194263] = true }
t1.TestSeasonAttribute = "LootboxSeasonTest"
t1.Seasons = {
    XMAS = { StartMonth = 12, StartDay = 1, EndMonth = 1, EndDay = 7, Launched = false }
}
t1.Sources = {
    DailyQuest = {
        { Season = "XMAS", LootboxId = "XMAS", Amount = 1 },
        { LootboxId = "Default", Amount = 1, PerFullSet = true }
    },
    DailyReward = {
        { Season = "XMAS", LootboxId = "XMAS", Days = { [7] = 1, [14] = 1 } },
        { LootboxId = "Default", Days = { [14] = 1 } }
    },
    Win = {
        {
            Season = "XMAS",
            LootboxId = "XMAS",
            Amount = 1,
            Chance = 0.05,
            DailyCap = 3,
            MinMatchSeconds = 300
        }
    },
    MonthlyHunt = { { Season = "XMAS", LootboxId = "XMAS" }, { LootboxId = "Default" } }
}

local function monthDay(n1: number, n2: number) -- line: 73
    return n1 * 100 + n2
end

function t1.IsSeasonActive(s1: string, n3: number?) -- line: 77
    -- upvalues: t1 (copy), Workspace (copy), monthDay (copy)

    local v1 = t1.Seasons[s1]

    if not v1 then
        return false
    end

    if t1.TestPlaceIds[game.PlaceId] then
        local attribute = Workspace:GetAttribute(t1.TestSeasonAttribute)

        if type(attribute) == "string" and attribute ~= "" then
            return attribute == s1
        end

        return v1.Launched == true
    end

    if v1.Launched ~= true then
        return false
    end

    local date = os.date("!*t", n3 or os.time())
    local sum = monthDay(date.month, date.day)
    local sum_1 = monthDay(v1.StartMonth, v1.StartDay)
    local sum_2 = monthDay(v1.EndMonth, v1.EndDay)

    return if sum_1 <= sum_2 then sum_1 <= sum and sum < sum_2 else sum_1 <= sum or sum < sum_2
end

function t1.GetActiveSource(s2: string, n4: number?) -- line: 106
    -- upvalues: t1 (copy)

    local v2 = t1.Sources[s2]

    if not v2 then
        return nil
    end

    for _, val in v2 do
        if val.Season == nil or t1.IsSeasonActive(val.Season, n4) then
            return val
        end
    end

    return nil
end

function t1.GetSeasonForLootbox(s3: string) -- line: 120
    -- upvalues: t1 (copy)

    for _, val in t1.Sources do
        for _, val in val do
            if val.LootboxId == s3 and val.Season then
                return val.Season
            end
        end
    end

    return nil
end

function t1.GetUTCDay(n5: number?) -- line: 132
    return (n5 or os.time()) // 86400
end

return t1
