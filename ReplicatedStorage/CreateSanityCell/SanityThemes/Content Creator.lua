-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return function(instance: userdata) -- line: 1
    local UsernameLabel = instance:FindFirstChild("UsernameLabel", true)
    local BarFill = instance:FindFirstChild("SanityBar", true):FindFirstChild("BarFill", true)
    UsernameLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
    BarFill.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
end
