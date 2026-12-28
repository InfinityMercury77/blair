-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local RunService = game:GetService("RunService")
local SpeechDevice = require(script.Parent.SpeechDevice)
local t1 = {}
local v1
local v2 = 0
local v3 = true
local connection

local function stopSampling() -- line: 12
    -- upvalues: connection (ref)

    if connection then
        connection:Disconnect()
        connection = nil
    end
end

function t1.attach(Parent: userdata, u1: userdata) -- line: 19
    -- upvalues: v1 (ref), SpeechDevice (copy)

    local SpeechLevel_AudioAnalyzer = Instance.new("AudioAnalyzer")
    SpeechLevel_AudioAnalyzer.Name = "SpeechLevel"
    SpeechLevel_AudioAnalyzer.Parent = Parent
    v1 = SpeechLevel_AudioAnalyzer
    SpeechDevice.connect(u1, SpeechLevel_AudioAnalyzer)
end

function t1.getVolume() -- line: 27
    -- upvalues: v1 (ref)

    if not v1 then
        return 0
    end

    return v1.PeakLevel
end

function t1.setSpeaking(b1: boolean) -- line: 34
    -- upvalues: v3 (ref), v2 (ref), connection (ref), RunService (copy), t1 (copy), stopSampling (copy)

    if b1 then
        if v3 then
            v2 = 0
            v3 = false
        end

        if connection then
            return
        end

        connection = RunService.Heartbeat:Connect(function() -- line: 43
            -- upvalues: t1 (copy), v2 (ref)

            local volume = t1.getVolume()

            if volume > v2 then
                v2 = volume
            end
        end)
    else
        stopSampling()
    end
end

function t1.takePhrasePeak() -- line: 55
    -- upvalues: v2 (ref), v3 (ref)

    local v4 = v2
    v2 = 0
    v3 = true

    return v4
end

return t1
