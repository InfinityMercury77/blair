-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local LiveSettings = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
)
local LocalPlayer = Players.LocalPlayer

local function makeGroup(Name: string, Parent: userdata) -- line: 20
    local SoundGroup = Instance.new("SoundGroup")
    SoundGroup.Name = Name
    SoundGroup.Volume = 1
    SoundGroup.Parent = Parent

    return SoundGroup
end

local v1 = makeGroup("Settings_Master", SoundService)
local dictionary = {
    Effects = makeGroup("Effects", v1),
    Ambience = makeGroup("Ambience", v1),
    Music = makeGroup("Music", v1),
    Radio = makeGroup("Radio", v1)
}
dictionary.World = makeGroup("World", dictionary.Effects)
dictionary.OwnFootsteps = makeGroup("OwnFootsteps", dictionary.World)
local dictionary_1 = { [v1] = true }

for _, val in dictionary do
    dictionary_1[val] = true
end

local dictionary_2 = { CutsceneMusic = true, Afterlife = true, FishSong = true, brazil_mus = true }
local dictionary_3 = {
    Rain = true,
    HeavyRain = true,
    RainTapSound = true,
    Radstorm = true,
    OutsideAmbience = true,
    Thunder = true
}
local SFX = ReplicatedStorage:FindFirstChild("SFX")
local instance = SFX and SFX:FindFirstChild("ThunderSFX")

if instance then
    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("Sound") then
            dictionary_3[descendant.Name] = true
        end
    end
end

local function hasAncestorNamed(u1: userdata, s1: string) -- line: 60
    local Parent = u1.Parent

    while Parent and Parent ~= game do
        if Parent.Name == s1 then
            return Parent
        end

        Parent = Parent.Parent
    end

    return nil
end

local function classify(u2: userdata) -- line: 71
    -- upvalues: dictionary (copy), LocalPlayer (copy), dictionary_2 (copy), dictionary_3 (copy)

    do
        local AudioCategory = u2:GetAttribute("AudioCategory")

        if typeof(AudioCategory) == "string" and dictionary[AudioCategory] then
            return AudioCategory
        end
    end
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local conditional = PlayerGui and PlayerGui:FindFirstChild("Radio")

    if conditional and u2:IsDescendantOf(conditional) then
        return "Radio"
    end

    local Name = u2.Name

    if not dictionary_2[Name] then
        if Name == "theme" then
            local Parent = u2.Parent
            local v2

            while true do
                if Parent and Parent ~= game then
                    if Parent.Name == "ThinkPadClient" then
                        v2 = Parent
                        break
                    end

                    Parent = Parent.Parent
                else
                    v2 = nil
                    break
                end
            end

            if v2 then
                return "Music"
            end
        end

        if Name == "Music" then
            local Parent = u2.Parent
            local v3

            while true do
                if Parent and Parent ~= game then
                    if Parent.Name == "RewardsFrameClient" then
                        v3 = Parent
                        break
                    end

                    Parent = Parent.Parent
                else
                    v3 = nil
                    break
                end
            end

            if not v3 then
                local Parent = u2.Parent
                local v4

                while true do
                    if Parent and Parent ~= game then
                        if Parent.Name == "DJBooth" then
                            v4 = Parent
                            break
                        end

                        Parent = Parent.Parent
                    else
                        v4 = nil
                        break
                    end
                end

                if v4 then
                    return "Music"
                end
            else
                return "Music"
            end
        end

        if Name == "SoundEffect" then
            local Parent = u2.Parent
            local v5

            while true do
                if Parent and Parent ~= game then
                    if Parent.Name == "BloodMoonEvent" then
                        v5 = Parent
                        break
                    end

                    Parent = Parent.Parent
                else
                    v5 = nil
                    break
                end
            end

            if v5 then
                return "Music"
            end
        end

        local Parent = u2.Parent
        local instance

        while true do
            if Parent and Parent ~= game then
                if Parent.Name == "Radio" then
                    instance = Parent
                    break
                end

                Parent = Parent.Parent
            else
                instance = nil
                break
            end
        end

        if instance and instance:IsA("Model") then
            local Parent = instance.Parent
            local v6

            while true do
                if Parent and Parent ~= game then
                    if Parent.Name == "Interaction" then
                        v6 = Parent
                        break
                    end

                    Parent = Parent.Parent
                else
                    v6 = nil
                    break
                end
            end

            if v6 then
                return "Music"
            end
        end

        local Parent = u2.Parent
        local Parent_1 = u2.Parent
        local v7

        while true do
            if Parent_1 and Parent_1 ~= game then
                if Parent_1.Name == "Ambience" then
                    v7 = Parent_1
                    break
                end

                Parent_1 = Parent_1.Parent
            else
                v7 = nil
                break
            end
        end

        if not v7 then
            local Parent_1 = u2.Parent
            local v8

            while true do
                if Parent_1 and Parent_1 ~= game then
                    if Parent_1.Name == "AmbientSound" then
                        v8 = Parent_1
                        break
                    end

                    Parent_1 = Parent_1.Parent
                else
                    v8 = nil
                    break
                end
            end

            if not v8 then
                local Parent_1 = u2.Parent
                local v9

                while true do
                    if Parent_1 and Parent_1 ~= game then
                        if Parent_1.Name == "AmbientSounds" then
                            v9 = Parent_1
                            break
                        end

                        Parent_1 = Parent_1.Parent
                    else
                        v9 = nil
                        break
                    end
                end

                if not v9 and (not Parent or Parent.Name ~= "MapAmbienceEmitter") then
                    local Parent_1 = u2.Parent
                    local v10

                    while true do
                        if Parent_1 and Parent_1 ~= game then
                            if Parent_1.Name == "Zones" then
                                v10 = Parent_1
                                break
                            end

                            Parent_1 = Parent_1.Parent
                        else
                            v10 = nil
                            break
                        end
                    end

                    if v10 then
                        local Parent = u2.Parent
                        local v11

                        while true do
                            if Parent and Parent ~= game then
                                if Parent.Name == "Map" then
                                    v11 = Parent
                                    break
                                end

                                Parent = Parent.Parent
                            else
                                v11 = nil
                                break
                            end
                        end

                        if v11 then
                            return "Ambience"
                        end
                    end

                    if dictionary_3[Name] then
                        if Parent ~= workspace then
                            local Parent = u2.Parent
                            local v12

                            while true do
                                if Parent and Parent ~= game then
                                    if Parent.Name == "SFX" then
                                        v12 = Parent
                                        break
                                    end

                                    Parent = Parent.Parent
                                else
                                    v12 = nil
                                    break
                                end
                            end

                            if v12 or Name == "RainTapSound" or Name == "Radstorm" then
                                return "Ambience"
                            end
                        else
                            return "Ambience"
                        end
                    end

                    return "Effects"
                end
            end
        end

        return "Ambience"
    end

    return "Music"
