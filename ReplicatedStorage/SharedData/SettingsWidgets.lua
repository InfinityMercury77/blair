-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local SettingsDefinitions = require(script.Parent.SettingsDefinitions)

local function rgb(s1: string) -- line: 29
    return Color3.fromHex(s1)
end

local Palette = {
    Card = rgb("#1b1a15"),
    Raised = rgb("#23221c"),
    Plate = rgb("#0e0e0b"),
    Line = rgb("#3b392f"),
    Bone = rgb("#e6e1c7"),
    BoneDim = rgb("#b5af97"),
    Panel = rgb("#15150f"),
    TabIdle = rgb("#2e2d28"),
    TrackOff = rgb("#3a3830"),
    TrackOn = rgb("#2e7d44"),
    Knob = rgb("#f4f1e4")
}
local dictionary = {
    Paper = rgb("#ddd2b0"),
    PaperLight = rgb("#f1e8cf"),
    PaperDeep = rgb("#c9b98f"),
    Ink = rgb("#2a2318"),
    InkDim = rgb("#5a4d38"),
    Stamp = rgb("#8b2a1e")
}
local font = Font.fromName("Balthazar", Enum.FontWeight.Bold)
local font_1 = Font.fromEnum(Enum.Font.SpecialElite)
local tweenInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tweenInfo_1 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tweenInfo_2 = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local function new(s2: string, t1: {[any]: any}) -- line: 73
    local lookup = Instance.new(s2)
    lookup:SetAttribute("tenFtNoResize", true)
    local Parent = t1.Parent
    t1.Parent = nil

    for key, val in t1 do
        lookup[key] = val
    end

    if Parent then
        lookup.Parent = Parent
    end

    return lookup
end

local fn = new

local function corner(Parent: userdata, CornerRadius: UDim) -- line: 88
    -- upvalues: fn (copy)

    fn("UICorner", { CornerRadius = CornerRadius, Parent = Parent })
end

local function stroke(Parent: userdata, Color: Color3, Transparency: number) -- line: 92
    -- upvalues: fn (copy)

    return (fn(
        "UIStroke",
        {
            Color = Color,
            Thickness = 1,
            Transparency = Transparency,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = Parent
        }
    ))
end

local function label(t2: {[any]: any}) -- line: 102
    -- upvalues: fn (copy)

    t2.BackgroundTransparency = 1
    t2.TextXAlignment = t2.TextXAlignment or Enum.TextXAlignment.Left

    return (fn("TextLabel", t2))
end

local function clickable(Name: string, Size: UDim2, Parent: userdata) -- line: 109
    -- upvalues: fn (copy)

    local Parent_1 = fn(
        "Frame",
        { Name = Name, Size = Size, BackgroundTransparency = 1, Parent = Parent }
    )

    return
        Parent_1,
        (fn(
            "TextButton",
            {
                Name = "ClickDetector",
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 5,
                Parent = Parent_1
            }
        ))
end

local instance = {}
instance.__index = instance
local t3 = {}
t3.Palette = Palette

function instance._bindClick(self: {[any]: any}, u1: userdata, f1: (...any) -> ...any) -- line: 145
    if self._options.MakeButton then
        self._options.MakeButton(u1, f1)
    else
        table.insert(self._connections, u1.ClickDetector.Activated:Connect(f1))
    end
end

function instance._commit(self: {[any]: any}, s3: string, arg1) -- line: 153
    if self.Values[s3] == arg1 then
        return
    end

    self.Values[s3] = arg1
    self:_refreshVisibility()
    self._options.OnChanged(s3, arg1)
end

