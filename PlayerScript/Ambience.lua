-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local Atmosphere = Lighting:WaitForChild("Atmosphere")
local WeatherSession = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("WeatherSession")
)
WeatherSession.CaptureBaseline()
local LocalPlayer = game.Players.LocalPlayer
local Map = workspace:WaitForChild("Map")
local SFX = script:WaitForChild("SFX")
local AmbienceSFX = SFX:WaitForChild("AmbienceSFX")
local OutdoorAmbience = SFX:WaitForChild("OutdoorAmbience")
local Drones = SFX:WaitForChild("Drones")
SFX = {
    Rural = {
        ["The Wheatley House"] = true,
        Campsite = true,
        ["Camp Sapple"] = true,
        ["Abandoned House"] = true,
        ["St. Mont's Chapel"] = true
    },
    Tropical = { ["Area 51"] = true, ["Cape Bluebird"] = true },
    CityAmbience = {
        ["Finjito's"] = true,
        ["Dunwich Sanatorium"] = true,
        ["The Aldridge Hotel"] = true
    }
}

local function resolveMapName() -- line: 38
    -- upvalues: Map (copy), ReplicatedStorage (copy)

    do
        local RealName = Map:GetAttribute("RealName")

        if typeof(RealName) == "string" and RealName ~= "" then
            return RealName
        end
    end
    local MapName = ReplicatedStorage.ReplicatedValues:WaitForChild("MapName")

    if MapName.Value ~= "" then
        return MapName.Value
    end

    MapName.Changed:Wait()

    return MapName.Value
end

local function getOutdoorAmbienceCategory(s1: string) -- line: 53
    -- upvalues: SFX (copy)

    for key, val in SFX do
        if val[s1] then
            return key
        end
    end

    return "Default"
end

local v1 = OutdoorAmbience:WaitForChild((getOutdoorAmbienceCategory((resolveMapName()))))
local list = {}

for _, child in Drones:GetChildren() do
    if child:IsA("Sound") then
        table.insert(list, child)
    end
end

local product = AmbienceSFX.Volume * 0.6
local product_1 = v1.Volume * 0.6
local t1 = {}
local lookup = {}

function t1.register(self: userdata, n1: number?) -- line: 83
    -- upvalues: lookup (copy)

    if lookup[self] then
        return
    end

    lookup[self] = { defaultVolume = n1 or self.Volume, token = 0, tween = nil }
end

function t1.getDefaultVolume(self: userdata) -- line: 95
    -- upvalues: lookup (copy)

    local v2 = lookup[self]

    return if v2 then v2.defaultVolume else self.Volume
end

function t1.cancel(u1: userdata) -- line: 100
    -- upvalues: lookup (copy)

    local v3 = lookup[u1]

    if not v3 then
        return
    end

    if v3.tween then
        v3.tween:Cancel()
        v3.tween = nil
    end

    v3.token += 1
end

function t1.cancelAll() -- line: 114
    -- upvalues: lookup (copy), t1 (copy)

    for key in lookup do
        t1.cancel(key)
    end
end