end

local function assign(u3: userdata) -- line: 110
    -- upvalues: dictionary_1 (copy), LocalPlayer (copy), dictionary (copy), classify (copy)

    if u3.ClassName ~= "Sound" or u3.SoundGroup and not dictionary_1[u3.SoundGroup] then
        return
    end

    if
        u3.Name == "PlayerFootstep"
        and LocalPlayer.Character
        and u3:IsDescendantOf(LocalPlayer.Character)
    then
        u3.SoundGroup = dictionary.OwnFootsteps

        return
    end

    local key = classify(u3)
    local Parent = u3.Parent

    if
        key == "Effects"
        and Parent
        and (Parent:IsA("BasePart") or Parent:IsA("Attachment"))
        and u3:IsDescendantOf(workspace)
    then
        key = "World"
    end

    u3.SoundGroup = dictionary[key]
end

local function watch(instance: userdata) -- line: 131
    -- upvalues: assign (copy)

    for _, descendant in instance:GetDescendants() do
        assign(descendant)
    end

    instance.DescendantAdded:Connect(assign)
end

if SFX then
    for _, descendant in SFX:GetDescendants() do
        assign(descendant)
    end
end

watch(workspace)
watch(SoundService)
watch((LocalPlayer:WaitForChild("PlayerGui")))
local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts")

if PlayerScripts then
    watch(PlayerScripts)
end

local function rescanCharacter(instance: userdata) -- line: 154
    -- upvalues: assign (copy)

    for _, descendant in instance:GetDescendants() do
        if descendant.Name == "PlayerFootstep" then
            assign(descendant)
        end
    end
end

LocalPlayer.CharacterAdded:Connect(rescanCharacter)

if LocalPlayer.Character then
    rescanCharacter(LocalPlayer.Character)
end

local function bindVolume(s2: string, u4: userdata) -- line: 168
    -- upvalues: LiveSettings (copy)

    LiveSettings:Observe(s2, function(arg1) -- line: 169
        -- upvalues: u4 (copy)

        u4.Volume = if typeof(arg1) == "number" then math.clamp(arg1, 0, 1) else 1
    end)
end

bindVolume("VolumeMaster", v1)
bindVolume("VolumeEffects", dictionary.Effects)
bindVolume("VolumeAmbience", dictionary.Ambience)
bindVolume("VolumeMusic", dictionary.Music)
bindVolume("VolumeRadio", dictionary.Radio)
LiveSettings:Observe("VolumeOwnFootsteps", function(arg2) -- line: 183
    -- upvalues: dictionary (copy)

    dictionary.OwnFootsteps.Volume = if typeof(arg2) == "number" then math.clamp(arg2, 0, 1) else 0.5
end)