function instance._buildSwitch(self: {[any]: any}, u2: userdata, arg2) -- line: 164
    -- upvalues: clickable (copy), dictionary (copy), font_1 (copy), TweenService (copy), tweenInfo (copy), label (copy), corner (copy), fn (copy)

    local Parent, _ = clickable("Switch", UDim2.fromOffset(64, 30), u2.Control)
    local Parent_1 = fn(
        "Frame",
        {
            Name = "Track",
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = dictionary.PaperDeep,
            BorderSizePixel = 0,
            Parent = Parent
        }
    )
    corner(Parent_1, (UDim.new(0, 3)))
    local v1 = fn(
        "UIStroke",
        {
            Color = dictionary.Ink,
            Thickness = 1,
            Transparency = 0.35,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = Parent_1
        }
    )
    local part = label(
        {
            Name = "State",
            Size = UDim2.new(1, -34, 1, 0),
            Text = "OFF",
            FontFace = font_1,
            TextSize = 14,
            TextColor3 = dictionary.Ink,
            TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = 2,
            Parent = Parent_1
        }
    )
    local part_1 = fn(
        "Frame",
        {
            Name = "Knob",
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.fromOffset(24, 24),
            BackgroundColor3 = dictionary.Ink,
            BorderSizePixel = 0,
            ZIndex = 3,
            Parent = Parent_1
        }
    )
    corner(part_1, (UDim.new(0, 2)))
    local v2 = fn(
        "UIStroke",
        { Color = dictionary.Ink, Transparency = 0.3, Thickness = 1, Parent = part_1 }
    )

    local function Render(arg3, b1: boolean?) -- line: 199
        -- upvalues: dictionary (copy), part (copy), v1 (copy), part_1 (copy), v2 (copy), Parent_1 (copy), TweenService (copy), tweenInfo (copy)

        local matches = arg3 == true
        local dictionary_1 = {
            Knob = { Position = UDim2.new(0, if matches then 37 else 3, 0.5, 0) },
            Track = {
                BackgroundColor3 = if matches then dictionary.Stamp else dictionary.PaperDeep
            }
        }
        part.Text = if matches then "ON" else "OFF"
        part.TextColor3 = if matches then dictionary.PaperLight else dictionary.Ink
        part.Position = UDim2.fromOffset(if matches then 6 else 28, 0)
        v1.Color = if matches then dictionary.Stamp else dictionary.Ink
        part_1.BackgroundColor3 = if matches then dictionary.PaperLight else dictionary.Ink
        v2.Color = if matches then dictionary.Stamp else dictionary.Ink

        if b1 then
            part_1.Position = dictionary_1.Knob.Position
            Parent_1.BackgroundColor3 = dictionary_1.Track.BackgroundColor3
        else
            TweenService:Create(part_1, tweenInfo, dictionary_1.Knob):Play()
            TweenService:Create(Parent_1, tweenInfo, dictionary_1.Track):Play()
        end
    end

    self:_bindClick(Parent, function() -- line: 220
        -- upvalues: self (copy), arg2 (copy), Render (copy)

        local negated = not (self.Values[arg2.ID] == true)
        Render(negated)
        self:_commit(arg2.ID, negated)
    end)

    return Render
end

function instance._buildSegments(self: {[any]: any}, u3: userdata, arg4) -- line: 229
    -- upvalues: dictionary (copy), clickable (copy), font_1 (copy), TweenService (copy), tweenInfo_1 (copy), dictionary (copy), label (copy), corner (copy), fn (copy)

    local Parent = fn(
        "Frame",
        {
            Name = "Segments",
            Size = UDim2.fromOffset(0, 32),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = dictionary.PaperLight,
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            Parent = u3.Control
        }
    )
    corner(Parent, (UDim.new(0, 4)))
    fn(
        "UIStroke",
        {
            Color = dictionary.Ink,
            Thickness = 1,
            Transparency = 0.45,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = Parent
        }
    )
    local lookup = {
        PaddingLeft = UDim.new(0, 3),
        PaddingRight = UDim.new(0, 3),
        PaddingTop = UDim.new(0, 3),
        PaddingBottom = UDim.new(0, 3),
        Parent = Parent
    }
    fn("UIPadding", lookup)
    lookup = {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 2),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = Parent
    }
    fn("UIListLayout", lookup)
    lookup = {}

    for key, val in arg4.Options or {} do
        local Parent_1, _ = clickable(val, UDim2.fromScale(0, 1), Parent)
        Parent_1.AutomaticSize = Enum.AutomaticSize.X
        Parent_1.LayoutOrder = key
        local Fill = fn(
            "Frame",
            {
                Name = "Fill",
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = dictionary.Ink,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Parent = Parent_1
            }
        )
        corner(Fill, (UDim.new(0, 3)))
        local v3 = label(
            {
                Name = "Label",
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                Text = string.upper(val),
                FontFace = font_1,
                TextSize = 15,
                TextColor3 = dictionary.InkDim,
                ZIndex = 2,
                Parent = Parent_1
            }
        )
        fn(
            "UIPadding",
            { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), Parent = v3 }
        )
        lookup[val] = { Fill = Fill, Text = v3 }
        self:_bindClick(Parent_1, function() -- line: 283
            -- upvalues: self (copy), arg4 (copy), val (copy), lookup (copy), TweenService (copy), tweenInfo_1 (copy), dictionary (copy)

            if self.Values[arg4.ID] == val then
                return
            end

            for key, val_1 in lookup do
                local matches = key == val
                TweenService:Create(
                    val_1.Fill,
                    tweenInfo_1,
                    { BackgroundTransparency = if matches then 0 else 1 }
                ):Play()
                val_1.Text.TextColor3 = if matches then dictionary.PaperLight else dictionary.InkDim
            end

            self:_commit(arg4.ID, val)
        end)
    end

    return function(arg5) -- line: 296
        -- upvalues: lookup (copy), dictionary (copy)

        for key, val in lookup do
            local matches = key == arg5
            val.Fill.BackgroundTransparency = if matches then 0 else 1
            val.Text.TextColor3 = if matches then dictionary.PaperLight else dictionary.InkDim
        end
    end
