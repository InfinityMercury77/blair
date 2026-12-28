-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
game:GetService("Players")
require(script.Parent.ScreenBlur)
local ScreenFade = require(script.Parent.ScreenFade)
local NightVision = require(script.CameraVisuals.NightVision)
local SLSCamera = require(script.CameraVisuals.SLSCamera)
local VideoCamera = require(script.CameraVisuals.VideoCamera)
local Radstorm = require(script.CameraVisuals.Radstorm)
local dictionary = { NightVision = NightVision, SLSCamera = SLSCamera, VideoCamera = VideoCamera }
local t2 = {}
local v1
local tbl = {}
local v2 = false

local function getWorldColorCorrection() -- line: 27
    -- upvalues: Lighting (copy)

    return Lighting:FindFirstChild("ColorCorrection")
end

local function saveOriginalSettings() -- line: 31
    -- upvalues: v2 (ref), t2 (ref), Lighting (copy)

    if not v2 then
        t2 = {
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            ExposureCompensation = Lighting.ExposureCompensation,
            AtmosphereDensity = Lighting.Atmosphere.Density,
            BloomSize = Lighting.Bloom.Size,
            BloomIntensity = Lighting.Bloom.Intensity
        }
        v2 = true
    end
end

local function cleanupColorCorrection() -- line: 45
    -- upvalues: v1 (ref), TweenService (copy), Debris (copy)

    if v1 and v1.Parent then
        TweenService:Create(
            v1,
            TweenInfo.new(0.25, Enum.EasingStyle.Linear),
            {
                Brightness = 0,
                Contrast = 0,
                Saturation = 0,
                TintColor = Color3.fromRGB(255, 255, 255)
            }
        ):Play()
        Debris:AddItem(v1, 0.25)
        v1 = nil
    end
end

local function cancelAllTweens() -- line: 58
    -- upvalues: tbl (ref)

    for _, val in pairs(tbl) do
        val:Cancel()
    end

    tbl = {}
end

function t1.applyEffect(s1: string, u1: userdata?) -- line: 65
    -- upvalues: dictionary (copy), cancelAllTweens (copy), saveOriginalSettings (copy), cleanupColorCorrection (copy), v1 (ref), Lighting (copy), tbl (ref)

    local _ = u1 or {}
    local v3 = dictionary[s1]

    if not v3 then
        return nil
    end

    cancelAllTweens()
    saveOriginalSettings()
    cleanupColorCorrection()
    v1 = Instance.new("ColorCorrectionEffect")
    v1.Parent = Lighting
    v1.Enabled = true
    v1.Name = v3.Settings.ColorCorrectionName
    v3.apply(v1, tbl)

    return v1
end

function t1.removeEffect() -- line: 86
    -- upvalues: cancelAllTweens (copy), cleanupColorCorrection (copy), Radstorm (copy), Lighting (copy), t2 (ref), v2 (ref)

    cancelAllTweens()
    cleanupColorCorrection()
    Radstorm.cleanupBlurImmediate()
    Lighting.Ambient = t2.Ambient
    Lighting.OutdoorAmbient = t2.OutdoorAmbient
    Lighting.ExposureCompensation = t2.ExposureCompensation

    if Lighting:FindFirstChild("Atmosphere") then
        Lighting.Atmosphere.Density = t2.AtmosphereDensity
    end

    Lighting.Bloom.Size = t2.BloomSize
    Lighting.Bloom.Intensity = t2.BloomIntensity
    v2 = false
end

function t1.applyRadstormEffect(n1: number) -- line: 103
    -- upvalues: Radstorm (copy)

    Radstorm.apply(n1)
end

function t1.removeRadstormEffect() -- line: 107
    -- upvalues: Radstorm (copy)

    Radstorm.remove()
end

function t1.getActiveEffect() -- line: 111
    -- upvalues: v1 (ref)

    return v1
end

function t1.tweenEffect(u2: userdata, n2: number, arg1, arg2) -- line: 115
    -- upvalues: v1 (ref), TweenService (copy)

    if not v1 then
        return
    end

    local tweenInfo = TweenInfo.new(
        n2,
        arg1 or Enum.EasingStyle.Linear,
        arg2 or Enum.EasingDirection.Out
    )

    return TweenService:Create(v1, tweenInfo, u2)
end

function t1.applyNightVisionDepthOfField() -- line: 129
    -- upvalues: NightVision (copy)

    NightVision.applyDepthOfField()
end

function t1.removeNightVisionDepthOfField(arg3) -- line: 133
    -- upvalues: NightVision (copy)

    NightVision.removeDepthOfField(arg3)
end

function t1.forceRemoveNightVisionDepthOfField() -- line: 137
    -- upvalues: NightVision (copy)

    NightVision.forceRemoveDepthOfField()
end

