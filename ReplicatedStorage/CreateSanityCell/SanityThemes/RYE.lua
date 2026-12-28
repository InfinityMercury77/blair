-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return function(instance: userdata) -- line: 1
    local UsernameLabel = instance:FindFirstChild("UsernameLabel", true)
    local BarFill = instance:FindFirstChild("SanityBar", true):FindFirstChild("BarFill", true)
    UsernameLabel.TextColor3 = Color3.fromRGB(255, 157, 0)
    UsernameLabel.Font = Enum.Font.Antique
    instance.BackgroundColor3 = Color3.fromRGB(43, 66, 61)
    BarFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Color = ColorSequence.new(
        {
            ColorSequenceKeypoint.new(0, Color3.fromRGB(111, 65, 35)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 179, 49))
        }
    )
    UIGradient.Parent = BarFill
end