end

function instance._buildSlider(self: {[any]: any}, u4: userdata, arg6) -- line: 306
    -- upvalues: font_1 (copy), dictionary (copy), SettingsDefinitions (copy), UserInputService (copy), label (copy), corner (copy), fn (copy)

    local alternative = arg6.Min or 0
    local alternative_1 = arg6.Max or 1
    local Parent = fn(
        "Frame",
        {
            Name = "Slider",
            Size = UDim2.fromOffset(260, 30),
            BackgroundTransparency = 1,
            Parent = u4.Control
        }
    )
    local v4 = label(
        {
            Name = "Value",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.new(0, 48, 1, 0),
            FontFace = font_1,
            TextSize = 17,
            TextColor3 = dictionary.Ink,
            TextXAlignment = Enum.TextXAlignment.Right,
            Parent = Parent
        }
    )
    local Parent_1 = fn(
        "TextButton",
        {
            Name = "Bar",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 8, 0.5, 0),
            Size = UDim2.new(1, -72, 0, 6),
            BackgroundColor3 = dictionary.PaperDeep,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            Parent = Parent
        }
    )
    corner(Parent_1, (UDim.new(1, 0)))
    fn(
        "UIStroke",
        {
            Color = dictionary.Ink,
            Thickness = 1,
            Transparency = 0.5,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = Parent_1
        }
    )
    local v5 = fn(
        "Frame",
        {
            Name = "Fill",
            BackgroundColor3 = dictionary.Stamp,
            BorderSizePixel = 0,
            Parent = Parent_1
        }
    )
    corner(v5, (UDim.new(1, 0)))
    local part = fn(
        "Frame",
        {
            Name = "Knob",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(18, 18),
            BackgroundColor3 = dictionary.Ink,
            BorderSizePixel = 0,
            ZIndex = 2,
            Parent = Parent_1
        }
    )
    corner(part, (UDim.new(1, 0)))

    local function Format(n1: number) -- line: 351
        -- upvalues: arg6 (copy)

        if arg6.Step and arg6.Step >= 1 then
            return (tostring((math.floor(n1 + 0.5))))
        end

        return `{math.floor(n1 * 100 + 0.5)}%`
    end

    local function Render(arg7) -- line: 358
        -- upvalues: arg6 (copy), alternative_1 (copy), alternative (copy), v5 (copy), part (copy), v4 (copy), Format (copy)

        local alternative_2 = tonumber(arg7) or arg6.Default
        local choice = if alternative_1 > alternative then (alternative_2 - alternative) / (alternative_1 - alternative) else 0
        v5.Size = UDim2.fromScale(choice, 1)
        part.Position = UDim2.fromScale(choice, 0.5)
        v4.Text = Format(alternative_2)
    end

    local v6 = false

    local function SetFromX(n2: number) -- line: 367
        -- upvalues: Parent_1 (copy), SettingsDefinitions (copy), arg6 (copy), alternative (copy), alternative_1 (copy), self (copy), Render (copy)

        local clampedValue = math.clamp(
            (n2 - Parent_1.AbsolutePosition.X) / math.max(Parent_1.AbsoluteSize.X, 1),
            0,
            1
        )
        local v7 = SettingsDefinitions.Validate(
            arg6.ID,
            alternative + clampedValue * (alternative_1 - alternative)
        )

        if v7 ~= nil and v7 ~= self.Values[arg6.ID] then
            Render(v7)
            self.Values[arg6.ID] = v7

            if self._options.OnPreview then
                self._options.OnPreview(arg6.ID, v7)
            end
        end
    end

    local function Finish() -- line: 378
        -- upvalues: v6 (ref), self (copy), arg6 (copy)

        if not v6 then
            return
        end

        v6 = false
        local v8 = self.Values[arg6.ID]
        self.Values[arg6.ID] = nil
        self:_commit(arg6.ID, v8)
    end

    table.insert(
        self._connections,
        Parent_1.InputBegan:Connect(function(input: InputObject) -- line: 388
            -- upvalues: v6 (ref), SetFromX (copy), arg6 (copy), alternative_1 (copy), alternative (copy), SettingsDefinitions (copy), self (copy), Render (copy)

            local UserInputType = input.UserInputType

            if
                UserInputType == Enum.UserInputType.MouseButton1
                or UserInputType == Enum.UserInputType.Touch
            then
                v6 = true
                SetFromX(input.Position.X)
            elseif
                input.KeyCode == Enum.KeyCode.DPadLeft
                or input.KeyCode == Enum.KeyCode.DPadRight
            then
                local alternative_2 = arg6.Step or (alternative_1 - alternative) / 20
                local choice = if input.KeyCode == Enum.KeyCode.DPadRight then 1 else -1
                local v9 = SettingsDefinitions.Validate(
                    arg6.ID,
                    (tonumber(self.Values[arg6.ID]) or arg6.Default) + choice * alternative_2
                )

                if v9 ~= nil then
                    Render(v9)
                    self:_commit(arg6.ID, v9)
                end
            end
        end)
    )
    table.insert(
        self._connections,
        UserInputService.InputChanged:Connect(function(input: InputObject) -- line: 403
            -- upvalues: v6 (ref), SetFromX (copy)

            if
                v6
                and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch)
            then
                SetFromX(input.Position.X)
            end
        end)
    )
    table.insert(
        self._connections,
        UserInputService.InputEnded:Connect(function(input: InputObject) -- line: 408
            -- upvalues: v6 (ref), self (copy), arg6 (copy)

            local UserInputType = input.UserInputType

            if
                UserInputType == Enum.UserInputType.MouseButton1
                or UserInputType == Enum.UserInputType.Touch
            then
                if not v6 then
                    return
                end

                v6 = false
                local v10 = self.Values[arg6.ID]
                self.Values[arg6.ID] = nil
                self:_commit(arg6.ID, v10)
            end
        end)
    )

    return Render
