-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local FieldNotes = require(script.Parent.FieldNotes)
local GhostTeaser = require(script.Parent.GhostTeaser)
local Phone = require(script.Parent.Phone)
local t1 = {}
local dictionary = { Tab = "Ghosts", Ghost = nil, Tool = nil, ListScroll = {}, Entry = nil }

local function keepScroll(u1: userdata, s1: string) -- line: 23
    -- upvalues: dictionary (copy)

    local alternative = dictionary.ListScroll[s1] or 0
    task.defer(function() -- line: 25
        -- upvalues: u1 (copy), alternative (copy), dictionary (copy), s1 (copy)

        if u1.Parent then
            u1.CanvasPosition = Vector2.new(0, alternative)
            u1:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- line: 28
                -- upvalues: dictionary (copy), s1 (copy), u1 (copy)

                dictionary.ListScroll[s1] = u1.CanvasPosition.Y
            end)
        end
    end)
end

local dictionary_1 = {
    Keyboard = {
        { "Shift", "Sprint" },
        { "Ctrl", "Crouch" },
        { "Q", "Cycle tool" },
        { "G", "Drop tool" },
        { "T", "Flashlight" },
        { "R", "Mouse lock" },
        { "F", "Place video camera" },
        { "J", "Open journal" }
    },
    Controller = {
        { "A", "Place video camera" },
        { "X", "Pickup / interact" },
        { "Y", "Cycle tool" },
        { "B", "Drop tool" },
        { "RT", "Use tool" },
        { "LT", "Open journal" },
        { "LS", "Sprint" },
        { "RS", "Crouch" },
        { "LB", "Flashlight / rotate camera" }
    }
}

local function filedCount(arg1) -- line: 59
    -- upvalues: FieldNotes (copy)

    local count = 0

    for _, val in arg1 or {} do
        if FieldNotes.IsFiled(val) then
            count += 1
        end
    end

    return count
end

local function autoText(arg2, arg3) -- line: 69
    local dictionary = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        LineHeight = 1.15
    }

    for key, val in arg3 do
        dictionary[key] = val
    end

    return arg2.Text(dictionary)
end

local function autoBox(arg4, arg5, arg6) -- line: 83
    local dictionary = { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }

    for key, val in arg5 do
        dictionary[key] = val
    end

    return arg4.UI.box(dictionary, arg6)
end

local function kvRow(
    arg7,
    Parent: userdata,
    LayoutOrder: number,
    s2: string,
    Text: string?,
    n1: number?
) -- line: 95
    -- upvalues: autoBox (copy), autoText (copy)

    local Parent_1 = autoBox(
        arg7,
        { Parent = Parent, LayoutOrder = LayoutOrder },
        { arg7.UI.pad(10, 0, 10, 0) }
    )
    arg7.Rule({ Parent = Parent_1, Position = UDim2.fromOffset(0, -10) })
    arg7.Label(s2, { Parent = Parent_1, Size = UDim2.fromOffset(96, 18) })

    if Text then
        autoText(
            arg7,
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(106, 0),
                Size = UDim2.new(1, -106, 0, 0),
                Text = Text,
                TextSize = 16
            }
        )

        return Parent_1
    end

    arg7.Redaction(n1 or 200, { Parent = Parent_1, Position = UDim2.fromOffset(106, 3) })

    return Parent_1
end

