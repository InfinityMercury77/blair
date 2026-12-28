-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local t1 = {}
t1.DisplayName = "The Monthly Hunt"
t1.StoreName = "MonthlyChallenge"
t1.ResultsStoreName = "MonthlyResults"
t1.RollingTitleKey = "Monthly Rank"
t1.WinnerTitleKey = "Monthly Champion"
t1.TopHunterTitleKey = "Monthly Competitor"
t1.RewardedRanks = 10
t1.ProgressVersion = 3
t1.Points = {
    Wins = 10,
    Objectives = 4,
    CleanSweeps = 25,
    Perfect = 15,
    Survived = 3,
    Photos = 1,
    GhostPhoto = 4,
    Recordings = 1
}
t1.MaxObjectives = 3
t1.MaxPhotoTypes = 7
t1.MaxRecordingTypes = 6
t1.RecordingsFrom = "2026-12"
t1.DifficultyFactor = { Easy = 1, Medium = 1.25, Hard = 1.5, Nightmare = 2, Insanity = 2.2 }
t1.DeadFactor = 0.5
t1.DailyContracts = 3
t1.CountedDays = 12
t1.LiveDays = 21
t1.HuntHour = 10
t1.CloseHour = 9
t1.CloseHourFrom = "2027-01"
t1.ResultsHour = 10
t1.QuestBonus = 5
t1.Categories = {
    Wins = { Name = "Wins", Unit = "%s pts", Place = "GameServer", Headline = "Hunt Points: Wins" },
    Objectives = {
        Name = "Objectives",
        Unit = "%s pts",
        Place = "GameServer",
        Headline = "Hunt Points: Objectives"
    },
    HuntPoints = {
        Name = "Hunt Points",
        Unit = "%s pts",
        Place = "GameServer",
        Headline = "Hunt Points"
    },
    CleanSweeps = {
        Name = "Clean Sweeps",
        Unit = "%s pts",
        Place = "GameServer",
        Headline = "Hunt Points: Clean Sweeps"
    },
    ["Quests"] = {
        Name = "Quests Claimed",
        Unit = "%s quests",
        Place = "Lobby",
        Headline = "Most quests completed"
    }
}
t1.Rotation = { "HuntPoints" }
t1.Overrides = {}
t1.LaunchUnix = if game.GameId == 2796598948 then DateTime.fromUniversalTime(2026, 11, 1, 0, 0, 0).UnixTimestamp else DateTime.fromUniversalTime(
    2026,
    12,
    4,
    18,
    0,
    0
).UnixTimestamp
t1.Season1Month = "2026-12"
t1.HiddenDays = 2
t1.BountySetsPerWeek = 1
t1.BountyKitsFrom = "2027-01"
t1.BountyKits = {
    Brave = true,
    ["Ouija Master"] = true,
    ["The Doctor"] = true,
    ["The Engineer"] = true,
    ["The Technician"] = true,
    ["Ghost Whisperer"] = true,
    Priest = true,
    ["The All Seeing"] = true,
    ["The Sentry"] = true,
    ["The Videographer"] = true
}

function t1.BountiesAllowKits(self: {[any]: any}, text: string?) -- line: 187
    return (if type(text) == "string" then string.sub(text, 1, 7) else self:GetMonthKey()) >= self.BountyKitsFrom
end

function t1.IsKitAllowedInBounty(self: {[any]: any}, s1: string?, s2: string?) -- line: 192
    return type(s1) == "string" and self.BountyKits[s1] == true and self:BountiesAllowKits(s2)
end

function t1.DescribeBountyLoadout(self: {[any]: any}, s3: string?) -- line: 197
    return if self:BountiesAllowKits(s3) then "Gamepasses are off. Common and Rare kits are allowed." else "Gamepasses and kits are off."
end

t1.BountyPeriod = 86400
t1.BountyRequiresPerfect = true
t1.BountyTiers = {
    {
        Key = "Easy",
        Name = "Easy bounty",
        Label = "EASY",
        Multiplier = 1.5,
        FirstClear = 10,
        FirstClearTokens = 10,
        Maps = { "Camp Sapple", "Juniper Street", "Mulberry Lane", "Roadhouse", "Stillhouse" },
        Difficulties = { "Insanity" },
        Challenges = { 0, 0 },
        ChallengePool = {}
    },
    {
        Key = "Standard",
        Name = "Standard bounty",
        Label = "STANDARD",
        Multiplier = 2,
        FirstClear = 25,
        FirstClearTokens = 25,
        Maps = {
            "Camp Sapple",
            "Juniper Street",
            "Mulberry Lane",
            "Roadhouse",
            "Stillhouse",
            "St. Mont's Chapel",
            "The Wheatley House",
            "Campsite"
        },
        Difficulties = { "Insanity" },
        Challenges = { 1, 2 },
        ChallengePool = {
            "slowPlayer",
            "noGracePeriod",
            "noLights",
            "noCrucifixes",
            "noHiding",
            "evidencelessOne"
        }
    },
    {
        Key = "Hard",
        Name = "Hard bounty",
        Label = "HARD",
        Multiplier = 3,
        FirstClear = 60,
        FirstClearTokens = 60,
        Maps = {
            "Orphanage",
            "Dunwich Sanatorium",
            "Campsite",
            "St. Mont's Chapel",
            "The Wheatley House"
        },
        Difficulties = { "Insanity" },
        Challenges = { 2, 4 },
        ChallengePool = {
            "slowPlayer",
            "noGracePeriod",
            "noLights",
            "noCrucifixes",
            "noSanity",
            "noHiding",
            "evidencelessTwo"
        }
    }
}
t1.FirstClearFrom = { { Month = "2027-01", Easy = 40, Standard = 80, Hard = 200 } }