end

function instance._buildInput(self: {[any]: any}, u5: userdata, arg8) -- line: 419
    -- upvalues: dictionary (copy), font_1 (copy), SettingsDefinitions (copy), corner (copy), fn (copy)

    local Parent = fn(
        "TextBox",
        {
            Name = "Input",
            Size = UDim2.fromOffset(200, 32),
            BackgroundColor3 = dictionary.PaperLight,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            FontFace = font_1,
            TextSize = 17,
            TextColor3 = dictionary.Ink,
            PlaceholderColor3 = dictionary.InkDim,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = u5.Control
        }
    )
    corner(Parent, (UDim.new(0, 3)))
    local v11 = fn(
        "UIStroke",
        {
            Color = dictionary.InkDim,
            Thickness = 1,
            Transparency = 0.3,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = Parent
        }
    )
    fn(
        "UIPadding",
        { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = Parent }
    )
    table.insert(self._connections, Parent.Focused:Connect(function() -- line: 437
        -- upvalues: v11 (copy), dictionary (copy)

        v11.Color = dictionary.Ink
    end))
    table.insert(self._connections, Parent.FocusLost:Connect(function() -- line: 440
        -- upvalues: v11 (copy), dictionary (copy), Parent (copy), self (copy), arg8 (copy), SettingsDefinitions (copy)

        v11.Color = dictionary.InkDim
        local Text = Parent.Text
        local fn = self._options.InputTests and self._options.InputTests[arg8.ID]

        if SettingsDefinitions.Validate(arg8.ID, Text) == nil or fn and not fn(Text) then
            Parent.Text = tostring(self.Values[arg8.ID] or "")
        else
            self:_commit(arg8.ID, Text)
        end
    end))

    return function(arg9) -- line: 451
        -- upvalues: Parent (copy)

        Parent.Text = tostring(arg9 or "")
    end
