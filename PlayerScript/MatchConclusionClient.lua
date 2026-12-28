-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Remotes = game:GetService("ReplicatedStorage").Remotes
local Processes = script.Processes
local Setup = require(Processes.Setup)
local Intro = require(Processes.Intro)
local HandlePages = require(Processes.HandlePages)
Remotes.OnMatchConcludedForPlayer.OnClientEvent:Connect(
    function(arguments: {[any]: any}) -- line: 11
        -- upvalues: Intro (copy), Setup (copy), HandlePages (copy)

        Intro:PlayBlackFadeIntro()
        Setup()
        HandlePages(arguments)
    end
)
