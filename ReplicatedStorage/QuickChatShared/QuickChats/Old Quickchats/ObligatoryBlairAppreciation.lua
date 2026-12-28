-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local QuickChatShared = script:FindFirstAncestor("QuickChatShared")
require(QuickChatShared.Types)
game:GetService("RunService")
local Success, Result = pcall(function() -- line: 7
    return game.ReplicatedStorage.ReplicatedValues.IsPandemonium.Value
end)

if not Success or not Result then
    return {}
end

return {
    { Id = "ILoveBlair", ButtonText = "I ?? Blair!", ["Message"] = "I ?? Blair!" },
    {
        Id = "TheVision",
        ButtonText = "The Vision.",
        ["Message"] = "The Vision. The Vision. The Vision."
    },
    { Id = "Jeff", ButtonText = "Jeff", ["Message"] = "Jeff!!!" },
    { Id = "Mmrrr", ButtonText = "Mmrrr", ["Message"] = "Mmrrr" },
    { Id = "Booyah", ButtonText = "Booyah!", ["Message"] = "Booyah!" },
    { Id = "ThisWay", ButtonText = "This Way!", ["Message"] = "This Way!" },
    {
        Id = "h_watch yourself, bub",
        ButtonText = "h_watch yourself, bub",
        ["Message"] = "h_watch yourself, bub"
    },
    { Id = "TheButcher", ButtonText = "Th3 Bu!ch3r...", ["Message"] = "Th3 Bu!ch3r..." },
    { Id = "Meteor", ButtonText = "🌠🪨", ["Message"] = "🌠🪨" },
    {
        Id = "VeilstormPierced",
        ButtonText = "I can't believe it.\nYou've pierced the Veilstorm.",
        ["Message"] = "I can't believe it.\nYou've pierced the Veilstorm."
    },
    {
        Id = "EmojiCity",
        ButtonText = "City of Emojis",
        ["Message"] = "\226\129\163⛅ ☁️ ☁️  ☁️  🚁   ✈\n🏢🏤_🏬_ / |_\\🏫🏢🌳🌳\n_ _ _ _ _🚋_🚗__🚕_ _ _ _ _\n🏡\226\129\163🏥🏦  /   |🚖\\ 🏠🌳\n🏡🏡🏪 /    | 🚘\\ 🏪🏨\n💒 🏨 /      |    \\ 🏡🏩"
    }
}
