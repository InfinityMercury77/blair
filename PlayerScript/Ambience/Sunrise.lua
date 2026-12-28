-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Lighting = game:GetService("Lighting")
local _ = _G.Settings.Graphics
local Map = workspace:WaitForChild("Map")
Map:WaitForChild("Van")
Map:WaitForChild("Environment")
local Atmosphere = Lighting:WaitForChild("Atmosphere")
local Clouds = workspace.Terrain:WaitForChild("Clouds")
local alternative = _G.Seed or 0
Random.new(alternative)
Lighting.Ambient = Color3.fromRGB(0, 0, 0)
Lighting.Brightness = 0.56
Lighting.ClockTime = 6.167
Lighting.ColorShift_Bottom = Color3.fromRGB(0, 0, 0)
Lighting.ColorShift_Top = Color3.fromRGB(0, 0, 0)
Lighting.EnvironmentDiffuseScale = 0.214
Lighting.EnvironmentSpecularScale = 0.449
Lighting.ExposureCompensation = 0
Lighting.FogColor = Color3.fromRGB(0, 0, 0)
Lighting.FogEnd = 2000
Lighting.FogStart = 0
Lighting.GeographicLatitude = 16.08
Lighting.GlobalShadows = true
Lighting.OutdoorAmbient = Color3.fromRGB(39, 56, 61)
Lighting.ShadowSoftness = 0
Lighting.TimeOfDay = "06:10:00"
Atmosphere.Color = Color3.fromRGB(119, 157, 199)
Atmosphere.Decay = Color3.fromRGB(36, 31, 92)
Atmosphere.Density = 0.402
Atmosphere.Glare = 0
Atmosphere.Haze = 0
Atmosphere.Offset = 0
Lighting.Sky.CelestialBodiesShown = true
Lighting.Sky.MoonAngularSize = 1.5
Lighting.Sky.MoonTextureId = "rbxassetid://1345054856"
Lighting.Sky.SkyboxBk = "http://www.roblox.com/asset/?id=376350206"
Lighting.Sky.SkyboxDn = "http://www.roblox.com/asset/?id=376350406"
Lighting.Sky.SkyboxFt = "http://www.roblox.com/asset/?id=376350311"
Lighting.Sky.SkyboxLf = "http://www.roblox.com/asset/?id=376350255"
Lighting.Sky.SkyboxRt = "http://www.roblox.com/asset/?id=376350184"
Lighting.Sky.SkyboxUp = "http://www.roblox.com/asset/?id=376350362"
Lighting.Sky.StarCount = 500
Lighting.Sky.SunAngularSize = 11
Lighting.Sky.SunTextureId = "rbxassetid://1345009717"

for _, child in ipairs(Lighting:GetChildren()) do
    if child:IsA("PostEffect") then
        child:Destroy()
    end
end

if Clouds then
    Clouds.Density = 0.1
    Clouds.Cover = 0.66
end

do
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
    ColorCorrectionEffect.Brightness = 0.01
    ColorCorrectionEffect.Contrast = -0.1
    ColorCorrectionEffect.Saturation = 0.1
    ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 239, 228)
    ColorCorrectionEffect.Enabled = true
    ColorCorrectionEffect.Parent = Lighting
end
do
    local BloomEffect = Instance.new("BloomEffect")
    BloomEffect.Intensity = 0.1
    BloomEffect.Size = 24
    BloomEffect.Threshold = 2
    BloomEffect.Enabled = true
    BloomEffect.Parent = Lighting
end
do
    local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect")
    DepthOfFieldEffect.FarIntensity = 0
    DepthOfFieldEffect.FocusDistance = 50
    DepthOfFieldEffect.InFocusRadius = 30
    DepthOfFieldEffect.NearIntensity = 0
    DepthOfFieldEffect.Enabled = true
    DepthOfFieldEffect.Parent = Lighting
end
local SunRaysEffect = Instance.new("SunRaysEffect")
SunRaysEffect.Intensity = 0
SunRaysEffect.Spread = 0
SunRaysEffect.Enabled = true
SunRaysEffect.Parent = Lighting

return 1
