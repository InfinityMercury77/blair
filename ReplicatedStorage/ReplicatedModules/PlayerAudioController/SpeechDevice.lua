-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}

function t1.connect(u1: userdata, TargetInstance: userdata) -- line: 6
    local Wire = Instance.new("Wire")
    Wire.SourceInstance = u1
    Wire.TargetInstance = TargetInstance
    Wire.Parent = u1

    return Wire
end

function t1.build(self: userdata, Player: userdata) -- line: 14
    do
        local AudioGraph = self:FindFirstChild("AudioGraph")

        if AudioGraph then
            AudioGraph:Destroy()
        end
    end
    local AudioGraph_Folder = Instance.new("Folder")
    AudioGraph_Folder.Name = "AudioGraph"
    AudioGraph_Folder.Parent = self
    local SpeechDeviceInput_AudioDeviceInput = Instance.new("AudioDeviceInput")
    SpeechDeviceInput_AudioDeviceInput.Name = "SpeechDeviceInput"
    SpeechDeviceInput_AudioDeviceInput.Parent = AudioGraph_Folder
    SpeechDeviceInput_AudioDeviceInput.Player = Player
    SpeechDeviceInput_AudioDeviceInput.Muted = false

    return SpeechDeviceInput_AudioDeviceInput, AudioGraph_Folder
end

return t1
