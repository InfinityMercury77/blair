-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local WeatherSession = require(script.Parent.WeatherSession)
local LightingManager = require(script.Parent.LightingManager)
local t1 = {}
local color = Color3.fromRGB(87, 98, 138)
local sequence = NumberSequence.new(
    {
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.0751534, 1),
        NumberSequenceKeypoint.new(0.15184, 0),
        NumberSequenceKeypoint.new(0.228528, 0),
        NumberSequenceKeypoint.new(0.26227, 1),
        NumberSequenceKeypoint.new(0.283742, 0),
        NumberSequenceKeypoint.new(0.400307, 0),
        NumberSequenceKeypoint.new(0.418712, 1),
        NumberSequenceKeypoint.new(0.481595, 1),
        NumberSequenceKeypoint.new(0.501534, 0),
        NumberSequenceKeypoint.new(0.654908, 0),
        NumberSequenceKeypoint.new(0.716258, 0),
        NumberSequenceKeypoint.new(0.743865, 0.995349),
        NumberSequenceKeypoint.new(0.77454, 1),
        NumberSequenceKeypoint.new(0.820552, 0),
        NumberSequenceKeypoint.new(0.863497, 1),
        NumberSequenceKeypoint.new(1, 0)
    }
)
local range = NumberRange.new(0.08, 0.42)
local range_1 = NumberRange.new(0.04, 0.2)
local dictionary = { Horizon = NumberRange.new(55, 75), Close = NumberRange.new(42, 55) }
local dictionary_1 = { Horizon = NumberRange.new(30, 45), Close = NumberRange.new(24, 34) }
local dictionary_2 = { Horizon = NumberRange.new(50, 75), Close = NumberRange.new(60, 85) }
local color_1 = Color3.fromRGB(205, 216, 255)
local color_2 = Color3.fromRGB(226, 232, 255)
local color_3 = Color3.fromRGB(196, 206, 238)
local dictionary_3 = { Sheet = 0.5, Horizon = 0.7, Close = 1 }
local tweenInfo = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local array = {
    "rbxassetid://9116282544",
    "rbxassetid://9116282647",
    "rbxassetid://9116282646",
    "rbxassetid://9116282791",
    "rbxassetid://9116282875",
    "rbxassetid://9120016037",
    "rbxassetid://9120016241"
}
local array_1 = {
    "rbxassetid://9120019553",
    "rbxassetid://9120020225",
    "rbxassetid://9120019063",
    "rbxassetid://9120019110",
    "rbxassetid://9120021539"
}
local array_2 = { "rbxassetid://9120018050", "rbxassetid://9120018172", "rbxassetid://9120018216" }
local dictionary_4 = { Sheet = 0.45, Horizon = 0.7, Close = 1 }
local dictionary_5 = {
    Sheet = NumberRange.new(2.5, 5.5),
    Horizon = NumberRange.new(0.8, 2.8),
    Close = NumberRange.new(0.05, 0.25)
}
local dictionary_6 = { HighGain = -30, MidGain = -10, LowGain = 3 }
local dictionary_7 = { HighGain = 0, MidGain = 0, LowGain = 0 }
local tweenInfo_1 = TweenInfo.new(0.4, Enum.EasingStyle.Sine)

local function cloudVisibility(n1: number) -- line: 134
    -- upvalues: sequence (copy)

    local Keypoints = sequence.Keypoints

    for index = 2, #Keypoints do
        local v1 = Keypoints[index - 1]
        local v2 = Keypoints[index]

        if n1 <= v2.Time then
            local choice = if v2.Time > v1.Time then (n1 - v1.Time) / (v2.Time - v1.Time) else 1

            return 1 - (v1.Value + (v2.Value - v1.Value) * choice)
        end
    end

    return 0
end

local function curveAt(t2: {[any]: any}, n2: number) -- line: 146
    for index = 2, #t2 do
        local lookup = t2[index - 1]
        local lookup_1 = t2[index]

        if n2 <= lookup_1[1] then
            local choice = if lookup_1[1] > lookup[1] then (n2 - lookup[1]) / (lookup_1[1] - lookup[1]) else 1

            return lookup[2] + (lookup_1[2] - lookup[2]) * choice
        end
    end

    return 0
