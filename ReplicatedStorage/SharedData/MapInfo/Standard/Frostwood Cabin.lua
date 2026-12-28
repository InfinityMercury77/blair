-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

require(game.ReplicatedStorage.GlobalSharedTypes)

return {
    Description = "Fortnite battle pass",
    Thumbnail = "rbxassetid://113542105756530",
    RoomCount = 11,
    MapSize = "Small",
    ["Enabled"] = require(script.Parent.Parent.Helper):IsWinter(),
    Featured = true,
    Tags = { "Seasonal" }
}