function t1.fadeTo(track: userdata, n2: number, n3: number?) -- line: 120
    -- upvalues: lookup (copy), t1 (copy), TweenService (copy)

    local v4 = lookup[track]

    if not v4 then
        t1.register(track)
        v4 = lookup[track]
    end

    local clampedValue = math.clamp(n2, 0, 1)
    t1.cancel(track)
    local Token = v4.token

    if clampedValue > 0 and not track.IsPlaying then
        track.Volume = 0
        track:Play()
    end

    if math.abs(track.Volume - clampedValue) < 0.001 then
        if clampedValue <= 0 and track.IsPlaying then
            track:Stop()
            track.Volume = v4.defaultVolume
        end

        return
    end

    local track_1 = TweenService:Create(
        track,
        TweenInfo.new(n3 or 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
        { Volume = clampedValue }
    )
    v4.tween = track_1
    track_1.Completed:Once(function(arg1) -- line: 150
        -- upvalues: v4 (ref), Token (copy), clampedValue (ref), track (copy)

        if v4.token ~= Token then
            return
        end

        v4.tween = nil

        if arg1 == Enum.PlaybackState.Completed and clampedValue <= 0 then
            track:Stop()
            track.Volume = v4.defaultVolume
        end
    end)
    track_1:Play()
end

function t1.forceStop(track: userdata) -- line: 166
    -- upvalues: t1 (copy), lookup (copy)

    t1.cancel(track)
    track:Stop()
    local v5 = lookup[track]

    if v5 then
        track.Volume = v5.defaultVolume
    end
end

t1.register(AmbienceSFX, product)
t1.register(v1, product_1)
AmbienceSFX.Volume = 0

local function isPlayerDead() -- line: 180
    -- upvalues: LocalPlayer (copy)

    local Dead = LocalPlayer:FindFirstChild("Dead")

    return Dead ~= nil and Dead.Value == true
end

local function stopDroneSounds() -- line: 185
    -- upvalues: list (copy)

    for _, val in list do
        val:Stop()
    end
end

local function applyDeadAmbienceState() -- line: 191
    -- upvalues: t1 (copy), AmbienceSFX (copy), v1 (copy), list (copy), stopDroneSounds (copy)

    t1.cancelAll()
    t1.fadeTo(AmbienceSFX, 0, 0.25)
    t1.fadeTo(v1, 0, 0.25)
    stopDroneSounds()
end

local function isAnyDronePlaying() -- line: 198
    -- upvalues: list (copy)

    for _, val in list do
        if val.IsPlaying then
            return true
        end
    end

    return false
end

local function playRandomDrone() -- line: 207
    -- upvalues: LocalPlayer (copy), list (copy), isPlayerDead (copy), isAnyDronePlaying (copy)

    if isPlayerDead() or isAnyDronePlaying() or #list == 0 then
        return
    end

    list[math.random(1, #list)]:Play()
end

task.spawn(function() -- line: 215
    -- upvalues: LocalPlayer (copy), list (copy), playRandomDrone (copy)

    while true do
        task.wait(math.random(480, 5000))
        playRandomDrone()
    end
end)

local function fadeIndoorAmbience(n4: number) -- line: 222
    -- upvalues: t1 (copy), AmbienceSFX (copy)

    t1.fadeTo(AmbienceSFX, n4, 0.5)
end

local function fadeOutdoorAmbience(b1: boolean) -- line: 226
    -- upvalues: t1 (copy), v1 (copy), product_1 (copy)

    if b1 then
        t1.fadeTo(v1, product_1, 1)
    else
        t1.fadeTo(v1, 0, 1)
    end
end

local v6 = true
local v7 = false
local v8 = false

local function updateParabolicVolume() -- line: 238
    -- upvalues: LocalPlayer (copy), t1 (copy), AmbienceSFX (copy), v6 (ref), ReplicatedStorage (copy), product (copy), isPlayerDead (copy), fadeIndoorAmbience (copy)

    if isPlayerDead() then
        return
    end

    if LocalPlayer:GetAttribute("Parabolic_Listening") then
        fadeIndoorAmbience(0.02)
    elseif not v6 and ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
        fadeIndoorAmbience(product)
    end
end

local function updateMuffleState() -- line: 249
    -- upvalues: v8 (ref), v7 (ref), LocalPlayer (copy)

    LocalPlayer:SetAttribute("Parabolic_Listening", v8 or v7)
end

LocalPlayer:GetAttributeChangedSignal("Parabolic_Listening"):Connect(function() -- line: 256
    -- upvalues: LocalPlayer (copy), v7 (ref), v8 (ref), t1 (copy), AmbienceSFX (copy), v6 (ref), ReplicatedStorage (copy), product (copy), isPlayerDead (copy), fadeIndoorAmbience (copy)

    local ParabolicListening = LocalPlayer:GetAttribute("Parabolic_Listening")

    if not v7 then
        v8 = ParabolicListening or false
    end

    if isPlayerDead() then
        return
    end

    if LocalPlayer:GetAttribute("Parabolic_Listening") then
        fadeIndoorAmbience(0.02)
    elseif not v6 and ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
        fadeIndoorAmbience(product)
    end
end)

local function updateAmbience(arg2) -- line: 266
    -- upvalues: LocalPlayer (copy), t1 (copy), AmbienceSFX (copy), v1 (copy), list (copy), ReplicatedStorage (copy), product (copy), applyDeadAmbienceState (copy), isPlayerDead (copy), fadeIndoorAmbience (copy)

    if isPlayerDead() then
        applyDeadAmbienceState()
    elseif ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
        if arg2 then
            if LocalPlayer:GetAttribute("Parabolic_Listening") then
                fadeIndoorAmbience(0.02)
            else
                fadeIndoorAmbience(product)
            end
        else
            fadeIndoorAmbience(0)
        end
    else
        fadeIndoorAmbience(0)
    end
end

local function refreshLivingAmbienceFromZone() -- line: 286
    -- upvalues: LocalPlayer (copy), v6 (ref), t1 (copy), v1 (copy), product_1 (copy), AmbienceSFX (copy), list (copy), ReplicatedStorage (copy), product (copy), applyDeadAmbienceState (copy), isPlayerDead (copy), fadeIndoorAmbience (copy)

    local Zone = LocalPlayer:FindFirstChild("Zone")
    local instance = Zone and Zone.Value

    if not instance or not instance:IsA("BasePart") then
        return
    end

    local alternative = instance.Name == "Outside" or instance:FindFirstChild("isOutdoors") and instance.isOutdoors.Value
    v6 = alternative

    if alternative then
        t1.fadeTo(v1, product_1, 1)

        if isPlayerDead() then
            applyDeadAmbienceState()

            return
        end

        if ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
            fadeIndoorAmbience(0)

            return
        end

        fadeIndoorAmbience(0)

        return
    end

    t1.fadeTo(v1, 0, 1)

    if isPlayerDead() then
        applyDeadAmbienceState()
    elseif ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
        if LocalPlayer:GetAttribute("Parabolic_Listening") then
            fadeIndoorAmbience(0.02)
        else
            fadeIndoorAmbience(product)
        end
    else
        fadeIndoorAmbience(0)
    end
end

ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Changed:Connect(function() -- line: 306
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy), t1 (copy), AmbienceSFX (copy), v1 (copy), list (copy), v6 (ref), product (copy), applyDeadAmbienceState (copy), isPlayerDead (copy), fadeIndoorAmbience (copy)

    if isPlayerDead() then
        return
    end

    if not ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
        if isPlayerDead() then
            applyDeadAmbienceState()
        elseif ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
            fadeIndoorAmbience(0)
        else
            fadeIndoorAmbience(0)
        end
    elseif not v6 then
        if isPlayerDead() then
            applyDeadAmbienceState()
        elseif ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
            if LocalPlayer:GetAttribute("Parabolic_Listening") then
                fadeIndoorAmbience(0.02)
            else
                fadeIndoorAmbience(product)
            end
        else
            fadeIndoorAmbience(0)
        end
    end
end)
LocalPlayer:WaitForChild("Zone", math.huge).Changed:Connect(function(instance) -- line: 319
    -- upvalues: LocalPlayer (copy), v7 (ref), v8 (ref), v6 (ref), t1 (copy), v1 (copy), product_1 (copy), AmbienceSFX (copy), list (copy), ReplicatedStorage (copy), product (copy), applyDeadAmbienceState (copy), isPlayerDead (copy), updateMuffleState (copy), fadeIndoorAmbience (copy)

    if isPlayerDead() then
        return
    end

    if instance:IsA("BasePart") then
        local alternative = instance.Name == "Outside" or instance:FindFirstChild("isOutdoors") and instance.isOutdoors.Value
        local SoundMuffle = instance:FindFirstChild("SoundMuffle")

        if SoundMuffle and SoundMuffle:IsA("BoolValue") then
            v7 = SoundMuffle.Value
        else
            v7 = false
        end

        updateMuffleState()

        if alternative ~= v6 then
            v6 = alternative

            if alternative then
                t1.fadeTo(v1, product_1, 1)

                if isPlayerDead() then
                    applyDeadAmbienceState()

                    return
                end

                if ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
                    fadeIndoorAmbience(0)

                    return
                end

                fadeIndoorAmbience(0)

                return
            end

            t1.fadeTo(v1, 0, 1)

            if isPlayerDead() then
                applyDeadAmbienceState()
            elseif ReplicatedStorage.ReplicatedValues.PowerEnabled_Hum.Value then
                if LocalPlayer:GetAttribute("Parabolic_Listening") then
                    fadeIndoorAmbience(0.02)
                else
                    fadeIndoorAmbience(product)
                end
            else
                fadeIndoorAmbience(0)
            end
        end
    end
end)
local dictionary = {
    Ambient = false,
    ColorShift_Bottom = false,
    ColorShift_Top = false,
    EnvironmentDiffuseScale = false,
    ["EnvironmentSpecularScale"] = false,
    OutdoorAmbient = false,
    Brightness = false,
    ExposureCompensation = false
}
local dictionary_1 = {
    Haze = false,
    Glare = false,
    Color = false,
    Decay = false,
    ["Density"] = false,
    Offset = false
}
local ScreenRain = require(script:WaitForChild("ScreenRain"))
local dictionary_2 = { Rain = true, Thunderstorm = true }
local Weather = ReplicatedStorage.ReplicatedValues:WaitForChild("Weather")
local LiveSettings = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
)

local function updateScreenRain() -- line: 370
    -- upvalues: dictionary_2 (copy), Weather (copy), LiveSettings (copy), ScreenRain (copy)

    if dictionary_2[Weather.Value] and LiveSettings:Get("ScreenRain") ~= false then
        ScreenRain:Enable()
    else
        ScreenRain:Disable()
    end
end

Weather.Changed:Connect(updateScreenRain)
LiveSettings:Observe("ScreenRain", updateScreenRain)
ReplicatedStorage.Remotes.RunWeatherModule.OnClientEvent:Connect(
    function(u2: userdata, Seed, b2: boolean?) -- line: 382
        -- upvalues: WeatherSession (copy), Lighting (copy), dictionary (copy), dictionary_1 (copy), Atmosphere (copy)

        if b2 ~= false then
            WeatherSession.Replace()
        end

        _G.Seed = Seed
        local v9 = WeatherSession.Token()
        u2.Parent = script
        WeatherSession.Track(v9, u2)
        local lookup = {}
        local list = {}

        for _, child in Lighting:GetChildren() do
            lookup[child] = true

            if WeatherSession.IsOtherEffect(child) then
                table.insert(list, child)
                child.Parent = nil
            end
        end

        task.spawn(require, u2)

        for _, val in list do
            val.Parent = Lighting
        end

        for _, child in Lighting:GetChildren() do
            if child:IsA("PostEffect") and not lookup[child] then
                WeatherSession.Track(v9, child)
            end
        end

        task.wait(1)

        if not WeatherSession.IsActive(v9) then
            return
        end

        for key, _ in dictionary do
            dictionary[key] = Lighting[key]
        end

        for key, _ in dictionary_1 do
            dictionary_1[key] = Atmosphere[key]
        end
    end
)
LocalPlayer.CharacterAdded:Connect(function() -- line: 428
    -- upvalues: LocalPlayer (copy), t1 (copy), AmbienceSFX (copy), v1 (copy), list (copy), dictionary (copy), Lighting (copy), dictionary_1 (copy), Atmosphere (copy), applyDeadAmbienceState (copy), isPlayerDead (copy)

    task.wait(0.5)

    if isPlayerDead() then
        applyDeadAmbienceState()

        return
    end

    for key, val in dictionary do
        if val then
            Lighting[key] = val
        end
    end

    for key, val in dictionary_1 do
        if val then
            Atmosphere[key] = val
        end
    end
end)
local Dead = LocalPlayer:WaitForChild("Dead")
Dead:GetPropertyChangedSignal("Value"):Connect(function() -- line: 447
    -- upvalues: Dead (copy), t1 (copy), AmbienceSFX (copy), v1 (copy), list (copy), refreshLivingAmbienceFromZone (copy), applyDeadAmbienceState (copy)

    if Dead.Value then
        applyDeadAmbienceState()
    else
        refreshLivingAmbienceFromZone()
    end
end)

if Dead.Value then
    applyDeadAmbienceState()
else
    refreshLivingAmbienceFromZone()
end