end

function instance._buildRow(self: {[any]: any}, u6: userdata, Def, LayoutOrder: number) -- line: 456
    -- upvalues: dictionary (copy), font (copy), font_1 (copy), label (copy), corner (copy), fn (copy)

    local v12 = fn(
        "Frame",
        {
            Name = Def.ID,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = dictionary.PaperLight,
            BackgroundTransparency = 0.55,
            BorderSizePixel = 0,
            LayoutOrder = LayoutOrder,
            Parent = u6.Rows
        }
    )
    corner(v12, (UDim.new(0, 3)))
    fn(
        "UIStroke",
        {
            Color = dictionary.Ink,
            Thickness = 1,
            Transparency = 0.7,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = v12
        }
    )
    fn(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, 16),
            PaddingRight = UDim.new(0, 16),
            PaddingTop = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 12),
            Parent = v12
        }
    )
    fn(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = v12
        }
    )
    do
        local Parent = fn(
            "Frame",
            {
                Name = "Text",
                Size = UDim2.new(1, -330, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Parent = v12
            }
        )
        fn(
            "UIListLayout",
            { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Parent }
        )
        label(
            {
                Name = "Title",
                Size = UDim2.new(1, 0, 0, 20),
                Text = Def.Title,
                FontFace = font,
                TextSize = 21,
                TextColor3 = dictionary.Ink,
                TextTruncate = Enum.TextTruncate.AtEnd,
                LayoutOrder = 1,
                Parent = Parent
            }
        )

        if Def.Description then
            label(
                {
                    Name = "Description",
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = Def.Description,
                    FontFace = font_1,
                    TextSize = 15,
                    TextColor3 = dictionary.InkDim,
                    TextWrapped = true,
                    LayoutOrder = 2,
                    Parent = Parent
                }
            )
        end
    end
    local Parent = fn(
        "Frame",
        {
            Name = "Control",
            Size = UDim2.fromOffset(320, 36),
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Parent = v12
        }
    )
    fn(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Parent = Parent
        }
    )
    local Render = if Def.Type == "Toggle" then self:_buildSwitch(v12, Def)
        elseif Def.Type == "Option" then self:_buildSegments(v12, Def)
        elseif Def.Type == "Slider" then self:_buildSlider(v12, Def)
        else self:_buildInput(v12, Def)
    Render(self.Values[Def.ID], true)
    self.Rows[Def.ID] = { Frame = v12, Def = Def, Render = Render }
end

function instance._buildSection(self: {[any]: any}, t4: {[any]: any}, LayoutOrder: number) -- line: 549
    -- upvalues: font (copy), dictionary (copy), label (copy), fn (copy)

    local Parent = fn(
        "Frame",
        {
            Name = t4.Name,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            LayoutOrder = LayoutOrder,
            Parent = self.List
        }
    )
    fn(
        "UIListLayout",
        { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Parent }
    )
    do
        local Parent_1 = fn(
            "Frame",
            {
                Name = "HeaderRow",
                Size = UDim2.new(1, 0, 0, 34),
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                Parent = Parent
            }
        )
        label(
            {
                Name = "SectionTitle",
                Size = UDim2.fromScale(1, 1),
                Text = string.upper(t4.Name),
                FontFace = font,
                TextSize = 28,
                TextColor3 = dictionary.Ink,
                Parent = Parent_1
            }
        )
        fn(
            "Frame",
            {
                Name = "Rule",
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = dictionary.Ink,
                BackgroundTransparency = 0.4,
                BorderSizePixel = 0,
                Parent = Parent_1
            }
        )
    end
    local Parent_1 = fn(
        "Frame",
        {
            Name = "Rows",
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Parent = Parent
        }
    )
    fn(
        "UIListLayout",
        { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Parent_1 }
    )
    self.Sections[t4.Name] = Parent

    return Parent