function t1.GetFirstClear(self: {[any]: any}, s4: string, s5: string?) -- line: 240
    local alternative = s5 or self:GetMonthKey(self:GetNow())

    for _, val in self.FirstClearFrom do
        if alternative >= val.Month and type(val[s4]) == "number" then
            return val[s4]
        end
    end

    for _, val in self.BountyTiers do
        if val.Key == s4 then
            return val.FirstClear
        end
    end

    return 0
end

function t1.GetFirstClearTokens(self: {[any]: any}, s6: string) -- line: 256
    for _, val in self.BountyTiers do
        if val.Key == s6 then
            return val.FirstClearTokens or val.FirstClear
        end
    end

    return 0
end

t1.BountyGamepasses = {
    "PocketCrucifix",
    "NightVision",
    "DoubleStamina",
    "VideoCameraApp",
    "SanityTracker",
    "HeadCamera",
    "ExtraItem"
}
t1.BountyOverrides = {}
t1.RankedMinScore = 200
t1.Tiers = {
    { Key = "Elite", Percent = 0.01, Label = "Top 1%", Title = "Elite Hunter", Ranked = true },
    { Key = "Top", Percent = 0.05, Label = "Top 5%", Title = "Top Hunter", Ranked = true },
    { Key = "Hunter", Percent = 0.1, Label = "Top 10%", Title = "Hunter" },
    { Key = "Tracker", Percent = 0.25, Label = "Top 25%" },
    { Key = "Contender", Percent = 0.5, Label = "Top 50%" }
}
t1.TierRewards = {
    Elite = { Kit = true, Cash = 15000, SeasonTitle = true, Lootboxes = 10 },
    Top = { Kit = true, SeasonTitle = true, Lootboxes = 5 },
    Hunter = { Cash = 5000, SeasonTitle = true },
    Tracker = { Cash = 2000 },
    Contender = { Cash = 500 }
}
t1.PreseasonRewards = {
    Elite = { Cash = 15000, SeasonTitle = true },
    Top = { Cash = 7500, SeasonTitle = true },
    Hunter = { Cash = 3000, SeasonTitle = true },
    Tracker = { Cash = 1000 },
    Contender = { Cash = 500 }
}
t1.KitRotation = { "The Fox", "Whisperwalk", "The Joker" }
t1.KitOverrides = { ["2026-12"] = "The Summoner", ["2027-01"] = "The Pyromancer" }
t1.KitOwnedCash = 10000
t1.Rewards = {
    [1] = { Titles = { "Monthly Champion" }, Trophies = { "XtraTop5" }, Skins = { "cr_golden" } },
    [2] = { Titles = { "Monthly Champion" }, Trophies = { "XtraTop5" }, Skins = { "cr_demonic" } },
    [3] = { Titles = { "Monthly Champion" }, Trophies = { "XtraTop5" }, Skins = { "cr_gothique" } },
    Runners = { Titles = { "Monthly Champion" } }
}

local function round2(n1: number) -- line: 341
    return math.floor(n1 * 100 + 0.5) / 100
end

local array = {
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
}

function t1.GetNow(_) -- line: 347
    -- upvalues: RunService (copy), ReplicatedStorage (copy)

    if RunService:IsServer() then
        return os.time()
    end

    local ReplicatedValues = ReplicatedStorage:FindFirstChild("ReplicatedValues")
    local conditional = ReplicatedValues and ReplicatedValues:FindFirstChild("ServerTime")

    if conditional and conditional.Value > 0 then
        return conditional.Value
    end

    return os.time()
end

function t1.IsLive(self: {[any]: any}, n2: number?) -- line: 361
    return (n2 or self:GetNow()) >= self.LaunchUnix
end

function t1.GetRevealUnix(self: {[any]: any}, n3: number?) -- line: 365
    local alternative = n3 or self:GetNow()
    local num = tonumber(os.date("!%Y", alternative))
    local num_1 = tonumber(os.date("!%m", alternative))

    return DateTime.fromUniversalTime(num, num_1, self.HiddenDays + 1, 0, 0, 0).UnixTimestamp
