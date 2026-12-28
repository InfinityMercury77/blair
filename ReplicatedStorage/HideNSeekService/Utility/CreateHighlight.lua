-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return function(
    Parent: userdata,
    Name: string,
    OutlineColor: Color3,
    FillColor: Color3,
    OutlineTransparency: number,
    FillTransparency: number,
    DepthMode
) -- line: 1
    local Highlight = Instance.new("Highlight")
    Highlight:AddTag("HideNSeekInstance")
    Highlight.Name = Name
    Highlight.OutlineColor = OutlineColor
    Highlight.OutlineTransparency = OutlineTransparency
    Highlight.FillColor = FillColor
    Highlight.FillTransparency = FillTransparency
    Highlight.DepthMode = DepthMode
    Highlight.Parent = Parent

    return Highlight
end
