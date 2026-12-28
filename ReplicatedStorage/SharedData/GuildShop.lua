-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local MonthlyChallenge = require(script.Parent:WaitForChild("MonthlyChallenge"))
local t1 = {}
t1.CurrencyName = "Guild Tokens"
t1.TokenImage = "rbxassetid://91179952508461"
t1.TierTokens = { Elite = 600, Top = 450, Hunter = 300, Tracker = 200, Contender = 100 }
t1.TokensPerPoint = 1
t1.TokenDifficulties = { "Insanity" }

function t1.ContractPaysTokens(self: {[any]: any}, s1: string?) -- line: 68
    return type(s1) == "string" and table.find(self.TokenDifficulties, s1) ~= nil
end

t1.WelcomeTokens = 250

function t1.TokensForScoreRise(self: {[any]: any}, n1: number, n2: number) -- line: 75
    local TokensPerPoint = self.TokensPerPoint

    return (math.max(
        math.floor((tonumber(n2) or 0) * TokensPerPoint) - math.floor(
            (tonumber(n1) or 0) * TokensPerPoint
        ),
        0
    ))
end

t1.Shelves = {
    { Key = "Top", Spots = 2 },
    { Key = "Weekly", Spots = 2 },
    { Key = "Daily", Spots = 4 }
}
t1.Top = {
    {
        Id = "kit_prize",
        Type = "Kit",
        Key = "",
        Name = "",
        Price = 0,
        NotForSale = "Top 5% of ranked hunters in a Monthly Hunt take it home."
    },
    {
        Id = "title_secondbest",
        Type = "Title",
        Key = "Second Best",
        Name = "Second Best",
        Price = 5000
    }
}
t1.Weekly = {
    {
        Id = "kit_fox",
        Type = "Kit",
        Key = "The Fox",
        Name = "The Fox",
        Price = 3000,
        Blurb = "Break the ghost's line of sight and you get a burst of speed and your stamina back."
    },
    {
        Id = "kit_whisperwalk",
        Type = "Kit",
        Key = "Whisperwalk",
        Name = "Whisperwalk",
        Price = 3000,
        Blurb = "Crouch and the ghost has to get a lot closer before it notices you."
    },
    {
        Id = "kit_joker",
        Type = "Kit",
        Key = "The Joker",
        Name = "The Joker",
        Price = 3000,
        Blurb = "You get a banana peel to put down twice, and a hunting ghost that steps on it gets stunned."
    },
    {
        Id = "kit_summoner",
        Type = "Kit",
        Key = "The Summoner",
        Name = "The Summoner",
        Price = 5000,
        FromWeek = "2027-01-04",
        Blurb = "Pick a cursed possession when you join, and it's waiting for you at the contract."
    },
    {
        Id = "title_bountyhunter",
        Type = "Title",
        Key = "Bounty Hunter",
        Name = "Bounty Hunter",
        Price = 500
    },
    {
        Id = "van_mystery",
        Type = "VanSkin",
        Key = "van_mystery",
        Name = "Mystery Van",
        Price = 1000
    },
    {
        Id = "skin_li_dynamite",
        Type = "Skin",
        Key = "li_dynamite",
        Name = "Dynamite Lighter",
        Price = 1000
    },
    {
        Id = "skin_sb_blairp3",
        Type = "Skin",
        Key = "sb_blairp3",
        Name = "Bp3 Player Spirit Box",
        Price = 1000
    },
    {
        Id = "skin_cr_sword",
        Type = "Skin",
        Key = "cr_sword",
        Name = "King Arthur's Sword Crucifix",
        Price = 1000
    }
}
t1.Daily = {
    {
        Id = "skin_sf_antique",
        Type = "Skin",
        Key = "sf_antique",
        Name = "Antique Strong Flashlight",
        Price = 250
    },
    {
        Id = "skin_ib_oni",
        Type = "Skin",
        Key = "ib_oni",
        Name = "Bound Oni Incense Burner",
        Price = 250
    },
    {
        Id = "skin_glow_boneyard",
        Type = "Skin",
        Key = "glow_boneyard",
        Name = "Boneyard Glowstick",
        Price = 200
    },
    {
        Id = "skin_li_radioactive",
        Type = "Skin",
        Key = "li_radioactive",
        Name = "Radioactive Lighter",
        Price = 200
    },
    { Id = "skin_sa_matcha", Type = "Skin", Key = "sa_matcha", Name = "Matcha Salt", Price = 150 },
    {
        Id = "skin_ss_honey",
        Type = "Skin",
        Key = "ss_honey",
        Name = "Honey Jar Sanity Soda",
        Price = 150
    },
    { Id = "title_oldschool", Type = "Title", Key = "Old School", Name = "Old School", Price = 100 }
}
t1.LootboxFrom = DateTime.fromUniversalTime(2027, 1, 1, 18, 0, 0).UnixTimestamp
t1.Lootbox = {
    Id = "lootbox_default",
    Type = "Lootbox",
    Key = "Default",
    Name = "Lootbox",
    Price = 250,
    WeeklyLimit = 5
}
t1.WeeklyOverrides = {}
t1.DailyOverrides = {}

local function byId(t2: {[any]: any}, s2: string) -- line: 143
    for _, val in t2 do
        if val.Id == s2 then
            return val
        end
    end

    return nil
end