end

function t1.AreStandingsHidden(self: {[any]: any}, n4: number?) -- line: 372
    local alternative = n4 or self:GetNow()

    if not self:IsLive(alternative) then
        return false
    end

    local num = tonumber(os.date("!%d", alternative))

    return num ~= nil and num <= self.HiddenDays
end

function t1.GetMonthKey(self: {[any]: any}, n5: number?) -- line: 382
    return os.date("!%Y-%m", n5 or self:GetNow())
end

function t1.ParseMonthKey(_: {[any]: any}, s7: string) -- line: 386
    local v1, v2 = s7:match("^(%d+)%-(%d+)$")

    return tonumber(v1), (tonumber(v2))
end

function t1.GetPreviousMonthKey(self: {[any]: any}, n6: number?) -- line: 391
    local total, total_1 = self:ParseMonthKey(self:GetMonthKey(n6))
    total_1 -= 1

    if total_1 < 1 then
        total_1 = 12
        total -= 1
    end

    return string.format("%04d-%02d", total, total_1)
end

function t1.GetMonthEndUnix(self: {[any]: any}, n7: number?) -- line: 402
    local count, count_1 = self:ParseMonthKey(self:GetMonthKey(n7))
    count_1 += 1

    if count_1 > 12 then
        count_1 = 1
        count += 1
    end

    return DateTime.fromUniversalTime(count, count_1, 1, 0, 0, 0).UnixTimestamp
end

function t1.GetMonthDisplayName(self: {[any]: any}, s8: string) -- line: 413
    -- upvalues: array (copy)

    local v3, key = self:ParseMonthKey(s8)

    if not v3 or not key then
        return s8
    end

    return `{array[key] or "?"} {v3}`
end

function t1.GetDayKey(self: {[any]: any}, n8: number?) -- line: 423
    return os.date("!%Y-%m-%d", n8 or self:GetNow())
end