local function notesSection(arg8, Parent: userdata, LayoutOrder: number, arg9, b1: boolean) -- line: 108
    -- upvalues: autoBox (copy), filedCount (copy), FieldNotes (copy), autoText (copy)

    local UI = arg8.UI

    if not arg9 or #arg9 == 0 then
        return
    end

    local Parent_1 = autoBox(
        arg8,
        { Parent = Parent, LayoutOrder = LayoutOrder },
        { UI.list(Enum.FillDirection.Vertical, 0) }
    )
    local v1 = UI.box({ Parent = Parent_1, LayoutOrder = 0, Size = UDim2.new(1, 0, 0, 40) })
    arg8.Band(
        v1,
        UDim2.fromOffset(0, 0),
        870,
        "Field notes",
        (("%* of %* filed"):format(filedCount(arg9), #arg9))
    )

    for key, val in arg9 do
        local Parent = autoBox(
            arg8,
            { Parent = Parent_1, LayoutOrder = key },
            { UI.pad(12, 0, 12, 0) }
        )
        arg8.Rule({ Parent = Parent, Position = UDim2.fromOffset(0, -12) })
        local v2 = FieldNotes.IsFiled(val)
        arg8.Label(
            string.format("No. %02d", key),
            {
                Parent = Parent,
                Size = UDim2.fromOffset(52, 18),
                TextTransparency = if v2 then arg8.UI.Ink.Dim else arg8.UI.Ink.Faint
            }
        )

        if v2 then
            autoText(
                arg8,
                {
                    Parent = Parent,
                    Position = UDim2.fromOffset(62, 0),
                    Size = UDim2.new(1, -62, 0, 0),
                    Text = val.Text,
                    TextSize = 16
                }
            )
        else
            local Parent_1 = autoBox(
                arg8,
                {
                    Parent = Parent,
                    Position = UDim2.fromOffset(62, 0),
                    Size = UDim2.new(1, -62, 0, 0)
                },
                { UI.list(Enum.FillDirection.Vertical, 6) }
            )

            for index = 1, 2 do
                local choice = if index == 1 then 0.86 - key % 3 * 0.06 else 0.5 + key % 4 * 0.08
                UI.new(
                    "Frame",
                    {
                        Parent = Parent_1,
                        LayoutOrder = index,
                        Size = UDim2.new(choice, 0, 0, 11),
                        BackgroundColor3 = arg8.T.Ink,
                        BackgroundTransparency = 0.82,
                        BorderSizePixel = 0
                    }
                )
            end

            local alternative = b1 or val.Debrief
            local Parent = UI.box(
                { Parent = Parent_1, LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 22) }
            )
            arg8.Stamp(
                "Sealed",
                UI.Report.Ruled,
                { Parent = Parent, Position = UDim2.fromOffset(0, 1) }
            )
            arg8.Label(
                ("%*%*"):format(val.How, if alternative then "  ·  filed at debrief" else ""),
                {
                    Parent = Parent,
                    Position = UDim2.fromOffset(84, 0),
                    Size = UDim2.new(1, -84, 1, 0)
                }
            )
        end
    end

    arg8.Rule({ Parent = Parent_1, LayoutOrder = #arg9 + 1 })
end

local function listButton(
    arg10,
    Parent: userdata,
    LayoutOrder: number,
    Text: string,
    s3: string?,
    b2: boolean,
    b3: boolean,
    callback: (...any) -> ...any
) -- line: 154
    local UI = arg10.UI
    local T = arg10.T
    local Parent_1 = UI.button(
        {
            Parent = Parent,
            LayoutOrder = LayoutOrder,
            Size = UDim2.new(1, -8, 0, 32),
            BackgroundColor3 = T.Raised,
            BackgroundTransparency = if b2 then 0 else 1
        },
        { UI.corner(UI.Radius), UI.pad(0, 8, 0, 12) }
    )

    if not b2 then
        Parent_1.MouseEnter:Connect(function() -- line: 164
            -- upvalues: Parent_1 (copy)

            Parent_1.BackgroundTransparency = 0.6
        end)
        Parent_1.MouseLeave:Connect(function() -- line: 167
            -- upvalues: Parent_1 (copy)

            Parent_1.BackgroundTransparency = 1
        end)
    end

    local v3 = arg10.Text(
        {
            Parent = Parent_1,
            Size = UDim2.new(1, -40, 1, 0),
            Text = Text,
            TextSize = 15,
            TextTransparency = if b2 then 0 elseif b3 then 0.6 else UI.Ink.Dim,
            TextWrapped = false,
            TextTruncate = Enum.TextTruncate.AtEnd
        }
    )

    if b3 then
        v3.AutomaticSize = Enum.AutomaticSize.X
        v3.Size = UDim2.fromOffset(0, 32)
        arg10.CrossOut(v3, -3).Size = UDim2.new(1, 8, 0, 2)
    end

    if s3 then
        arg10.Label(
            s3,
            {
                Parent = Parent_1,
                Size = UDim2.fromScale(1, 1),
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTransparency = UI.Ink.Faint
            }
        )
    end

    Parent_1.Activated:Connect(function() -- line: 189
        -- upvalues: arg10 (copy), callback (copy)

        arg10.Tap()
        callback()
    end)

    return Parent_1
end

local function scroller(arg11, Parent: userdata, Position: UDim2, Size: UDim2, n2: number) -- line: 196
    local UI = arg11.UI
    local T = arg11.T

    return UI.new(
        "ScrollingFrame",
        {
            Parent = Parent,
            Position = Position,
            Size = Size,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = T.Ink,
            ScrollBarImageTransparency = UI.Ink.Faint,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new()
        },
        { UI.list(Enum.FillDirection.Vertical, n2) }
    )
end

local function header(
    arg12,
    Parent: userdata,
    LayoutOrder: number,
    text: string,
    Image: string?,
    Text: string,
    s4: string?
) -- line: 212
    local UI = arg12.UI
    local T = arg12.T
    local Parent_1 = UI.box(
        { Parent = Parent, LayoutOrder = LayoutOrder, Size = UDim2.new(1, 0, 0, 92) }
    )
    local Parent = UI.new(
        "Frame",
        {
            Parent = Parent_1,
            Size = UDim2.fromOffset(88, 88),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 0.7,
            BorderSizePixel = 0
        },
        { UI.stroke(T.Ink, UI.Ink.Line) }
    )

    if Image and Image ~= "" then
        UI.new(
            "ImageLabel",
            {
                Parent = Parent,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Image = Image,
                ScaleType = Enum.ScaleType.Fit
            }
        )
    else
        arg12.Text(
            {
                Parent = Parent,
                Size = UDim2.fromScale(1, 1),
                Text = Text,
                Font = T.HeadFont,
                TextSize = 36,
                TextTransparency = UI.Ink.Dim,
                TextXAlignment = Enum.TextXAlignment.Center
            }
        )
    end

    arg12.Text(
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(108, 14),
            Size = UDim2.new(1, -108, 0, 38),
            Text = string.upper(text),
            Font = T.HeadFont,
            TextSize = 34,
            TextWrapped = false
        }
    )

    if s4 then
        arg12.Label(
            s4,
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(108, 56),
                Size = UDim2.new(1, -108, 0, 16)
            }
        )
    end
end

local function renderGhosts(arg13, u2: userdata) -- line: 249
    -- upvalues: dictionary (copy), FieldNotes (copy), filedCount (copy), scroller (copy), listButton (copy), GhostTeaser (copy), header (copy), autoText (copy), autoBox (copy), kvRow (copy), notesSection (copy), keepScroll (copy)

    local UI = arg13.UI
    local State = arg13.State
    local Data = arg13.Data
    local limit = Data.UpcomingCount()

    if not dictionary.Ghost then
        dictionary.Ghost = Data.GhostTypes[1]
    end

    local total = 0
    local total_1 = 0

    for _, val in FieldNotes.Ghosts do
        total += filedCount(val)
        total_1 += #val
    end

    local choice = if limit > 0 then ("  ·  %* UNIDENTIFIED"):format(limit) else ""
    arg13.SetMeta(
        (("%* ON FILE%*  ·  %* OF %* NOTES"):format(#Data.GhostTypes, choice, total, total_1))
    )
    do
        local v4 = scroller(
            arg13,
            u2,
            UDim2.fromOffset(0, 46),
            UDim2.fromOffset(210, u2.Size.Y.Offset - 46),
            2
        )
        keepScroll(v4, "Ghosts")

        for key, val in Data.GhostTypes do
            local sequence = FieldNotes.Ghosts[val]
            listButton(
                arg13,
                v4,
                key,
                val,
                if sequence then ("%*/%*"):format(filedCount(sequence), #sequence) else nil,
                dictionary.Ghost == val,
                State.IsOut(val),
                function() -- line: 268
                    -- upvalues: dictionary (copy), val (copy), arg13 (copy)

                    dictionary.Ghost = val
                    arg13.Rerender()
                end
            )
        end

        for index = 1, limit do
            local v5 = ("#unidentified%*"):format(index)
            local Ghost = v5
            listButton(
                arg13,
                v4,
                #Data.GhostTypes + index,
                string.format("Unidentified %02d", index),
                "?",
                dictionary.Ghost == v5,
                false,
                function() -- line: 275
                    -- upvalues: dictionary (copy), Ghost (copy), arg13 (copy)

                    dictionary.Ghost = Ghost
                    arg13.Rerender()
                end
            )
        end

        for index = 1, Data.TeaserCount do
            GhostTeaser.Card(
                arg13,
                v4,
                #Data.GhostTypes + limit + index,
                { Size = UDim2.new(1, -8, 0, 32), BackgroundTransparency = 1 },
                {
                    Position = UDim2.fromOffset(12, 0),
                    Size = UDim2.new(1, -20, 1, 0),
                    TextSize = 15
                }
            )
        end
    end
    local Parent = scroller(
        arg13,
        u2,
        UDim2.fromOffset(242, 46),
        UDim2.fromOffset(u2.Size.X.Offset - 242, u2.Size.Y.Offset - 46),
        16
    )
    UI.pad(0, 16, 24, 0).Parent = Parent
    local Ghost = dictionary.Ghost

    if string.sub(Ghost, 1, 1) == "#" then
        local alternative = tonumber(string.match(Ghost, "%d+")) or 1
        header(
            arg13,
            Parent,
            1,
            string.format("Unidentified %02d", alternative),
            nil,
            "?",
            "Classified"
        )
        autoText(
            arg13,
            {
                Parent = Parent,
                LayoutOrder = 2,
                Text = "Blair Inc. has opened a file on a new ghost. Its details stay classified until it is confirmed in the field.",
                TextSize = 17
            }
        )
        local v6 = autoBox(
            arg13,
            { Parent = Parent, LayoutOrder = 3 },
            { UI.list(Enum.FillDirection.Vertical, 0) }
        )
        kvRow(arg13, v6, 1, "Evidence", nil, 260)
        kvRow(arg13, v6, 2, "Strength", nil, 420)
        kvRow(arg13, v6, 3, "Weakness", nil, 360)

        return
    end

    local alternative = Data.GhostProfiles[Ghost] or {}
    header(
        arg13,
        Parent,
        1,
        Ghost,
        alternative.Image,
        string.sub(Ghost, 1, 1),
        if State.IsOut(Ghost) then "Ruled out by your evidence" else nil
    )
    autoText(
        arg13,
        { Parent = Parent, LayoutOrder = 2, Text = alternative.Description or "", TextSize = 17 }
    )
    do
        local Parent_1 = autoBox(
            arg13,
            { Parent = Parent, LayoutOrder = 3 },
            { UI.list(Enum.FillDirection.Vertical, 0) }
        )
        kvRow(
            arg13,
            Parent_1,
            1,
            "Evidence",
            table.concat(Data.GhostEvidence[Ghost] or {}, "  ·  ")
        )
        kvRow(arg13, Parent_1, 2, "Strength", alternative.Strength or "")
        kvRow(arg13, Parent_1, 3, "Weakness", alternative.Weakness or "")
        arg13.Rule({ Parent = Parent_1, LayoutOrder = 4 })
    end
    local Parent_1 = UI.box({ Parent = Parent, LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 34) })
    ;(if State.IsPicked(Ghost) then arg13.OutlineButton(
        "Clear guess",
        { Parent = Parent_1, Size = UDim2.fromOffset(150, 34) }
    ) else arg13.FilledButton("Name as guess", { Parent = Parent_1 })).Activated:Connect(
        function() -- line: 320
            -- upvalues: arg13 (copy), State (copy), Ghost (copy)

            arg13.Tap()
            State.TogglePick(Ghost)
        end
    )
    notesSection(arg13, Parent, 5, FieldNotes.Ghosts[Ghost], true)
end

local function renderTools(arg14, u3: userdata) -- line: 328
    -- upvalues: dictionary (copy), FieldNotes (copy), filedCount (copy), scroller (copy), listButton (copy), header (copy), autoText (copy), notesSection (copy), keepScroll (copy)

    local UI = arg14.UI
    local Data = arg14.Data

    if not dictionary.Tool and Data.Equipment[1] then
        dictionary.Tool = if FieldNotes.Tools["EMF Reader"] then "EMF Reader" else Data.Equipment[1].Name
    end

    local total = 0
    local total_1 = 0

    for _, val in FieldNotes.Tools do
        total += filedCount(val)
        total_1 += #val
    end

    arg14.SetMeta((("%* ITEMS  ·  %* OF %* NOTES"):format(#Data.Equipment, total, total_1)))
    local v7 = scroller(
        arg14,
        u3,
        UDim2.fromOffset(0, 46),
        UDim2.fromOffset(210, u3.Size.Y.Offset - 46),
        2
    )
    keepScroll(v7, "Tools")
    local v8

    for key, val in Data.Equipment do
        local sequence = FieldNotes.Tools[val.Name]

        if val.Name == dictionary.Tool then
            v8 = val
        end

        listButton(
            arg14,
            v7,
            key,
            val.Name,
            if sequence then ("%*/%*"):format(filedCount(sequence), #sequence) else nil,
            dictionary.Tool == val.Name,
            false,
            function() -- line: 348
                -- upvalues: dictionary (copy), val (copy), arg14 (copy)

                dictionary.Tool = val.Name
                arg14.Rerender()
            end
        )
    end

    if not v8 then
        return
    end

    local Parent = scroller(
        arg14,
        u3,
        UDim2.fromOffset(242, 46),
        UDim2.fromOffset(u3.Size.X.Offset - 242, u3.Size.Y.Offset - 46),
        16
    )
    UI.pad(0, 16, 24, 0).Parent = Parent
    local text = ""

    for key in string.gmatch(v8.Name, "%S+") do
        text ..= string.sub(key, 1, 1)
    end

    header(arg14, Parent, 1, v8.Name, v8.Image, string.sub(text, 1, 2), nil)
    autoText(arg14, { Parent = Parent, LayoutOrder = 2, Text = v8.Description, TextSize = 17 })
    notesSection(arg14, Parent, 3, FieldNotes.Tools[v8.Name], false)
end

local function renderControls(arg15, u4: userdata) -- line: 368
    -- upvalues: scroller (copy), autoBox (copy), dictionary_1 (copy)

    local UI = arg15.UI
    arg15.SetMeta("")
    local Parent = scroller(
        arg15,
        u4,
        UDim2.fromOffset(0, 46),
        UDim2.fromOffset(u4.Size.X.Offset, u4.Size.Y.Offset - 46),
        18
    )

    for key, val in { "Keyboard", "Controller" } do
        local Parent_1 = autoBox(
            arg15,
            { Parent = Parent, LayoutOrder = key },
            { UI.list(Enum.FillDirection.Vertical, 0) }
        )
        arg15.Label(val, { Parent = Parent_1, LayoutOrder = 0, Size = UDim2.new(1, 0, 0, 24) })

        for key, val in dictionary_1[val] do
            local Parent = UI.box(
                { Parent = Parent_1, LayoutOrder = key, Size = UDim2.new(0, 520, 0, 36) }
            )
            arg15.Rule({ Parent = Parent })
            arg15.Text(
                {
                    Parent = Parent,
                    Position = UDim2.fromOffset(0, 1),
                    Size = UDim2.fromOffset(110, 35),
                    Text = val[1],
                    Font = arg15.T.MonoFont,
                    TextSize = 13,
                    TextTransparency = UI.Ink.Dim
                }
            )
            arg15.Text(
                {
                    Parent = Parent,
                    Position = UDim2.fromOffset(120, 1),
                    Size = UDim2.fromOffset(400, 35),
                    Text = val[2],
                    TextSize = 16
                }
            )
        end
    end
end

local function phoneList(u5: userdata, arg16, t2: {[any]: any}, n3: number?) -- line: 394
    -- upvalues: dictionary (copy), Phone (copy), GhostTeaser (copy)

    local choice = if dictionary.Tab == "Ghosts" then arg16.Data.TeaserCount else 0
    local Parent

    if n3 then
        Parent = Phone.Scroll(arg16, u5, "Guide" .. dictionary.Tab)
        Phone.Grid(Parent, n3, 44, 6)
    else
        Parent = Phone.FitGrid(arg16, u5, "Guide" .. dictionary.Tab, 0, #t2 + choice)
    end

    for key, val in t2 do
        local conditional = dictionary.Tab == "Ghosts" and arg16.State.IsOut(val)
        local v9 = Phone.Button(
            arg16,
            val,
            false,
            {
                Parent = Parent,
                Name = val,
                LayoutOrder = key,
                TextSize = if n3 then Phone.Text.Body else Phone.Text.Button,
                TextTransparency = if conditional then arg16.UI.Ink.Dim else 0,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )

        if conditional then
            v9.RichText = true
            v9.Text = ("<s>%*</s>"):format(val)
        end

        v9.Activated:Connect(function() -- line: 410
            -- upvalues: arg16 (copy), dictionary (copy), val (copy), Phone (copy)

            arg16.Tap()
            dictionary.Entry = val
            Phone.ResetScroll("GuideEntry")
            arg16.Rerender()
        end)
    end

    for index = 1, choice do
        GhostTeaser.Card(
            arg16,
            Parent,
            #t2 + index,
            {},
            {
                Font = arg16.T.HeadFont,
                TextSize = Phone.Text.Button,
                TextXAlignment = Enum.TextXAlignment.Center
            }
        )
    end
end

local function phoneEntry(Parent: userdata, arg17, Text: string, s5: string) -- line: 422
    -- upvalues: Phone (copy), dictionary (copy)

    Phone.Button(
        arg17,
        s5,
        false,
        { Parent = Parent, Name = "Back", Size = UDim2.fromOffset(92, 40) }
    ).Activated:Connect(function() -- line: 424
        -- upvalues: arg17 (copy), dictionary (copy)

        arg17.Tap()
        dictionary.Entry = nil
        arg17.Rerender()
    end)
    local choice = if dictionary.Tab == "Ghosts" then 112 else 0
    arg17.Text(
        {
            Parent = Parent,
            Position = UDim2.fromOffset(100, 0),
            Size = UDim2.new(1, -100 - choice, 0, 40),
            Text = Text,
            Font = arg17.T.HeadFont,
            TextSize = Phone.Text.Title,
            TextWrapped = false,
            TextTruncate = Enum.TextTruncate.AtEnd
        }
    )
    local Parent_1 = Phone.Scroll(arg17, Parent, "GuideEntry", 48)
    arg17.UI.list(Enum.FillDirection.Vertical, 8).Parent = Parent_1

    return Parent_1
end

local function phoneNotes(u6: userdata, arg18, n4: number, arg19) -- line: 436
    -- upvalues: Phone (copy), filedCount (copy), FieldNotes (copy)

    if not arg19 or #arg19 == 0 then
        return
    end

    Phone.Paragraph(
        arg18,
        u6,
        n4,
        ("Field notes (%* of %*)"):format(filedCount(arg19), #arg19),
        { Font = arg18.T.HeadFont }
    )

    for key, val in arg19 do
        local v10 = FieldNotes.IsFiled(val)
        Phone.Paragraph(
            arg18,
            u6,
            n4 + key,
            if v10 then val.Text else ("Sealed: %*"):format(val.How),
            { TextTransparency = if v10 then 0 else Phone.Dim }
        )
    end
end

local function phoneControls(u7: userdata, arg20) -- line: 447
    -- upvalues: Phone (copy), dictionary_1 (copy)

    local Parent = Phone.Scroll(arg20, u7, "GuideControls")
    arg20.UI.list(Enum.FillDirection.Vertical, 4).Parent = Parent
    local count = 0

    local function row(s6: string, s7: string) -- line: 451
        -- upvalues: count (ref), Phone (copy), arg20 (copy), Parent (copy)

        count += 1
        Phone.Row(arg20, Parent, count, s6, s7)
    end

    if Phone.IsTouch() then
        local conditional = _G.Settings and _G.Settings.JoystickSprint == false
        row("Walk", "Left thumb")
        row("Run", if conditional then "Sprint button" else "Push the stick all the way up")
        row("Look", "Drag on the right")
        row("Log evidence", "Tap: found, ruled out, blank")
        row("Guess a ghost", "Tap its name")
        row("Cross off a ghost", "Hold its name")

        return
    end

    for _, val in { "Keyboard", "Controller" } do
        for _, val_1 in dictionary_1[val] do
            row(val_1[2], (("%*: %*"):format(val, val_1[1])))
        end
    end
end

local function renderPhone(Parent: userdata, arg21) -- line: 472
    -- upvalues: dictionary (copy), phoneControls (copy), phoneEntry (copy), Phone (copy), phoneNotes (copy), FieldNotes (copy), phoneList (copy)

    local T = arg21.T
    local State = arg21.State
    local Data = arg21.Data
    arg21.Segment({ "Ghosts", "Tools", "Controls" }, dictionary.Tab, function(Tab) -- line: 474
        -- upvalues: dictionary (copy), arg21 (copy)

        dictionary.Tab = Tab
        dictionary.Entry = nil
        arg21.Rerender()
    end)

    if dictionary.Tab == "Controls" then
        phoneControls(Parent, arg21)

        return
    end

    if dictionary.Tab == "Tools" then
        local list = {}

        for _, val in Data.Equipment do
            if val.Name == dictionary.Entry then
                local v11 = phoneEntry(Parent, arg21, val.Name, "All tools")
                Phone.Paragraph(arg21, v11, 1, val.Description)
                phoneNotes(v11, arg21, 2, FieldNotes.Tools[val.Name])

                return
            end

            table.insert(list, val.Name)
        end

        phoneList(Parent, arg21, list, 2)

        return
    end

    local Entry = dictionary.Entry

    if not Entry then
        phoneList(Parent, arg21, Data.GhostTypes)

        return
    end

    local alternative = Data.GhostProfiles[Entry] or {}
    local v12 = phoneEntry(Parent, arg21, Entry, "All ghosts")
    local v13 = State.IsPicked(Entry)
    Phone.Button(
        arg21,
        if v13 then "Your guess" else "Guess this",
        v13,
        {
            Parent = Parent,
            Name = "Pick",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromOffset(104, 40)
        }
    ).Activated:Connect(function() -- line: 504
        -- upvalues: arg21 (copy), State (copy), Entry (copy)

        arg21.Tap()
        State.TogglePick(Entry)
    end)
    Phone.Paragraph(
        arg21,
        v12,
        1,
        table.concat(Data.GhostEvidence[Entry] or {}, ", "),
        { Font = T.HeadFont }
    )
    Phone.Paragraph(arg21, v12, 2, alternative.Description or "")
    Phone.Paragraph(
        arg21,
        v12,
        3,
        ("<b>Strength:</b> %*"):format(alternative.Strength or ""),
        { RichText = true }
    )
    Phone.Paragraph(
        arg21,
        v12,
        4,
        ("<b>Weakness:</b> %*"):format(alternative.Weakness or ""),
        { RichText = true }
    )
    phoneNotes(v12, arg21, 5, FieldNotes.Ghosts[Entry])
end

function t1.Render(Parent: userdata, arg22, _: string) -- line: 516
    -- upvalues: renderPhone (copy), dictionary (copy), renderGhosts (copy), renderTools (copy), renderControls (copy)

    if arg22.Compact then
        renderPhone(Parent, arg22)

        return
    end

    local UI = arg22.UI
    local _ = arg22.T
    local Parent_1 = UI.box({ Parent = Parent, Size = UDim2.new(1, 0, 0, 34) })

    for key, val in { "Ghosts", "Tools", "Controls" } do
        local matches = dictionary.Tab == val
        local dictionary_1 = {
            Parent = Parent_1,
            Position = UDim2.fromOffset((key - 1) * 146, 0),
            Size = UDim2.fromOffset(138, 34)
        }
        (if matches then arg22.FilledButton(val, dictionary_1) else arg22.PanelButton(
            val,
            dictionary_1
        )).Activated:Connect(function() -- line: 527
            -- upvalues: arg22 (copy), dictionary (copy), val (copy)

            arg22.Tap()
            dictionary.Tab = val
            arg22.Rerender()
        end)
    end

    if dictionary.Tab == "Ghosts" then
        renderGhosts(arg22, Parent)
    elseif dictionary.Tab == "Tools" then
        renderTools(arg22, Parent)
    else
        renderControls(arg22, Parent)
    end
end

return t1
