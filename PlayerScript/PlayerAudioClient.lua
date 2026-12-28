-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlayerAudioController = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("PlayerAudioController")
)
PlayerAudioController:Start()
PlayerAudioController:Listen({
    IsUseful = function(_: string, _: number) --[[ IsUseful ]] -- line: 8
        return false
    end,
    Trigger = function(_: string, _: number) --[[ Trigger ]] -- line: 11
    end
})
