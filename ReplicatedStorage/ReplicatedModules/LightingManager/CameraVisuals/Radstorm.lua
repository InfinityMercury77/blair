-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Settings = {
    ColorCorrectionName = "Radstorm",
    BlurName = "RadstormBlur",
    MaxBrightness = -0.15,
    MaxContrast = 0.25,
    MaxSaturation = -0.2,
    MaxTintIntensity = 0.3,
    MaxBlurSize = 12,
    GreenTint = Color3.fromRGB(193, 190, 66),
    ApplyTween = {
        Duration = 0.5,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDirection = Enum.EasingDirection.Out
    },
    RemoveTween = {
        Duration = 0.5,
        EasingStyle = Enum.EasingStyle.Quad,
        EasingDirection = Enum.EasingDirection.Out
    },
    NeutralTintColor = Color3.fromRGB(255, 255, 255)
}
local dictionary = { Settings = Settings }
local v1
local v2
local t1 = {}

local function tweenInfo(arg1) -- line: 44
    return TweenInfo.new(
        arg1.Duration,
        arg1.EasingStyle or Enum.EasingStyle.Linear,
        arg1.EasingDirection or Enum.EasingDirection.Out
    )
end

local function cancelRadstormTweens() -- line: 52
    -- upvalues: t1 (ref)

    for _, val in pairs(t1) do
        if val then
            val:Cancel()
        end
    end

    t1 = {}
end

function dictionary.apply(n1: number) -- line: 61
    -- upvalues: v1 (ref), Lighting (copy), Settings (copy), v2 (ref), cancelRadstormTweens (copy), TweenService (copy), t1 (ref), tweenInfo (copy)

    local clampedValue = math.clamp(n1, 0, 1)

    if not v1 or not v1.Parent then
        v1 = Instance.new("ColorCorrectionEffect")
        v1.Parent = Lighting
        v1.Enabled = true
        v1.Name = Settings.ColorCorrectionName
        v1.Brightness = 0
        v1.Contrast = 0
        v1.Saturation = 0
        v1.TintColor = Settings.NeutralTintColor
    end

    if not v2 then
        v2 = Instance.new("BlurEffect")
        v2.Parent = Lighting
        v2.Enabled = true
        v2.Name = Settings.BlurName
        v2.Size = 0
    end

    cancelRadstormTweens()
    local product = clampedValue * Settings.MaxTintIntensity
    local GreenTint = Settings.GreenTint
    local color = Color3.new(
        1 + (GreenTint.R - 1) * product,
        1 + (GreenTint.G - 1) * product,
        1 + (GreenTint.B - 1) * product
    )
    local track = TweenService:Create(
        v1,
        tweenInfo(Settings.ApplyTween),
        {
            Brightness = clampedValue * Settings.MaxBrightness,
            Contrast = clampedValue * Settings.MaxContrast,
            Saturation = clampedValue * Settings.MaxSaturation,
            TintColor = color
        }
    )
    table.insert(t1, track)
    track:Play()
    local track = TweenService:Create(
        v2,
        tweenInfo(Settings.ApplyTween),
        { Size = clampedValue * Settings.MaxBlurSize }
    )
    table.insert(t1, track)
    track:Play()
end

function dictionary.remove() -- line: 115
    -- upvalues: cancelRadstormTweens (copy), v1 (ref), TweenService (copy), Settings (copy), Debris (copy), v2 (ref), tweenInfo (copy)

    cancelRadstormTweens()

    if v1 and v1.Parent then
        TweenService:Create(
            v1,
            tweenInfo(Settings.RemoveTween),
            { Brightness = 0, Contrast = 0, Saturation = 0, TintColor = Settings.NeutralTintColor }
        ):Play()
        Debris:AddItem(v1, Settings.RemoveTween.Duration)
        v1 = nil
    end

    if v2 and v2.Parent then
        TweenService:Create(v2, tweenInfo(Settings.RemoveTween), { Size = 0 }):Play()
        Debris:AddItem(v2, Settings.RemoveTween.Duration)
        v2 = nil
    end
end

function dictionary.cleanupBlurImmediate() -- line: 146
    -- upvalues: v2 (ref), TweenService (copy), Debris (copy)

    if v2 and v2.Parent then
        TweenService:Create(v2, TweenInfo.new(0.25, Enum.EasingStyle.Linear), { Size = 0 }):Play()
        Debris:AddItem(v2, 0.25)
        v2 = nil
    end
end

return dictionary
