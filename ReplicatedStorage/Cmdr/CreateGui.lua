-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return function(instance: userdata) -- line: 1
    assert(instance, "Cannot create Cmdr console UI under a nil parent.")

    if instance:FindFirstChild("Cmdr") then
        return
    end

    local Cmdr_ScreenGui = Instance.new("ScreenGui")
    Cmdr_ScreenGui.DisplayOrder = 999999999
    Cmdr_ScreenGui.Name = "Cmdr"
    Cmdr_ScreenGui.ResetOnSpawn = false
    Cmdr_ScreenGui.AutoLocalize = false
    local Frame_ScrollingFrame = Instance.new("ScrollingFrame")
    Frame_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
    Frame_ScrollingFrame.BackgroundTransparency = 0.1
    Frame_ScrollingFrame.BorderSizePixel = 0
    Frame_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    Frame_ScrollingFrame.Name = "Frame"
    Frame_ScrollingFrame.Position = UDim2.new(0.025, 0, 0, 25)
    Frame_ScrollingFrame.ScrollBarThickness = 6
    Frame_ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    Frame_ScrollingFrame.Selectable = false
    Frame_ScrollingFrame.Size = UDim2.new(0.95, 0, 0, 0)
    Frame_ScrollingFrame.Visible = false
    Frame_ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Frame_ScrollingFrame.Active = true
    Frame_ScrollingFrame.Parent = Cmdr_ScreenGui
    local Autocomplete_ScrollingFrame = Instance.new("ScrollingFrame")
    Autocomplete_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
    Autocomplete_ScrollingFrame.BackgroundTransparency = 0.2
    Autocomplete_ScrollingFrame.BorderSizePixel = 0
    Autocomplete_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    Autocomplete_ScrollingFrame.Name = "Autocomplete"
    Autocomplete_ScrollingFrame.Position = UDim2.new(0, 167, 0, 75)
    Autocomplete_ScrollingFrame.ScrollBarThickness = 6
    Autocomplete_ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    Autocomplete_ScrollingFrame.Selectable = false
    Autocomplete_ScrollingFrame.Size = UDim2.new(0, 200, 0, 200)
    Autocomplete_ScrollingFrame.Visible = false
    Autocomplete_ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Autocomplete_ScrollingFrame.Parent = Cmdr_ScreenGui
    do
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = Frame_ScrollingFrame
    end
    do
        local Line_TextBox = Instance.new("TextBox")
        Line_TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Line_TextBox.BackgroundTransparency = 1
        Line_TextBox.Font = Enum.Font.Code
        Line_TextBox.Name = "Line"
        Line_TextBox.Size = UDim2.new(1, 0, 0, 20)
        Line_TextBox.AutomaticSize = Enum.AutomaticSize.Y
        Line_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        Line_TextBox.TextSize = 14
        Line_TextBox.TextXAlignment = Enum.TextXAlignment.Left
        Line_TextBox.TextEditable = false
        Line_TextBox.ClearTextOnFocus = false
        Line_TextBox.Parent = Frame_ScrollingFrame
    end
    do
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingBottom = UDim.new(0, 10)
        UIPadding.PaddingLeft = UDim.new(0, 10)
        UIPadding.PaddingRight = UDim.new(0, 10)
        UIPadding.PaddingTop = UDim.new(0, 10)
        UIPadding.Parent = Frame_ScrollingFrame
    end
    local Entry_Frame = Instance.new("Frame")
    Entry_Frame.BackgroundTransparency = 1
    Entry_Frame.LayoutOrder = 999999999
    Entry_Frame.Name = "Entry"
    Entry_Frame.Size = UDim2.new(1, 0, 0, 20)
    Entry_Frame.Parent = Frame_ScrollingFrame
    do
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Parent = Autocomplete_ScrollingFrame
    end
    local Title_Frame = Instance.new("Frame")
    Title_Frame.BackgroundColor3 = Color3.fromRGB(59, 59, 59)
    Title_Frame.BackgroundTransparency = 0.2
    Title_Frame.BorderSizePixel = 0
    Title_Frame.LayoutOrder = -2
    Title_Frame.Name = "Title"
    Title_Frame.Size = UDim2.new(1, 0, 0, 40)
    Title_Frame.Parent = Autocomplete_ScrollingFrame
    local Description_Frame = Instance.new("Frame")
    Description_Frame.BackgroundColor3 = Color3.fromRGB(59, 59, 59)
    Description_Frame.BackgroundTransparency = 0.2
    Description_Frame.BorderSizePixel = 0
    Description_Frame.LayoutOrder = -1
    Description_Frame.Name = "Description"
    Description_Frame.Size = UDim2.new(1, 0, 0, 20)
    Description_Frame.Parent = Autocomplete_ScrollingFrame
    local TextButton = Instance.new("TextButton")
    TextButton.BackgroundColor3 = Color3.fromRGB(59, 59, 59)
    TextButton.BackgroundTransparency = 0.5
    TextButton.BorderSizePixel = 0
    TextButton.Font = Enum.Font.Code
    TextButton.Size = UDim2.new(1, 0, 0, 30)
    TextButton.Text = ""
    TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextButton.TextSize = 14
    TextButton.TextXAlignment = Enum.TextXAlignment.Left
    TextButton.Parent = Autocomplete_ScrollingFrame
    do
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Padding = UDim.new(0, 7)
        UIListLayout.Parent = Entry_Frame
    end
    do
        local TextBox = Instance.new("TextBox")
        TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TextBox.BackgroundTransparency = 1
        TextBox.ClearTextOnFocus = false
        TextBox.Font = Enum.Font.Code
        TextBox.LayoutOrder = 999999999
        TextBox.Position = UDim2.new(0, 140, 0, 0)
        TextBox.Size = UDim2.new(1, 0, 0, 20)
        TextBox.Text = "x"
        TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextBox.TextSize = 14
        TextBox.TextXAlignment = Enum.TextXAlignment.Left
        TextBox.Selectable = false
        TextBox.Parent = Entry_Frame
    end
    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.BackgroundTransparency = 1
    TextLabel.Font = Enum.Font.Code
    TextLabel.Size = UDim2.new(0, 0, 0, 20)
    TextLabel.AutomaticSize = Enum.AutomaticSize.X
    TextLabel.Text = ""
    TextLabel.TextColor3 = Color3.fromRGB(255, 223, 93)
    TextLabel.TextSize = 14
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = Entry_Frame
    local Field_TextLabel = Instance.new("TextLabel")
    Field_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Field_TextLabel.BackgroundTransparency = 1
    Field_TextLabel.Font = Enum.Font.SourceSansBold
    Field_TextLabel.Name = "Field"
    Field_TextLabel.Size = UDim2.new(0, 37, 1, 0)
    Field_TextLabel.Text = "from"
    Field_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    Field_TextLabel.TextSize = 20
    Field_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    Field_TextLabel.Parent = Title_Frame
    do
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingLeft = UDim.new(0, 10)
        UIPadding.Parent = Title_Frame
    end
    do
        local Label_TextLabel = Instance.new("TextLabel")
        Label_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Label_TextLabel.BackgroundTransparency = 1
        Label_TextLabel.Font = Enum.Font.SourceSans
        Label_TextLabel.Name = "Label"
        Label_TextLabel.Size = UDim2.new(1, 0, 1, 0)
        Label_TextLabel.Text = "The players to teleport. The players to teleport. The players to teleport. The players to teleport. "
        Label_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        Label_TextLabel.TextSize = 16
        Label_TextLabel.TextWrapped = true
        Label_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        Label_TextLabel.TextYAlignment = Enum.TextYAlignment.Top
        Label_TextLabel.Parent = Description_Frame
    end
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingBottom = UDim.new(0, 10)
    UIPadding.PaddingLeft = UDim.new(0, 10)
    UIPadding.PaddingRight = UDim.new(0, 10)
    UIPadding.Parent = Description_Frame
    do
        local Typed_TextLabel = Instance.new("TextLabel")
        Typed_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Typed_TextLabel.BackgroundTransparency = 1
        Typed_TextLabel.Font = Enum.Font.Code
        Typed_TextLabel.Name = "Typed"
        Typed_TextLabel.Size = UDim2.new(1, 0, 1, 0)
        Typed_TextLabel.Text = "Lab"
        Typed_TextLabel.TextColor3 = Color3.fromRGB(131, 222, 255)
        Typed_TextLabel.TextSize = 14
        Typed_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        Typed_TextLabel.Parent = TextButton
    end
    do
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingLeft = UDim.new(0, 10)
        UIPadding.Parent = TextButton
    end
    local Suggest_TextLabel = Instance.new("TextLabel")
    Suggest_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Suggest_TextLabel.BackgroundTransparency = 1
    Suggest_TextLabel.Font = Enum.Font.Code
    Suggest_TextLabel.Name = "Suggest"
    Suggest_TextLabel.Size = UDim2.new(1, 0, 1, 0)
    Suggest_TextLabel.Text = "   el"
    Suggest_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    Suggest_TextLabel.TextSize = 14
    Suggest_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    Suggest_TextLabel.Parent = TextButton
    local Type_TextLabel = Instance.new("TextLabel")
    Type_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Type_TextLabel.BackgroundTransparency = 1
    Type_TextLabel.BorderColor3 = Color3.fromRGB(255, 153, 153)
    Type_TextLabel.Font = Enum.Font.SourceSans
    Type_TextLabel.Name = "Type"
    Type_TextLabel.Position = UDim2.new(1, 0, 0, 0)
    Type_TextLabel.Size = UDim2.new(0, 0, 1, 0)
    Type_TextLabel.Text = ": Players"
    Type_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    Type_TextLabel.TextSize = 15
    Type_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    Type_TextLabel.Parent = Field_TextLabel
    Cmdr_ScreenGui.Parent = instance

    return Cmdr_ScreenGui
end
