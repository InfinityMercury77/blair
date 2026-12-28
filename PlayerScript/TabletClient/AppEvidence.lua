-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local EvidenceInfo = require(script.Parent.EvidenceInfo)
local GhostTeaser = require(script.Parent.GhostTeaser)
local Phone = require(script.Parent.Phone)
local t1 = {}
local key = "Findings"
local v1 = 0
local dictionary = {
    ["EMF Level 5"] = "EMF 5",
    ["Freezing Temp."] = "Freezing",
    ["Ghost Writing"] = "Writing",
    ["SLS Anomaly"] = "SLS",
    ["Ultraviolet"] = "UV"
}
local dictionary_1 = {
    ["EMF Level 5"] = "EMF 5",
    ["Freezing Temp."] = "FREEZING",
    ["Ghost Orb"] = "ORB",
    ["Ghost Writing"] = "WRITING",
    ["SLS Anomaly"] = "SLS",
    ["Spirit Box"] = "SPIRIT BOX",
    Ultraviolet = "UV"
}

local function caseFile(s1: string) -- line: 58
    -- upvalues: ReplicatedStorage (copy)

    local CaseFile = ReplicatedStorage:FindFirstChild("CaseFile")
    local conditional = CaseFile and CaseFile:GetAttribute(s1)

    if typeof(conditional) == "string" and conditional ~= "" then
        return conditional
    end

    return nil
end

