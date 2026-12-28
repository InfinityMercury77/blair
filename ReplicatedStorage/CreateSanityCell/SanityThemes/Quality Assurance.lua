-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return function(instance: userdata) -- line: 1
    local UsernameLabel = instance:FindFirstChild("UsernameLabel", true)
    local BarFill = instance:FindFirstChild("SanityBar", true):FindFirstChild("BarFill", true)
    UsernameLabel.TextColor3 = Color3.fromRGB(143, 115, 255)
    UsernameLabel.Font = Enum.Font.SpecialElite
    instance.BackgroundColor3 = Color3.fromRGB(48, 38, 85)
    BarFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Color = ColorSequence.new(
        {
            ColorSequenceKeypoint.new(0, Color3.fromRGB(179, 160, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(61, 50, 110))
        }
    )
    UIGradient.Parent = BarFill
end