end

function instance._buildTab(self: {[any]: any}, t5: {[any]: any}, LayoutOrder: number) -- line: 601
    -- upvalues: clickable (copy), dictionary (copy), font_1 (copy), label (copy), corner (copy), fn (copy)

    local Parent, Parent_1 = clickable(t5.Name, UDim2.new(0, 0, 1, -4), self.Tabs)
    Parent.AutomaticSize = Enum.AutomaticSize.X
    Parent.LayoutOrder = LayoutOrder
    Parent.BackgroundTransparency = 0
    Parent.BackgroundColor3 = dictionary.PaperDeep
    corner(Parent, (UDim.new(0, 3)))
    fn(
        "UIStroke",
        {
            Color = dictionary.Ink,
            Thickness = 1,
            Transparency = 0.55,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = Parent
        }
    )
    Parent_1.AutomaticSize = Enum.AutomaticSize.X
    Parent_1.Size = UDim2.fromScale(0, 1)
    fn(
        "UIPadding",
        { PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16), Parent = Parent_1 }
    )
    fn(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Parent = Parent_1
        }
    )
    label(
        {
            Name = "ButtonLabel",
            Size = UDim2.fromScale(0, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            Text = string.upper(t5.Name),
            FontFace = font_1,
            TextSize = 17,
            TextColor3 = dictionary.InkDim,
            ZIndex = 6,
            Parent = Parent_1
        }
    )
    self:_bindClick(Parent, function() -- line: 628
        -- upvalues: self (copy), t5 (copy)

        self:FocusCategory(t5.Name)
    end)
    self.TabFrames[t5.Name] = Parent
end

function instance._refreshVisibility(self) -- line: 634
    for _, val in self.Rows do
        local VisibleWhen = val.Def.VisibleWhen

        if VisibleWhen then
            val.Frame.Visible = self.Values[VisibleWhen.ID] == VisibleWhen.Value
        end
    end
end

function instance.FocusCategory(self: {[any]: any}, s4: string) -- line: 644
    -- upvalues: TweenService (copy), tweenInfo_2 (copy)

    local v13 = self.Sections[s4]

    if not v13 then
        return
    end

    local sum = v13.AbsolutePosition.Y - self.List.AbsolutePosition.Y + self.List.CanvasPosition.Y
    local maximum = math.max(self.List.AbsoluteCanvasSize.Y - self.List.AbsoluteWindowSize.Y, 0)
    TweenService:Create(
        self.List,
        tweenInfo_2,
        { CanvasPosition = Vector2.new(0, (math.clamp(sum, 0, maximum))) }
    ):Play()
end

function instance.UpdateActiveTab(self) -- line: 655
    -- upvalues: dictionary (copy)

    local sum = self.List.AbsolutePosition.Y + 40
    local _activeTab
    local v14 = -math.huge
    local v15
    local v16 = math.huge

    for key, val in self.Sections do
        local Y = val.AbsolutePosition.Y

        if sum >= Y and v14 < Y then
            _activeTab = key
            v14 = Y
        end

        if v16 > Y then
            v15 = key
            v16 = Y
        end
    end

    _activeTab = _activeTab or v15

    if _activeTab == self._activeTab then
        return
    end

    self._activeTab = _activeTab

    for key, val in self.TabFrames do
        local matches = key == _activeTab
        val.BackgroundColor3 = if matches then dictionary.PaperLight else dictionary.PaperDeep
        val.ClickDetector.ButtonLabel.TextColor3 = if matches then dictionary.Ink else dictionary.InkDim
    end
end

function instance.SetValue(self: {[any]: any}, s5: string, arg10) -- line: 681
    self.Values[s5] = arg10
    local v17 = self.Rows[s5]

    if v17 then
        v17.Render(arg10, true)
    end

    self:_refreshVisibility()
end

function instance.SetScale(self: {[any]: any}, n3: number) -- line: 691
    local maximum = math.max(n3, 0.1)
    self.Root.Size = UDim2.fromScale(1 / maximum, 1 / maximum)
    self.Root.UIScale.Scale = maximum
end

function instance.Destroy(self) -- line: 697
    for _, val in self._connections do
        val:Disconnect()
    end

    table.clear(self._connections)
    self.Root:Destroy()
end

function t3.new(Parent: userdata, _options: {[any]: any}) -- line: 707
    -- upvalues: instance (copy), dictionary (copy), SettingsDefinitions (copy), corner (copy), fn (copy)

    local Visible = _options.ShowTabs ~= false
    local t6 = setmetatable({}, instance)
    t6._options = _options
    t6._connections = {}
    t6.Values = _options.Values
    t6.Rows = {}
    t6.Sections = {}
    t6.TabFrames = {}
    t6.Root = fn(
        "Frame",
        {
            Name = "SettingsPanel",
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Parent = Parent
        }
    )
    fn("UIScale", { Parent = t6.Root })
    do
        local Parent = fn(
            "ImageLabel",
            {
                Name = "Sheet",
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = dictionary.Paper,
                BorderSizePixel = 0,
                Image = "rbxassetid://4061980967",
                ImageTransparency = 0.1,
                ScaleType = Enum.ScaleType.Crop,
                ZIndex = 0,
                Parent = t6.Root
            }
        )
        corner(Parent, (UDim.new(0, 4)))
        fn(
            "UIStroke",
            {
                Color = dictionary.Ink,
                Thickness = 1,
                Transparency = 0.5,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = Parent
            }
        )
    end
    local choice = if Visible then 46 else 0
    t6.Tabs = fn(
        "ScrollingFrame",
        {
            Name = "Tabs",
            Position = UDim2.fromOffset(14, 10),
            Size = UDim2.new(1, -28, 0, 36),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollingDirection = Enum.ScrollingDirection.X,
            AutomaticCanvasSize = Enum.AutomaticSize.X,
            CanvasSize = UDim2.new(),
            ScrollBarThickness = 0,
            Visible = Visible,
            Parent = t6.Root
        }
    )
    fn(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Parent = t6.Tabs
        }
    )
    t6.List = fn(
        "ScrollingFrame",
        {
            Name = "List",
            Position = UDim2.fromOffset(14, choice + 14 - 4),
            Size = UDim2.new(1, -14, 1, -(choice + 14 - 4)),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(),
            ScrollBarThickness = 6,
            ScrollBarImageColor3 = dictionary.InkDim,
            Parent = t6.Root
        }
    )
    fn(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, 4),
            PaddingRight = UDim.new(0, 16),
            PaddingBottom = UDim.new(0, 18),
            PaddingLeft = UDim.new(0, 2),
            Parent = t6.List
        }
    )
    fn(
        "UIListLayout",
        { Padding = UDim.new(0, 24), SortOrder = Enum.SortOrder.LayoutOrder, Parent = t6.List }
    )
    local lookup = {}

    for _, val in _options.Definitions do
        lookup[val.Category] = lookup[val.Category] or {}
        table.insert(lookup[val.Category], val)
    end

    local count = 0

    for _, val in SettingsDefinitions.Categories do
        local v18 = lookup[val.Name]

        if v18 then
            count += 1
            local section = t6:_buildSection(val, count)

            if Visible then
                t6:_buildTab(val, count)
            end

            for key, val in v18 do
                t6:_buildRow(section, val, key)
            end
        end
    end

    t6:_refreshVisibility()
    t6:SetScale(_options.Scale or 1)

    if Visible then
        table.insert(
            t6._connections,
            t6.List:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- line: 806
                -- upvalues: t6 (copy)

                t6:UpdateActiveTab()
            end)
        )
        task.defer(function() -- line: 809
            -- upvalues: t6 (copy)

            t6:UpdateActiveTab()
        end)
    end

    return t6
end

return t3
