-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Theme = require(script.Parent.Theme)
local ThemePresets = require(script.Parent.ThemePresets)
local Phone = require(script.Parent.Phone)
local track = {}
local text = ""
local suffix = "Themes"
local v1
local v2
local v3
local choice
local fn
local v4
local v5

local function copyData(arg1) -- line: 43
    local lookup = {}

    for key, val in arg1 do
        if typeof(val) == "table" then
            local lookup_1 = {}

            for key, val in val do
                lookup_1[key] = if typeof(val) == "table" then table.clone(val) else val
            end

            lookup[key] = lookup_1
        else
            lookup[key] = val
        end
    end

    return lookup
end

local function ensureGradient(arg2) -- line: 59
    -- upvalues: copyData (copy), Theme (copy)

    local BackgroundGradient = arg2.BackgroundGradient

    if typeof(BackgroundGradient) ~= "table" or #BackgroundGradient < 3 then
        arg2.BackgroundGradient = copyData(Theme.Default).BackgroundGradient
    end
end

local function getColour(arg3, text: string) -- line: 66
    local num = tonumber(string.match(text, "^Gradient(%d)$"))

    if num then
        return arg3.BackgroundGradient[num].Value
    end

    return arg3[text]
end

local function setColour(arg4, text: string, Value: Color3) -- line: 74
    local num = tonumber(string.match(text, "^Gradient(%d)$"))

    if num then
        arg4.BackgroundGradient[num].Value = Value
    else
        arg4[text] = Value
    end
end

local function warnPlayer(arg5, s1: string) -- line: 84
    -- upvalues: text (ref), ReplicatedStorage (copy)

    text = s1

    if arg5.Compact then
        ReplicatedStorage.Bindables.NotificationClient:Fire(s1)
    end
end

local function save(arg6, arg7, s2: string) -- line: 91
    -- upvalues: text (ref), Theme (copy), copyData (copy), ReplicatedStorage (copy)

    text = "Saving . . ."
    arg6.SetMeta(string.upper(text))
    task.spawn(function() -- line: 94
        -- upvalues: Theme (copy), copyData (copy), arg7 (copy), text (ref), s2 (copy), arg6 (copy), ReplicatedStorage (copy)

        if Theme.Save((copyData(arg7))) then
            text = s2
        else
            text = "Could not save. Try again in a moment."

            if arg6.Compact then
                ReplicatedStorage.Bindables.NotificationClient:Fire(
                    "Could not save. Try again in a moment."
                )
            end
        end

        arg6.Rerender()
    end)
end

local function getPicker() -- line: 106
    -- upvalues: v2 (ref), Players (copy), v1 (ref), v3 (ref), fn (ref), choice (ref), v4 (ref), text (ref), Theme (copy), copyData (copy), ReplicatedStorage (copy), save (copy)

    if v2 then
        return v2
    end

    local ColorPicker = Players.LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild(
        "ColorPicker",
        10
    )

    if not ColorPicker then
        warn("[Tablet] ColorPicker module not found")

        return nil
    end

    v2 = require(ColorPicker).new()
    v2.Changed:Connect(function(Value: Color3) -- line: 116
        -- upvalues: v1 (ref), v3 (ref), fn (ref)

        if v1 and v3 then
            local lookup = v1
            local text = v3
            local num = tonumber(string.match(text, "^Gradient(%d)$"))

            if num then
                lookup.BackgroundGradient[num].Value = Value
            else
                lookup[text] = Value
            end

            if fn then
                fn()
            end
        end
    end)
    v2.Closed:Connect(function(b1: boolean) -- line: 124
        -- upvalues: v3 (ref), v1 (ref), choice (ref), fn (ref), v4 (ref), text (ref), Theme (copy), copyData (copy), ReplicatedStorage (copy), save (copy)

        local text = v3
        v3 = nil

        if not v1 or not text then
            return
        end

        if b1 then
            if choice then
                local lookup = v1
                local Value = choice
                local num = tonumber(string.match(text, "^Gradient(%d)$"))

                if num then
                    lookup.BackgroundGradient[num].Value = Value
                else
                    lookup[text] = Value
                end
            end

            if fn then
                fn()
            end
        else
            save(v4, v1, "Custom colours saved")
        end
    end)

    return v2
