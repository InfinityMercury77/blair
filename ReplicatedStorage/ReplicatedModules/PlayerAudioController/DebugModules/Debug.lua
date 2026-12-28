-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {}
t1.Enabled = false
local LocalPlayer = Players.LocalPlayer

if LocalPlayer then
    t1.Enabled = LocalPlayer:GetAttribute("SpeechDebug") == true
    LocalPlayer:GetAttributeChangedSignal("SpeechDebug"):Connect(function() -- line: 13
        -- upvalues: t1 (copy), LocalPlayer (copy)

        t1.Enabled = LocalPlayer:GetAttribute("SpeechDebug") == true
    end)
end

local function log(s1: string) -- line: 18
    -- upvalues: t1 (copy), ReplicatedStorage (copy)

    if not t1.Enabled then
        return
    end

    require(script.Parent.Print)(s1)
    local Bindables = ReplicatedStorage:FindFirstChild("Bindables")
    local conditional = Bindables and Bindables:FindFirstChild("NotificationClient")

    if not conditional then
        warn("[PlayerAudio] NotificationClient bindable is missing")
    else
        conditional:Fire(s1)
    end
end

function t1.setEnabled(Enabled: boolean) -- line: 35
    -- upvalues: t1 (copy)

    t1.Enabled = Enabled
end

function t1.isEnabled() -- line: 39
    -- upvalues: t1 (copy)

    return t1.Enabled
end

function t1.recognized(s2: string, n1: number) -- line: 43
    -- upvalues: log (copy)

    log(`{s2} (volume {math.floor(n1 * 1000)})`)
end

return t1
