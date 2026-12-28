-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local QuickChatShared = script:FindFirstAncestor("QuickChatShared")
require(QuickChatShared.Types)

return {
    [1] = {
        Id = "GhostRoomProclamation",
        ButtonText = "The Ghost Room is ＿＿",
        ["Message"] = "The Ghost Room is %s",
        ExtraDetailsType = "Rooms"
    },
    [2] = {
        Id = "FavoriteRoomProclamation",
        ButtonText = "The Favorite Room is ＿＿",
        ["Message"] = "The Favorite Room is %s",
        ExtraDetailsType = "Rooms"
    },
    [3] = {
        Id = "GhostRoomChanged",
        ButtonText = "The Ghost Room changed",
        ["Message"] = "The Ghost Room has changed"
    },
    [4] = {
        Id = "FavoriteRoomChanged",
        ButtonText = "The Favorite Room changed",
        ["Message"] = "The Favorite Room has changed"
    },
    [5] = { Id = "GhostName", ButtonText = "Use the Ghost's Name", ["Message"] = "_G.GhostName" },
    [6] = {
        Id = "EvidenceIdentified",
        ButtonText = "Found Evidence",
        ["Message"] = "We have %s Evidence.",
        ExtraDetailsType = "Evidence"
    },
    [7] = { Id = "LeaveMatch", ButtonText = "Leave match", ["Message"] = "Please leave match" },
    [8] = {
        Id = "DoNotLeaveMatch",
        ButtonText = "Do not leave match",
        ["Message"] = "Please do not leave match yet"
    },
    [9] = {
        Id = "CursedObjectProclamation",
        ButtonText = "We have ＿＿ as the Cursed Object",
        ["Message"] = "We have %s as the Cursed Object",
        ExtraDetailsType = "CursedObjects"
    },
    [10] = {
        Id = "ObjectiveCompletionRequest",
        ButtonText = "We should do Objective ＿",
        ["Message"] = "Complete Objective %s",
        ExtraDetailsType = "ObjectiveNumber"
    }
}
