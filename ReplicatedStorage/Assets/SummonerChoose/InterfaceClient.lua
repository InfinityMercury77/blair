-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local SoundService = game:GetService("SoundService")
local RunService = game:GetService("RunService")
local Remotes = ReplicatedStorage.Remotes
local SFX = ReplicatedStorage:FindFirstChild("SFX")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local InputBlocker = Parent.InputBlocker
local instance = InputBlocker.Content
local UIScale = instance.UIScale
local Header = instance.Header
local Row = instance.Row
local Blurb = instance.Blurb
local Fate = instance.Fate
local dictionary = {
    [Enum.KeyCode.One] = 1,
    [Enum.KeyCode.Two] = 2,
    [Enum.KeyCode.Three] = 3,
    [Enum.KeyCode.Four] = 4,
    [Enum.KeyCode.KeypadOne] = 1,
    [Enum.KeyCode.KeypadTwo] = 2,
    [Enum.KeyCode.KeypadThree] = 3,
    [Enum.KeyCode.KeypadFour] = 4
}
local array = { "SpiritBoard", "SummoningCircle", "TarotCards", "MusicBox" }
local vec2 = Vector2.new(1140, 640)
local color = Color3.fromRGB(230, 225, 199)
local color_1 = Color3.fromRGB(196, 190, 164)
local color_2 = Color3.fromRGB(21, 20, 15)
local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tweenInfo_1 = TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local tweenInfo_2 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tweenInfo_3 = TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local tweenInfo_4 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local list = {}
local v1
local v2
local v3 = false
local v4 = false
local count = 0
local connection
local lookup = {}
local Frame = Instance.new("Frame")
Frame.BackgroundTransparency = 1

local function tween(u1: userdata, u2: userdata, t1: {[any]: any}) -- line: 74
    -- upvalues: TweenService (copy)

    local track = TweenService:Create(u1, u2, t1)
    track:Play()

    return track
end

local function playSound(s1: string) -- line: 80
    -- upvalues: SFX (copy), SoundService (copy)

    local instance = SFX and SFX:FindFirstChild(s1)

    if instance and instance:IsA("Sound") then
        SoundService:PlayLocalSound(instance)
    end
end

local function itemByKey(s2: string) -- line: 87
    -- upvalues: list (copy)

    for _, val in list do
        if val.Key == s2 then
            return val
        end
    end

    return nil
end

local function setBlurb(Text: string) -- line: 96
    -- upvalues: Blurb (copy), tweenInfo_2 (copy), TweenService (copy), tween (copy)

    if Blurb.Text == Text then
        return
    end

    Blurb.Text = Text
    Blurb.TextTransparency = 1
    tween(Blurb, tweenInfo_2, { TextTransparency = 0 })
end

local function setItemState(t2: {[any]: any}, s3: string) -- line: 106
    -- upvalues: tweenInfo_2 (copy), TweenService (copy), tweenInfo_3 (copy), color_2 (copy), color (copy), tween (copy)

    if not t2.Available then
        tween(t2.Face, tweenInfo_2, { GroupTransparency = if s3 == "dimmed" then 0.85 else 0.7 })

        return
    end

    local alternative = s3 == "lit" or s3 == "chosen"
    tween(
        t2.Face,
        if s3 == "chosen" then tweenInfo_3 else tweenInfo_2,
        {
            Position = UDim2.fromOffset(0, if alternative then -6 else 0),
            GroupTransparency = if s3 == "dimmed" then 0.82 elseif s3 == "faded" then 0.45 else 0
        }
    )
    tween(t2.ViewScale, tweenInfo_2, { Scale = if alternative then 1.06 else 1 })
    tween(t2.Stroke, tweenInfo_2, { Transparency = if alternative then 0.55 else 1 })
    tween(
        t2.NameLabel,
        tweenInfo_2,
        {
            BackgroundTransparency = if alternative then 0 else 1,
            TextColor3 = if alternative then color_2 else color
        }
    )
