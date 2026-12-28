-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function collectSounds(instance: userdata) -- line: 6
    if instance:IsA("Sound") then
        return { instance }
    end

    local list = {}

    for _, child in instance:GetChildren() do
        if child:IsA("Sound") then
            table.insert(list, child)
        end
    end

    return list
end

local function getPool(s1: string) -- line: 20
    -- upvalues: ReplicatedStorage (copy)

    local SFX = ReplicatedStorage:FindFirstChild("SFX")
    local instance = SFX and SFX:FindFirstChild("Foley")

    return instance and instance:FindFirstChild(s1)
end

local track = {}
local lookup = {}

function track.Play(s2: string, Parent: userdata?) -- line: 28
    -- upvalues: ReplicatedStorage (copy), lookup (copy), collectSounds (copy), Debris (copy), getPool (copy)

    if not Parent then
        return nil
    end

    local conditional = getPool(s2)

    if not conditional then
        if not lookup[s2] then
            lookup[s2] = true
            warn(`[ItemFoley] ReplicatedStorage.SFX.Foley.{s2} is missing`)
        end

        return nil
    end

    local v1 = collectSounds(conditional)

    if #v1 == 0 then
        if not lookup[s2] then
            lookup[s2] = true
            warn(`[ItemFoley] ReplicatedStorage.SFX.Foley.{s2} has no Sounds`)
        end

        return nil
    end

    local track = v1[math.random(1, #v1)]:Clone()
    local PlaybackSpeed = track.PlaybackSpeed

    if PlaybackSpeed <= 0 then
        PlaybackSpeed = 1
    end

    track.PlaybackSpeed = PlaybackSpeed * (0.96 + math.random() * 0.08)
    track.Parent = Parent
    track:Play()
    Debris:AddItem(
        track,
        if track.TimeLength > 0 then track.TimeLength / track.PlaybackSpeed + 0.5 else 5
    )

    return track
end

return track
