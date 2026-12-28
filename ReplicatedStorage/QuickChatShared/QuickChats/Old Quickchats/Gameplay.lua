-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local QuickChatShared = script:FindFirstAncestor("QuickChatShared")
require(QuickChatShared.Types)

return {
    [1] = {
        Id = "StateLocation",
        ButtonText = "Tell everyone where you are.",
        ["Message"] = "I am in room %s."
    },
    [2] = {
        Id = "RequestLocation",
        ButtonText = "Where are you guys?",
        ["Message"] = "Where are you guys?"
    },
    [3] = {
        Id = "GhostRoomProclamation",
        ButtonText = "The Ghost Room is ＿＿.",
        ["Message"] = "The Ghost Room is %s.",
        ExtraDetailsType = "Rooms"
    },
    [4] = {
        Id = "FavoriteRoomProclamation",
        ButtonText = "The Favorite Room is ＿＿.",
        ["Message"] = "The Favorite Room is %s.",
        ExtraDetailsType = "Rooms"
    },
    [5] = {
        Id = "GhostRoomChanged",
        ButtonText = "The Ghost Room changed.",
        ["Message"] = "It roamed. The Ghost Room has changed."
    },
    [6] = {
        Id = "FavoriteRoomChanged",
        ButtonText = "The Favorite Room changed.",
        ["Message"] = "It roamed. The Favorite Room has changed."
    },
    [7] = {
        Id = "GhostRoomChangedTo",
        ButtonText = "The new Ghost Room is ＿＿.",
        ["Message"] = "The new Ghost Room is %s.",
        ExtraDetailsType = "Rooms"
    },
    [8] = {
        Id = "FavoriteRoomChangedTo",
        ButtonText = "The new Favorite Room is ＿＿.",
        ["Message"] = "The new Favorite Room is %s.",
        ExtraDetailsType = "Rooms"
    },
    [9] = { Id = "GhostName", ButtonText = "Use the Ghost's Name", ["Message"] = "_G.GhostName" },
    [10] = {
        Id = "GhostEvent",
        ButtonText = "The Ghost just did a Ghost Event",
        ["Message"] = "The Ghost just did a %s event.",
        ExtraDetailsType = "GhostEvent"
    },
    [11] = {
        Id = "IsPlayerDead",
        ButtonText = "Is ＿＿ dead?",
        ["Message"] = "Is %s dead?",
        ExtraDetailsType = "Players"
    },
    [12] = {
        Id = "PlayerDied",
        ButtonText = "＿＿ died.",
        ["Message"] = "%s died.",
        ExtraDetailsType = "Players"
    },
    [13] = { Id = "LeaveMatch", ButtonText = "Leave match.", ["Message"] = "Please leave match." },
    [14] = {
        Id = "VoteToLeave",
        ButtonText = "Vote to leave match.",
        ["Message"] = "Please vote to leave the match."
    },
    [15] = {
        Id = "DoNotLeaveMatch",
        ButtonText = "Do not leave match.",
        ["Message"] = "Please do not leave match yet."
    },
    [16] = { Id = "BloodMoon", ButtonText = "Blood Moon!", ["Message"] = "It is a Blood Moon!" },
    [17] = { Id = "HideDirective", ButtonText = "Hide!", ["Message"] = "Hide!" },
    [18] = { Id = "IAmHiding", ButtonText = "I am hiding", ["Message"] = "I am hiding." },
    [19] = {
        Id = "HuntProclamation",
        ButtonText = "It is hunting!",
        ["Message"] = "The Ghost is hunting!"
    },
    [20] = { Id = "AvoidDeath", ButtonText = "Do not die!", ["Message"] = "Try not to die!" },
    [21] = { Id = "IWillLoop", ButtonText = "I will loop it.", ["Message"] = "I will loop it." },
    [22] = {
        Id = "CursedObjectProclamation",
        ButtonText = "We have ＿＿ as the Cursed Object.",
        ["Message"] = "We have %s as the Cursed Object.",
        ExtraDetailsType = "CursedObjects"
    },
    [23] = {
        Id = "CursedObjectActivation",
        ButtonText = "Using the Cursed Object now.",
        ["Message"] = "I am going to use the Cursed Object."
    },
    [24] = {
        Id = "CursedObjectAvoidance",
        ButtonText = "Do not use the Cursed Object.",
        ["Message"] = "Do not use the Cursed Object yet!"
    },
    [25] = {
        Id = "GhostRoomRequest",
        ButtonText = "What is the Ghost Room?",
        ["Message"] = "What is the Ghost Room? Let me know through Quick Chat."
    },
    [26] = {
        Id = "FavoriteRoomRequest",
        ButtonText = "What is the Favorite Room?",
        ["Message"] = "What is the Favorite Room? Let me know through Quick Chat."
    },
    [27] = {
        Id = "CrucifixBurned",
        ButtonText = "The Crucifix burned.",
        ["Message"] = "The Crucifix burned."
    },
    [28] = {
        Id = "DoObjectives",
        ButtonText = "I want to do the Objectives.",
        ["Message"] = "I want to do the Objectives."
    },
    [29] = {
        Id = "SkipObjectives",
        ButtonText = "I want to skip the Objectives.",
        ["Message"] = "I want to skip the Objectives."
    },
    [30] = {
        Id = "SkipObjective",
        ButtonText = "I want to skip Objective ＿.",
        ["Message"] = "I want to skip Objective %s.",
        ExtraDetailsType = "ObjectiveNumber"
    },
    [31] = {
        Id = "ObjectiveCompletionRequest",
        ButtonText = "Can someone do Objective ＿.",
        ["Message"] = "Can someone do Objective %s?",
        ExtraDetailsType = "ObjectiveNumber"
    },
    [32] = {
        Id = "IFreedTheBooBooDoll",
        ButtonText = "I freed the Boo-Boo Doll.",
        ["Message"] = "I freed the Boo-Boo Doll."
    },
    [33] = {
        Id = "BreakerLocationProclamation",
        ButtonText = "The Breaker is in ＿＿.",
        ["Message"] = "The Breaker is in %s.",
        ExtraDetailsType = "Rooms"
    },
    [34] = {
        Id = "BreakerLocationDismissal",
        ButtonText = "The Breaker is not in ＿＿.",
        ["Message"] = "The Breaker is not in %s.",
        ExtraDetailsType = "Rooms"
    },
    [35] = {
        Id = "HostReassignmentRequest",
        ButtonText = "Ask if anyone would like to be Host",
        ["Message"] = "Who wants to be the Host?"
    },
    [36] = { Id = "HostRequest", ButtonText = "Can I be Host?", ["Message"] = "Can I be the Host?" },
    [37] = {
        Id = "ActiveChallengeProclamation",
        ButtonText = "Challenge ＿＿ is active.",
        ["Message"] = "Challenge %s is active.",
        ExtraDetailsType = "Challenges"
    }
}
