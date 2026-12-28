-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local SpeechListeners = require(script.SpeechListeners)
local SpeechDevice = require(script.SpeechDevice)
local SpeechLevel = require(script.SpeechLevel)
local SpeechRecognizer = require(script.SpeechRecognizer)
local Debug = require(script.DebugModules.Debug)
local t1 = {}
local v1 = false
local array = {}

function t1.Start(self) -- line: 16
    -- upvalues: v1 (ref), Players (copy), SpeechDevice (copy), SpeechLevel (copy), SpeechRecognizer (copy), Debug (copy), SpeechListeners (copy), array (copy)

    if v1 then
        return
    end

    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return
    end

    v1 = true
    local v2, v3 = SpeechDevice.build(script, LocalPlayer)
    SpeechLevel.attach(v3, v2)
    SpeechRecognizer.start(v3, v2, function(s1: string) -- line: 30
        -- upvalues: SpeechLevel (copy), Debug (copy), SpeechListeners (copy), self (copy)

        local v4 = SpeechLevel.takePhrasePeak()
        Debug.recognized(s1, v4)
        SpeechListeners.check(s1, v4)
        self:Clear()
    end, function(b1: boolean) -- line: 35
        -- upvalues: SpeechLevel (copy), array (copy)

        SpeechLevel.setSpeaking(b1)

        for _, val in (table.clone(array)) do
            val(b1)
        end
    end)
end

function t1.IsSpeaking(_) -- line: 44
    -- upvalues: SpeechRecognizer (copy)

    return SpeechRecognizer.isSpeaking()
end

function t1.GetVolume(_) -- line: 48
    -- upvalues: SpeechLevel (copy)

    return SpeechLevel.getVolume()
end

function t1.GetTranscript(_) -- line: 52
    -- upvalues: SpeechRecognizer (copy)

    return SpeechRecognizer.getTranscript()
end

function t1.Clear(_) -- line: 56
    -- upvalues: SpeechRecognizer (copy)

    SpeechRecognizer.clear()
end

function t1.Listen(_, arg1) -- line: 60
    -- upvalues: SpeechListeners (copy)

    return SpeechListeners.add(arg1)
end

function t1.OnSpeakingChanged(_: {[any]: any}, f1: (...any) -> ...any) -- line: 64
    -- upvalues: array (copy)

    table.insert(array, f1)

    return function() -- line: 67
        -- upvalues: array (copy), f1 (copy)

        local index = table.find(array, f1)

        if index then
            table.remove(array, index)
        end
    end
end

return t1