end

local function refreshPicking() -- line: 125
    -- upvalues: list (copy), v1 (ref), setItemState (copy), Blurb (copy), tweenInfo_2 (copy), TweenService (copy), tween (copy)

    for _, val in list do
        if v1 == nil then
            setItemState(val, "idle")
        else
            setItemState(val, if val == v1 then "lit" else "faded")
        end
    end

    local Text = if v1 then v1.Blurb else ""

    if Blurb.Text == Text then
        return
    end

    Blurb.Text = Text
    Blurb.TextTransparency = 1
    tween(Blurb, tweenInfo_2, { TextTransparency = 0 })
end

local function setHeader(Text: string, Text_1: string) -- line: 136
    -- upvalues: count (ref), Header (copy), tweenInfo_2 (copy), TweenService (copy), tweenInfo (copy), tween (copy)

    count += 1
    local v5 = count
    tween(Header, tweenInfo_2, { GroupTransparency = 1 }).Completed:Once(function() -- line: 139
        -- upvalues: v5 (copy), count (ref), Header (copy), Text (copy), Text_1 (copy), tweenInfo (copy), TweenService (copy), tween (copy)

        if v5 ~= count then
            return
        end

        Header.Title.Text = Text
        Header.Subtitle.Text = Text_1
        tween(Header, tweenInfo, { GroupTransparency = 0 })
    end)
end

local function lock() -- line: 149
    -- upvalues: v3 (ref), v1 (ref), GuiService (copy), Parent (copy), Fate (copy), tweenInfo_2 (copy), TweenService (copy), Blurb (copy), tween (copy)

    v3 = true
    v1 = nil

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(Parent) then
        GuiService.SelectedObject = nil
    end

    tween(Fate, tweenInfo_2, { TextTransparency = 1, BackgroundTransparency = 1 })
    Fate.Selectable = false

    if Blurb.Text == "" then
        return
    end

    Blurb.Text = ""
    Blurb.TextTransparency = 1
    tween(Blurb, tweenInfo_2, { TextTransparency = 0 })
end

local function showChosen(s4: string) -- line: 160
    -- upvalues: list (copy), setItemState (copy)

    for _, val in list do
        setItemState(val, if val.Key == s4 then "chosen" else "dimmed")
    end
end

local function close() -- line: 166
    -- upvalues: v4 (ref), lock (copy), list (copy), instance (copy), tweenInfo_4 (copy), TweenService (copy), UIScale (copy), InputBlocker (copy), Parent (copy), connection (ref), tween (copy)

    if v4 then
        return
    end

    v4 = true
    lock()

    for _, val in list do
        val.Button.Modal = false
    end

    tween(instance, tweenInfo_4, { GroupTransparency = 1 })
    tween(UIScale, tweenInfo_4, { Scale = UIScale.Scale * 0.96 })
    tween(InputBlocker, tweenInfo_4, { BackgroundTransparency = 1 }).Completed:Once(
        function() -- line: 177
            -- upvalues: Parent (copy), connection (ref)

            Parent.Enabled = false

            if connection then
                connection:Disconnect()
                connection = nil
            end
        end
    )
end

local function choose(t3: {[any]: any}) -- line: 186
    -- upvalues: v3 (ref), lock (copy), v2 (ref), SFX (copy), SoundService (copy), list (copy), setItemState (copy), setHeader (copy), Remotes (copy), close (copy), playSound (copy), showChosen (copy)

    if v3 or not t3.Available then
        return
    end

    lock()
    v2 = t3.Key
    playSound("ClickSound")
    showChosen(t3.Key)
    setHeader("Reaching out...", "Something in the building is listening.")
    Remotes.SummonerKitAction:FireServer(t3.Key)
    task.delay(6, close)
end

