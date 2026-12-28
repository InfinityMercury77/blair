-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Parent = script.Parent
game:GetService("RunService").RenderStepped:Connect(function() -- line: 4
    -- upvalues: Parent (copy)

    Parent.Position = UDim2.new(0.5, math.random(-250, 250), 0.5, math.random(-250, 250))
end)
