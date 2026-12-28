-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local EffectHelpers = require(script.Parent.EffectHelpers)
local Settings = {
    ColorCorrectionName = "SLS",
    ColorCorrection = {
        Brightness = 0.04,
        Contrast = 0.2,
        Saturation = -0.55,
        TintColor = Color3.fromRGB(190, 255, 200)
    },
    ColorCorrectionTween = { Duration = 0.25, EasingStyle = Enum.EasingStyle.Quad },
    Atmosphere = { Density = 0.2 },
    AtmosphereTween = { Duration = 0.5, EasingStyle = Enum.EasingStyle.Linear }
}
local dictionary = { Settings = Settings }

function dictionary.apply(arg1, arg2) -- line: 29
    -- upvalues: EffectHelpers (copy), Settings (copy)

    EffectHelpers.playTween(arg2, arg1, Settings.ColorCorrectionTween, Settings.ColorCorrection)

    if Settings.Atmosphere then
        local Atmosphere = game:GetService("Lighting"):FindFirstChild("Atmosphere")

        if Atmosphere then
            EffectHelpers.playTween(arg2, Atmosphere, Settings.AtmosphereTween, Settings.Atmosphere)
        end
    end
end

return dictionary
