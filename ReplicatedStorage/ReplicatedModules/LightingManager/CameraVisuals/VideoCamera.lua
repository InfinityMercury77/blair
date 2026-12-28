-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local EffectHelpers = require(script.Parent.EffectHelpers)
local Settings = {
    ColorCorrectionName = "VideoCamera",
    ColorCorrection = {
        Brightness = 0.12,
        Contrast = 0.35,
        Saturation = -0.9,
        TintColor = Color3.fromRGB(114, 247, 111)
    },
    ColorCorrectionTween = { Duration = 3, EasingStyle = Enum.EasingStyle.Exponential },
    Atmosphere = { Density = 0.1 },
    AtmosphereTween = { Duration = 1, EasingStyle = Enum.EasingStyle.Linear },
    Lighting = {
        Ambient = Color3.fromRGB(115, 115, 115),
        OutdoorAmbient = Color3.fromRGB(10, 10, 10),
        ExposureCompensation = 0.5
    },
    LightingTween = { Duration = 1, EasingStyle = Enum.EasingStyle.Linear },
    Bloom = { Size = 16, Intensity = 0.6 },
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

function dictionary.apply(arg1, arg2) -- line: 49
    -- upvalues: EffectHelpers (copy), Settings (copy)

    EffectHelpers.applyStandardCameraLook(arg2, arg1, Settings)
end

return dictionary
