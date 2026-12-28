-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local RunService = game:GetService("RunService")
local MediaData = require(script.Parent.MediaData)
local Clock = require(script.Parent.Clock)
local Phone = require(script.Parent.Phone)
local track = {}
local dictionary = { Scroll = {}, Page = "Photos", Open = nil, ConfirmDelete = nil }
local lookup = {}
local dictionary_1
local count = 0
local list = {}
local connection

function track.Detach() -- line: 33
    -- upvalues: lookup (copy), list (copy)

    for _, val in lookup do
        val.Parent = nil
    end

    table.clear(list)
end

function track.Stop() -- line: 40
    -- upvalues: count (ref), dictionary_1 (ref), connection (ref)

    count += 1

    if dictionary_1 then
        for _, val in dictionary_1.Sounds do
            val:Destroy()
        end
    end

    dictionary_1 = nil

    if connection then
        connection:Disconnect()
        connection = nil
    end
end

local function hash(text: string) -- line: 54
    local factor = 5381

    for index = 1, #text do
        factor = (factor * 33 + string.byte(text, index)) % 2147483647
    end

    return factor
end

local function envelope(s1: string) -- line: 63
    -- upvalues: hash (copy)

    local v1 = hash(s1)

    local function random() -- line: 65
        -- upvalues: v1 (ref)

        v1 = v1 * 16807 % 2147483647

        return v1 / 2147483647
    end

    local list = {}
    local total = random() * 0.1 + 0.05

    while total < 0.92 do
        local sum = random() * 0.2 + 0.08
        table.insert(
            list,
            { total, math.min(0.98, total + sum), random() * 0.5 + 0.45, random() * 6 + 3 }
        )
        total += sum + 0.04 + random() * 0.14
    end

    local lookup = {}

    for index = 1, 84 do
        local quotient = (index - 0.5) / 84
        local factor = 0.03

        for _, val in list do
            if quotient >= val[1] and quotient <= val[2] then
                local quotient_1 = (quotient - val[1]) / (val[2] - val[1])
                factor = math.max(
                    factor,
                    val[3] * math.sin(3.141592653589793 * quotient_1) ^ 0.6 * (math.abs(
                        (math.sin(quotient * val[4] * 9))
                    ) * 0.5 + 0.5)
                )
            end
        end

        lookup[index] = math.min(1, factor * (random() * 0.25 + 0.75))
    end

    return lookup
end