local function onServerClosing() -- line: 202
    -- upvalues: v4 (ref), Parent (copy), lock (copy), list (copy), LocalPlayer (copy), v2 (ref), setItemState (copy), setHeader (copy), SFX (copy), SoundService (copy), close (copy), showChosen (copy)

    if v4 or not Parent:GetAttribute("Closing") then
        return
    end

    lock()
    local Chosen = Parent:GetAttribute("Chosen")
    local v6

    if typeof(Chosen) == "string" then
        local v7 = false

        for _, val in list do
            if val.Key == Chosen then
                v6 = val
                v7 = true
                break
            end
        end

        if not v7 then
            v6 = nil
        end
    else
        v6 = nil
    end

    if v6 and Parent:GetAttribute("ChosenBy") == LocalPlayer.UserId then
        if v2 ~= v6.Key then
            showChosen(v6.Key)
        end

        setHeader("The ritual is answered", `Your {v6.Name} is waiting somewhere in the building.`)
        local instance = SFX and SFX:FindFirstChild("GhostlyExhale")

        if instance and instance:IsA("Sound") then
            SoundService:PlayLocalSound(instance)
        end
    elseif v6 then
        showChosen(v6.Key)
        setHeader(
            "Another Summoner chose first",
            `The {v6.Name} is waiting somewhere in the building.`
        )
    else
        for _, val in list do
            setItemState(val, "dimmed")
        end

        setHeader("Fate has chosen", "Something is waiting somewhere in the building.")
    end

    task.delay(1.8, close)
end

local function hover(t4: {[any]: any}) -- line: 229
    -- upvalues: v3 (ref), v1 (ref), refreshPicking (copy)

    if v3 or not t4.Available or v1 == t4 then
        return
    end

    v1 = t4
    refreshPicking()
end

local function unhover(t5: {[any]: any}) -- line: 237
    -- upvalues: v3 (ref), v1 (ref), refreshPicking (copy)

    if v3 or v1 ~= t5 then
        return
    end

    v1 = nil
    refreshPicking()
end

local lookup_1 = {}

local function pinText() -- line: 249
    -- upvalues: instance (copy), lookup_1 (copy)

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("TextLabel") or descendant:IsA("TextButton") then
            local PinTextSize_UITextSizeConstraint = Instance.new("UITextSizeConstraint")
            PinTextSize_UITextSizeConstraint.Name = "PinTextSize"
            PinTextSize_UITextSizeConstraint.MinTextSize = 1
            PinTextSize_UITextSizeConstraint.Parent = descendant
            lookup_1[descendant] = PinTextSize_UITextSizeConstraint
        end
    end
end

local function fitToScreen() -- line: 261
    -- upvalues: v4 (ref), InputBlocker (copy), vec2 (copy), UIScale (copy), lookup_1 (copy)

    if v4 then
        return
    end

    local AbsoluteSize = InputBlocker.AbsoluteSize

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return
    end

    local clampedValue = math.clamp(
        math.min(AbsoluteSize.X / vec2.X, AbsoluteSize.Y / vec2.Y),
        0.45,
        1.4
    )
    UIScale.Scale = clampedValue

    for key, val in lookup_1 do
        val.MaxTextSize = math.clamp(math.ceil(key.TextSize * clampedValue - 0.01), 1, 100)
    end
end

local function firstAvailableButton() -- line: 276
    -- upvalues: list (copy)

    for _, val in list do
        if val.Available then
            return val.Button
        end
    end

    return nil
end

local function updateInputMode() -- line: 285
    -- upvalues: UserInputService (copy), v3 (ref), GuiService (copy), list (copy), firstAvailableButton (copy)

    if not (string.find(UserInputService:GetLastInputType().Name, "Gamepad") == nil or v3 or GuiService.SelectedObject) then
        GuiService.SelectedObject = firstAvailableButton()
    end
end

local function getAvailable() -- line: 292
    -- upvalues: Parent (copy)

    local Available = Parent:GetAttribute("Available")

    if typeof(Available) ~= "string" then
        return nil
    end

    local lookup = {}

    for _, part in string.split(Available, ",") do
        lookup[part] = true
    end

    return lookup