end

local array = {
    { Key = "BackgroundColor", Label = "Background" },
    { Key = "PrimaryAccentColor", Label = "Text" },
    { Key = "SecondaryAccentColor", Label = "Accent" }
}
local array_1 = {
    { Index = 1, Label = "Tint start" },
    { Index = 2, Label = "Tint middle" },
    { Index = 3, Label = "Tint end" }
}

function track.IsBusy() -- line: 145
    -- upvalues: v3 (ref)

    return v3 ~= nil
end

function track.Stop() -- line: 150
    -- upvalues: v2 (ref), v3 (ref), v1 (ref), text (ref)

    if v2 and v3 then
        v2:Cancel()
    end

    v1 = nil
    text = ""
end

local function buildPreview(arg8, Parent: userdata, Position: UDim2, Size: UDim2) -- line: 158
    -- upvalues: Theme (copy)

    local UI = arg8.UI
    local Parent_1 = UI.new(
        "Frame",
        {
            Parent = Parent,
            Position = Position,
            Size = Size,
            BorderSizePixel = 0,
            ClipsDescendants = true
        },
        { UI.corner(6) }
    )
    local Parent = UI.new(
        "ImageLabel",
        {
            Parent = Parent_1,
            Size = UDim2.fromScale(1, 1),
            BorderSizePixel = 0,
            ScaleType = Enum.ScaleType.Crop
        },
        { UI.corner(6) }
    )
    local v6 = UI.new("UIGradient", { Parent = Parent, Rotation = 45 })
    local v7 = UI.new(
        "Frame",
        { Parent = Parent_1, Size = UDim2.fromScale(1, 1), BorderSizePixel = 0 },
        { UI.corner(6) }
    )
    local Parent_2 = UI.new(
        "Frame",
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(16, 16),
            Size = UDim2.new(1, -32, 0, 34),
            BorderSizePixel = 0
        }
    )
    local v8 = UI.new(
        "UIStroke",
        { Parent = Parent_2, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }
    )
    local v9 = UI.text(
        {
            Parent = Parent_2,
            Position = UDim2.fromOffset(12, 0),
            Size = UDim2.new(1, -24, 1, 0),
            Text = "BLAIR INC.  ·  INCIDENT REPORT",
            TextSize = 18,
            TextWrapped = false
        }
    )
    local Parent_3 = UI.new(
        "Frame",
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(16, 62),
            Size = UDim2.new(1, -32, 0, 22),
            BorderSizePixel = 0
        }
    )
    local v10 = UI.text(
        {
            Parent = Parent_3,
            Position = UDim2.fromOffset(8, 0),
            Size = UDim2.new(1, -16, 1, 0),
            Text = "SECTION A  ·  SUBJECT",
            TextSize = 13,
            TextWrapped = false
        }
    )
    local Parent_4 = UI.new(
        "Frame",
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(16, 94),
            Size = UDim2.new(0.6, -24, 0, 52),
            BorderSizePixel = 0
        }
    )
    local part = UI.new(
        "UIStroke",
        { Parent = Parent_4, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }
    )
    local v11 = UI.text(
        {
            Parent = Parent_4,
            Position = UDim2.fromOffset(8, 5),
            Size = UDim2.new(1, -16, 0, 12),
            Text = "NAME OF DECEASED",
            TextSize = 10,
            TextWrapped = false
        }
    )
    local v12 = UI.text(
        {
            Parent = Parent_4,
            Position = UDim2.fromOffset(8, 18),
            Size = UDim2.new(1, -16, 1, -22),
            Text = "EDITH CALLOWAY",
            TextSize = 20,
            TextWrapped = false
        }
    )
    local lookup = {}

    for key, val in { "FOUND", "RULED OUT", "PENDING" } do
        local v13 = UI.text(
            {
                Parent = Parent_1,
                Position = UDim2.new(0.6, 4, 0, 94 + (key - 1) * 19),
                Size = UDim2.new(0.4, -24, 0, 14),
                Text = val,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextWrapped = false
            }
        )
        lookup[key] = {
            Label = v13,
            Stroke = UI.new(
                "UIStroke",
                { Parent = v13, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }
            )
        }
    end

    local v14 = UI.text(
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(16, 158),
            Size = UDim2.new(1, -32, 0, 40),
            Text = "Every ghost interaction leaves an electromagnetic trace behind.",
            TextSize = 15,
            TextYAlignment = Enum.TextYAlignment.Top
        }
    )
    local v15 = UI.text(
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(16, 198),
            Size = UDim2.new(1, -32, 0, 14),
            Text = "POINT AT AN EVIDENCE TYPE",
            TextSize = 10,
            TextWrapped = false
        }
    )
    local v16 = UI.text(
        {
            Parent = Parent_1,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 16, 1, -12),
            Size = UDim2.new(1, -32, 0, 14),
            Text = "",
            TextSize = 10,
            TextWrapped = false
        }
    )

    return function(arg9) -- line: 195
        -- upvalues: Theme (copy), Parent_1 (copy), Parent (copy), v6 (copy), v7 (copy), Parent_2 (copy), v8 (copy), v9 (copy), Parent_3 (copy), v10 (copy), Parent_4 (copy), part (copy), v11 (copy), v12 (copy), lookup (copy), v14 (copy), v15 (copy), v16 (copy)

        local v17 = Theme.Derive(arg9)
        Parent_1.BackgroundColor3 = v17.Surface
        Parent.BackgroundColor3 = v17.Surface
        Parent.Image = v17.Image
        v6.Color = v17.Gradient
        v7.BackgroundColor3 = v17.Surface
        v7.BackgroundTransparency = if v17.IsLight then 0.08 else 0.25
        Parent_2.BackgroundColor3 = v17.PanelFill
        v8.Color = v17.Accent
        v9.FontFace, v9.TextColor3 = v17.HeadFont, v17.Ink
        Parent_3.BackgroundColor3 = v17.PanelFill
        v10.FontFace, v10.TextColor3 = v17.HeadFont, v17.Ink
        Parent_4.BackgroundColor3 = if v17.IsLight then Color3.new(1, 1, 1) else Color3.new(0, 0, 0)
        Parent_4.BackgroundTransparency = if v17.IsLight then 0.55 else 0.78
        part.Color, part.Transparency = v17.Ink, 0.72
        v11.FontFace, v11.TextColor3, v11.TextTransparency = v17.MonoFont, v17.Ink, v17.Dim
        v12.FontFace, v12.TextColor3 = v17.HeadFont, v17.Ink

        for key, val in { "Found", "Ruled", "Pending" } do
            local v18 = v17.Report[val]
            lookup[key].Label.FontFace = v17.MonoFont
            lookup[key].Label.TextColor3 = v18
            lookup[key].Label.BackgroundColor3 = v18
            lookup[key].Label.BackgroundTransparency = 0.86
            lookup[key].Stroke.Color = v18
        end

        v14.FontFace, v14.TextColor3 = v17.BodyFont, v17.Ink
        v15.FontFace, v15.TextColor3, v15.TextTransparency = v17.MonoFont, v17.Ink, v17.Dim
        v16.FontFace, v16.TextColor3, v16.TextTransparency = v17.MonoFont, v17.Ink, v17.Dim
        v16.Text = if v17.ContrastSwapped then string.format(
            "TEXT %.1f:1 IS TOO FAINT HERE  ·  SHOWN IN A READABLE COLOUR INSTEAD",
            v17.ContrastRatio
        ) else string.format("TEXT CONTRAST %.1f:1  ·  READABLE", v17.ContrastRatio)
    end, Parent_1