end

local function sheetFlicker(u1: userdata) -- line: 158
    local list = { { 0, 0 } }
    local total = 0
    local limit = u1:NextInteger(2, 4)

    for index = 1, limit do
        local matches = index == limit
        local choice = if matches then 1 else u1:NextNumber(0.4, 0.9)
        total += 0.03
        table.insert(list, { total, choice })
        total += if matches then u1:NextNumber(0.1, 0.2) else u1:NextNumber(0.04, 0.09)
        table.insert(list, { total, choice * 0.8 })
        total += if matches then u1:NextNumber(0.25, 0.4) else u1:NextNumber(0.05, 0.14)
        table.insert(list, { total, 0 })
    end

    return list
end

local function lerp(u2: NumberRange, n3: number) -- line: 175
    return u2.Min + (u2.Max - u2.Min) * n3
end

local function pick(u3: userdata, t3: {[any]: any}) -- line: 179
    return t3[u3:NextInteger(1, #t3)]
end

function t1.Start(n4: number, arg1) -- line: 183
    -- upvalues: Players (copy), WeatherSession (copy), color (copy), sequence (copy), range (copy), range_1 (copy), dictionary_2 (copy), dictionary (copy), dictionary_1 (copy), sheetFlicker (copy), dictionary_5 (copy), array (copy), array_1 (copy), array_2 (copy), LightingManager (copy), Lighting (copy), color_1 (copy), color_3 (copy), color_2 (copy), RunService (copy), TweenService (copy), tweenInfo (copy), dictionary_6 (copy), dictionary_7 (copy), tweenInfo_1 (copy), dictionary_4 (copy), dictionary_3 (copy), curveAt (copy), cloudVisibility (copy), lerp (copy), pick (copy)

    local Dead = Players.LocalPlayer:WaitForChild("Dead")
    local Map = arg1.Map
    local Atmosphere = arg1.Atmosphere
    local Clouds = arg1.Clouds
    local ColorCorrection = arg1.ColorCorrection
    local alternative = _G.Seed or 0
    local addend = Random.new(alternative + 31):NextNumber(0, 6.283185307179586)
    local list = {}

    for _, descendant in Map:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name == "Window" then
            local WindowLight = descendant:FindFirstChild("WindowLight")
            local conditional = WindowLight and (if WindowLight:IsA("Light") then WindowLight else WindowLight:FindFirstChildWhichIsA(
                "Light",
                true
            ))

            if conditional then
                WeatherSession.SetProperty(n4, conditional, "Range", conditional.Range)
                WeatherSession.SetProperty(n4, conditional, "Brightness", conditional.Brightness)
                WeatherSession.SetProperty(n4, conditional, "Enabled", false)
                conditional:SetAttribute("TargetBrightness", conditional.Brightness)
                table.insert(list, conditional)
            end
        end
    end

    local function makeHolder(Name: string) -- line: 212
        -- upvalues: WeatherSession (copy), n4 (copy)

        local part = WeatherSession.Track(n4, Instance.new("Part"))
        part.Name = Name
        part.Anchored = true
        part.CanCollide = false
        part.CanQuery = false
        part.CanTouch = false
        part.AudioCanCollide = false
        part.CastShadow = false
        part.Transparency = 1
        part.Size = Vector3.new(1, 1, 1)
        part.Parent = workspace

        return part
    end

    local t4 = {}
    local lookup = {}

    for index = 1, 4 do
        local part = WeatherSession.Track(n4, Instance.new("Part"))
        part.Name = "LightningCloud"
        part.Anchored = true
        part.CanCollide = false
        part.CanQuery = false
        part.CanTouch = false
        part.AudioCanCollide = false
        part.CastShadow = false
        part.Transparency = 1
        part.Size = Vector3.new(1, 1, 1)
        part.Parent = workspace
        local CloudFlash_ParticleEmitter = Instance.new("ParticleEmitter")
        CloudFlash_ParticleEmitter.Name = "cloudFlash"
        CloudFlash_ParticleEmitter.Texture = "rbxassetid://10561140814"
        CloudFlash_ParticleEmitter.Color = ColorSequence.new(color)
        CloudFlash_ParticleEmitter.Transparency = sequence
        CloudFlash_ParticleEmitter.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp
        CloudFlash_ParticleEmitter.LightEmission = 1
        CloudFlash_ParticleEmitter.LightInfluence = 0
        CloudFlash_ParticleEmitter.Brightness = 5
        CloudFlash_ParticleEmitter.Speed = NumberRange.new(0)
        CloudFlash_ParticleEmitter.Rate = 0
        CloudFlash_ParticleEmitter.Enabled = false
        CloudFlash_ParticleEmitter.Parent = part
        t4[index] = part
        lookup[index] = CloudFlash_ParticleEmitter
    end

    local part = WeatherSession.Track(n4, Instance.new("Part"))
    part.Name = "LightningBolt"
    part.Anchored = true
    part.CanCollide = false
    part.CanQuery = false
    part.CanTouch = false
    part.AudioCanCollide = false
    part.CastShadow = false
    part.Transparency = 1
    part.Size = Vector3.new(1, 1, 1)
    part.Parent = workspace
    local Bolt_ParticleEmitter = Instance.new("ParticleEmitter")
    Bolt_ParticleEmitter.Name = "Bolt"
    Bolt_ParticleEmitter.Texture = "rbxassetid://14197146644"
    Bolt_ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8
    Bolt_ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
    Bolt_ParticleEmitter.Lifetime = NumberRange.new(2.1333333333333333)
    Bolt_ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(214, 222, 255))
    Bolt_ParticleEmitter.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp
    Bolt_ParticleEmitter.LightEmission = 1
    Bolt_ParticleEmitter.LightInfluence = 0
    Bolt_ParticleEmitter.Brightness = 10
    Bolt_ParticleEmitter.Speed = NumberRange.new(0)
    Bolt_ParticleEmitter.Rate = 0
    Bolt_ParticleEmitter.Enabled = false
    Bolt_ParticleEmitter.Parent = part
    local Glow_ParticleEmitter = Instance.new("ParticleEmitter")
    Glow_ParticleEmitter.Name = "Glow"
    Glow_ParticleEmitter.Texture = "rbxassetid://14050492427"
    Glow_ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(150, 168, 255))
    Glow_ParticleEmitter.LightEmission = 1
    Glow_ParticleEmitter.LightInfluence = 0
    Glow_ParticleEmitter.Speed = NumberRange.new(0)
    Glow_ParticleEmitter.Rate = 0
    Glow_ParticleEmitter.Enabled = false
    Glow_ParticleEmitter.Parent = part

    local function epilepsyMode() -- line: 276
        local Settings = _G.Settings

        return Settings ~= nil and Settings.EpilepsyMode == true
    end

    local function stormAt(n5: number) -- line: 281
        -- upvalues: addend (copy)

        return math.sin(n5 / 480 * 3.141592653589793 * 2 + addend) * 0.5 + 0.5
    end

    local function rawStrike(n6: number) -- line: 286
        -- upvalues: alternative (copy), addend (copy), range (copy), range_1 (copy), dictionary_2 (copy), dictionary (copy), dictionary_1 (copy), sheetFlicker (copy), dictionary_5 (copy), array (copy), array_1 (copy), array_2 (copy), stormAt (copy), lerp (copy), pick (copy)

        local rng = Random.new(alternative * 4099 + n6 * 7919)
        local sum = stormAt(n6 * 4)

        if rng:NextNumber() > lerp(range, sum) then
            return nil
        end

        local Kind = if rng:NextNumber() < lerp(range_1, sum) then "Close"
            elseif rng:NextNumber() < 0.55 then "Horizon"
            else "Sheet"
        local v3 = rng:NextNumber(0, 6.283185307179586)
        local Puffs = {}

        for _ = 1, if Kind == "Close" then rng:NextInteger(2, 3) else rng:NextInteger(2, 4) do
            table.insert(
                Puffs,
                {
                    rng:NextNumber(-0.5, 0.5) * 90,
                    rng:NextNumber(-5, 5),
                    (lerp(dictionary_2[Kind] or dictionary_2.Horizon, (rng:NextNumber())))
                }
            )
        end

        return {
            At = n6 * 4 + rng:NextNumber(0, 4),
            Kind = Kind,
            Direction = Vector3.new(math.cos(v3), 0, (math.sin(v3))),
            Reach = lerp(dictionary[Kind] or dictionary.Horizon, (rng:NextNumber())),
            Height = lerp(dictionary_1[Kind] or dictionary_1.Horizon, (rng:NextNumber())),
            Puffs = Puffs,
            Lifetime = if Kind == "Close" then rng:NextNumber(0.5, 0.75) else rng:NextNumber(
                0.3,
                0.55
            ),
            Tilt = rng:NextNumber(-8, 8),
            Flicker = if Kind == "Sheet" then sheetFlicker(rng) else nil,
            ThunderDelay = lerp(dictionary_5[Kind], (rng:NextNumber())),
            ThunderId = pick(
                rng,
                if Kind == "Close" then array elseif Kind == "Horizon" then array_1 else array_2
            ),
            RumbleId = pick(rng, array_2)
        }
    end

    local function strikeIn(n7: number) -- line: 320
        -- upvalues: rawStrike (copy)

        local v4 = rawStrike(n7)
        local v5 = rawStrike(n7 - 1)

        if v4 and v5 and v4.At - v5.At < 3 then
            return nil
        end

        return v4
    end

    local function setWindowLights(n8: number) -- line: 329
        -- upvalues: list (copy)

        for _, val in list do
            val.Enabled = n8 > 0.01
            val.Brightness = (val:GetAttribute("TargetBrightness") or 1) * n8 * 1.6
        end
    end

    local function flash(callback: (...any) -> ...any, n9: number, n10: number) -- line: 338
        -- upvalues: Dead (copy), LightingManager (copy), Lighting (copy), Atmosphere (copy), Clouds (copy), ColorCorrection (copy), arg1 (copy), setWindowLights (copy), color_1 (copy), color_3 (copy), color_2 (copy), RunService (copy), WeatherSession (copy), n4 (copy), TweenService (copy), tweenInfo (copy), list (copy)

        local conditional = not Dead.Value and not LightingManager.getActiveEffect()
        local dictionary = {
            Brightness = Lighting.Brightness,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            Sky = Atmosphere.Color,
            Clouds = if Clouds then Clouds.Color else nil,
            Exposure = ColorCorrection.Brightness
        }
        local choice = if arg1.IsOutside() then 0.22 else 0.07
        arg1.SetFlashing(true)

        local function apply(n11: number) -- line: 350
            -- upvalues: setWindowLights (copy), conditional (copy), Lighting (copy), dictionary (copy), color_1 (copy), Atmosphere (copy), color_3 (copy), Clouds (copy), color_2 (copy), ColorCorrection (copy), choice (copy)

            setWindowLights(n11)

            if not conditional then
                return
            end

            Lighting.Brightness = dictionary.Brightness + n11 * 3
            Lighting.OutdoorAmbient = dictionary.OutdoorAmbient:Lerp(color_1, n11)
            Atmosphere.Color = dictionary.Sky:Lerp(color_3, n11 * 0.7)

            if Clouds and dictionary.Clouds then
                Clouds.Color = dictionary.Clouds:Lerp(color_2, n11)
            end

            ColorCorrection.Brightness = dictionary.Exposure + choice * n11
        end

        local clockTime = os.clock()
        local BindableEvent = Instance.new("BindableEvent")
        local RenderSteppedConnection = RunService.RenderStepped:Connect(function() -- line: 366
            -- upvalues: clockTime (copy), WeatherSession (copy), n4 (copy), n9 (copy), BindableEvent (copy), apply (copy), callback (copy), n10 (copy)

            local difference = os.clock() - clockTime

            if not WeatherSession.IsActive(n4) or difference >= n9 then
                BindableEvent:Fire()
            else
                apply(callback(difference) * n10)
            end
        end)
        BindableEvent.Event:Wait()
        RenderSteppedConnection:Disconnect()
        BindableEvent:Destroy()

        if not WeatherSession.IsActive(n4) then
            return false
        end

        apply(callback(n9) * n10)

        if conditional then
            TweenService:Create(
                Lighting,
                tweenInfo,
                { Brightness = dictionary.Brightness, OutdoorAmbient = dictionary.OutdoorAmbient }
            ):Play()
            TweenService:Create(Atmosphere, tweenInfo, { Color = dictionary.Sky }):Play()
            TweenService:Create(ColorCorrection, tweenInfo, { Brightness = dictionary.Exposure }):Play()

            if Clouds and dictionary.Clouds then
                TweenService:Create(Clouds, tweenInfo, { Color = dictionary.Clouds }):Play()
            end
        end

        for _, val in list do
            TweenService:Create(val, tweenInfo, { Brightness = 0 }):Play()
        end

        task.wait(tweenInfo.Time)

        if not WeatherSession.IsActive(n4) then
            return false
        end

        setWindowLights(0)
        arg1.SetFlashing(false)

        return true
    end

    local function playThunder(SoundId: string, Volume: number, vec1: Vector3?) -- line: 403
        -- upvalues: WeatherSession (copy), n4 (copy), arg1 (copy), dictionary_6 (copy), dictionary_7 (copy), TweenService (copy), tweenInfo_1 (copy)

        local CurrentCamera = workspace.CurrentCamera
        local Parent = workspace
        local instance

        if vec1 and CurrentCamera then
            instance = WeatherSession.Track(n4, Instance.new("Attachment"))
            instance.Name = "Thunder"
            instance.WorldPosition = CurrentCamera.CFrame.Position + vec1 * 30
            instance.Parent = workspace.Terrain
            Parent = instance
        end

        local track = WeatherSession.Track(n4, Instance.new("Sound"))
        track.Name = "Thunder"
        track.SoundId = SoundId
        track.Volume = Volume
        track.PlaybackSpeed = math.random(95, 105) / 100
        track.RollOffMinDistance = 200
        track.RollOffMaxDistance = 1000
        local v6 = arg1.IsSheltered()
        local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")

        for key, val in if v6 then dictionary_6 else dictionary_7 do
            EqualizerSoundEffect[key] = val
        end

        EqualizerSoundEffect.Parent = track
        track.Parent = Parent
        track:Play()
        track.Ended:Connect(function() -- line: 431
            -- upvalues: instance (ref), track (copy)

            if instance then
                instance:Destroy()
            end

            track:Destroy()
        end)

        while track.Parent and track.Playing and WeatherSession.IsActive(n4) do
            task.wait(0.25)

            if instance and vec1 and workspace.CurrentCamera then
                instance.WorldPosition = workspace.CurrentCamera.CFrame.Position + vec1 * 30
            end

            local v7 = arg1.IsSheltered()

            if v7 == v6 then
                continue
            end

            v6 = v7
            TweenService:Create(
                EqualizerSoundEffect,
                tweenInfo_1,
                if v7 then dictionary_6 else dictionary_7
            ):Play()
        end
    end

    local function thunder(t5: {[any]: any}, n12: number) -- line: 452
        -- upvalues: dictionary_4 (copy), WeatherSession (copy), n4 (copy), playThunder (copy)

        local product = dictionary_4[t5.Kind] * (n12 * 0.25 + 0.75)
        local choice = if t5.Kind == "Sheet" then nil else t5.Direction
        task.delay(t5.ThunderDelay, function() -- line: 455
            -- upvalues: WeatherSession (copy), n4 (copy), playThunder (copy), t5 (copy), product (copy), choice (copy)

            if WeatherSession.IsActive(n4) then
                playThunder(t5.ThunderId, product, choice)
            end
        end)

        if t5.Kind == "Close" then
            task.delay(t5.ThunderDelay + math.random(60, 110) / 100, function() -- line: 462
                -- upvalues: WeatherSession (copy), n4 (copy), playThunder (copy), t5 (copy), product (copy)

                if WeatherSession.IsActive(n4) then
                    playThunder(t5.RumbleId, product * 0.6, nil)
                end
            end)
        end
    end

    local function strike(t6: {[any]: any}, n13: number) -- line: 470
        -- upvalues: thunder (copy), dictionary_3 (copy), flash (copy), curveAt (copy), lookup (copy), t4 (copy), part (copy), Bolt_ParticleEmitter (copy), Glow_ParticleEmitter (copy), cloudVisibility (copy), epilepsyMode (copy)

        thunder(t6, n13)
        local v8 = dictionary_3[t6.Kind]

        if epilepsyMode() then
            flash(function(arg2) -- line: 475
                return (math.sin(math.clamp(arg2 / 1.6, 0, 1) * 3.141592653589793))
            end, 1.6, 0.45)

            return
        end

        if t6.Kind == "Sheet" then
            local Flicker = t6.Flicker
            flash(function(arg3) -- line: 483
                -- upvalues: curveAt (copy), Flicker (copy)

                return (curveAt(Flicker, arg3))
            end, Flicker[#Flicker][1], v8)

            return
        end

        local CurrentCamera = workspace.CurrentCamera
        local choice = if CurrentCamera then CurrentCamera.CFrame.Position else Vector3.new(0, 0, 0)
        local sum = choice + t6.Direction * t6.Reach
        local vec3 = Vector3.new(-t6.Direction.Z, 0, t6.Direction.X)
        local list = {}

        for key, val in t6.Puffs do
            local v9 = lookup[key]
            v9.Size = NumberSequence.new(val[3])
            v9.Lifetime = NumberRange.new(t6.Lifetime)
            v9.Brightness = if t6.Kind == "Close" then 7 else 5
            table.insert(
                list,
                CFrame.new(sum + vec3 * val[1] + Vector3.new(0, t6.Height + val[2], 0))
            )
        end

        local t7 = table.move(t4, 1, #t6.Puffs, 1, {})
        workspace:BulkMoveTo(t7, list, Enum.BulkMoveMode.FireCFrameChanged)

        for index = 1, #t6.Puffs do
            lookup[index]:Emit(1)
        end

        if t6.Kind == "Close" then
            local sum_1 = sum + t6.Direction * 14
            local sum = t6.Height + 6
            part.CFrame = CFrame.new(sum_1.X, choice.Y - 6 + sum / 2, sum_1.Z)
            Bolt_ParticleEmitter.Size = NumberSequence.new(sum)
            Bolt_ParticleEmitter.Rotation = NumberRange.new(t6.Tilt)
            Bolt_ParticleEmitter:Emit(1)
            Glow_ParticleEmitter.Size = NumberSequence.new(sum * 1.2)
            Glow_ParticleEmitter.Lifetime = NumberRange.new(t6.Lifetime + 0.3)
            Glow_ParticleEmitter.Transparency = NumberSequence.new(
                { NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 1) }
            )
            Glow_ParticleEmitter:Emit(1)
        end

        local Lifetime = t6.Lifetime
        flash(function(arg4) -- line: 526
            -- upvalues: cloudVisibility (copy), Lifetime (copy)

            return (cloudVisibility((math.clamp(arg4 / Lifetime, 0, 1))))
        end, Lifetime, v8)
    end

    task.spawn(function() -- line: 531
        -- upvalues: WeatherSession (copy), n4 (copy), addend (copy), arg1 (copy), rawStrike (copy), strike (copy), strikeIn (copy), stormAt (copy)

        local floorValue = math.floor(workspace:GetServerTimeNow() / 4)

        while WeatherSession.IsActive(n4) do
            local sum = stormAt(floorValue * 4)
            arg1.SetIntensity(sum)
            local v10 = strikeIn(floorValue)
            do
                local serverTimestamp = workspace:GetServerTimeNow()

                if v10 and serverTimestamp <= v10.At then
                    task.wait(v10.At - serverTimestamp)

                    if not WeatherSession.IsActive(n4) then
                        return
                    end

                    task.spawn(strike, v10, sum)
                end

                floorValue += 1
            end
            local difference = floorValue * 4 - workspace:GetServerTimeNow()

            if difference > 0 then
                task.wait(difference)
            end
        end
    end)
end

return t1