function t1.GetDayEndUnix(self: {[any]: any}, n9: number?) -- line: 427
    return ((n9 or self:GetNow()) // 86400 + 1) * 86400
end

function t1.GetCategoryForMonth(self: {[any]: any}, s9: string) -- line: 434
    local key = self.Overrides[s9]

    if key and self.Categories[key] then
        return key
    end

    local factor, addend = self:ParseMonthKey(s9)
    local sum = (factor * 12 + addend - 1) % #self.Rotation + 1

    return self.Rotation[sum]
end

function t1.GetCategoryData(self: {[any]: any}, s10: string) -- line: 446
    return self.Categories[s10]
end

function t1.GetHeadline(self: {[any]: any}, s11: string) -- line: 450
    local categoryData = self:GetCategoryData(s11)

    return categoryData and categoryData.Headline or self.DisplayName
end

function t1.GetMonthIndex(self: {[any]: any}, s12: string) -- line: 456
    local factor, addend = self:ParseMonthKey(s12)
    local factor_1, addend_1 = self:ParseMonthKey(self.Season1Month)

    return factor * 12 + addend - (factor_1 * 12 + addend_1)
end

function t1.GetSeason(self: {[any]: any}, s13: string) -- line: 464
    local monthIndex = self:GetMonthIndex(s13)

    if monthIndex < 0 then
        return 0
    end

    return monthIndex + 1
end

function t1.GetKitForMonth(self: {[any]: any}, s14: string) -- line: 473
    local v4 = self.KitOverrides[s14]

    if v4 then
        return v4
    end

    local season = self:GetSeason(s14)

    if season < 2 then
        return nil
    end

    return self.KitRotation[(season - 2) % #self.KitRotation + 1]
end

function t1.GetScope(self: {[any]: any}, s15: string) -- line: 486
    return `{s15}_{self:GetCategoryForMonth(s15)}`
end

function t1.GetPrizes(self: {[any]: any}, n10: number) -- line: 490
    return if n10 < 1 or n10 > self.RewardedRanks then nil else self.Rewards[n10] or self.Rewards.Runners
end

function t1.GetWeekIndex(self: {[any]: any}, n11: number?) -- line: 500
    return ((n11 or self:GetNow()) - 345600) // 604800
end

function t1.GetBountyIndex(self: {[any]: any}, n12: number?) -- line: 505
    return (n12 or self:GetNow()) // self.BountyPeriod
end

local function sortedCopy(tbl: {[any]: any}) -- line: 509
    local list = table.clone(tbl)
    table.sort(list)

    return list
end

function t1.GetBounty(self: {[any]: any}, n13: number?, n14: number?) -- line: 519
    -- upvalues: sortedCopy (copy)

    local clampedValue = math.clamp(math.floor(n14 or 1), 1, self.BountySetsPerWeek)
    local bountyIndex = self:GetBountyIndex(n13)
    local product = bountyIndex * self.BountyPeriod
    local date = os.date("!%Y-%m-%d", product)
    local alternative = self.BountyOverrides[if clampedValue == 1 then date else `{date}/{clampedValue}`] or {}
    local Contracts = {}
    local Maps = {}
    local lookup = {}

    if clampedValue > 1 then
        for _, val in self:GetBounty(n13, clampedValue - 1).Maps do
            lookup[val] = true
        end
    end

    for key, val in self.BountyTiers do
        local rng = Random.new(
            bountyIndex * 7919 + key * 104729 + (clampedValue - 1) * 1299709 + 17
        )
        local v5 = alternative[val.Key]
        local Map, Difficulty, Challenges

        if v5 then
            Map = v5.Map
            Difficulty = v5.Difficulty
            Challenges = sortedCopy(v5.Challenges or {})
        else
            do
                local list = {}

                for _, val in val.Maps do
                    if not lookup[val] then
                        table.insert(list, val)
                    end
                end

                if #list == 0 then
                    list = val.Maps
                end

                Map = list[rng:NextInteger(1, #list)]
                Difficulty = val.Difficulties[rng:NextInteger(1, #val.Difficulties)]
            end
            local copy = table.clone(val.ChallengePool)

            for index = #copy, 2, -1 do
                local key = rng:NextInteger(1, index)
                copy[index], copy[key] = copy[key], copy[index]
            end

            local minimum = math.min(rng:NextInteger(val.Challenges[1], val.Challenges[2]), #copy)
            Challenges = sortedCopy((table.move(copy, 1, minimum, 1, {})))
        end

        lookup[Map] = true
        table.insert(Maps, Map)
        table.insert(
            Contracts,
            {
                Tier = val.Key,
                Name = val.Name,
                Label = val.Label,
                Multiplier = val.Multiplier,
                FirstClear = self:GetFirstClear(val.Key, (string.sub(date, 1, 7))),
                Map = Map,
                Difficulty = Difficulty,
                Challenges = Challenges,
                WeekKey = date,
                Set = clampedValue
            }
        )
    end

    return {
        Contracts = Contracts,
        Maps = Maps,
        WeekKey = date,
        EndsAt = product + self.BountyPeriod,
        Set = clampedValue
    }
end

function t1.GetBountyContract(self: {[any]: any}, s16: string, n15: number?, n16: number?) -- line: 569
    for _, val in self:GetBounty(n15, n16).Contracts do
        if val.Tier == s16 then
            return val
        end
    end

    return nil
end

function t1.ActiveBountySet(self: {[any]: any}, t2: {[any]: any}?, n17: number?) -- line: 579
    local count = 1

    while count < self.BountySetsPerWeek do
        for _, val in self:GetBounty(n17, count).Contracts do
            if not self:IsBountyCleared(t2, val) then
                return count
            end
        end

        count += 1
    end

    return count
end

function t1.IsBountyWeekDone(self: {[any]: any}, t3: {[any]: any}?, n18: number?) -- line: 593
    for _, val in self:GetBounty(n18, self.BountySetsPerWeek).Contracts do
        if not self:IsBountyCleared(t3, val) then
            return false
        end
    end

    return self:ActiveBountySet(t3, n18) == self.BountySetsPerWeek
end

function t1.MatchBounty(
    self: {[any]: any},
    s17: string?,
    s18: string?,
    t4: {[any]: any}?,
    n19: number?
) -- line: 604
    -- upvalues: sortedCopy (copy)

    if type(s17) ~= "string" or type(s18) ~= "string" then
        return nil
    end

    local v6 = sortedCopy(if type(t4) == "table" then t4 or {} else {})

    for index = 1, self.BountySetsPerWeek do
        for _, val in self:GetBounty(n19, index).Contracts do
            if val.Map == s17 and val.Difficulty == s18 and #val.Challenges == #v6 then
                local v7 = true

                for key, val in val.Challenges do
                    if v6[key] ~= val then
                        v7 = false
                        break
                    end
                end

                if v7 then
                    return val
                end
            end
        end
    end

    return nil
end

function t1.IsBountyMap(self: {[any]: any}, s19: string?, n20: number?) -- line: 626
    if type(s19) ~= "string" then
        return false
    end

    return table.find(self:GetBounty(n20).Maps, s19) ~= nil
end

function t1.DescribeBounty(_: {[any]: any}, t5: {[any]: any}, t6: {[any]: any}?) -- line: 635
    local list = {}

    for _, val in t5.Challenges do
        local conditional = t6 and t6[val]
        table.insert(
            list,
            if type(conditional) == "table" and conditional.Name then conditional.Name else val
        )
    end

    local joinedText = `{t5.Name or tostring(t5.Tier) .. " bounty"}: {t5.Map}, {t5.Difficulty}`

    if #list > 0 then
        joinedText ..= `, {table.concat(list, " + ")}`
    end

    return joinedText
end

function t1.ScoreContract(self: {[any]: any}, s20: string, t7: {[any]: any}) -- line: 652
    -- upvalues: round2 (copy)

    local total = 0

    if s20 == "Wins" then
        total = if t7.Won then self.Points.Wins else 0
    elseif s20 == "Objectives" then
        total = math.max(t7.Objectives or 0, 0) * self.Points.Objectives
    elseif s20 == "CleanSweeps" then
        total = if t7.Won and (t7.Objectives or 0) >= 3 and t7.NoDeaths then self.Points.CleanSweeps else 0
    elseif s20 == "HuntPoints" then
        local Points = self.Points
        total = (if t7.Won then Points.Wins else 0) + math.clamp(
            tonumber(t7.Objectives) or 0,
            0,
            self.MaxObjectives
        ) * Points.Objectives + (if t7.Perfect == true then Points.Perfect else 0) + (if t7.Won and not t7.Dead then Points.Survived else 0) + math.clamp(
            tonumber(t7.PhotoTypes) or 0,
            0,
            self.MaxPhotoTypes
        ) * Points.Photos + (if t7.GhostPhoto == true then Points.GhostPhoto else 0)

        if self:GetMonthKey(tonumber(t7.Time) or self:GetNow()) >= self.RecordingsFrom then
            local alternative = tonumber(t7.RecordingTypes) or 0

            if alternative == alternative then
                total += math.clamp(alternative, 0, self.MaxRecordingTypes) * Points.Recordings
            end
        end
    end

    if total <= 0 then
        return 0
    end

    local product = total * (self.DifficultyFactor[t7.Difficulty or ""] or 1)
    product *= math.max(t7.ChallengeMultiplier or 1, 1)

    if t7.Dead then
        product *= self.DeadFactor
    end

    if type(t7.Bounty) == "table" and type(t7.Bounty.Multiplier) == "number" then
        product *= math.clamp(t7.Bounty.Multiplier, 1, 5)
    end

    if s20 == "HuntPoints" then
        return (round2(product))
    end

    return (math.floor(product + 0.5))
end

t1.TiebreakScale = 10000000

function t1.IsTiebroken(self: {[any]: any}, s21: string) -- line: 705
    return self:GetCategoryForMonth(s21) == "HuntPoints"
end

local function monthEndFromKey(s22: string) -- line: 709
    -- upvalues: t1 (copy)

    local count, count_1 = t1:ParseMonthKey(s22)
    count_1 += 1

    if count_1 > 12 then
        count_1 = 1
        count += 1
    end

    return DateTime.fromUniversalTime(count, count_1, 1, 0, 0, 0).UnixTimestamp
end

function t1.GetStandingValue(self: {[any]: any}, t8: {[any]: any}) -- line: 720
    -- upvalues: t1 (copy), monthEndFromKey (copy)

    local alternative = tonumber(t8.Score) or 0

    if alternative <= 0 then
        return 0
    end

    if not self:IsTiebroken(t8.Month) then
        return (math.floor(alternative + 0.5))
    end

    local minuend = monthEndFromKey(t8.Month)
    local clampedValue = math.clamp(
        minuend - math.floor(tonumber(t8.ReachedAt) or minuend),
        0,
        self.TiebreakScale - 1
    )

    return math.floor(alternative * 100 + 0.5) * self.TiebreakScale + clampedValue
end

function t1.DecodeStanding(self: {[any]: any}, arg1, s23: string) -- line: 734
    local alternative = tonumber(arg1) or 0

    if not self:IsTiebroken(s23) then
        return alternative
    end

    return alternative // self.TiebreakScale / 100
end

function t1.FormatPoints(_: {[any]: any}, n21: number) -- line: 743
    -- upvalues: round2 (copy)

    local v8 = string.format("%.2f", (round2(tonumber(n21) or 0))):gsub("%.?0+$", "")
    local v9, suffix = v8:match("^(%-?%d+)(.*)$")

    if not v9 then
        return v8
    end

    return v9:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^(%-?),", "%1") .. suffix
end

function t1.NewProgress(self: {[any]: any}, Month: string, Category: string) -- line: 753
    return {
        Version = self.ProgressVersion,
        Month = Month,
        Category = Category,
        Score = 0,
        Days = {},
        Bonus = 0,
        Contracts = 0
    }
end

function t1.EnsureProgress(self: {[any]: any}, arg2, s24: string) -- line: 761
    local categoryForMonth = self:GetCategoryForMonth(s24)
    local MonthlyChallenge = arg2.MonthlyChallenge

    if
        typeof(MonthlyChallenge) == "table"
        and MonthlyChallenge.Version == 2
        and MonthlyChallenge.Month == s24
        and MonthlyChallenge.Category == categoryForMonth
    then
        local v10 = MonthlyChallenge
        MonthlyChallenge = self:NewProgress(s24, categoryForMonth)
        MonthlyChallenge.Bonus = math.max(tonumber(v10.Score) or 0, 0)
        MonthlyChallenge.Score = MonthlyChallenge.Bonus
        MonthlyChallenge.Contracts = tonumber(v10.Contracts) or 0
        MonthlyChallenge.BountyClears = v10.BountyClears
        arg2.MonthlyChallenge = MonthlyChallenge
    elseif
        typeof(MonthlyChallenge) ~= "table"
        or MonthlyChallenge.Version ~= self.ProgressVersion
        or MonthlyChallenge.Month ~= s24
        or MonthlyChallenge.Category ~= categoryForMonth
    then
        local v11 = MonthlyChallenge
        MonthlyChallenge = self:NewProgress(s24, categoryForMonth)

        if typeof(v11) == "table" and typeof(v11.BountyClears) == "table" then
            local now = self:GetNow()
            local array = {
                self:GetBounty(now).WeekKey,
                self:GetBounty(now - self.BountyPeriod).WeekKey
            }

            for key, val in v11.BountyClears do
                if val == true and type(key) == "string" then
                    for _, val in array do
                        if key:sub(1, #val + 1) == `{val}:` then
                            MonthlyChallenge.BountyClears = MonthlyChallenge.BountyClears or {}
                            MonthlyChallenge.BountyClears[key] = true
                            break
                        end
                    end
                end
            end
        end

        arg2.MonthlyChallenge = MonthlyChallenge
    end

    MonthlyChallenge.Days = MonthlyChallenge.Days or {}

    return MonthlyChallenge
end

function t1.GetDayTotal(self: {[any]: any}, t9: {[any]: any}?) -- line: 803
    local list = {}

    for _, val in t9 or {} do
        table.insert(list, val)
    end

    table.sort(list, function(arg3, arg4) -- line: 808
        return arg3 > arg4
    end)
    local total = 0

    for index = 1, math.min(#list, self.DailyContracts) do
        total += list[index]
    end

    return total
end

function t1.GetCountedDays(self: {[any]: any}, t10: {[any]: any}) -- line: 817
    local list = {}

    for key, val in t10.Days or {} do
        local Total = self:GetDayTotal(val)

        if Total > 0 then
            table.insert(list, { Day = key, Total = Total })
        end
    end

    table.sort(list, function(arg5, arg6) -- line: 825
        return arg5.Total > arg6.Total
    end)
    local length = #list

    for index = #list, self.CountedDays + 1, -1 do
        table.remove(list, index)
    end

    return list, length
end

function t1.Recount(self: {[any]: any}, t11: {[any]: any}) -- line: 833
    -- upvalues: round2 (copy)

    local total = 0

    for _, val in (self:GetCountedDays(t11)) do
        total += val.Total
    end

    t11.Score = round2(total + (t11.Bonus or 0))
end

local function noteRise(t12: {[any]: any}, n22: number, n23: number?) -- line: 843
    -- upvalues: t1 (copy)

    if n22 < t12.Score then
        t12.ReachedAt = n23 or t1:GetNow()
    end
end

function t1.RollDay(self: {[any]: any}, t13: {[any]: any}, _: string) -- line: 850
    self:Recount(t13)
end

function t1.AddContractPoints(
    self: {[any]: any},
    t14: {[any]: any},
    n24: number,
    s25: string,
    s26: string?,
    n25: number?
) -- line: 856
    -- upvalues: t1 (copy), noteRise (copy)

    t14.Contracts += 1

    if n24 <= 0 then
        return false
    end

    t14.Days = t14.Days or {}
    local alternative = t14.Days[s25] or {}
    t14.Days[s25] = alternative
    local choice = if type(s26) == "string" and s26 ~= "" then s26 else "?"

    if n24 <= (alternative[choice] or 0) then
        return false
    end

    alternative[choice] = n24
    local Score = t14.Score
    self:Recount(t14)
    noteRise(t14, Score, n25)

    return Score < t14.Score
end

function t1.GetDaySummary(self: {[any]: any}, t15: {[any]: any}?, s27: string) -- line: 878
    local Maps = {}
    local alternative = t15 and t15.Days and t15.Days[s27] or {}

    for key, val in alternative do
        table.insert(Maps, { Map = key, Points = val, Counted = false })
    end

    table.sort(Maps, function(arg7, arg8) -- line: 884
        return arg7.Points > arg8.Points
    end)

    for index = 1, math.min(#Maps, self.DailyContracts) do
        Maps[index].Counted = true
    end

    local t16 = {}
    local DaysPlayed = 0

    if t15 then
        t16, DaysPlayed = self:GetCountedDays(t15)
    end

    local TodayCounts = false

    for _, val in t16 do
        if val.Day == s27 then
            TodayCounts = true
        end
    end

    return {
        Maps = Maps,
        Total = self:GetDayTotal(alternative),
        Slots = self.DailyContracts,
        CountedDays = #t16,
        DaysPlayed = DaysPlayed,
        TodayCounts = TodayCounts,
        Lowest = if #t16 >= self.CountedDays then t16[#t16].Total else 0
    }
end

local function nthSunday(n26: number, n27: number, n28: number) -- line: 906
    return 1 + (7 - (os.date("!*t", DateTime.fromUniversalTime(n26, n27, 1, 12, 0, 0).UnixTimestamp).wday - 1)) % 7 + (n28 - 1) * 7
end

local function pacificUnix(n29: number, n30: number, n31: number, n32: number) -- line: 913
    local sum = DateTime.fromUniversalTime(n29, n30, n31, 0, 0, 0).UnixTimestamp + (n32 + 8) * 3600
    local UnixTimestamp = DateTime.fromUniversalTime(
        n29,
        3,
        1 + (7 - (os.date("!*t", DateTime.fromUniversalTime(n29, 3, 1, 12, 0, 0).UnixTimestamp).wday - 1)) % 7 + 7,
        10,
        0,
        0
    ).UnixTimestamp
    local UnixTimestamp_1 = DateTime.fromUniversalTime(
        n29,
        11,
        1 + (7 - (os.date("!*t", DateTime.fromUniversalTime(n29, 11, 1, 12, 0, 0).UnixTimestamp).wday - 1)) % 7 + 0,
        9,
        0,
        0
    ).UnixTimestamp
    local difference = sum - 3600

    if UnixTimestamp <= difference and UnixTimestamp_1 > difference then
        return difference
    end

    return sum
end

function t1.GetHuntOpenUnix(self: {[any]: any}, n33: number?) -- line: 925
    -- upvalues: pacificUnix (copy)

    local v12, v13 = self:ParseMonthKey(self:GetMonthKey(n33 or self:GetNow()))

    return (pacificUnix(v12, v13, 1, self.HuntHour))
end

function t1.GetCloseHour(self: {[any]: any}, n34: number?) -- line: 931
    return if self:GetMonthKey(n34 or self:GetNow()) >= self.CloseHourFrom then self.CloseHour else self.HuntHour
end

function t1.GetHuntCloseUnix(self: {[any]: any}, n35: number?) -- line: 937
    -- upvalues: pacificUnix (copy)

    local alternative = n35 or self:GetNow()
    local v14, v15 = self:ParseMonthKey(self:GetMonthKey(alternative))

    return (pacificUnix(v14, v15, self.LiveDays, self:GetCloseHour(alternative)))
end

function t1.GetResultsUnix(self: {[any]: any}, n36: number?) -- line: 945
    -- upvalues: pacificUnix (copy)

    local alternative = n36 or self:GetNow()

    if self:GetMonthKey(alternative) < self.CloseHourFrom then
        return self:GetHuntCloseUnix(alternative) + 3600
    end

    local v16, v17 = self:ParseMonthKey(self:GetMonthKey(alternative))

    return (pacificUnix(v16, v17, self.LiveDays, self.ResultsHour))
end

function t1.FormatPacificHour(_: {[any]: any}, n37: number) -- line: 955
    return `{(n37 - 1) % 12 + 1}:00 {if n37 < 12 then "AM" else "PM"} PT`
end

function t1.FormatCountdown(_: {[any]: any}, n38: number) -- line: 961
    local maximum = math.max(0, (math.floor(n38)))
    local quotient = maximum // 86400
    local quotient_1 = maximum % 86400 // 3600
    local quotient_2 = maximum % 3600 // 60

    if quotient > 0 then
        return `{quotient}d {quotient_1}h`
    end

    if quotient_1 > 0 then
        return `{quotient_1}h {quotient_2}m`
    end

    return string.format("%dm %02ds", quotient_2, maximum % 60)
end

function t1.IsHuntOpen(self: {[any]: any}, n39: number?) -- line: 975
    local alternative = n39 or self:GetNow()

    return self:IsLive(alternative) and alternative >= self:GetHuntOpenUnix(alternative) and alternative < self:GetHuntCloseUnix(
        alternative
    )
end

function t1.GetNextHuntOpenUnix(self: {[any]: any}, n40: number?) -- line: 981
    local alternative = n40 or self:GetNow()
    local huntOpenUnix = self:GetHuntOpenUnix(alternative)

    if alternative < huntOpenUnix then
        return huntOpenUnix
    end

    return self:GetHuntOpenUnix(self:GetMonthEndUnix(alternative))
end

function t1.AddBonus(self: {[any]: any}, t17: {[any]: any}, n41: number) -- line: 990
    -- upvalues: t1 (copy)

    if n41 <= 0 then
        return
    end

    local Score = t17.Score
    t17.Bonus += n41
    self:Recount(t17)

    if Score < t17.Score then
        t17.ReachedAt = t1:GetNow()
    end
end

local function bountyClearKey(t18: {[any]: any}) -- line: 1001
    local alternative = t18.Set or 1

    if alternative > 1 then
        return `{t18.WeekKey}:{alternative}:{t18.Tier}`
    end

    return `{t18.WeekKey}:{t18.Tier}`
end

function t1.ClearBounty(self: {[any]: any}, t19: {[any]: any}, t20: {[any]: any}, b1: boolean?) -- line: 1008
    -- upvalues: bountyClearKey (copy)

    do
        local key = bountyClearKey(t20)
        t19.BountyClears = t19.BountyClears or {}

        if t19.BountyClears[key] then
            return 0
        end

        t19.BountyClears[key] = true
    end
    local maximum = math.max(math.floor(t20.FirstClear or 0), 0)

    if b1 then
        return (math.max(maximum, 1))
    end

    self:AddBonus(t19, maximum)

    return maximum
end

function t1.IsBountyCleared(_: {[any]: any}, t21: {[any]: any}?, t22: {[any]: any}) -- line: 1025
    -- upvalues: bountyClearKey (copy)

    return type(t21) == "table" and type(t21.BountyClears) == "table" and t21.BountyClears[bountyClearKey(
        t22
    )] == true
end

t1.GuildTrophyWeeks = 3

function t1.RecordBountyWin(self: {[any]: any}, arg9, t23: {[any]: any}, b2: boolean) -- line: 1040
    -- upvalues: bountyClearKey (copy)

    if typeof(arg9.GuildBounty) ~= "table" then
        arg9.GuildBounty = {}
    end

    local GuildBounty = arg9.GuildBounty
    GuildBounty.Flawless = if typeof(GuildBounty.Flawless) == "table" then GuildBounty.Flawless else {}
    GuildBounty.Weeks = if typeof(GuildBounty.Weeks) == "table" then GuildBounty.Weeks else {}
    GuildBounty.Announce = if typeof(GuildBounty.Announce) == "table" then GuildBounty.Announce else {}

    if GuildBounty.Week ~= t23.WeekKey then
        GuildBounty.Week = t23.WeekKey
        GuildBounty.Flawless = {}
    end

    if not b2 then
        return
    end

    GuildBounty.Flawless[bountyClearKey(t23)] = true

    if table.find(GuildBounty.Weeks, t23.WeekKey) then
        return
    end

    for index = 1, self.BountySetsPerWeek do
        local v18 = true

        for _, val in self.BountyTiers do
            if not GuildBounty.Flawless[bountyClearKey(
                { WeekKey = t23.WeekKey, Set = index, Tier = val.Key }
            )] then
                v18 = false
                break
            end
        end

        if v18 then
            table.insert(GuildBounty.Weeks, t23.WeekKey)

            return
        end
    end
end

function t1.GetGuildTrophies(self, arg10) -- line: 1076
    local choice = if typeof(arg10.GuildBounty) == "table" and typeof(arg10.GuildBounty.Weeks) == "table" then #arg10.GuildBounty.Weeks else 0
    local list = {}

    if choice >= 1 then
        table.insert(list, "BountyHunter")
    end

    if choice >= self.GuildTrophyWeeks then
        table.insert(list, "GuildMaster")
    end

    return list
end

function t1.GetRankedCount(self: {[any]: any}, t24: {[any]: any}) -- line: 1091
    local count = 0

    for _, val in t24 do
        if val < self.RankedMinScore then
            break
        end

        count += 1
    end

    return count
end

function t1.ComputeCutoffs(self: {[any]: any}, t25: {[any]: any}) -- line: 1103
    local lookup = {}
    local length = #t25

    if length == 0 then
        return lookup
    end

    local rankedCount = self:GetRankedCount(t25)

    for _, val in self.Tiers do
        local choice = if val.Ranked then rankedCount else length

        if choice ~= 0 then
            local clampedValue = math.clamp(math.ceil(choice * val.Percent), 1, choice)
            lookup[val.Key] = t25[clampedValue]
        end
    end

    return lookup
end

function t1.GetTier(self: {[any]: any}, n42: number, t26: {[any]: any}?) -- line: 1121
    if not t26 or n42 <= 0 then
        return nil
    end

    for _, val in self.Tiers do
        local v19 = t26[val.Key]

        if v19 and n42 >= v19 then
            return val
        end
    end

    return nil
end

function t1.GetNextTier(self: {[any]: any}, n43: number, t27: {[any]: any}?) -- line: 1135
    -- upvalues: round2 (copy)

    if not t27 then
        return nil, nil
    end

    local v20

    for _, val in self.Tiers do
        local v21 = t27[val.Key]

        if v21 and n43 < v21 then
            v20 = val
        end
    end

    if not v20 then
        return nil, nil
    end

    return v20, (round2(t27[v20.Key] - n43))
end

function t1.GetTierReward(self: {[any]: any}, s28: string, s29: string) -- line: 1152
    return (if self:GetSeason(s28) < 1 then self.PreseasonRewards else self.TierRewards)[s29]
end

function t1.GetSeasonTitleKey(_: {[any]: any}, n44: number, s30: string) -- line: 1158
    return `Hunt S{n44} {s30}`
end

return t1