local function format(n1: number) -- line: 91
    return string.format("%d:%04.1f", n1 // 60, n1 % 60)
end

local function trackKey(arg1, n2: number) -- line: 96
    if arg1.Id then
        return `r{arg1.Id}`
    end

    return `o{n2}`
end

local function canDelete(arg2) -- line: 100
    -- upvalues: Players (copy)

    return arg2.Id ~= nil and arg2.Recorder == Players.LocalPlayer
end

local function pressDelete(arg3, arg4, s2: string) -- line: 105
    -- upvalues: dictionary (copy), dictionary_1 (ref), track (copy), MediaData (copy)

    arg3.Tap()

    if dictionary.ConfirmDelete ~= arg4.Id then
        dictionary.ConfirmDelete = arg4.Id
        local Id = arg4.Id
        task.delay(3, function() -- line: 110
            -- upvalues: dictionary (copy), Id (copy), arg3 (copy)

            if dictionary.ConfirmDelete == Id then
                dictionary.ConfirmDelete = nil
                arg3.Rerender()
            end
        end)
    else
        dictionary.ConfirmDelete = nil

        if dictionary_1 and dictionary_1.Key == s2 then
            track.Stop()
        end

        MediaData.DeleteRecording(arg4.Id)
    end

    arg3.Rerender()
end

local function stopIfGone() -- line: 127
    -- upvalues: dictionary_1 (ref), MediaData (copy), track (copy), trackKey (copy)

    if not dictionary_1 then
        return
    end

    for key, val in MediaData.Recordings do
        if trackKey(val, key) == dictionary_1.Key then
            return
        end
    end

    track.Stop()
end

local function play(arg5, Key: string) -- line: 139
    -- upvalues: track (copy), count (ref), SoundService (copy), dictionary_1 (ref), connection (ref), RunService (copy), list (copy), format (copy)

    track.Stop()
    count += 1
    local Token = count
    local Sounds = {}
    local v2 = if typeof(arg5.Duration) == "number" and arg5.Duration > 0 then arg5.Duration else 4

    if
        typeof(arg5.StepCount) == "number"
        and arg5.StepCount > 1
        and typeof(arg5.StepInterval) == "number"
    then
        local clampedValue = math.clamp(math.floor(arg5.StepCount), 1, 8)
        local clampedValue_1 = math.clamp(arg5.StepInterval, 0.05, 2)
        v2 = (clampedValue - 1) * clampedValue_1 + 0.6
        task.spawn(function() -- line: 150
            -- upvalues: clampedValue (copy), Token (copy), count (ref), arg5 (copy), SoundService (copy), Sounds (copy), clampedValue_1 (copy)

            for _ = 1, clampedValue do
                if Token ~= count then
                    return
                end

                local Sound = Instance.new("Sound")
                Sound.SoundId = arg5.SoundId
                Sound.Parent = SoundService
                table.insert(Sounds, Sound)
                Sound:Play()
                local instance = Sound
                Sound.Ended:Connect(function() -- line: 160
                    -- upvalues: instance (copy)

                    instance:Destroy()
                end)
                task.wait(clampedValue_1)
            end
        end)
    else
        local Sound = Instance.new("Sound")
        Sound.SoundId = arg5.SoundId
        Sound.Parent = SoundService
        table.insert(Sounds, Sound)
        Sound:Play()
        task.spawn(function() -- line: 172
            -- upvalues: Sound (copy), Token (copy), count (ref), dictionary_1 (ref)

            local clockTime = os.clock()

            while not Sound.IsLoaded and os.clock() - clockTime < 2 do
                task.wait()
            end

            if Token == count and dictionary_1 and Sound.TimeLength > 0 then
                dictionary_1.Duration = math.clamp(Sound.TimeLength, 0.6, 30)
            end
        end)
    end

    dictionary_1 = {
        Key = Key,
        Started = os.clock(),
        Duration = math.clamp(v2, 0.6, 30),
        Sounds = Sounds,
        Token = Token
    }
    connection = RunService.Heartbeat:Connect(function() -- line: 183
        -- upvalues: dictionary_1 (ref), list (copy), track (copy), format (copy)

        local v3 = dictionary_1

        if not v3 then
            return
        end

        local difference = os.clock() - v3.Started
        local clampedValue = math.clamp(difference / v3.Duration, 0, 1)
        local v4 = list[v3.Key]

        if v4 then
            v4.Fill.Size = UDim2.new(clampedValue, 0, 1, 0)
            v4.Head.Position = UDim2.new(clampedValue, 0, 0, 0)
            v4.Clock.Text = `{format((math.min(difference, v3.Duration)))} / {format(v3.Duration)}`
        end

        if clampedValue >= 1 then
            track.Stop()
        end
    end)
end

local function photoViewport(arg6, arg7) -- line: 203
    -- upvalues: lookup (copy), MediaData (copy)

    local UI = arg6.UI
    local v5 = lookup[arg7.Key]

    if not v5 then
        v5 = UI.new(
            "ViewportFrame",
            {
                Name = "PhotoViewport",
                BackgroundColor3 = Color3.fromRGB(8, 8, 8),
                BorderSizePixel = 0,
                Ambient = Color3.fromRGB(150, 150, 150),
                LightColor = Color3.fromRGB(255, 255, 255)
            }
        )
        local callback = MediaData.Renderer()

        if callback then
            local Success, Result = pcall(
                callback,
                arg7.Id,
                arg7.Angle,
                arg7.Content,
                arg7.Subject,
                v5
            )

            if not Success then
                warn(`[Tablet] photo {arg7.Key} failed to render: {Result}`)
            end
        end

        lookup[arg7.Key] = v5
    end

    return v5
end

local function photoCard(arg8, Parent: userdata, LayoutOrder: number, arg9) -- line: 226
    -- upvalues: photoViewport (copy), Clock (copy), MediaData (copy)

    local UI = arg8.UI
    local T = arg8.T
    local Report = UI.Report
    local Parent_1 = UI.new(
        "Frame",
        {
            Parent = Parent,
            LayoutOrder = LayoutOrder,
            BackgroundColor3 = T.Card,
            BackgroundTransparency = 0,
            BorderSizePixel = 0
        },
        { UI.corner(UI.Radius), UI.stroke(T.Line, 0) }
    )
    do
        local part = photoViewport(arg8, arg9)
        part.Position = UDim2.fromOffset(8, 8)
        part.Size = UDim2.new(1, -16, 0, 150)
        part.Parent = Parent_1
        arg8.Stamp(
            arg9.Subject,
            if arg9.Fake then Report.Ruled else Report.Pending,
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(14, 14),
                ZIndex = 3,
                BackgroundColor3 = T.Card,
                BackgroundTransparency = 0
            }
        )
    end
    do
        local Parent = arg8.Label(
            if arg9.TakenAt then Clock.Format(arg9.TakenAt, true) else arg9.Taken,
            {
                Parent = Parent_1,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -14, 0, 134),
                Size = UDim2.fromOffset(110, 16),
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextColor3 = Color3.new(1, 1, 1),
                TextTransparency = 0,
                ZIndex = 3
            }
        )
        UI.new(
            "UIStroke",
            { Parent = Parent, Color = Color3.new(0, 0, 0), Thickness = 1.5, Transparency = 0.2 }
        )
    end
    local choice = if arg9.Photographer then arg9.Photographer.DisplayName else "Unknown"
    arg8.Label(
        `Exhibit P-{string.format("%02d", LayoutOrder)}  ·  {choice}`,
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(10, 163),
            Size = UDim2.new(1, -20, 0, 16),
            TextSize = 13,
            TextTransparency = 0.15,
            TextTruncate = Enum.TextTruncate.AtEnd
        }
    )
    local PhotoService = MediaData.PhotoService

    if arg9.CanVote and PhotoService then
        if arg9.Voting then
            local v6 = arg8.PanelButton(
                `Keep  {arg9.Keep}`,
                {
                    Parent = Parent_1,
                    Position = UDim2.fromOffset(10, 184),
                    Size = UDim2.new(0.5, -14, 0, 30),
                    TextSize = 14
                }
            )
            local v7 = arg8.PanelButton(
                `Remove  {arg9.Remove}`,
                {
                    Parent = Parent_1,
                    Position = UDim2.new(0.5, 4, 0, 184),
                    Size = UDim2.new(0.5, -14, 0, 30),
                    TextSize = 14,
                    TextColor3 = Report.Ruled
                }
            )
            v6.Activated:Connect(function() -- line: 255
                -- upvalues: arg8 (copy), PhotoService (copy), arg9 (copy)

                arg8.Tap()
                PhotoService:VoteKeep(arg9.Id)
            end)
            v7.Activated:Connect(function() -- line: 259
                -- upvalues: arg8 (copy), PhotoService (copy), arg9 (copy)

                arg8.Tap()
                PhotoService:VoteRemove(arg9.Id)
            end)
        else
            arg8.PanelButton(
                "Vote to remove",
                {
                    Parent = Parent_1,
                    Position = UDim2.fromOffset(10, 184),
                    Size = UDim2.new(1, -20, 0, 30),
                    TextSize = 14
                }
            ).Activated:Connect(function() -- line: 265
                -- upvalues: arg8 (copy), PhotoService (copy), arg9 (copy)

                arg8.Tap()
                PhotoService:StartPhotoRemovalVote(arg9.Id)
            end)
        end
    else
        arg8.Label(
            "Filed  ·  cannot be changed",
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(10, 190),
                Size = UDim2.new(1, -20, 0, 16),
                TextSize = 12,
                TextTransparency = UI.Ink.Dim
            }
        )
    end