local function shuffled(tbl: {[any]: any}, n3: number) -- line: 150
    local copy = table.clone(tbl)
    local rng = Random.new(n3)

    for index = #copy, 2, -1 do
        local key = rng:NextInteger(1, index)
        copy[index], copy[key] = copy[key], copy[index]
    end

    return copy
end

local function take(t3: {[any]: any}, n4: number, n5: number?) -- line: 160
    local list = {}
    local count = 0

    for _, val in t3 do
        if n4 <= #list then
            break
        end

        if val.Type == "Kit" then
            if n5 and n5 <= count then
                continue
            end

            count += 1
        end

        table.insert(list, val)
    end

    return list
end

local function pinned(t4: {[any]: any}, t5: {[any]: any}?) -- line: 173
    -- upvalues: byId (copy)

    if not t5 then
        return nil
    end

    local list = {}

    for _, val in t5 do
        local v1 = byId(t4, val)

        if v1 then
            table.insert(list, v1)
        end
    end

    return list
end

function t1.GetPrizeKit(_: {[any]: any}, n6: number?) -- line: 185
    -- upvalues: MonthlyChallenge (copy)

    local alternative = n6 or MonthlyChallenge:GetNow()

    if alternative < MonthlyChallenge:GetHuntOpenUnix(alternative) then
        local kitForMonth = MonthlyChallenge:GetKitForMonth(
            MonthlyChallenge:GetPreviousMonthKey(alternative)
        )

        if kitForMonth then
            return kitForMonth
        end
    end

    return MonthlyChallenge:GetKitForMonth(MonthlyChallenge:GetMonthKey(alternative)) or MonthlyChallenge:GetKitForMonth(
        MonthlyChallenge.Season1Month
    )
end

function t1.GetWeekStart(_: {[any]: any}, n7: number?) -- line: 197
    -- upvalues: MonthlyChallenge (copy)

    return 345600 + ((n7 or MonthlyChallenge:GetNow()) - 345600) // 604800 * 604800
end

function t1.GetWeeklyPicks(self: {[any]: any}, n8: number?) -- line: 202
    -- upvalues: MonthlyChallenge (copy), pinned (copy), take (copy), shuffled (copy)

    local alternative = n8 or MonthlyChallenge:GetNow()
    local weekStart = self:GetWeekStart(alternative)
    do
        local v2 = pinned(self.Weekly, self.WeeklyOverrides[os.date("!%Y-%m-%d", weekStart)])

        if v2 then
            return v2
        end
    end
    local kitForMonth = MonthlyChallenge:GetKitForMonth(MonthlyChallenge:GetMonthKey(alternative))
    local date = os.date("!%Y-%m-%d", weekStart)
    local list = {}

    for _, val in self.Weekly do
        if
            (not val.FromWeek or not (date < val.FromWeek))
            and (val.Type ~= "Kit" or val.Key ~= kitForMonth)
        then
            table.insert(list, val)
        end
    end

    return (take(shuffled(list, weekStart // 604800 * 7919 + 13), self.Shelves[2].Spots, 1))
end

function t1.GetDailyPicks(self: {[any]: any}, n9: number?) -- line: 220
    -- upvalues: MonthlyChallenge (copy), pinned (copy), shuffled (copy)

    local alternative = n9 or MonthlyChallenge:GetNow()
    do
        local v3 = pinned(self.Daily, self.DailyOverrides[MonthlyChallenge:GetDayKey(alternative)])

        if v3 then
            return v3
        end
    end
    local Spots = self.Shelves[3].Spots
    local v4 = shuffled(self.Daily, self:GetWeekStart(alternative) // 604800 * 6151 + 97)

    if Spots >= #v4 then
        return v4
    end

    local list = {}
    local remainder = alternative // 86400 * Spots % #v4

    for index = 0, Spots - 1 do
        table.insert(list, v4[(remainder + index) % #v4 + 1])
    end

    return list
end

function t1.GetRestocks(self: {[any]: any}, n10: number?) -- line: 239
    -- upvalues: MonthlyChallenge (copy)

    local alternative = n10 or MonthlyChallenge:GetNow()

    return {
        Weekly = self:GetWeekStart(alternative) + 604800,
        Daily = (alternative // 86400 + 1) * 86400
    }
end

function t1.GetStock(self: {[any]: any}, n11: number?) -- line: 245
    -- upvalues: MonthlyChallenge (copy)

    local list = {}

    local function add(t6: {[any]: any}, Shelf: string) -- line: 247
        -- upvalues: self (copy), n11 (copy), list (copy)

        for _, val in t6 do
            local copy = table.clone(val)
            copy.Shelf = Shelf

            if copy.Id == "kit_prize" then
                copy.Key = self:GetPrizeKit(n11)
                copy.Name = copy.Key
            end

            table.insert(list, copy)
        end
    end

    add(self.Top, "Top")
    add(self:GetWeeklyPicks(n11), "Weekly")
    local list_1 = self:GetDailyPicks(n11)
    local matches = (n11 or MonthlyChallenge:GetNow()) >= self.LootboxFrom

    if matches then
        for index = #list_1, self.Shelves[3].Spots, -1 do
            table.remove(list_1, index)
        end
    end

    add(list_1, "Daily")

    if matches then
        add({ self.Lootbox }, "Lootbox")
    end

    return list
end

function t1.GetItem(self: {[any]: any}, s3: string, n12: number?) -- line: 275
    for _, val in self:GetStock(n12) do
        if val.Id == s3 and not val.NotForSale then
            return val
        end
    end

    return nil
end

return t1
