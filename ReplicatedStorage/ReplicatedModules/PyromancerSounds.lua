-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ContentProvider = game:GetService("ContentProvider")
local Debris = game:GetService("Debris")
local dictionary = {
    Flare = {
        { Id = 106073329124917, Volume = 0.5, Length = 0.6 },
        { Id = 9114446277, Volume = 0.85, Length = 1.5 },
        { Id = 9114444052, Volume = 1.3, Length = 1.3 },
        { Id = 9114446802, Volume = 1.75, Length = 1.15 },
        { Id = 9114444008, Volume = 0.5, Start = 0.3, Length = 1.38 },
        { Id = 9114444126, Volume = 0.4, Length = 0.93 },
        { Id = 9114444125, Volume = 0.75, Length = 0.5 },
        { Id = 9114442751, Volume = 0.35, Length = 1.15 },
        { Id = 9114446134, Volume = 1.6, Length = 1.44 },
        { Id = 9114447022, Volume = 1.6, Length = 1.27 },
        { Id = 9114442370, Volume = 1.2, Length = 0.82 }
    },
    Roar = {
        { Id = 9114429180, Volume = 0.5, Start = 0.9, Length = 6.56 },
        { Id = 9114429294, Volume = 0.5, Start = 0.9, Length = 6.65 },
        { Id = 9114431677, Volume = 0.5, Length = 6.13 },
        { Id = 9114439216, Volume = 0.46, Start = 0.8, Length = 6.34 },
        { Id = 9114439093, Volume = 0.45, Start = 0.9, Length = 5.98 },
        { Id = 9114439212, Volume = 0.44, Start = 0.5, Length = 9 },
        { Id = 9114428855, Volume = 0.85, Start = 1.4, Length = 6.95 },
        { Id = 9114428537, Volume = 0.38, Start = 1.2, Length = 9.09 },
        { Id = 9114428560, Volume = 0.41, Start = 0.6, Length = 8.57 }
    }
}
dictionary.Incense = dictionary.Flare
local track = {}
local rng = Random.new()
local lookup = {}
local lookup_1 = {}

local function deal(s1: string) -- line: 50
    -- upvalues: lookup (copy), dictionary (copy), rng (copy), lookup_1 (copy)

    local list = lookup[s1]

    if not list or #list == 0 then
        list = table.clone(dictionary[s1])
        rng:Shuffle(list)

        if list[#list] == lookup_1[s1] then
            list[1], list[#list] = list[#list], list[1]
        end

        lookup[s1] = list
    end

    local removedValue = table.remove(list)
    lookup_1[s1] = removedValue

    return removedValue
end

function track.Pitch() -- line: 65
    -- upvalues: rng (copy)

    return rng:NextNumber(0.92, 1.08)
end

function track.Apply(self: userdata, s2: string) -- line: 70
    -- upvalues: deal (copy), track (copy)

    local v1 = deal(s2)
    local alternative = v1.Start or 0
    self.SoundId = `rbxassetid://{v1.Id}`
    self.Volume = v1.Volume
    self.PlaybackSpeed = track.Pitch()
    self.PlaybackRegion = NumberRange.new(alternative, v1.Length)
    self.PlaybackRegionsEnabled = alternative > 0

    return (v1.Length - alternative) / self.PlaybackSpeed
end

function track.Play(s3: string, Parent: userdata) -- line: 82
    -- upvalues: track (copy), Debris (copy)

    local Sound = Instance.new("Sound")
    Sound.Name = `Pyromancer{s3}`
    Sound.RollOffMode = Enum.RollOffMode.Inverse
    Sound.RollOffMinDistance = 10
    Sound.RollOffMaxDistance = 50
    local addend = track.Apply(Sound, s3)
    Sound.Parent = Parent
    Sound:Play()
    Debris:AddItem(Sound, addend + 2)
end

function track.Preload() -- line: 95
    -- upvalues: dictionary (copy), ContentProvider (copy)

    local list = {}

    for _, val in { "Flare", "Roar" } do
        for _, val in dictionary[val] do
            local Sound = Instance.new("Sound")
            Sound.SoundId = `rbxassetid://{val.Id}`
            table.insert(list, Sound)
        end
    end

    ContentProvider:PreloadAsync(list)
end

return track
