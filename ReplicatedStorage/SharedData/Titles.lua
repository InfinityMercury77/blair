-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local color = Color3.fromRGB(255, 179, 0)
Color3.fromRGB(0, 255, 90)
local color_1 = Color3.fromRGB(255, 255, 201)
local dictionary = {
    Default = { Name = nil, TagColor = Color3.new(0.7, 0.7, 0.7) },
    VIP = { Name = "VIP", TagColor = Color3.fromRGB(255, 255, 0), ChatColor = color_1 },
    ["Level 50"] = { Name = "Level 50", TagColor = Color3.fromRGB(198, 224, 255) },
    ["Level 100"] = { Name = "Level 100", TagColor = Color3.fromRGB(125, 141, 232) },
    ["Level 200"] = { Name = "Level 200", TagColor = Color3.fromRGB(102, 182, 232) },
    ["Level 500"] = { Name = "Level 500", TagColor = Color3.fromRGB(76, 232, 222) },
    Owner = {
        Name = "Owner",
        TagColor = Color3.fromRGB(255, 204, 0),
        ChatColor = Color3.fromRGB(255, 204, 0)
    },
    Developer = { Name = "Developer", TagColor = Color3.fromRGB(255, 211, 51), ChatColor = color },
    ["QA Tester"] = {
        Name = "QA Tester",
        TagColor = Color3.fromRGB(186, 125, 255),
        ChatColor = Color3.fromRGB(213, 171, 255)
    },
    ["Community Manager"] = { Name = "Community Manager", TagColor = Color3.fromRGB(255, 171, 26) },
    Contributor = { Name = "Contributor", TagColor = Color3.fromRGB(135, 255, 141) },
    Artist = { Name = "Artist", TagColor = Color3.fromRGB(255, 52, 52) },
    ["Community Event Winner"] = { Name = "Event Winner", TagColor = Color3.fromRGB(255, 125, 127) },
    ["Content Creator"] = {
        Name = "Content Creator",
        TagColor = Color3.fromRGB(209, 26, 26),
        ChatColor = Color3.fromRGB(255, 35, 15),
        TagGradient = { Color3.fromRGB(240, 12, 80), Color3.fromRGB(184, 63, 255) }
    },
    ["Special Fan"] = { Name = "Special Fan", TagColor = Color3.fromRGB(74, 60, 231) },
    Goose = { Name = "Goose", TagColor = Color3.fromRGB(221, 206, 144) },
    Panda = {
        Name = "Panda",
        TagColor = Color3.fromRGB(221, 37, 0),
        ChatColor = Color3.fromRGB(255, 61, 61)
    },
    Jeff = {
        Name = "Jeff",
        TagColor = Color3.fromRGB(255, 123, 57),
        ChatColor = Color3.fromRGB(76, 213, 255)
    },
    ["The Big Eagle"] = {
        Name = "The Big Eagle",
        TagColor = Color3.fromRGB(201, 84, 38),
        ChatColor = Color3.fromRGB(245, 226, 190),
        TagGradient = {
            Color3.fromRGB(120, 72, 40),
            Color3.fromRGB(201, 84, 38),
            Color3.fromRGB(245, 226, 190),
            Color3.fromRGB(201, 84, 38),
            Color3.fromRGB(120, 72, 40)
        },
        ChatSound = "rbxassetid://133025561685758"
    },
    ["Christmas 2024"] = { Name = "Christmas 2024", TagColor = Color3.fromRGB(46, 25, 209) },
    ["Christmas 2025"] = { Name = "Christmas 2025", TagColor = Color3.fromRGB(112, 126, 176) },
    ["Twelve Nights"] = {
        Name = "Twelve Nights",
        TagColor = Color3.fromRGB(224, 84, 92),
        TagGradient = {
            Color3.fromRGB(216, 68, 77),
            Color3.fromRGB(243, 236, 214),
            Color3.fromRGB(243, 236, 214),
            Color3.fromRGB(95, 174, 114)
        },
        ChatSound = { "rbxassetid://72644163309528", "rbxassetid://72277486589033" }
    },
    ["Hotel Hero"] = { Name = "Hotel Hero", TagColor = Color3.fromRGB(198, 173, 129) },
    ["True Hotel Hero"] = { Name = "True Hotel Hero", TagColor = Color3.fromRGB(198, 96, 61) },
    ["Blood Moon"] = { Name = "Blood Moon", TagColor = Color3.fromRGB(115, 25, 25) },
    Pandemonium = { Name = "Pandemonium", TagColor = Color3.fromRGB(255, 92, 92) },
    ["School Master"] = { Name = "School Master", TagColor = Color3.fromRGB(198, 236, 117) },
    Challenger = { Name = "Challenger", TagColor = Color3.fromRGB(172, 78, 78) },
    ["Xtra First"] = { Name = "Xtra Top 5%", TagColor = Color3.fromRGB(250, 100, 255) },
    ["Xtra Second"] = { Name = "Xtra Top 20%", TagColor = Color3.fromRGB(252, 160, 255) },
    ["Xtra Third"] = { Name = "Xtra Top 50%", TagColor = Color3.fromRGB(190, 111, 111) },
    ["Patient Zero"] = { Name = "Patient Zero", TagColor = Color3.fromRGB(109, 167, 61) },
    Tidewalker = { Name = "Tidewalker", TagColor = Color3.fromRGB(83, 172, 165) },
    Gifter = { Name = "Gifter", TagColor = Color3.fromRGB(171, 255, 165) },
    Gifter2 = { Name = "Patron", TagColor = Color3.fromRGB(255, 232, 102) },
    Hellbound = { Name = "Hellbound", TagColor = Color3.fromRGB(56, 56, 56) },
    GraveRave = { Name = "Grave Rave", TagColor = Color3.fromRGB(207, 1, 197) },
    Scoutmaster = { Name = "Scoutmaster", TagColor = Color3.fromRGB(137, 207, 80) },
    Homesteader = { Name = "Homesteader", TagColor = Color3.fromRGB(207, 153, 61) },
    Halloween = { Name = "Halloween", TagColor = Color3.fromRGB(255, 106, 0) },
    Blairtober = { Name = "Blairtober", TagColor = Color3.fromRGB(214, 122, 32) },
    ["The Big Pockets"] = { Name = "The Big Pockets", TagColor = Color3.fromHex("#826449") },
    ["The Cat"] = { Name = "The Cat", TagColor = Color3.fromHex("#d38124") },
    ["The Joker"] = { Name = "The Joker", TagColor = Color3.fromHex("#fbff11") },
    ["The Summoner"] = { Name = "The Summoner", TagColor = Color3.fromHex("#9c1c1c") },
    ["The Wimp"] = { Name = "The Wimp", TagColor = Color3.fromHex("#8a80d3") },
    Whisperwalk = { Name = "Whisperwalk", TagColor = Color3.fromHex("#779c4d") },
    ["Secret Searcher"] = { Name = "Secret Searcher", TagColor = Color3.fromRGB(189, 190, 190) },
    ["Summer Lover"] = { Name = "Summer Lover", TagColor = Color3.fromRGB(255, 255, 0) },
    ["Ultimate Challenger"] = { Name = "Ultimate Challenger", TagColor = Color3.fromRGB(135, 0, 0) },
    Greed = { Name = "Greed", TagColor = Color3.fromRGB(85, 255, 127) },
    Brutalist = { Name = "Brutalist", TagColor = Color3.fromRGB(150, 78, 78) },
    ["Simply Perfect"] = { Name = "Simply Perfect", TagColor = Color3.fromRGB(255, 245, 134) },
    Juniorbound = { Name = "Juniorbound", TagColor = Color3.fromRGB(19, 255, 176) },
    Maid = {
        Name = "Maid",
        TagColor = Color3.fromRGB(255, 176, 206),
        TagGradient = {
            Color3.fromRGB(250, 244, 236),
            Color3.fromRGB(255, 176, 206),
            Color3.fromRGB(250, 244, 236)
        },
        Outfit = { { AssetId = 140494979594066, AccessoryType = "Jacket", IsLayered = true } }
    },
    ["High Scorer"] = {
        Name = "High Scorer",
        TagColor = Color3.fromRGB(80, 225, 225),
        TagGradient = {
            Color3.fromRGB(116, 190, 255),
            Color3.fromRGB(80, 225, 225),
            Color3.fromRGB(125, 220, 110)
        }
    },
    ["GhostSweeper Pro"] = {
        Name = "GhostSweeper Pro",
        TagColor = Color3.fromRGB(255, 170, 70),
        TagGradient = {
            Color3.fromRGB(255, 105, 105),
            Color3.fromRGB(255, 170, 70),
            Color3.fromRGB(255, 230, 110),
            Color3.fromRGB(196, 140, 255)
        }
    },
    ["Bounty Hunter"] = { Name = "Bounty Hunter", TagColor = Color3.fromRGB(246, 214, 120) },
    ["Second Best"] = { Name = "Second Best", TagColor = Color3.fromRGB(196, 202, 214) },
    ["Old School"] = { Name = "Old School", TagColor = Color3.fromRGB(230, 225, 199) },
    ["Monthly Competitor"] = { Name = "Top Hunter", TagColor = Color3.fromRGB(166, 66, 81) },
    ["Monthly Champion"] = { Name = "Hunt Champion", TagColor = Color3.fromRGB(255, 229, 135) },
    ["Monthly Rank"] = { Name = "Hunt Rank", TagColor = Color3.fromRGB(255, 196, 92) },
    Starfall = { Name = "Starfall", TagColor = Color3.fromRGB(255, 255, 127) },
    ["Gemstone"] = { Namee = "Gemstone", TagColor = Color3.fromRGB(162, 115, 255) },
    ["Unpleasant Gradient"] = {
        Name = "Unpleasant Gradient",
        TagColor = Color3.fromRGB(87, 118, 15)
    },
    Vaporwave = { Name = "Vaporwave", TagColor = Color3.fromRGB(146, 124, 255) },
    ["Server Helper"] = { Name = "Server Helper", TagColor = Color3.fromRGB(255, 21, 76) },
    ["Server Moderator"] = { Name = "Server Moderator", TagColor = Color3.fromRGB(63, 124, 221) },
    Fan = { Chat = { TagText = "😎FAN", TagColor = Color3.fromRGB(170, 170, 170) } },
    ["Noob Hunter"] = { Chat = { TagText = "🤔NOOB", TagColor = Color3.fromRGB(200, 120, 0) } },
    ["Novice Hunter"] = { Chat = { TagText = "📈NOVICE", TagColor = Color3.fromRGB(127, 54, 172) } },
    ["Experienced Hunter"] = {
        Chat = { TagText = "🔦EXPERIENCED", TagColor = Color3.fromRGB(114, 202, 0) }
    },
    ["Advanced Hunter"] = {
        Chat = { TagText = "📷ADVANCED", TagColor = Color3.fromRGB(191, 178, 0) }
    },
    ["Elite Hunter"] = { Chat = { TagText = "🧲ELITE", TagColor = Color3.fromRGB(203, 16, 119) } },
    ["Ghost Whisperer"] = {
        Chat = { TagText = "👻WHISPERER", TagColor = Color3.fromRGB(0, 198, 198) }
    }
}
local array = {
    { Key = "Elite", Name = "Elite Hunter", Color = Color3.fromRGB(255, 120, 90) },
    { Key = "Top", Name = "Top Hunter", Color = Color3.fromRGB(255, 196, 92) },
    { Key = "Hunter", Name = "Hunter", Color = Color3.fromRGB(214, 190, 140) }
}

for index = 0, 23 do
    for _, val in array do
        dictionary[`Hunt S{index} {val.Key}`] = {
            Name = `S{index} {val.Name}`,
            TagColor = val.Color
        }
    end
end

return dictionary
