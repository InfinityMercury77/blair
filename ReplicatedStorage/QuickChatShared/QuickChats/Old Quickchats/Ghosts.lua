-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local QuickChatShared = script:FindFirstAncestor("QuickChatShared")
require(QuickChatShared.Types)

return {
    [1] = {
        Id = "GhostCertain",
        ButtonText = "The Ghost is a ＿＿",
        ["Message"] = "The Ghost is a %s.",
        ExtraDetailsType = "Ghosts"
    },
    [2] = {
        Id = "GhostUncertain",
        ButtonText = "I think the Ghost is a ＿＿",
        ["Message"] = "I think the Ghost is a %s.",
        ExtraDetailsType = "Ghosts"
    },
    [3] = {
        Id = "GhostExclusion",
        ButtonText = "The Ghost is NOT a ＿＿",
        ["Message"] = "The Ghost is not a %s.",
        ExtraDetailsType = "Ghosts"
    },
    [4] = {
        Id = "GhostRequest",
        ButtonText = "What is the Ghost Type?",
        ["Message"] = "What is the Ghost Type? Tell me through Quick Chat."
    }
}
