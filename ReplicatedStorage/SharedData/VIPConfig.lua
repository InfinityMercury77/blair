-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
t1.SUBSCRIPTION_ID = "EXP-2412903483541553254"
t1.SECONDS_PER_DAY = 86400
t1.Multiplier = { CashBonus = 0.15, XPMultiplier = 1.15 }
t1.TrialPass = { Enabled = true, DurationDays = 1 }
t1.ConfirmPurchase = {
    Intro = "VIP Pass time unlocks the following while your access is active:",
    Benefits = {
        "+15% Cash and +15% XP from contracts(Robux Subscription Only)",
        "VIP-exclusive and legacy maps in the lobby",
        "Off-season seasonal maps (VIP members only)",
        "Amplified daily login rewards"
    },
    Footer = "Purchased time is added to your current VIP expiry. VIP Credits are spent when you confirm.",
    SubscriptionFooter = "Billed monthly through Roblox (450 Robux/month). Renews automatically until cancelled in your account subscription settings."
}
t1.StudioLegacyMapsRequireEarnedVIP = true
t1.EarnRates = {
    BaseByDifficulty = { Easy = 10, Medium = 25, Hard = 40, Nightmare = 55, Insanity = 70 },
    CorrectGhostBonus = 35,
    SurvivedBonus = 10,
    ObjectivesBonus = 15,
    MaxPerMatch = 120,
    DailyCap = 500
}
t1.UI = { ShopCategoryName = "VIP", TopbarIconAsset = "rbxassetid://113768709580042" }
t1.Topbar = {
    LowTimeThresholdSeconds = 86400,
    LabelColors = {
        Inactive = Color3.fromRGB(255, 255, 255),
        Active = Color3.fromRGB(255, 220, 100),
        LowTime = Color3.fromRGB(255, 80, 80)
    },
    SubscriptionStrokeColor = Color3.fromRGB(255, 220, 100),
    SubscriptionStrokeThickness = 1
}
t1.DailyRewardCredits = { [7] = 150, [14] = 200 }

function t1.GetEarnDateKey(_: {[any]: any}, n1: number?) -- line: 75
    local alternative = n1 or os.time()

    return os.date("%Y-%m-%d", alternative)
end

return t1