end

local function recordingTrack(arg10, Parent: userdata, LayoutOrder: number, arg11) -- line: 275
    -- upvalues: Players (copy), dictionary_1 (ref), track (copy), play (copy), Clock (copy), dictionary (copy), pressDelete (copy), envelope (copy), list (copy), trackKey (copy), canDelete (copy)

    local UI = arg10.UI
    local T = arg10.T
    local key = trackKey(arg11, LayoutOrder)
    local conditional = canDelete(arg11)
    local choice = if conditional then 270 else 180
    local Parent_1 = UI.new(
        "Frame",
        {
            Parent = Parent,
            LayoutOrder = LayoutOrder,
            Size = UDim2.new(1, -4, 0, 150),
            BackgroundColor3 = T.Card,
            BackgroundTransparency = 0,
            BorderSizePixel = 0
        },
        { UI.corner(UI.Radius), UI.stroke(T.Line, 0) }
    )
    local conditional_1 = dictionary_1 ~= nil and dictionary_1.Key == key
    arg10.PanelButton(
        if conditional_1 then "Ⅱ" else "▶",
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(12, 12),
            Size = UDim2.fromOffset(40, 40),
            TextSize = 18
        }
    ).Activated:Connect(function() -- line: 291
        -- upvalues: arg10 (copy), dictionary_1 (ref), key (copy), track (copy), play (copy), arg11 (copy)

        arg10.Tap()

        if dictionary_1 and dictionary_1.Key == key then
            track.Stop()
        else
            play(arg11, key)
        end

        arg10.Rerender()
    end)
    arg10.Text(
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(64, 10),
            Size = UDim2.new(1, -choice, 0, 24),
            Text = string.upper(`REC {string.format("%02d", LayoutOrder)}  ·  {arg11.Name}`),
            Font = T.HeadFont,
            TextSize = 18,
            TextWrapped = false,
            TextTruncate = Enum.TextTruncate.AtEnd
        }
    )
    arg10.Label(
        `{arg11.Subject or "Recording"}  ·  taped {if arg11.TakenAt then Clock.Format(
            arg11.TakenAt,
            true
        ) else arg11.Taken}`,
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(64, 34),
            Size = UDim2.new(1, -choice, 0, 14),
            TextTruncate = Enum.TextTruncate.AtEnd
        }
    )
    local Clock = arg10.Label(
        "0:00.0",
        {
            Parent = Parent_1,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, if conditional then -104 else -14, 0, 18),
            Size = UDim2.fromOffset(104, 14),
            TextXAlignment = Enum.TextXAlignment.Right
        }
    )

    if conditional then
        local matches = dictionary.ConfirmDelete == arg11.Id
        arg10.PanelButton(
            if matches then "Confirm" else "Delete",
            {
                Parent = Parent_1,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -12, 0, 12),
                Size = UDim2.fromOffset(80, 30),
                TextSize = 14,
                TextColor3 = UI.Report.Ruled
            }
        ).Activated:Connect(function() -- line: 306
            -- upvalues: pressDelete (copy), arg10 (copy), arg11 (copy), key (copy)

            pressDelete(arg10, arg11, key)
        end)
    end

    local Parent = UI.new(
        "Frame",
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(44, 60),
            Size = UDim2.new(1, -56, 0, 80),
            BackgroundColor3 = T.Ink,
            BackgroundTransparency = 0.96,
            BorderSizePixel = 0,
            ClipsDescendants = true
        }
    )

    for _, val in {
        { "1.0", 0 },
        { "0.0", 15 },
        { "-1.0", 30 },
        { "1.0", 42 },
        { "0.0", 57 },
        { "-1.0", 72 }
    } do
        arg10.Label(
            val[1],
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(8, 60 + val[2]),
                Size = UDim2.fromOffset(30, 10),
                TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Right
            }
        )
    end

    local v8 = envelope(arg11.SoundId .. arg11.Name)

    for index = 0, 1 do
        local sum = index * 40 + 20
        UI.new(
            "Frame",
            {
                Parent = Parent,
                Position = UDim2.fromOffset(0, sum),
                Size = UDim2.new(1, 0, 0, 1),
                BackgroundColor3 = T.Ink,
                BackgroundTransparency = 0.7,
                BorderSizePixel = 0
            }
        )

        for key, val in v8 do
            local maximum = math.max(1, (math.floor(val * (if index == 1 then 0.92 else 1) * 17)))
            UI.new(
                "Frame",
                {
                    Parent = Parent,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new((key - 1) / 84, 0, 0, sum),
                    Size = UDim2.new(0.011904761904761904, -1, 0, maximum * 2),
                    BackgroundColor3 = T.Ink,
                    BackgroundTransparency = 0.45,
                    BorderSizePixel = 0
                }
            )
        end
    end

    UI.new(
        "Frame",
        {
            Parent = Parent,
            Position = UDim2.fromOffset(0, 40),
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = T.Ink,
            BackgroundTransparency = 0.6,
            BorderSizePixel = 0
        }
    )
    list[key] = {
        Fill = UI.new(
            "Frame",
            {
                Parent = Parent,
                Size = UDim2.new(0, 0, 1, 0),
                BackgroundColor3 = T.Ink,
                BackgroundTransparency = 0.82,
                BorderSizePixel = 0,
                ZIndex = 2
            }
        ),
        Head = UI.new(
            "Frame",
            {
                Parent = Parent,
                Size = UDim2.new(0, 2, 1, 0),
                BackgroundColor3 = T.Ink,
                BorderSizePixel = 0,
                ZIndex = 3
            }
        ),
        Clock = Clock
    }
