-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local QuickChatShared = script:FindFirstAncestor("QuickChatShared")
require(QuickChatShared.Types)

return {
    [1] = {
        Id = "QuickChatUser",
        ButtonText = "I am a Quick Chat user.",
        ["Message"] = "I have to use Quick Chat. Please talk to me using it."
    },
    [2] = {
        Id = "QuickChatRequired",
        ButtonText = "I can't see normal messages.",
        ["Message"] = "I can only see messages sent using Quick Chat."
    },
    [3] = {
        Id = "MapRequest",
        ButtonText = "Request the next map",
        ["Message"] = "Can we play %s next?",
        ExtraDetailsType = "Maps"
    },
    [4] = {
        Id = "FriendInclusion",
        ButtonText = "Can my friend join?",
        ["Message"] = "Can my friend join after?"
    },
    [5] = {
        Id = "PersonalItemAddRequest",
        ButtonText = "Request to add your items next.",
        ["Message"] = "Can I add my items next?"
    }
}