local function joinOr(list: {[any]: any}) -- line: 64
    if #list <= 1 then
        return list[1] or ""
    end

    return table.concat(list, ", ", 1, #list - 1) .. " or " .. list[#list]
end

local dictionary_2 = {
    Easy = "Rated low risk.",
    Medium = "Rated moderate risk.",
    Hard = "Rated high risk. Keep your sanity up.",
    Nightmare = "Rated severe risk. Do not split up.",
    Insanity = "Rated extreme risk. Trust nothing you see.",
    Pandemonium = "Classified: Pandemonium. Expect anything."
}

local function briefing(arg1, arg2, t2: {[any]: any}) -- line: 74
    -- upvalues: ReplicatedStorage (copy), dictionary_2 (copy), caseFile (copy), joinOr (copy)

    local list = {}
    local v2 = caseFile("GhostName")
    local v3 = caseFile("Age")
    local suffix = caseFile("Date")
    local text = caseFile("CauseOfDeath")
    local v4 = caseFile("Family")
    local joinedText = v2 and `<b>{v2}</b>` or "<b>The subject</b>"

    if v3 then
        joinedText ..= `, {v3}`
    end

    local joinedText_1 = joinedText .. "."

    if suffix or text then
        joinedText_1 ..= ` Died{if suffix then " " .. suffix else ""}{if text then ` <font color="{t2.Ruled}">({string.lower(
            text
        )})</font>` else ""}.`
    end

    if v4 then
        joinedText_1 ..= if v4 == "Has Family" then " Survived by family." else " No known family."
    end

    table.insert(list, joinedText_1)
    local v5 = caseFile("MapName")
    local key = caseFile("Difficulty")
    local joinedText = if v5 then `Activity reported at {v5}.` else "Activity reported on site."

    if key and dictionary_2[key] then
        joinedText ..= " " .. dictionary_2[key]
    end

    table.insert(list, joinedText)
    local list_1 = {}
    local list_2 = {}

    for _, val in arg2.Evidence do
        local v6 = arg1.Evidence[val]

        if v6 == 1 then
            table.insert(list_1, val)
        elseif v6 == -1 then
            table.insert(list_2, val)
        end
    end

    local v7 = arg1.Remaining()
    local v8

    if #list_1 == 0 and #list_2 == 0 then
        v8 = "No evidence logged yet. Every ghost on file is a suspect."
    else
        local text = ""

        if #list_1 > 0 then
            text ..= `Confirmed: <font color="{t2.Found}">{table.concat(list_1, ", ")}</font>. `
        end

        if #list_2 > 0 then
            text ..= `Ruled out: {table.concat(list_2, ", ")}. `
        end

        v8 = if #v7 == 0 then text .. "No known ghost fits. Review the log."
            elseif #v7 == 1 then text .. `Only one ghost fits: <b>{v7[1]}</b>.`
            elseif #v7 <= 4 then text .. `We are dealing with {joinOr(v7)}.`
            else text .. `{#v7} ghosts still fit.`
    end

    table.insert(list, v8)

    return table.concat(list, "\n\n")
end

local function evidenceCell(
    arg3,
    Parent: userdata,
    Name: string,
    Position: UDim2,
    Size: UDim2,
    callback: (...any) -> ...any
) -- line: 137
    -- upvalues: dictionary_1 (copy)

    local T = arg3.T
    local UI = arg3.UI
    local State = arg3.State
    local Report = UI.Report
    local alternative = State.Evidence[Name] or 0
    local matches = alternative == -1
    local TextColor3 = if alternative == 1 then Report.Found
        elseif matches then Report.Ruled
        else T.Ink
    local choice = if matches then 0.6 else 0
    local v9 = UI.stroke(
        if alternative == 0 then T.Line else TextColor3,
        choice,
        if alternative == 1 then 2 else 1
    )
    local BackgroundTransparency = if alternative == 1 then 0.72 elseif matches then 1 else 0
    local choice_1 = if alternative == 1 then Report.Found else T.Raised
    local Parent_1 = UI.button(
        {
            Parent = Parent,
            Name = Name,
            Position = Position,
            Size = Size,
            BackgroundColor3 = choice_1,
            BackgroundTransparency = BackgroundTransparency
        },
        { UI.corner(UI.Radius), v9 }
    )

    if not matches then
        UI.sheen(0.9).Parent = Parent_1
        arg3.Raise(
            Parent_1,
            v9,
            BackgroundTransparency,
            if alternative == 1 then 0.62 else 0,
            choice,
            if alternative == 0 then {
                Rest = choice_1,
                Hot = choice_1:Lerp(T.Ink, 0.08),
                StrokeRest = T.Line,
                StrokeHot = T.Accent
            } else nil
        )
    end

    do
        local v10 = arg3.Text(
            {
                Parent = Parent_1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(0, 22),
                AutomaticSize = Enum.AutomaticSize.X,
                Text = dictionary_1[Name] or Name,
                Font = T.HeadFont,
                TextSize = 14,
                TextColor3 = TextColor3,
                TextTransparency = if matches then 0.5 else 0,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextWrapped = false
            }
        )

        if matches then
            arg3.CrossOut(v10, -6).Size = UDim2.new(1, 8, 0, 3)
        end

        Parent_1.MouseEnter:Connect(function() -- line: 182
            -- upvalues: matches (copy), Parent_1 (copy), callback (copy), Name (copy)

            if matches then
                Parent_1.BackgroundTransparency = 0.9
            end

            callback(Name)
        end)
        Parent_1.MouseLeave:Connect(function() -- line: 188
            -- upvalues: matches (copy), Parent_1 (copy), callback (copy)

            if matches then
                Parent_1.BackgroundTransparency = 1
            end

            callback(nil)
        end)
        Parent_1.SelectionGained:Connect(function() -- line: 194
            -- upvalues: callback (copy), Name (copy)

            callback(Name)
        end)
    end
    local fn = arg3.OnHold(Parent_1, function() -- line: 197
        -- upvalues: arg3 (copy), State (copy), Name (copy)

        arg3.Tap()
        State.CycleEvidence(Name, true)
    end)
    Parent_1.Activated:Connect(function() -- line: 201
        -- upvalues: fn (copy), arg3 (copy), State (copy), Name (copy)

        if fn() then
            return
        end

        arg3.Tap()
        State.CycleEvidence(Name)
    end)
    Parent_1.MouseButton2Click:Connect(function() -- line: 208
        -- upvalues: arg3 (copy), State (copy), Name (copy)

        arg3.Tap()
        State.CycleEvidence(Name, true)
    end)
    arg3.OnSecondary(Parent_1, function() -- line: 212
        -- upvalues: arg3 (copy), State (copy), Name (copy)

        arg3.Tap()
        State.CycleEvidence(Name, true)
    end)

    return Parent_1
end

local function suspectCard(
    arg4,
    Parent: userdata,
    Name: string,
    LayoutOrder: number,
    callback: (...any) -> ...any
) -- line: 221
    local T = arg4.T
    local UI = arg4.UI
    local State = arg4.State
    local Report = UI.Report
    local v11 = State.IsOut(Name)
    local v12 = State.IsPicked(Name)
    local alternative = v12 or not v11
    local v13 = State.VotersFor(Name)
    local BackgroundTransparency = if v12 then 0.7 elseif v11 then 1 else 0
    local choice = if v12 or not v11 then 0 else 0.4
    local choice_1 = if v12 then Report.Found else T.Raised
    local v14 = UI.stroke(if v12 then Report.Found else T.Line, choice, if v12 then 2 else 1)
    local Parent_1 = UI.button(
        {
            Parent = Parent,
            Name = Name,
            LayoutOrder = LayoutOrder,
            BackgroundColor3 = choice_1,
            BackgroundTransparency = BackgroundTransparency
        },
        { UI.corner(UI.Radius), v14, UI.pad(0, 8, 0, 10) }
    )

    if alternative then
        UI.sheen(0.9).Parent = Parent_1
        arg4.Raise(
            Parent_1,
            v14,
            BackgroundTransparency,
            if v12 then 0.6 else 0,
            choice,
            if v12 then nil else {
                Rest = choice_1,
                Hot = choice_1:Lerp(T.Ink, 0.08),
                StrokeRest = T.Line,
                StrokeHot = T.Accent
            }
        )
    end

    local minimum = math.min(#v13, 4)
    local choice = if minimum > 0 then (minimum - 1) * 15 + 24 else 0
    local v15 = arg4.Text(
        {
            Parent = Parent_1,
            Size = UDim2.new(1, -(choice + 4), 1, 0),
            Text = string.upper(Name),
            Font = T.HeadFont,
            TextSize = 17,
            TextColor3 = if v12 then Report.Found else T.Ink,
            TextTransparency = if alternative then 0 else 0.62,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextWrapped = false
        }
    )

    if not alternative then
        v15.AutomaticSize = Enum.AutomaticSize.X
        v15.Size = UDim2.new(0, 0, 1, 0)
        arg4.CrossOut(v15, -4).Size = UDim2.new(1, 10, 0, 3)
    end

    for index = 1, minimum do
        local v16 = v13[index]
        local part = arg4.Face(v16.Player, 24, v16.IsLocal, if v12 then Report.Found else nil)
        part.AnchorPoint = Vector2.new(1, 0.5)
        part.Position = UDim2.new(1, -(minimum - index) * 15, 0.5, 0)
        part.ZIndex = index + 2
        part.Parent = Parent_1
    end

    Parent_1.MouseEnter:Connect(function() -- line: 277
        -- upvalues: alternative (copy), Parent_1 (copy), callback (copy), Name (copy)

        if not alternative then
            Parent_1.BackgroundTransparency = 0.9
        end

        callback(Name)
    end)
    Parent_1.MouseLeave:Connect(function() -- line: 283
        -- upvalues: alternative (copy), Parent_1 (copy), BackgroundTransparency (copy), callback (copy)

        if not alternative then
            Parent_1.BackgroundTransparency = BackgroundTransparency
        end

        callback(nil)
    end)
    Parent_1.SelectionGained:Connect(function() -- line: 289
        -- upvalues: callback (copy), Name (copy)

        callback(Name)
    end)
    local fn = arg4.OnHold(Parent_1, function() -- line: 292
        -- upvalues: arg4 (copy), State (copy), Name (copy)

        arg4.Tap()
        State.ToggleCross(Name)
    end)
    Parent_1.Activated:Connect(function() -- line: 296
        -- upvalues: fn (copy), arg4 (copy), State (copy), Name (copy)

        if fn() then
            return
        end

        arg4.Tap()
        State.CycleGhost(Name)
    end)
    Parent_1.MouseButton2Click:Connect(function() -- line: 303
        -- upvalues: arg4 (copy), State (copy), Name (copy)

        arg4.Tap()
        State.ToggleCross(Name)
    end)
    arg4.OnSecondary(Parent_1, function() -- line: 307
        -- upvalues: arg4 (copy), State (copy), Name (copy)

        arg4.Tap()
        State.ToggleCross(Name)
    end)

    return Parent_1
end

local function phoneCell(
    arg5,
    Parent: userdata,
    Name: string,
    LayoutOrder: number,
    Text: string,
    t3: {[any]: any},
    callback: (...any) -> ...any,
    callback_1: (...any) -> ...any
) -- line: 315
    -- upvalues: Phone (copy)

    local T = arg5.T
    local UI = arg5.UI
    local v17 = UI.button(
        {
            Parent = Parent,
            Name = Name,
            LayoutOrder = LayoutOrder,
            BackgroundColor3 = t3.Fill or T.Raised,
            BackgroundTransparency = if t3.Flat then 1 else 0,
            Text = Text,
            RichText = true,
            FontFace = T.HeadFont,
            TextSize = Phone.Text.Button,
            TextColor3 = t3.Color or T.Ink,
            TextTransparency = if t3.Flat then UI.Ink.Dim else 0,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd
        },
        {
            UI.corner(UI.Radius),
            UI.stroke(t3.Line or T.Line, if t3.Flat then 0.6 else 0, if t3.Line then 2 else 1)
        }
    )

    local function hold() -- line: 332
        -- upvalues: arg5 (copy), callback_1 (copy)

        arg5.Tap()
        callback_1()
    end

    local fn = arg5.OnHold(v17, hold)
    v17.Activated:Connect(function() -- line: 337
        -- upvalues: fn (copy), arg5 (copy), callback (copy)

        if not fn() then
            arg5.Tap()
            callback()
        end
    end)
    v17.MouseButton2Click:Connect(hold)
    arg5.OnSecondary(v17, hold)

    return v17
end

local function phoneFindings(Parent: userdata, arg6) -- line: 348
    -- upvalues: Phone (copy), dictionary (copy), phoneCell (copy), v1 (ref), GhostTeaser (copy)

    local T = arg6.T
    local UI = arg6.UI
    local State = arg6.State
    local Data = arg6.Data
    local Report = UI.Report
    local Parent_1 = UI.box({ Parent = Parent, Name = "Log", Size = UDim2.new(1, 0, 0, 72) })
    Phone.Grid(Parent_1, 4, 34, 4)

    for key, val in Data.Evidence do
        local alternative = State.Evidence[val] or 0
        local alternative_1 = dictionary[val] or val
        local choice = if alternative == 1 then Report.Found
            elseif alternative == -1 then Report.Ruled
            else nil
        phoneCell(
            arg6,
            Parent_1,
            val,
            key,
            if alternative == 1 then `✓ {alternative_1}`
                elseif alternative == -1 then `<s>{alternative_1}</s>`
                else alternative_1,
            { Fill = if choice then T.Card else T.Raised, Color = choice, Line = choice },
            function() -- line: 362
                -- upvalues: State (copy), val (copy)

                State.CycleEvidence(val)
            end,
            function() -- line: 364
                -- upvalues: State (copy), val (copy)

                State.CycleEvidence(val, true)
            end
        )
    end

    local matches = os.clock() < v1
    Phone.Button(
        arg6,
        if matches then "Sure?" else "Clear",
        false,
        {
            Parent = Parent_1,
            Name = "Clear",
            LayoutOrder = #Data.Evidence + 1,
            BackgroundColor3 = T.Surface,
            TextColor3 = if matches then Report.Ruled else T.Ink,
            TextTransparency = if matches then 0 else Phone.Dim
        }
    ).Activated:Connect(function() -- line: 377
        -- upvalues: arg6 (copy), v1 (ref), State (copy)

        arg6.Tap()

        if os.clock() < v1 then
            v1 = 0
            State.ClearEvidence()
        else
            local sum = os.clock() + 3
            v1 = sum
            arg6.Rerender()
            task.delay(3.05, function() -- line: 387
                -- upvalues: v1 (ref), sum (copy), arg6 (copy)

                if v1 == sum then
                    v1 = 0
                    arg6.Rerender()
                end
            end)
        end
    end)
    do
        local v18 = State.IsDoubleTrouble()
        arg6.Text(
            {
                Parent = Parent,
                Position = UDim2.fromOffset(0, 73),
                Size = UDim2.fromOffset(110, 18),
                Text = `{#State.Remaining()} of {#Data.GhostTypes} left`,
                Font = T.HeadFont,
                TextSize = Phone.Text.Small
            }
        )
        arg6.Text(
            {
                Parent = Parent,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 73),
                Size = UDim2.new(1, -110, 0, 18),
                Text = if v18 then "Double Trouble: guess two"
                    elseif arg6.Touch then "Tap to guess, again to cross off"
                    else "Click to guess, again to cross off",
                TextSize = Phone.Text.Small,
                TextColor3 = if v18 then Report.Pending else T.Ink,
                TextTransparency = if v18 then 0 else Phone.Dim,
                TextXAlignment = Enum.TextXAlignment.Right
            }
        )
    end
    local v19 = Phone.FitGrid(arg6, Parent, "Suspects", 94, #Data.GhostTypes + Data.TeaserCount)

    for key, val in Data.GhostTypes do
        local v20 = State.IsPicked(val)
        local Flat = State.IsOut(val)
        local Parent = phoneCell(
            arg6,
            v19,
            val,
            if State.IsOutByEvidence(val) then key + #Data.GhostTypes else key,
            if Flat then `<s>{val}</s>` else val,
            {
                Fill = if v20 then Report.Found else nil,
                Color = if not v20 then nil
                    elseif T.IsLight then Color3.new(1, 1, 1)
                    else Color3.fromRGB(15, 20, 15),
                Line = if v20 then Report.Found else nil,
                Flat = Flat
            },
            function() -- line: 420
                -- upvalues: State (copy), val (copy)

                State.CycleGhost(val)
            end,
            function() -- line: 422
                -- upvalues: State (copy), val (copy)

                State.ToggleCross(val)
            end
        )
        local count = 0

        for _, val in State.VotersFor(val) do
            if not val.IsLocal and count < 3 then
                local part = arg6.Face(val.Player, 14, false)
                part.AnchorPoint = Vector2.new(1, 0)
                part.Position = UDim2.new(1, -2 - count * 11, 0, 2)
                part.ZIndex = 3
                part.Parent = Parent
                count += 1
            end
        end
    end

    for index = 1, Data.TeaserCount do
        GhostTeaser.Card(
            arg6,
            v19,
            #Data.GhostTypes * 2 + index,
            {},
            {
                Font = T.HeadFont,
                TextSize = Phone.Text.Button,
                TextXAlignment = Enum.TextXAlignment.Center
            }
        )
    end
end

local function phoneReport(u1: userdata, arg7) -- line: 447
    -- upvalues: Phone (copy), ReplicatedStorage (copy), briefing (copy), caseFile (copy)

    local T = arg7.T
    local UI = arg7.UI
    local State = arg7.State
    local Data = arg7.Data
    local Report = UI.Report
    local Parent = Phone.Scroll(arg7, u1, "Report")
    UI.list(Enum.FillDirection.Vertical, 6).Parent = Parent
    local Parent_1 = UI.box(
        {
            Parent = Parent,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 96),
            AutomaticSize = Enum.AutomaticSize.Y
        }
    )
    local suffix = caseFile("PortraitId")
    do
        local Parent = UI.new(
            "ImageLabel",
            {
                Parent = Parent_1,
                Size = UDim2.fromOffset(80, 96),
                BackgroundColor3 = Color3.fromRGB(232, 226, 210),
                BorderSizePixel = 0,
                Image = if suffix then "rbxassetid://" .. suffix else "",
                ScaleType = Enum.ScaleType.Crop
            },
            { UI.corner(6) }
        )

        if not suffix then
            arg7.Text(
                {
                    Parent = Parent,
                    Size = UDim2.fromScale(1, 1),
                    Text = "No portrait",
                    TextSize = Phone.Text.Small,
                    TextColor3 = Color3.fromRGB(60, 56, 50),
                    TextXAlignment = Enum.TextXAlignment.Center
                }
            )
        end
    end
    local v21 = UI.box(
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(90, 0),
            Size = UDim2.new(1, -90, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        },
        { UI.list(Enum.FillDirection.Vertical, 0) }
    )
    Phone.Paragraph(
        arg7,
        v21,
        1,
        caseFile("GhostName") or "Unknown subject",
        { Font = T.HeadFont, TextSize = Phone.Text.Title }
    )
    Phone.Paragraph(
        arg7,
        v21,
        2,
        briefing(
            State,
            Data,
            { Found = "#" .. Report.Found:ToHex(), Ruled = "#" .. Report.Ruled:ToHex() }
        ),
        { RichText = true, TextSize = Phone.Text.Label }
    )
    Phone.Paragraph(
        arg7,
        Parent,
        2,
        "Team guesses",
        { Font = T.HeadFont, TextSize = Phone.Text.Label }
    )

    for key, val in State.TeamVotes() do
        local matches = #val.Picks > 0
        local Parent_1 = Phone.Card(
            arg7,
            { Parent = Parent, LayoutOrder = 2 + key, Size = UDim2.new(1, 0, 0, 38) }
        )
        local part = arg7.Face(val.Player, 26, val.IsLocal)
        part.Position = UDim2.fromOffset(8, 6)
        part.Parent = Parent_1
        arg7.Text(
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(42, 0),
                Size = UDim2.new(0.5, -42, 1, 0),
                Text = if val.IsLocal then "You" else val.Player.DisplayName,
                TextSize = Phone.Text.Button,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
        arg7.Text(
            {
                Parent = Parent_1,
                Position = UDim2.fromScale(0.5, 0),
                Size = UDim2.new(0.5, -12, 1, 0),
                Text = if matches then table.concat(val.Picks, " + ") else "No guess yet",
                Font = T.HeadFont,
                TextSize = Phone.Text.Button,
                TextColor3 = if matches then Report.Found else T.Ink,
                TextTransparency = if matches then 0 else Phone.Dim,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
    end
end

local function phoneObjectives(u2: userdata, arg8) -- line: 495
    -- upvalues: Phone (copy)

    local T = arg8.T
    local UI = arg8.UI
    local State = arg8.State
    local Report = UI.Report
    local Parent = Phone.Scroll(arg8, u2, "Objectives")
    UI.list(Enum.FillDirection.Vertical, 8).Parent = Parent

    if #State.Objectives == 0 then
        Phone.Paragraph(arg8, Parent, 1, "No objectives on this contract yet.")
    end

    for key, val in State.Objectives do
        local matches = State.ObjectiveDone[val] == true
        local Parent_1 = Phone.Card(
            arg8,
            { Parent = Parent, LayoutOrder = key, Size = UDim2.new(1, 0, 0, 54) },
            if matches then Report.Found else nil
        )
        local Parent = arg8.Text(
            {
                Parent = Parent_1,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 12, 0.5, 0),
                Size = UDim2.fromOffset(22, 22),
                Text = if matches then "✓" else "",
                Font = T.HeadFont,
                TextSize = Phone.Text.Button,
                TextColor3 = Report.Found,
                TextXAlignment = Enum.TextXAlignment.Center
            }
        )
        UI.corner(5).Parent = Parent
        UI.stroke(if matches then Report.Found else T.Ink, if matches then 0 else 0.4, 2).Parent = Parent
        arg8.Text(
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(46, 2),
                Size = UDim2.new(1, -56, 1, -4),
                Text = val,
                TextSize = Phone.Text.Body,
                TextColor3 = if matches then Report.Found else T.Ink,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
    end
end

local dictionary = {
    Findings = phoneFindings,
    Report = phoneReport,
    ["Objectives"] = phoneObjectives
}

function t1.Render(self: userdata, arg9, _: string) -- line: 529
    -- upvalues: key (ref), dictionary (copy), ReplicatedStorage (copy), Players (copy), briefing (copy), EvidenceInfo (copy), evidenceCell (copy), suspectCard (copy), GhostTeaser (copy), caseFile (copy)

    if arg9.Compact then
        arg9.Segment({ "Findings", "Report", "Objectives" }, key, function(arg10) -- line: 531
            -- upvalues: key (ref), arg9 (copy)

            key = arg10
            arg9.Rerender()
        end)
        dictionary[key](self, arg9)

        return
    end

    local T = arg9.T
    local UI = arg9.UI
    local State = arg9.State
    local Data = arg9.Data
    local Report = UI.Report
    local Offset = self.Size.Y.Offset
    local dictionary = { Found = "#" .. Report.Found:ToHex(), Ruled = "#" .. Report.Ruled:ToHex() }
    local list = { "CASE " .. (caseFile("ContractNumber") or "-----") }

    for _, val in { "MapName", "Difficulty" } do
        local text = caseFile(val)

        if text then
            table.insert(list, string.upper(text))
        end
    end

    local length = #Players:GetPlayers()
    table.insert(list, `{length} INVESTIGATOR{if length == 1 then "" else "S"}`)
    arg9.SetMeta(table.concat(list, "  ·  "))
    local sequence = State.TeamVotes()
    arg9.Band(self, UDim2.fromOffset(0, 0), 540, "Subject")
    local suffix = caseFile("PortraitId")
    do
        local Parent = UI.new(
            "Frame",
            {
                Parent = self,
                Position = UDim2.fromOffset(0, 36),
                Size = UDim2.fromOffset(180, 236),
                BackgroundColor3 = Color3.fromRGB(232, 226, 210),
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ClipsDescendants = true
            },
            { UI.stroke(T.Ink, 0.6), UI.shadow() }
        )

        if suffix then
            UI.new(
                "ImageLabel",
                {
                    Parent = Parent,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = 1,
                    Image = "rbxassetid://" .. suffix,
                    ScaleType = Enum.ScaleType.Crop
                }
            )
        else
            arg9.Label(
                "No portrait on file",
                {
                    Parent = Parent,
                    Size = UDim2.fromScale(1, 1),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextColor3 = Color3.fromRGB(60, 56, 50)
                }
            )
        end
    end
    do
        local text = caseFile("GhostName")
        arg9.Field(
            self,
            UDim2.fromOffset(196, 36),
            UDim2.fromOffset(344, 58),
            "Name of deceased",
            if text then string.upper(text) else nil,
            { TextSize = 24, RedactWidth = 170 }
        )
        arg9.Label(
            "Briefing",
            {
                Parent = self,
                Position = UDim2.fromOffset(196, 104),
                Size = UDim2.fromOffset(344, 14),
                TextSize = 10
            }
        )
        arg9.Text(
            {
                Parent = self,
                Position = UDim2.fromOffset(196, 122),
                Size = UDim2.fromOffset(344, 150),
                Text = briefing(State, Data, dictionary),
                RichText = true,
                TextSize = 15,
                LineHeight = 1.1,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextWrapped = true,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
    end
    local count = 0

    for _, val in sequence do
        if #val.Picks > 0 then
            count += 1
        end
    end

    arg9.Band(self, UDim2.fromOffset(0, 290), 540, "Calls", `{count} of {#sequence} named`)

    for key, val in sequence do
        local matches = #val.Picks > 0
        local Parent = UI.new(
            "Frame",
            {
                Parent = self,
                Position = UDim2.fromOffset(0, 326 + (key - 1) * 50),
                Size = UDim2.fromOffset(540, 44),
                BackgroundColor3 = if matches then Report.Found else T.Card,
                BackgroundTransparency = if matches then 0.86 else 0,
                BorderSizePixel = 0
            },
            {
                UI.corner(UI.Radius),
                UI.stroke(if matches then Report.Found else T.Line, if matches then 0.35 else 0)
            }
        )
        local part = arg9.Face(val.Player, 30, val.IsLocal)
        part.AnchorPoint = Vector2.new(0, 0.5)
        part.Position = UDim2.new(0, 8, 0.5, 0)
        part.Parent = Parent
        arg9.Label(
            if val.IsLocal then "You" else val.Player.DisplayName,
            {
                Parent = Parent,
                Position = UDim2.fromOffset(48, 0),
                Size = UDim2.new(0, 150, 1, 0),
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
        arg9.Text(
            {
                Parent = Parent,
                Position = UDim2.fromOffset(200, 0),
                Size = UDim2.new(1, -212, 1, 0),
                Text = if matches then string.upper(table.concat(val.Picks, " + ")) else "NOT NAMED",
                Font = T.HeadFont,
                TextSize = 20,
                TextColor3 = if matches then Report.Found else T.Ink,
                TextTransparency = if matches then 0 else UI.Ink.Faint,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextWrapped = false
            }
        )
    end

    local minimum = math.min(#sequence * 50 + 326 + 12, Offset - 96)
    local difference = Offset - minimum
    local Parent = UI.new(
        "Frame",
        {
            Parent = self,
            Name = "TourDetail",
            Position = UDim2.fromOffset(0, minimum),
            Size = UDim2.fromOffset(540, difference),
            BackgroundColor3 = T.Card,
            BackgroundTransparency = 0,
            BorderSizePixel = 0
        },
        { UI.corner(UI.Radius), UI.stroke(T.Line, 0) }
    )
    local v22 = arg9.Text(
        {
            Parent = Parent,
            Position = UDim2.fromOffset(12, 6),
            Size = UDim2.new(1, -24, 0, 24),
            Text = "",
            Font = T.HeadFont,
            TextSize = 17,
            TextWrapped = false,
            TextTruncate = Enum.TextTruncate.AtEnd
        }
    )
    local v23 = arg9.Text(
        {
            Parent = Parent,
            Position = UDim2.fromOffset(12, 30),
            Size = UDim2.new(1, -24, 1, -36),
            Text = "",
            RichText = true,
            TextSize = 14,
            LineHeight = 1.05,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true,
            TextTruncate = Enum.TextTruncate.AtEnd
        }
    )
    local joinedText = "#" .. Report.Pending:ToHex()

    local fn = function(text: string?) -- line: 688
        -- upvalues: EvidenceInfo (copy), v22 (copy), joinedText (copy), v23 (copy), State (copy), Data (copy), dictionary (copy), arg9 (copy)

        local conditional = text and EvidenceInfo[text]

        if conditional then
            v22.Text = string.upper(text)
            local Description = conditional.Description

            if conditional.Tip ~= "" then
                Description ..= `\n\n<font color="{joinedText}"><b>TIP</b></font>  {conditional.Tip}`
            end

            v23.Text = Description

            return
        end

        local text_1 = text or State.Picks[1]

        if text_1 and Data.GhostEvidence[text_1] then
            local list = {}

            for _, val in Data.GhostEvidence[text_1] do
                local v24 = State.Evidence[val]

                if v24 == 1 then
                    table.insert(list, `<font color="{dictionary.Found}">{val}</font>`)
                elseif v24 == -1 then
                    table.insert(list, `<font color="{dictionary.Ruled}"><s>{val}</s></font>`)
                else
                    table.insert(list, val)
                end
            end

            local list_1 = {}

            for _, val in State.VotersFor(text_1) do
                table.insert(list_1, if val.IsLocal then "You" else val.Player.DisplayName)
            end

            v22.Text = string.upper(text_1)
            v23.Text = table.concat(list, "  ·  ") .. (if #list_1 > 0 then `\n<font transparency="0.4">Named by {table.concat(
                list_1,
                ", "
            )}</font>` else "")
        else
            v22.Text = "POINT AT EVIDENCE OR A SUSPECT"
            v23.Text = `<font transparency="0.4">{if arg9.Touch then "Tap to log or name, again to rule out." else "Click to log or name, again to rule out."}</font>`
        end
    end

    fn(nil)
    do
        local sequence = State.Found()
        arg9.Band(self, UDim2.fromOffset(580, 0), 572, "Findings", `{#sequence} of 3 evidence`)

        for key, val in Data.Evidence do
            evidenceCell(
                arg9,
                self,
                val,
                UDim2.fromOffset(580 + (key - 1) * 82, 36),
                UDim2.fromOffset(74, 56),
                fn
            )
        end
    end
    do
        local sequence = State.Remaining()
        arg9.Band(
            self,
            UDim2.fromOffset(580, 110),
            572,
            "Suspects",
            `{#sequence} of {#Data.GhostTypes} remain`
        )
    end
    local v25 = UI.new(
        "ScrollingFrame",
        {
            Parent = self,
            Position = UDim2.fromOffset(578, 144),
            Size = UDim2.fromOffset(576, Offset - 144 - 52),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = T.Ink,
            ScrollBarImageTransparency = UI.Ink.Faint,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new()
        },
        {
            UI.new(
                "UIGridLayout",
                {
                    CellSize = UDim2.fromOffset(135, 48),
                    CellPadding = UDim2.fromOffset(10, 10),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }
            ),
            UI.pad(2, 2, 6, 2)
        }
    )

    for key, val in Data.GhostTypes do
        suspectCard(arg9, v25, val, key, fn)
    end

    for index = 1, Data.TeaserCount do
        GhostTeaser.Card(
            arg9,
            v25,
            #Data.GhostTypes + index,
            {},
            {
                Position = UDim2.fromOffset(10, 0),
                Size = UDim2.new(1, -18, 1, 0),
                Font = T.HeadFont,
                TextSize = 17
            }
        )
    end

    arg9.PanelButton(
        "Clear log",
        {
            Parent = self,
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.fromOffset(1152, Offset),
            Size = UDim2.fromOffset(130, 38)
        }
    ).Activated:Connect(function() -- line: 776
        -- upvalues: arg9 (copy), State (copy)

        arg9.Tap()
        State.ClearEvidence()
    end)

    if State.IsDoubleTrouble() then
        arg9.Stamp(
            "Double Trouble: name two",
            Report.Pending,
            {
                Parent = self,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromOffset(580, Offset - 8)
            }
        )
    end

    for key, val in {
        TourSubject = { 0, 0, 540, 272 },
        TourCalls = { 0, 290, 540, #sequence * 50 + 36 - 6 },
        TourFindings = { 580, 0, 572, 92 },
        TourSuspects = { 580, 110, 572, Offset - 110 - 52 }
    } do
        UI.box(
            {
                Parent = self,
                Name = key,
                Position = UDim2.fromOffset(val[1], val[2]),
                Size = UDim2.fromOffset(val[3], val[4]),
                ZIndex = 0
            }
        )
    end
end

return t1
