-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local QuickChatShared = script:FindFirstAncestor("QuickChatShared")
require(QuickChatShared.Types)

return {
    [1] = {
        Id = "EquipmentRequest",
        ButtonText = "Request some Equipment",
        ["Message"] = "Can I have %s?",
        ExtraDetailsType = "Equipment"
    },
    [2] = {
        Id = "EquipmentLocate",
        ButtonText = "Find Equipment",
        ["Message"] = "Where is %s?",
        ExtraDetailsType = "Equipment"
    },
    [3] = {
        Id = "EquipmentStateOwnership",
        ButtonText = "I have ＿＿",
        ["Message"] = "I have %s.",
        ExtraDetailsType = "Equipment"
    }
}