function t1.applyVideoCameraDepthOfField() -- line: 141
    -- upvalues: VideoCamera (copy)

    VideoCamera.applyDepthOfField()
end

function t1.removeVideoCameraDepthOfField(arg4) -- line: 145
    -- upvalues: VideoCamera (copy)

    VideoCamera.removeDepthOfField(arg4)
end

function t1.forceRemoveVideoCameraDepthOfField() -- line: 149
    -- upvalues: VideoCamera (copy)

    VideoCamera.forceRemoveDepthOfField()
end

local dictionary = {
    Atmosphere = {
        Density = 0.36,
        Color = Color3.fromRGB(96, 86, 128),
        Decay = Color3.fromRGB(34, 26, 52),
        Glare = 0,
        Haze = 0.85
    },
    ColorCorrection = {
        Brightness = 0.02,
        Contrast = 0.22,
        Saturation = -0.72,
        TintColor = Color3.fromRGB(214, 206, 238)
    },
    Lighting = {
        Ambient = Color3.fromRGB(86, 80, 112),
        OutdoorAmbient = Color3.fromRGB(70, 66, 92)
    },
    Bloom = { Intensity = 0.8, Size = 32, Threshold = 1.1 }
}
local dictionary_1

local function setOrTween(u3: userdata, arg5, n3: number) -- line: 186
    -- upvalues: TweenService (copy)

    if n3 > 0 then
        TweenService:Create(
            u3,
            TweenInfo.new(n3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
            arg5
        ):Play()
    else
        for key, val in arg5 do
            u3[key] = val
        end
    end
end

function t1.applyAfterlifeWorldLighting(TintColor: Color3?, t3: {[any]: any}?) -- line: 198
    -- upvalues: Lighting (copy), dictionary_1 (ref), setOrTween (copy), dictionary (copy), getWorldColorCorrection (copy)

    local alternative = t3 and t3.duration or 0
    local v4 = getWorldColorCorrection()
    local BloomEffect = Lighting:FindFirstChildOfClass("BloomEffect")

    if not dictionary_1 then
        local ColorCorrection = v4 and {
            Brightness = v4.Brightness,
            Contrast = v4.Contrast,
            Saturation = v4.Saturation,
            TintColor = v4.TintColor
        }
        local Bloom = BloomEffect and {
            Intensity = BloomEffect.Intensity,
            Size = BloomEffect.Size,
            Threshold = BloomEffect.Threshold
        }
        dictionary_1 = { ColorCorrection = ColorCorrection, Bloom = Bloom }
    end

    local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

    if Atmosphere then
        setOrTween(Atmosphere, dictionary.Atmosphere, alternative)
    end

    if v4 then
        v4.Enabled = true
        local copy = table.clone(dictionary.ColorCorrection)

        if TintColor then
            copy.TintColor = TintColor
        end

        setOrTween(v4, copy, alternative)
    end

    if BloomEffect then
        setOrTween(BloomEffect, dictionary.Bloom, alternative)
    end

    setOrTween(Lighting, dictionary.Lighting, alternative)
end

function t1.restoreLivingWorldLighting() -- line: 240
    -- upvalues: Lighting (copy), dictionary_1 (ref), getWorldColorCorrection (copy)

    Lighting.Ambient = Color3.fromRGB(20, 20, 20)
    Lighting.OutdoorAmbient = Color3.fromRGB(20, 20, 20)
    local v5 = dictionary_1
    dictionary_1 = nil
    do
        local lookup = getWorldColorCorrection()

        if lookup then
            if v5 and v5.ColorCorrection then
                for key, val in v5.ColorCorrection do
                    lookup[key] = val
                end
            else
                lookup.Brightness = 0
                lookup.Contrast = 0
                lookup.Saturation = 0
                lookup.TintColor = Color3.fromRGB(255, 255, 255)
            end
        end
    end
    do
        local BloomEffect = Lighting:FindFirstChildOfClass("BloomEffect")

        if BloomEffect and v5 and v5.Bloom then
            for key, val in v5.Bloom do
                BloomEffect[key] = val
            end
        end
    end
    local Atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

    if Atmosphere then
        Atmosphere.Density = 0.35
        Atmosphere.Color = Color3.fromRGB(199, 170, 107)
        Atmosphere.Decay = Color3.fromRGB(92, 60, 13)
        Atmosphere.Glare = 0
        Atmosphere.Haze = 0
    end
end

function t1.tweenScreenToBlack(arg6) -- line: 274
    -- upvalues: ScreenFade (copy)

    ScreenFade.tweenToBlack(arg6)
end

function t1.tweenScreenFromBlack(arg7) -- line: 278
    -- upvalues: ScreenFade (copy)

    ScreenFade.tweenFromBlack(arg7)
end

function t1.clearScreenBlackImmediate(arg8) -- line: 282
    -- upvalues: ScreenFade (copy)

    ScreenFade.clearImmediate(arg8)
end

return t1