end

local function colourButton(
    arg10,
    Parent: userdata,
    Position: UDim2,
    s3: string,
    text: string,
    n1: number
) -- line: 230
    -- upvalues: v1 (ref), getPicker (copy), v3 (ref), choice (ref), Phone (copy), v5 (ref)

    local UI = arg10.UI
    local T = arg10.T
    local Compact = arg10.Compact
    local Parent_1 = arg10.PanelButton(
        "",
        { Parent = Parent, Position = Position, Size = UDim2.fromOffset(n1, 40) }
    )
    local New = UI.new
    local dictionary = {
        Parent = Parent_1,
        Position = UDim2.fromOffset(8, 8),
        Size = UDim2.fromOffset(24, 24),
        BackgroundColor3 = nil,
        BorderSizePixel = 0
    }
    local lookup = v1
    do
        local num = tonumber(string.match(text, "^Gradient(%d)$"))
        dictionary.BackgroundColor3 = if num then lookup.BackgroundGradient[num].Value else lookup[text]
        New = New("Frame", dictionary, { UI.corner(3), UI.stroke(T.Ink, 0.4) })
    end
    arg10.Label(
        s3,
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(40, if Compact then 3 else 5),
            Size = UDim2.fromOffset(130, if Compact then 16 else 12),
            TextSize = if Compact then 14 else 10
        }
    )
    local Text = arg10.Text
    local dictionary = {
        Parent = Parent_1,
        Position = UDim2.fromOffset(40, 18),
        Size = UDim2.fromOffset(130, 18),
        Text = nil,
        Font = nil,
        TextSize = 13,
        TextWrapped = false
    }
    local string_upper = string.upper
    local lookup = v1
    local num = tonumber(string.match(text, "^Gradient(%d)$"))
    dictionary.Text = "#" .. string_upper(
        (if num then lookup.BackgroundGradient[num].Value else lookup[text]):ToHex()
    )
    dictionary.Font = T.MonoFont
    Text = Text(dictionary)
    Parent_1.Activated:Connect(function() -- line: 243
        -- upvalues: arg10 (copy), getPicker (copy), v1 (ref), v3 (ref), text (copy), choice (ref), UI (copy), Compact (copy), Phone (copy), v5 (ref)

        arg10.Tap()
        local v19 = getPicker()

        if not v19 or not v1 then
            return
        end

        v3 = text
        local lookup = v1
        local num = tonumber(string.match(text, "^Gradient(%d)$"))
        choice = if num then lookup.BackgroundGradient[num].Value else lookup[text]
        v19:SetColor(choice)

        if v19.frame then
            local alternative = v19.frame:FindFirstChildOfClass("UIScale") or UI.new(
                "UIScale",
                { Parent = v19.frame }
            )
            alternative.Scale = if Compact then 1.7 else 1
        end

        if v19.frame and Compact then
            v19.frame.AnchorPoint = Vector2.new(0.5, 0.5)
            v19.frame.Position = UDim2.fromScale((Phone.Left + Phone.Right) / 2, 0.5)
        elseif v19.frame and v5 then
            v19.frame.AnchorPoint = Vector2.new(1, 0.5)
            v19.frame.Position = UDim2.fromOffset(
                v5.AbsolutePosition.X - 16,
                v5.AbsolutePosition.Y + v5.AbsoluteSize.Y * 0.5 + 60
            )
        end

        v19:Start()
    end)

    return function() -- line: 271
        -- upvalues: v1 (ref), New (copy), text (copy), Text (copy)

        if v1 then
            local lookup = v1
            local num = tonumber(string.match(text, "^Gradient(%d)$"))
            New.BackgroundColor3 = if num then lookup.BackgroundGradient[num].Value else lookup[text]
            local string_upper = string.upper
            local lookup = v1
            local num = tonumber(string.match(text, "^Gradient(%d)$"))
            Text.Text = "#" .. string_upper(
                (if num then lookup.BackgroundGradient[num].Value else lookup[text]):ToHex()
            )
        end
    end
