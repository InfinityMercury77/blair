-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return function(instance: userdata) -- line: 1
    local UsernameLabel = instance:FindFirstChild("UsernameLabel", true)
    local BarFill = instance:FindFirstChild("SanityBar", true):FindFirstChild("BarFill", true)
    UsernameLabel.TextColor3 = Color3.fromRGB(46, 255, 63)
    UsernameLabel.Font = Enum.Font.Sarpanch
    instance.BackgroundColor3 = Color3.fromRGB(65, 100, 92)
    BarFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Color = ColorSequence.new(
        {
            ColorSequenceKeypoint.new(0, Color3.fromRGB(85, 170, 127)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 60, 44))
        }
    )
    UIGradient.Parent = BarFill
end
