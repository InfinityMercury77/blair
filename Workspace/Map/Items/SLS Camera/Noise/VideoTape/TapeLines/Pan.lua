-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Parent = script.Parent
game:GetService("RunService").RenderStepped:Connect(function() -- line: 3
    -- upvalues: Parent (copy)

    local remainder = tick() * 80 % 250
    Parent.Position = UDim2.new(Parent.Position.X.Scale, 0, Parent.Position.Y.Scale, remainder)
end)