end

local function themeSwatches(arg11, Parent: userdata, arg12) -- line: 279
    -- upvalues: ThemePresets (copy), Theme (copy), Phone (copy), copyData (copy), v1 (ref), text (ref), ReplicatedStorage (copy), save (copy)

    local UI = arg11.UI
    local T = arg11.T

    for key, val in ThemePresets do
        local Data = val.Data
        local conditional = arg12.BackgroundColor == Data.BackgroundColor and arg12.PrimaryAccentColor == Data.PrimaryAccentColor and arg12.SecondaryAccentColor == Data.SecondaryAccentColor
        local Parent_1 = UI.button(
            {
                Parent = Parent,
                Name = val.Name,
                LayoutOrder = key,
                BackgroundColor3 = Data.BackgroundColor,
                BackgroundTransparency = 0,
                ClipsDescendants = true
            },
            {
                UI.corner(UI.Radius),
                UI.stroke(
                    if conditional then T.Accent else T.Ink,
                    if conditional then 0 else 0.6,
                    if conditional then 3 else 1
                )
            }
        )
        UI.new(
            "Frame",
            {
                Parent = Parent_1,
                Size = UDim2.new(1, 0, 0, 8),
                BackgroundColor3 = Data.SecondaryAccentColor,
                BorderSizePixel = 0
            }
        )
        local conditional_1 = Data.Font and Theme.FontById(Data.Font)
        local Compact = arg11.Compact
        UI.text(
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(10, if Compact then 8 else 12),
                Size = UDim2.new(1, -16, if Compact then 1 else 0, if Compact then -8 else 22),
                Text = if Compact then val.Name else string.upper(val.Name),
                FontFace = if conditional_1 then Font.fromEnum(conditional_1) else UI.Fonts.Head,
                TextSize = if not Compact then 15
                    elseif conditional_1 then Phone.Text.Small
                    else Phone.Text.Label,
                TextColor3 = Data.PrimaryAccentColor,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
        UI.text(
            {
                Parent = Parent_1,
                Visible = not Compact,
                Position = UDim2.fromOffset(10, 34),
                Size = UDim2.new(1, -16, 0, 12),
                Text = if conditional then "IN USE" else "APPLY",
                FontFace = UI.Fonts.Mono,
                TextSize = 9,
                TextColor3 = Data.PrimaryAccentColor,
                TextTransparency = 0.35
            }
        )
        local v20 = Data
        Parent_1.Activated:Connect(function() -- line: 297
            -- upvalues: arg11 (copy), copyData (copy), v20 (copy), arg12 (copy), ThemePresets (copy), v1 (ref), val (copy), text (ref), Theme (copy), ReplicatedStorage (copy), save (copy)

            arg11.Tap()
            local v21 = copyData(v20)
            local v22 = arg12.Font or "Default"

            for _, val in ThemePresets do
                local Data = val.Data

                if
                    Data.Font
                    and Data.Font == v22
                    and Data.BackgroundColor == arg12.BackgroundColor
                    and Data.PrimaryAccentColor == arg12.PrimaryAccentColor
                then
                    v22 = "Default"
                    break
                end
            end

            v21.Font = v20.Font or v22
            v21.BackgroundImageId = arg12.BackgroundImageId or ""
            v1 = nil
            save(arg11, v21, `{val.Name} saved`)
        end)
    end
end

function track.Render(self: userdata, arg13, _: string) -- line: 318
    -- upvalues: Theme (copy), v4 (ref), v1 (ref), copyData (copy), text (ref), suffix (ref), Phone (copy), fn (ref), themeSwatches (copy), ThemePresets (copy), colourButton (copy), array (copy), array_1 (copy), buildPreview (copy), v5 (ref), ReplicatedStorage (copy), ensureGradient (copy), save (copy), warnPlayer (copy)

    local UI = arg13.UI
    local T = arg13.T
    local v23 = Theme.SavedData()
    v4 = arg13

    if not v1 then
        v1 = copyData(v23)
        ensureGradient(v1)
    end

    arg13.SetMeta(if text ~= "" then string.upper(text) else "SAVED TO YOUR PROFILE")
    local Compact = arg13.Compact
    local v24 = 560
    local total

    if Compact then
        arg13.Segment({ "Themes", "Custom" }, suffix, function(arg14) -- line: 332
            -- upvalues: suffix (ref), arg13 (copy)

            suffix = arg14
            arg13.Rerender()
        end)
        local v25 = Phone.Scroll(arg13, self, "Settings" .. suffix)

        if suffix == "Themes" then
            fn = nil
            Phone.Grid(v25, 3, 48, 6)
            themeSwatches(arg13, v25, v23)

            return
        end

        v24 = self.Size.X.Offset - 6
        self = v25
        total = -204
    else
        arg13.Band(self, UDim2.fromOffset(0, 0), v24, "Themes", "Click to apply and save")
        local difference = math.ceil(#ThemePresets / 4) * 60 - 8
        total = difference + 38 + 16 - 204
        themeSwatches(
            arg13,
            UI.box(
                {
                    Parent = self,
                    Position = UDim2.fromOffset(0, 38),
                    Size = UDim2.fromOffset(v24, difference)
                },
                {
                    UI.new(
                        "UIGridLayout",
                        {
                            CellSize = UDim2.fromOffset(134, 52),
                            CellPadding = UDim2.fromOffset(8, 8),
                            SortOrder = Enum.SortOrder.LayoutOrder
                        }
                    )
                }
            ),
            v23
        )
    end

    arg13.Band(
        self,
        UDim2.fromOffset(0, 204 + total),
        v24,
        "Custom colours",
        "Click a colour to pick"
    )
    local list = {}
    local choice = if Compact then 2 else 3
    local choice_1 = if Compact then math.floor((v24 - 8) / 2) else 176
    local choice_2 = if Compact then choice_1 + 8 else 192

    local function addColour(n2: number, s4: string, s5: string) -- line: 366
        -- upvalues: choice (copy), choice_2 (copy), total (ref), list (copy), colourButton (copy), arg13 (copy), self (ref), choice_1 (copy)

        local udim2 = UDim2.fromOffset(
            (n2 - 1) % choice * choice_2,
            242 + total + (n2 - 1) // choice * 50
        )
        table.insert(list, (colourButton(arg13, self, udim2, s4, s5, choice_1)))
    end

    for key, val in array do
        addColour(key, val.Label, val.Key)
    end

    for key, val in array_1 do
        addColour(#array + key, val.Label, `Gradient{val.Index}`)
    end

    if Compact then
        total += 50
    end

    local choice = if Compact then 0 else 592
    local choice_1 = if Compact then 452 + total + 10 else 0
    local choice_2 = if Compact then 84 else 120

    local function hint(n3: number, n4: number, s6: string) -- line: 383
        -- upvalues: Compact (copy), arg13 (copy), self (ref), v24 (ref)

        if not Compact then
            arg13.Label(
                s6,
                {
                    Parent = self,
                    Position = UDim2.fromOffset(n3, n4),
                    Size = UDim2.fromOffset(v24, 14),
                    TextSize = 10
                }
            )
        end
    end

    hint(0, 340 + total, "The tint colours the wallpaper, from top left to bottom right.")
    arg13.Band(self, UDim2.fromOffset(0, 368 + total), v24, "Wallpaper", "Roblox image id")
    local v26 = UI.new(
        "TextBox",
        {
            Parent = self,
            Position = UDim2.fromOffset(0, 406 + total),
            Size = UDim2.fromOffset(v24 - choice_2 * 2 - 20, 38),
            BackgroundColor3 = if T.IsLight then Color3.new(1, 1, 1) else Color3.new(0, 0, 0),
            BackgroundTransparency = if T.IsLight then 0.55 else 0.7,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            Text = tostring(v1.BackgroundImageId or ""),
            PlaceholderText = "e.g. 9038477716",
            FontFace = T.MonoFont,
            TextSize = 15,
            TextColor3 = T.Ink,
            PlaceholderColor3 = T.Ink,
            TextXAlignment = Enum.TextXAlignment.Left
        },
        { UI.stroke(T.Ink, 0.6), UI.pad(0, 10, 0, 10) }
    )
    local v27 = arg13.PanelButton(
        "Set",
        {
            Parent = self,
            Position = UDim2.fromOffset(v24 - choice_2 * 2 - 10, 406 + total),
            Size = UDim2.fromOffset(choice_2, 38)
        }
    )
    local v28 = arg13.PanelButton(
        "Clear",
        {
            Parent = self,
            Position = UDim2.fromOffset(v24 - choice_2, 406 + total),
            Size = UDim2.fromOffset(choice_2, 38)
        }
    )
    hint(0, 452 + total, "The preview shows the image as you type. Set saves it.")
    arg13.Band(
        self,
        UDim2.fromOffset(choice, choice_1),
        v24,
        "Preview",
        "Your colours, before they apply"
    )
    fn = nil
    local fn_1
    fn_1, v5 = buildPreview(
        arg13,
        self,
        UDim2.fromOffset(choice, choice_1 + 38),
        UDim2.fromOffset(v24, 250)
    )

    fn = function() -- line: 416
        -- upvalues: v1 (ref), fn_1 (copy), list (copy)

        if v1 then
            fn_1(v1)

            for _, val in list do
                val()
            end
        end
    end

    fn()
    v26:GetPropertyChangedSignal("Text"):Connect(function() -- line: 426
        -- upvalues: v1 (ref), v26 (copy), fn (ref)

        if v1 then
            v1.BackgroundImageId = string.match(v26.Text, "%d+") or ""
            fn()
        end
    end)
    v27.Activated:Connect(function() -- line: 432
        -- upvalues: arg13 (copy), v1 (ref), v26 (copy), text (ref), ReplicatedStorage (copy), Theme (copy), copyData (copy), save (copy), warnPlayer (copy)

        arg13.Tap()

        if not v1 then
            return
        end

        local BackgroundImageId = string.match(v26.Text, "%d+")

        if not BackgroundImageId then
            warnPlayer(arg13, "Enter the number from an image's Roblox link.")
            arg13.Rerender()
        else
            v1.BackgroundImageId = BackgroundImageId
            save(arg13, v1, "Wallpaper saved")
        end
    end)
    v28.Activated:Connect(function() -- line: 446
        -- upvalues: arg13 (copy), v1 (ref), text (ref), Theme (copy), copyData (copy), ReplicatedStorage (copy), save (copy)

        arg13.Tap()

        if not v1 then
            return
        end

        v1.BackgroundImageId = ""
        save(arg13, v1, "Wallpaper cleared")
    end)
    arg13.Band(self, UDim2.fromOffset(choice, choice_1 + 304), v24, "Font", "Headings and text")
    local choice_3 = if Compact then math.floor((v24 - 20) / 3) else 132
    local difference = math.ceil(#Theme.FontList() / (if Compact then 3 else 4)) * 46 - 10
    local Parent = UI.box(
        {
            Parent = self,
            Position = UDim2.fromOffset(choice, choice_1 + 342),
            Size = UDim2.fromOffset(v24, difference)
        },
        {
            UI.new(
                "UIGridLayout",
                {
                    CellSize = UDim2.fromOffset(choice_3, 36),
                    CellPadding = UDim2.fromOffset(10, 10),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }
            )
        }
    )

    for key, val in Theme.FontList() do
        local matches = (v1.Font or "Default") == val.Id
        local dictionary = {
            Parent = Parent,
            LayoutOrder = key,
            Size = UDim2.fromOffset(choice_3, 36),
            TextSize = if Compact then Phone.Text.Small else 14
        }
        local choice = if matches then arg13.FilledButton(val.Name, dictionary) else arg13.PanelButton(
            val.Name,
            dictionary
        )

        if val.Font then
            choice.FontFace = Font.fromEnum(val.Font)
        end

        choice.Activated:Connect(function() -- line: 470
            -- upvalues: arg13 (copy), v1 (ref), val (copy), text (ref), Theme (copy), copyData (copy), ReplicatedStorage (copy), save (copy)

            arg13.Tap()

            if v1 then
                v1.Font = val.Id
                save(arg13, v1, `{val.Name} font saved`)
            end
        end)
    end

    arg13.PanelButton(
        "Reset to default",
        {
            Parent = self,
            Position = UDim2.fromOffset(choice, choice_1 + 342 + difference + 16),
            Size = UDim2.fromOffset(200, 38)
        }
    ).Activated:Connect(function() -- line: 480
        -- upvalues: arg13 (copy), copyData (copy), Theme (copy), v1 (ref), text (ref), ReplicatedStorage (copy), save (copy)

        arg13.Tap()
        local v29 = copyData(Theme.Default)
        v1 = nil
        save(arg13, v29, "Default theme restored")
    end)
    local sum = choice_1 + 342 + difference + 16 + 38 + 24
    arg13.Band(
        self,
        UDim2.fromOffset(choice, sum),
        v24,
        "Share theme",
        "Save it yourself or swap with friends"
    )

    local function codeBox(n5: number, t1: {[any]: any}) -- line: 490
        -- upvalues: self (ref), choice (copy), v24 (ref), choice_2 (copy), T (copy), UI (copy)

        local dictionary = {
            Parent = self,
            Position = UDim2.fromOffset(choice, n5),
            Size = UDim2.fromOffset(v24 - choice_2 - 10, 38),
            BackgroundColor3 = if T.IsLight then Color3.new(1, 1, 1) else Color3.new(0, 0, 0),
            BackgroundTransparency = if T.IsLight then 0.55 else 0.7,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            FontFace = T.MonoFont,
            TextSize = 13,
            TextColor3 = T.Ink,
            PlaceholderColor3 = T.Ink,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ClipsDescendants = true
        }

        for key, val in t1 do
            dictionary[key] = val
        end

        return UI.new("TextBox", dictionary, { UI.stroke(T.Ink, 0.6), UI.pad(0, 10, 0, 10) })
    end

    local v30 = codeBox(sum + 38, { Text = Theme.Encode(v23) or "", TextEditable = false })
    do
        local v31 = arg13.PanelButton(
            "Select",
            {
                Parent = self,
                Position = UDim2.fromOffset(choice + v24 - choice_2, sum + 38),
                Size = UDim2.fromOffset(choice_2, 38)
            }
        )
        hint(choice, sum + 82, "Your saved theme. Select it, then copy it (Ctrl+C) to keep it.")
        v31.Activated:Connect(function() -- line: 516
            -- upvalues: arg13 (copy), v30 (copy)

            arg13.Tap()
            v30:CaptureFocus()
            v30.SelectionStart = 1
            v30.CursorPosition = #v30.Text + 1
        end)
    end
    local v32 = codeBox(sum + 106, { Text = "", PlaceholderText = "Paste a theme code here" })
    local v33 = arg13.PanelButton(
        "Import",
        {
            Parent = self,
            Position = UDim2.fromOffset(choice + v24 - choice_2, sum + 106),
            Size = UDim2.fromOffset(choice_2, 38)
        }
    )
    hint(choice, sum + 150, "Importing applies the theme and saves it to your profile.")
    v33.Activated:Connect(function() -- line: 526
        -- upvalues: arg13 (copy), Theme (copy), v32 (copy), text (ref), ReplicatedStorage (copy), v1 (ref), copyData (copy), save (copy), warnPlayer (copy)

        arg13.Tap()
        local v34 = Theme.Decode(v32.Text)

        if not v34 then
            warnPlayer(arg13, "That is not a theme code. Copy the whole code and try again.")
            arg13.Rerender()
        else
            v1 = nil
            save(arg13, v34, "Theme imported")
        end
    end)
end

return track