end

local function column(arg12, Parent: userdata, Name: string, n3: number, n4: number) -- line: 348
    -- upvalues: dictionary (copy)

    local UI = arg12.UI
    local v9 = UI.new(
        "ScrollingFrame",
        {
            Parent = Parent,
            Name = Name,
            Position = UDim2.fromOffset(n3 - 2, 36),
            Size = UDim2.new(0, n4 + 4, 1, -36),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = arg12.T.Ink,
            ScrollBarImageTransparency = UI.Ink.Faint,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new()
        },
        { UI.pad(2, 2, 6, 2) }
    )
    local alternative = dictionary.Scroll[Name] or 0
    task.defer(function() -- line: 364
        -- upvalues: v9 (copy), alternative (copy), dictionary (copy), Name (copy)

        if v9.Parent then
            v9.CanvasPosition = Vector2.new(0, alternative)
            v9:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- line: 367
                -- upvalues: dictionary (copy), Name (copy), v9 (copy)

                dictionary.Scroll[Name] = v9.CanvasPosition.Y
            end)
        end
    end)

    return v9
end

local function takenAt(arg13) -- line: 375
    -- upvalues: Clock (copy)

    if arg13.TakenAt then
        return (Clock.Format(arg13.TakenAt, true))
    end

    return arg13.Taken