end

local function spin(n1: number) -- line: 304
    -- upvalues: list (copy)

    local product = n1 * 1.0471975511965976

    for _, val in list do
        local Model = val.Model

        if Model and val.Available then
            val.Angle = (val.Angle + product) % 6.283185307179586
            Model:PivotTo(CFrame.Angles(0, val.Angle, 0))
        end
    end
end

function onLoad() -- line: 315
    -- upvalues: getAvailable (copy), array (copy), Row (copy), list (copy), lookup (copy), Frame (copy), v3 (ref), v1 (ref), refreshPicking (copy), choose (copy), spin (copy), Fate (copy), tweenInfo_2 (copy), color_2 (copy), color_1 (copy), TweenService (copy), close (copy), UserInputService (copy), dictionary (copy), updateInputMode (copy), Parent (copy), onServerClosing (copy), InputBlocker (copy), fitToScreen (copy), pinText (copy), GuiService (copy), connection (ref), RunService (copy), tweenInfo (copy), Header (copy), tweenInfo_1 (copy), tween (copy)

    do
        local lookup_1 = getAvailable()

        for key, val in array do
            local Frame_1 = Row:FindFirstChild(val)

            if Frame_1 then
                local Face = Frame_1.Face
                local Viewport = Face.Viewport
                do
                    local Camera = Viewport:FindFirstChildOfClass("Camera")

                    if Camera then
                        Viewport.CurrentCamera = Camera
                    end
                end
                local dictionary = {
                    Key = val,
                    Name = Frame_1:GetAttribute("Name") or val,
                    Blurb = Frame_1:GetAttribute("Blurb") or "",
                    Frame = Frame_1,
                    Button = Frame_1.ClickDetector,
                    Face = Face,
                    ViewScale = Viewport.UIScale,
                    Stroke = Face.Outline.UIStroke,
                    NameLabel = Face.NameLabel,
                    Model = Viewport:FindFirstChildOfClass("Model"),
                    Angle = (key - 1) * 0.8726646259971648,
                    Available = lookup_1 == nil or lookup_1[val] == true
                }
                table.insert(list, dictionary)
                lookup[key] = dictionary
                Face.Note.Visible = not dictionary.Available
                dictionary.Button.Modal = true
                dictionary.Button.Selectable = dictionary.Available
                dictionary.Button.SelectionImageObject = Frame
                local v8 = dictionary
                dictionary.Button.MouseEnter:Connect(function() -- line: 352
                    -- upvalues: v8 (copy), v3 (ref), v1 (ref), refreshPicking (copy)

                    if not v3 and v8.Available then
                        if v1 == v8 then
                            return
                        end

                        v1 = v8
                        refreshPicking()
                    end
                end)
                local v9 = dictionary
                dictionary.Button.MouseLeave:Connect(function() -- line: 353
                    -- upvalues: v9 (copy), v3 (ref), v1 (ref), refreshPicking (copy)

                    if not v3 then
                        if v1 ~= v9 then
                            return
                        end

                        v1 = nil
                        refreshPicking()
                    end
                end)
                local v10 = dictionary
                dictionary.Button.SelectionGained:Connect(function() -- line: 354
                    -- upvalues: v10 (copy), v3 (ref), v1 (ref), refreshPicking (copy)

                    if not v3 and v10.Available then
                        if v1 == v10 then
                            return
                        end

                        v1 = v10
                        refreshPicking()
                    end
                end)
                local v11 = dictionary
                dictionary.Button.SelectionLost:Connect(function() -- line: 355
                    -- upvalues: v11 (copy), v3 (ref), v1 (ref), refreshPicking (copy)

                    if not v3 then
                        if v1 ~= v11 then
                            return
                        end

                        v1 = nil
                        refreshPicking()
                    end
                end)
                local v12 = dictionary
                dictionary.Button.Activated:Connect(function() -- line: 356
                    -- upvalues: choose (copy), v12 (copy)

                    choose(v12)
                end)
            end
        end

        spin(0)
        Fate.SelectionImageObject = Frame
    end

    local function fateLit(b1: boolean) -- line: 361
        -- upvalues: v3 (ref), Fate (copy), tweenInfo_2 (copy), color_2 (copy), color_1 (copy), TweenService (copy), tween (copy)

        if v3 then
            return
        end

        tween(
            Fate,
            tweenInfo_2,
            {
                BackgroundTransparency = if b1 then 0 else 0.92,
                TextColor3 = if b1 then color_2 else color_1
            }
        )
    end

    Fate.MouseEnter:Connect(function() -- line: 370
        -- upvalues: v3 (ref), Fate (copy), tweenInfo_2 (copy), color_2 (copy), TweenService (copy), tween (copy)

        if v3 then
            return
        end

        tween(Fate, tweenInfo_2, { BackgroundTransparency = 0, TextColor3 = color_2 })
    end)
    Fate.MouseLeave:Connect(function() -- line: 371
        -- upvalues: v3 (ref), Fate (copy), tweenInfo_2 (copy), color_1 (copy), TweenService (copy), tween (copy)

        if v3 then
            return
        end

        tween(Fate, tweenInfo_2, { BackgroundTransparency = 0.92, TextColor3 = color_1 })
    end)
    Fate.SelectionGained:Connect(function() -- line: 372
        -- upvalues: v3 (ref), Fate (copy), tweenInfo_2 (copy), color_2 (copy), TweenService (copy), tween (copy)

        if v3 then
            return
        end

        tween(Fate, tweenInfo_2, { BackgroundTransparency = 0, TextColor3 = color_2 })
    end)
    Fate.SelectionLost:Connect(function() -- line: 373
        -- upvalues: v3 (ref), Fate (copy), tweenInfo_2 (copy), color_1 (copy), TweenService (copy), tween (copy)

        if v3 then
            return
        end

        tween(Fate, tweenInfo_2, { BackgroundTransparency = 0.92, TextColor3 = color_1 })
    end)
    Fate.Activated:Connect(function() -- line: 374
        -- upvalues: v3 (ref), close (copy)

        if not v3 then
            close()
        end
    end)
    UserInputService.InputBegan:Connect(
        function(input: InputObject, gameProcessedEvent: boolean) -- line: 380
            -- upvalues: v3 (ref), close (copy), dictionary (copy), lookup (copy), choose (copy)

            if v3 then
                return
            end

            if input.KeyCode == Enum.KeyCode.ButtonB then
                close()

                return
            end

            if gameProcessedEvent then
                return
            end

            local key = dictionary[input.KeyCode]
            local conditional = key and lookup[key]

            if conditional then
                choose(conditional)
            end
        end
    )
    UserInputService.LastInputTypeChanged:Connect(updateInputMode)
    Parent:GetAttributeChangedSignal("Closing"):Connect(onServerClosing)
    InputBlocker:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitToScreen)
    pinText()
    fitToScreen()
    updateInputMode()
    connection = RunService.RenderStepped:Connect(spin)
    InputBlocker.BackgroundTransparency = 1
    tween(InputBlocker, tweenInfo, { BackgroundTransparency = 0.04 })
    Header.GroupTransparency = 1
    tween(Header, tweenInfo, { GroupTransparency = 0 })

    for key, val in list do
        val.Face.GroupTransparency = 1
        val.Face.Position = UDim2.fromOffset(0, 24)
        task.delay(key * 0.07 + 0.12, function() -- line: 414
            -- upvalues: v3 (ref), val (copy), tweenInfo_1 (copy), TweenService (copy), tween (copy)

            if v3 then
                return
            end

            tween(
                val.Face,
                tweenInfo_1,
                {
                    GroupTransparency = if val.Available then 0 else 0.7,
                    Position = UDim2.fromOffset(0, 0)
                }
            )
        end)
    end

    onServerClosing()
end

onLoad()
