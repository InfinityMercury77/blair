-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local EffectHelpers = require(script.Parent.EffectHelpers)
local DepthOfFieldController = require(script.Parent.DepthOfFieldController)
local Settings = {
    ColorCorrectionName = "NV",
    ColorCorrection = {
        Brightness = 0.5,
        Contrast = 0.7,
        Saturation = -1,
        TintColor = Color3.fromRGB(183, 255, 213)
    },
    ColorCorrectionTween = { Duration = 3, EasingStyle = Enum.EasingStyle.Exponential },
    Atmosphere = { Density = 0.1 },
    AtmosphereTween = { Duration = 1, EasingStyle = Enum.EasingStyle.Linear },
    Lighting = {
        Ambient = Color3.fromRGB(50, 50, 50),
        OutdoorAmbient = Color3.fromRGB(10, 10, 10),
        ExposureCompensation = 1
    },
    LightingTween = { Duration = 1, EasingStyle = Enum.EasingStyle.Linear },
    Bloom = { Size = 30, Intensity = 1 },
    BloomTween = { Duration = 1, EasingStyle = Enum.EasingStyle.Linear },
    DepthOfField = {
        Name = "NightVisionDOF",
        FocusDistance = 15,
        InFocusRadius = 10,
        NearIntensity = 0,
        ActiveFarIntensity = 0.9,
        TweenDuration = 0.5,
        ReTogglePollInterval = 0.05
    }
}
local dictionary = { Settings = Settings }
local v1 = DepthOfFieldController.new(Settings.DepthOfField)

function dictionary.apply(arg1, arg2) -- line: 50
    -- upvalues: EffectHelpers (copy), Settings (copy)

    EffectHelpers.applyStandardCameraLook(arg2, arg1, Settings)
end

function dictionary.applyDepthOfField() -- line: 54
    -- upvalues: v1 (copy)

    v1.apply()
end

function dictionary.removeDepthOfField(arg3) -- line: 58
    -- upvalues: v1 (copy)

    v1.remove(arg3)
end

function dictionary.forceRemoveDepthOfField() -- line: 62
    -- upvalues: v1 (copy)

    v1.forceRemove()
end

return dictionary
