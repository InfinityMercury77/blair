-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return function(instance: userdata) -- line: 1
    local UsernameLabel = instance:FindFirstChild("UsernameLabel", true)
    local KitLabel = instance:FindFirstChild("KitLabel", true)
    local BarFill = instance:FindFirstChild("SanityBar", true):FindFirstChild("BarFill", true)
    UsernameLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
    UsernameLabel.FontFace = Font.fromName(Enum.Font.Sarpanch.Name, Enum.FontWeight.Bold)

    local function FormatKitLabel() -- line: 13
        -- upvalues: KitLabel (copy)

        KitLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
        KitLabel.Font = Enum.Font.Sarpanch
    end

    FormatKitLabel()
    KitLabel.Changed:Connect(FormatKitLabel)
    instance.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    BarFill.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Color = ColorSequence.new(
        {
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 125, 74)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 203, 119))
        }
    )
    UIGradient.Parent = instance
end
