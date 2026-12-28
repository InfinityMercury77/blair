-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local QuickChatShared = script:FindFirstAncestor("QuickChatShared")
require(QuickChatShared.Types)

return {
    [1] = {
        Id = "EvidenceIdentified",
        ButtonText = "Found Evidence",
        ["Message"] = "We have %s Evidence.",
        ExtraDetailsType = "Evidence"
    },
    [2] = {
        Id = "EvidenceEliminated",
        ButtonText = "Dismiss Evidence",
        ["Message"] = "No %s Evidence.",
        ExtraDetailsType = "Evidence"
    }
}
