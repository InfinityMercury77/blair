-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlayerAudioController = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("PlayerAudioController")
)
PlayerAudioController:Start()
local SpeechHeard = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("SpeechHeard")
PlayerAudioController:Listen(
    {
        IsUseful = function(s1: string, _: number) --[[ IsUseful ]] -- line: 10
            return s1 ~= ""
        end,
        Trigger = function(s2: string, n1: number) --[[ Trigger ]] -- line: 13
            -- upvalues: SpeechHeard (copy)

            SpeechHeard:FireServer(s2, n1)
        end
    }
)
