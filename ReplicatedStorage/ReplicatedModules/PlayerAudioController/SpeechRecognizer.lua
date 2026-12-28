-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local SpeechDevice = require(script.Parent.SpeechDevice)
local t1 = {}
local v1
local v2 = ""
local v3 = false
local v4 = false

local function handleText(callback: (...any) -> ...any) -- line: 10
    -- upvalues: v4 (ref), v1 (ref), v2 (ref)

    if v4 or not v1 then
        return
    end

    local Text = v1.Text

    if Text == "" then
        return
    end

    v4 = true
    v2 = Text
    callback(Text)
    v4 = false
end

function t1.start(
    Parent: userdata,
    u1: userdata,
    callback: (...any) -> ...any,
    callback_1: (...any) -> ...any
) -- line: 26
    -- upvalues: v1 (ref), SpeechDevice (copy), v4 (ref), v2 (ref), v3 (ref)

    local SpeechToText_AudioSpeechToText = Instance.new("AudioSpeechToText")
    SpeechToText_AudioSpeechToText.Name = "SpeechToText"
    SpeechToText_AudioSpeechToText.Enabled = true
    SpeechToText_AudioSpeechToText.Parent = Parent
    v1 = SpeechToText_AudioSpeechToText
    SpeechDevice.connect(u1, SpeechToText_AudioSpeechToText)
    SpeechToText_AudioSpeechToText:GetPropertyChangedSignal("Text"):Connect(function() -- line: 34
        -- upvalues: callback (copy), v4 (ref), v1 (ref), v2 (ref)

        if not v4 then
            if not v1 then
                return
            end

            local Text = v1.Text

            if Text == "" then
                return
            end

            v4 = true
            v2 = Text
            callback(Text)
            v4 = false
        end
    end)
    SpeechToText_AudioSpeechToText:GetPropertyChangedSignal("VoiceDetected"):Connect(
        function() -- line: 38
            -- upvalues: v3 (ref), SpeechToText_AudioSpeechToText (copy), callback_1 (copy)

            v3 = SpeechToText_AudioSpeechToText.VoiceDetected
            callback_1(v3)
        end
    )
end

function t1.getTranscript() -- line: 44
    -- upvalues: v2 (ref)

    return v2
end

function t1.isSpeaking() -- line: 48
    -- upvalues: v3 (ref)

    return v3
end

function t1.clear() -- line: 52
    -- upvalues: v2 (ref), v1 (ref)

    v2 = ""

    if v1 then
        v1.Text = ""
    end
end

return t1