end

local function photoCaption(arg14) -- line: 379
    -- upvalues: Clock (copy), takenAt (copy)

    return `{if arg14.Photographer then arg14.Photographer.DisplayName else "Unknown"}, {takenAt(
        arg14
    )}`
end

local function phonePhotos(u1: userdata, arg15) -- line: 384
    -- upvalues: MediaData (copy), Phone (copy), photoViewport (copy), Clock (copy), dictionary (copy), photoCaption (copy)

    local T = arg15.T
    local Photos = MediaData.Photos
    local Parent = Phone.Scroll(arg15, u1, "Photos")

    if #Photos == 0 then
        Phone.Paragraph(arg15, Parent, 1, "No photos yet. Take one with the Photo Camera.")

        return
    end

    Phone.Grid(Parent, 2, 146, 8)

    for key, val in Photos do
        local Parent_1 = arg15.PanelButton(
            "",
            { Parent = Parent, Name = val.Key, LayoutOrder = key, BackgroundColor3 = T.Card }
        )
        local part = photoViewport(arg15, val)
        part.Position = UDim2.fromOffset(5, 5)
        part.Size = UDim2.new(1, -10, 0, 92)
        part.Parent = Parent_1
        arg15.Text(
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(9, 99),
                Size = UDim2.new(1, -16, 0, 23),
                Text = val.Subject,
                Font = T.HeadFont,
                TextSize = Phone.Text.Name,
                TextColor3 = if val.Fake then arg15.UI.Report.Ruled else T.Ink,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
        arg15.Text(
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(9, 121),
                Size = UDim2.new(1, -16, 0, 20),
                Text = photoCaption(val),
                TextSize = Phone.Text.Label,
                TextTransparency = Phone.Dim,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
        Parent_1.Activated:Connect(function() -- line: 401
            -- upvalues: arg15 (copy), dictionary (copy), val (copy)

            arg15.Tap()
            dictionary.Open = val.Key
            arg15.Rerender()
        end)
    end
end

local function phonePhoto(Parent: userdata, arg16, n5: number) -- line: 409
    -- upvalues: MediaData (copy), photoViewport (copy), Phone (copy), Clock (copy), dictionary (copy), photoCaption (copy)

    local T = arg16.T
    local UI = arg16.UI
    local Report = UI.Report
    local Photos = MediaData.Photos
    local v10 = Photos[n5]
    local Offset = Parent.Size.Y.Offset
    do
        local part = photoViewport(arg16, v10)
        part.Position = UDim2.new()
        part.Size = UDim2.new(1, 0, 0, Offset - 84)
        part.Parent = Parent
        arg16.Text(
            {
                Parent = Parent,
                Position = UDim2.fromOffset(0, Offset - 80),
                Size = UDim2.new(0.55, 0, 0, 28),
                Text = v10.Subject,
                Font = T.HeadFont,
                TextSize = Phone.Text.Title,
                TextColor3 = if v10.Fake then Report.Ruled else T.Ink,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
        arg16.Text(
            {
                Parent = Parent,
                Position = UDim2.new(0.55, 4, 0, Offset - 80),
                Size = UDim2.new(0.45, -4, 0, 28),
                Text = photoCaption(v10),
                TextSize = Phone.Text.Label,
                TextTransparency = Phone.Dim,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
    end
    local Parent_1 = UI.box(
        {
            Parent = Parent,
            Name = "Actions",
            Position = UDim2.fromOffset(0, Offset - 46),
            Size = UDim2.new(1, 0, 0, 44)
        },
        { UI.list(Enum.FillDirection.Horizontal, 6) }
    )
    local LayoutOrder = 0

    local function action(Name: string, s3: string, u2: Color3?, callback: (...any) -> ...any) -- line: 424
        -- upvalues: LayoutOrder (ref), Phone (copy), arg16 (copy), Parent_1 (copy), T (copy), UI (copy)

        LayoutOrder += 1
        local Parent = Phone.Button(
            arg16,
            s3,
            false,
            {
                Parent = Parent_1,
                Name = Name,
                LayoutOrder = LayoutOrder,
                Size = UDim2.fromOffset(0, 44),
                TextColor3 = u2 or T.Ink
            }
        )
        UI.new("UIFlexItem", { Parent = Parent, FlexMode = Enum.UIFlexMode.Fill })
        Parent.Activated:Connect(function() -- line: 428
            -- upvalues: arg16 (copy), callback (copy)

            arg16.Tap()
            callback()
        end)
    end

    action("Back", "All photos", nil, function() -- line: 433
        -- upvalues: dictionary (copy), arg16 (copy)

        dictionary.Open = nil
        arg16.Rerender()
    end)

    if #Photos > 1 then
        action("Next", "Next", nil, function() -- line: 438
            -- upvalues: dictionary (copy), Photos (copy), n5 (copy), arg16 (copy)

            dictionary.Open = Photos[n5 % #Photos + 1].Key
            arg16.Rerender()
        end)
    end

    local PhotoService = MediaData.PhotoService

    if not v10.CanVote or not PhotoService then
        return
    end

    if v10.Voting then
        action("Keep", `Keep {v10.Keep}`, Report.Found, function() -- line: 448
            -- upvalues: PhotoService (copy), v10 (copy)

            PhotoService:VoteKeep(v10.Id)
        end)
        action("Remove", `Remove {v10.Remove}`, Report.Ruled, function() -- line: 451
            -- upvalues: PhotoService (copy), v10 (copy)

            PhotoService:VoteRemove(v10.Id)
        end)
    else
        action("StartVote", "Vote to remove", Report.Ruled, function() -- line: 455
            -- upvalues: PhotoService (copy), v10 (copy)

            PhotoService:StartPhotoRemovalVote(v10.Id)
        end)
    end
end

local function phoneRecordings(u3: userdata, arg17) -- line: 461
    -- upvalues: Phone (copy), MediaData (copy), Players (copy), dictionary_1 (ref), track (copy), play (copy), Clock (copy), dictionary (copy), pressDelete (copy), list (copy), trackKey (copy), takenAt (copy), canDelete (copy)

    local T = arg17.T
    local UI = arg17.UI
    local Parent = Phone.Scroll(arg17, u3, "Recordings")
    UI.list(Enum.FillDirection.Vertical, 8).Parent = Parent

    if #MediaData.Recordings == 0 then
        Phone.Paragraph(arg17, Parent, 1, "No recordings yet. Use the Parabolic Microphone.")
    end

    for key, val in MediaData.Recordings do
        local Name = trackKey(val, key)
        local conditional = canDelete(val)
        local choice = if conditional then 84 else 10
        local Parent_1 = Phone.Card(
            arg17,
            { Parent = Parent, Name = Name, LayoutOrder = key, Size = UDim2.new(1, 0, 0, 62) }
        )
        local conditional_1 = dictionary_1 ~= nil and dictionary_1.Key == Name
        local v11 = Name
        Phone.Button(
            arg17,
            if conditional_1 then "Stop" else "Play",
            conditional_1,
            {
                Parent = Parent_1,
                Name = "Play",
                Position = UDim2.fromOffset(6, 5),
                Size = UDim2.fromOffset(58, 44)
            }
        ).Activated:Connect(function() -- line: 475
            -- upvalues: arg17 (copy), dictionary_1 (ref), v11 (copy), track (copy), play (copy), val (copy)

            arg17.Tap()

            if dictionary_1 and dictionary_1.Key == v11 then
                track.Stop()
            else
                play(val, v11)
            end

            arg17.Rerender()
        end)
        arg17.Text(
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(74, 4),
                Size = UDim2.new(1, -74 - choice, 0, 24),
                Text = val.Name,
                Font = T.HeadFont,
                TextSize = Phone.Text.Name,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
        arg17.Text(
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(74, 28),
                Size = UDim2.new(0.5, -74, 0, 20),
                Text = takenAt(val),
                TextSize = Phone.Text.Label,
                TextTransparency = Phone.Dim,
                TextWrapped = false
            }
        )
        local Clock = arg17.Text(
            {
                Parent = Parent_1,
                Position = UDim2.new(0.5, 0, 0, 28),
                Size = UDim2.new(0.5, -choice, 0, 20),
                Text = "",
                TextSize = Phone.Text.Label,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextWrapped = false
            }
        )

        if conditional then
            local matches = dictionary.ConfirmDelete == val.Id
            local v12 = Name
            Phone.Button(
                arg17,
                if matches then "Confirm" else "Delete",
                false,
                {
                    Parent = Parent_1,
                    Name = "Delete",
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -6, 0, 5),
                    Size = UDim2.fromOffset(72, 44),
                    TextColor3 = UI.Report.Ruled
                }
            ).Activated:Connect(function() -- line: 490
                -- upvalues: pressDelete (copy), arg17 (copy), val (copy), v12 (copy)

                pressDelete(arg17, val, v12)
            end)
        end

        local Parent = UI.new(
            "Frame",
            {
                Parent = Parent_1,
                Position = UDim2.new(0, 8, 1, -8),
                Size = UDim2.new(1, -16, 0, 4),
                BackgroundColor3 = T.Line,
                BorderSizePixel = 0
            }
        )
        list[Name] = {
            Fill = UI.new(
                "Frame",
                {
                    Parent = Parent,
                    Size = UDim2.new(0, 0, 1, 0),
                    BackgroundColor3 = T.Accent,
                    BorderSizePixel = 0
                }
            ),
            Head = UI.new(
                "Frame",
                {
                    Parent = Parent,
                    Size = UDim2.new(0, 2, 1, 0),
                    BackgroundColor3 = T.Accent,
                    BorderSizePixel = 0
                }
            ),
            Clock = Clock
        }
    end
end

local function renderPhone(u4: userdata, arg18) -- line: 501
    -- upvalues: dictionary (copy), phoneRecordings (copy), MediaData (copy), phonePhoto (copy), phonePhotos (copy)

    arg18.Segment({ "Photos", "Recordings" }, dictionary.Page, function(Page) -- line: 502
        -- upvalues: dictionary (copy), arg18 (copy)

        dictionary.Page = Page
        dictionary.Open = nil
        arg18.Rerender()
    end)

    if dictionary.Page == "Recordings" then
        phoneRecordings(u4, arg18)

        return
    end

    for key, val in MediaData.Photos do
        if val.Key == dictionary.Open then
            phonePhoto(u4, arg18, key)

            return
        end
    end

    dictionary.Open = nil
    phonePhotos(u4, arg18)
end

function track.Render(self: userdata, arg19, _: string) -- line: 522
    -- upvalues: stopIfGone (copy), renderPhone (copy), MediaData (copy), column (copy), photoCard (copy), recordingTrack (copy)

    stopIfGone()

    if arg19.Compact then
        renderPhone(self, arg19)

        return
    end

    local UI = arg19.UI
    local Photos = MediaData.Photos
    local Recordings = MediaData.Recordings
    local choice = if MediaData.MaxPhotos > 0 then ` / {MediaData.MaxPhotos}` else ""
    arg19.SetMeta(`{#Photos}{choice} PHOTOS  ·  {#Recordings} RECORDINGS`)
    local difference = self.Size.X.Offset - 744
    arg19.Band(self, UDim2.fromOffset(0, 0), 720, "Photos", `{#Photos}{choice}`)
    local Parent = column(arg19, self, "Photos", 0, 720)
    UI.new(
        "UIGridLayout",
        {
            Parent = Parent,
            CellSize = UDim2.fromOffset(232, 226),
            CellPadding = UDim2.fromOffset(12, 12),
            SortOrder = Enum.SortOrder.LayoutOrder
        }
    )

    if #Photos == 0 then
        arg19.Label(
            "No photos yet. Take one with the Photo Camera.",
            { Parent = Parent, Size = UDim2.fromOffset(500, 20) }
        )
    end

    for key, val in Photos do
        photoCard(arg19, Parent, key, val)
    end

    arg19.Band(self, UDim2.fromOffset(744, 0), difference, "Recordings", (tostring(#Recordings)))
    local Parent = column(arg19, self, "Recordings", 744, difference)
    UI.list(Enum.FillDirection.Vertical, 12).Parent = Parent

    if #Recordings == 0 then
        arg19.Label(
            "No recordings yet. Use the Parabolic Microphone.",
            { Parent = Parent, Size = UDim2.fromOffset(difference, 20) }
        )
    end

    for key, val in Recordings do
        recordingTrack(arg19, Parent, key, val)
    end
end

return track
