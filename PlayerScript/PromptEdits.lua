-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local UserInputService = game:GetService("UserInputService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

while LocalPlayer == nil do
    Players.ChildAdded:wait()
    LocalPlayer = Players.LocalPlayer
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Dead = LocalPlayer:WaitForChild("Dead")

local function isLocalPlayerDead() -- line: 16
    -- upvalues: Dead (copy)

    return Dead.Value
end

local function isToolPickupPrompt(u1: userdata) -- line: 20
    return u1.Name == "NewPickupPrompt" and u1:FindFirstAncestorOfClass("Tool") ~= nil
end

local function clearDeadToolPickupVisuals() -- line: 24
    -- upvalues: PlayerGui (copy)

    do
        local ProximityPrompts = PlayerGui:FindFirstChild("ProximityPrompts")

        if ProximityPrompts then
            for _, child in ProximityPrompts:GetChildren() do
                local Adornee = child.Adornee

                if
                    Adornee
                    and Adornee:FindFirstChild("NewPickupPrompt")
                    and Adornee:FindFirstAncestorOfClass("Tool")
                then
                    child:Destroy()
                end
            end
        end
    end
    local instance = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Items")

    if instance then
        for _, child in instance:GetChildren() do
            if child:IsA("Tool") then
                for _, descendant in child:GetDescendants() do
                    if
                        descendant:IsA("Highlight")
                        and descendant.Name == "ProximityPromptHighlight"
                    then
                        descendant.Enabled = false
                    end
                end
            end
        end
    end
end

Dead.Changed:Connect(function() -- line: 49
    -- upvalues: Dead (copy), clearDeadToolPickupVisuals (copy), isLocalPlayerDead (copy)

    if isLocalPlayerDead() then
        clearDeadToolPickupVisuals()
    end
end)

if isLocalPlayerDead() then
    clearDeadToolPickupVisuals()
end

local dictionary = {
    [Enum.KeyCode.ButtonX] = "rbxasset://textures/ui/Controls/xboxX.png",
    [Enum.KeyCode.ButtonY] = "rbxasset://textures/ui/Controls/xboxY.png",
    [Enum.KeyCode.ButtonA] = "rbxasset://textures/ui/Controls/xboxA.png",
    [Enum.KeyCode.ButtonB] = "rbxasset://textures/ui/Controls/xboxB.png",
    [Enum.KeyCode.DPadLeft] = "rbxasset://textures/ui/Controls/dpadLeft.png",
    [Enum.KeyCode.DPadRight] = "rbxasset://textures/ui/Controls/dpadRight.png",
    [Enum.KeyCode.DPadUp] = "rbxasset://textures/ui/Controls/dpadUp.png",
    [Enum.KeyCode.DPadDown] = "rbxasset://textures/ui/Controls/dpadDown.png",
    [Enum.KeyCode.ButtonSelect] = "rbxasset://textures/ui/Controls/xboxmenu.png",
    [Enum.KeyCode.ButtonL1] = "rbxasset://textures/ui/Controls/xboxLS.png",
    [Enum.KeyCode.ButtonR1] = "rbxasset://textures/ui/Controls/xboxRS.png"
}
local dictionary_1 = {
    [Enum.KeyCode.Backspace] = "rbxasset://textures/ui/Controls/backspace.png",
    [Enum.KeyCode.Return] = "rbxasset://textures/ui/Controls/return.png",
    [Enum.KeyCode.LeftShift] = "rbxasset://textures/ui/Controls/shift.png",
    [Enum.KeyCode.RightShift] = "rbxasset://textures/ui/Controls/shift.png",
    [Enum.KeyCode.Tab] = "rbxasset://textures/ui/Controls/tab.png"
}
local dictionary_2 = {
    ["'"] = "rbxasset://textures/ui/Controls/apostrophe.png",
    [","] = "rbxasset://textures/ui/Controls/comma.png",
    ["`"] = "rbxasset://textures/ui/Controls/graveaccent.png",
    ["."] = "rbxasset://textures/ui/Controls/period.png",
    [" "] = "rbxasset://textures/ui/Controls/spacebar.png"
}
local dictionary_3 = {
    [Enum.KeyCode.LeftControl] = "Ctrl",
    [Enum.KeyCode.RightControl] = "Ctrl",
    [Enum.KeyCode.LeftAlt] = "Alt",
    [Enum.KeyCode.RightAlt] = "Alt",
    [Enum.KeyCode.F1] = "F1",
    [Enum.KeyCode.F2] = "F2",
    [Enum.KeyCode.F3] = "F3",
    [Enum.KeyCode.F4] = "F4",
    [Enum.KeyCode.F5] = "F5",
    [Enum.KeyCode.F6] = "F6",
    [Enum.KeyCode.F7] = "F7",
    [Enum.KeyCode.F8] = "F8",
    [Enum.KeyCode.F9] = "F9",
    [Enum.KeyCode.F10] = "F10",
    [Enum.KeyCode.F11] = "F11",
    [Enum.KeyCode.F12] = "F12"
}

local function getScreenGui() -- line: 108
    -- upvalues: PlayerGui (copy)

    local ProximityPrompts = PlayerGui:FindFirstChild("ProximityPrompts")

    if ProximityPrompts == nil then
        ProximityPrompts = Instance.new("ScreenGui")
        ProximityPrompts.Name = "ProximityPrompts"
        ProximityPrompts.ResetOnSpawn = false
        ProximityPrompts.Parent = PlayerGui
    end

    return ProximityPrompts
end

local function createProgressBarGradient(Parent, arg1) -- line: 119
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.fromScale(0.5, 1)
    Frame.Position = UDim2.fromScale(if arg1 then 0 else 0.5, 0)
    Frame.BackgroundTransparency = 1
    Frame.ClipsDescendants = true
    Frame.Parent = Parent
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Size = UDim2.fromScale(2, 1)
    ImageLabel.Position = UDim2.fromScale(if arg1 then 0 else -1, 0)
    ImageLabel.Image = "rbxasset://textures/ui/Controls/RadialFill.png"
    ImageLabel.Parent = Frame
    local UIGradient = Instance.new("UIGradient")
    UIGradient.Transparency = NumberSequence.new(
        {
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.4999, 0),
            NumberSequenceKeypoint.new(0.5, 1),
            NumberSequenceKeypoint.new(1, 1)
        }
    )
    UIGradient.Rotation = if arg1 then 180 else 0
    UIGradient.Parent = ImageLabel

    return UIGradient
end

local function createCircularProgressBar() -- line: 147
    -- upvalues: createProgressBarGradient (copy)

    local CircularProgressBar_Frame = Instance.new("Frame")
    CircularProgressBar_Frame.Name = "CircularProgressBar"
    CircularProgressBar_Frame.Size = UDim2.fromOffset(58, 58)
    CircularProgressBar_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    CircularProgressBar_Frame.Position = UDim2.fromScale(0.5, 0.5)
    CircularProgressBar_Frame.BackgroundTransparency = 1
    local v1 = createProgressBarGradient(CircularProgressBar_Frame, true)
    local v2 = createProgressBarGradient(CircularProgressBar_Frame, false)
    local Progress_NumberValue = Instance.new("NumberValue")
    Progress_NumberValue.Name = "Progress"
    Progress_NumberValue.Parent = CircularProgressBar_Frame
    Progress_NumberValue.Changed:Connect(function(arg2) -- line: 161
        -- upvalues: v1 (copy), v2 (copy)

        local clampedValue = math.clamp(arg2 * 360, 0, 360)
        v1.Rotation = math.clamp(clampedValue, 180, 360)
        v2.Rotation = math.clamp(clampedValue, 0, 180)
    end)

    return CircularProgressBar_Frame
end

local function createPrompt(arg3, arg4, Parent) -- line: 170
    -- upvalues: TweenService (copy), dictionary (copy), UserInputService (copy), dictionary_1 (copy), dictionary_2 (copy), dictionary_3 (copy), createCircularProgressBar (copy), TextService (copy)

    local list = {}
    local list_1 = {}
    local list_2 = {}
    local list_3 = {}
    local tweenInfo = TweenInfo.new(
        arg3.HoldDuration,
        Enum.EasingStyle.Linear,
        Enum.EasingDirection.Out
    )
    local tweenInfo_1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tweenInfo_2 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tweenInfo_3 = TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
    local Prompt_BillboardGui = Instance.new("BillboardGui")
    Prompt_BillboardGui.Name = "Prompt"
    Prompt_BillboardGui.AlwaysOnTop = true
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.fromScale(0.5, 1)
    Frame.BackgroundTransparency = 1
    Frame.BackgroundColor3 = Color3.new(0.07, 0.07, 0.07)
    Frame.Parent = Prompt_BillboardGui
    Instance.new("UICorner").Parent = Frame
    local InputFrame_Frame = Instance.new("Frame")
    InputFrame_Frame.Name = "InputFrame"
    InputFrame_Frame.Size = UDim2.fromScale(1, 1)
    InputFrame_Frame.BackgroundTransparency = 1
    InputFrame_Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
    InputFrame_Frame.Parent = Frame
    local Frame_1 = Instance.new("Frame")
    Frame_1.Size = UDim2.fromScale(1, 1)
    Frame_1.Position = UDim2.fromScale(0.5, 0.5)
    Frame_1.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame_1.BackgroundTransparency = 1
    Frame_1.Parent = InputFrame_Frame
    local UIScale = Instance.new("UIScale")
    UIScale.Parent = Frame_1
    table.insert(
        list,
        TweenService:Create(
            UIScale,
            tweenInfo_2,
            { Scale = if arg4 == Enum.ProximityPromptInputType.Touch then 1.6 else 1.33 }
        )
    )
    table.insert(list_1, TweenService:Create(UIScale, tweenInfo_2, { Scale = 1 }))
    local ActionText_TextLabel = Instance.new("TextLabel")
    ActionText_TextLabel.Name = "ActionText"
    ActionText_TextLabel.Size = UDim2.fromScale(1, 1)
    ActionText_TextLabel.Font = Enum.Font.SpecialElite
    ActionText_TextLabel.TextSize = 19
    ActionText_TextLabel.BackgroundTransparency = 1
    ActionText_TextLabel.TextTransparency = 1
    ActionText_TextLabel.TextColor3 = Color3.new(1, 1, 1)
    ActionText_TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    ActionText_TextLabel.TextStrokeTransparency = 1
    ActionText_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    ActionText_TextLabel.Parent = Frame
    table.insert(
        list,
        TweenService:Create(ActionText_TextLabel, tweenInfo_2, { TextTransparency = 1 })
    )
    table.insert(
        list_1,
        TweenService:Create(ActionText_TextLabel, tweenInfo_2, { TextTransparency = 0 })
    )
    table.insert(
        list_2,
        TweenService:Create(ActionText_TextLabel, tweenInfo_2, { TextTransparency = 1 })
    )
    table.insert(
        list_3,
        TweenService:Create(ActionText_TextLabel, tweenInfo_2, { TextTransparency = 0 })
    )
    table.insert(
        list,
        TweenService:Create(ActionText_TextLabel, tweenInfo_2, { TextStrokeTransparency = 1 })
    )
    table.insert(
        list_1,
        TweenService:Create(ActionText_TextLabel, tweenInfo_2, { TextStrokeTransparency = 0.25 })
    )
    table.insert(
        list_2,
        TweenService:Create(ActionText_TextLabel, tweenInfo_2, { TextStrokeTransparency = 1 })
    )
    table.insert(
        list_3,
        TweenService:Create(ActionText_TextLabel, tweenInfo_2, { TextStrokeTransparency = 0.25 })
    )
    local ObjectText_TextLabel = Instance.new("TextLabel")
    ObjectText_TextLabel.Name = "ObjectText"
    ObjectText_TextLabel.Size = UDim2.fromScale(1, 1)
    ObjectText_TextLabel.Font = Enum.Font.Antique
    ObjectText_TextLabel.TextSize = 14
    ObjectText_TextLabel.BackgroundTransparency = 1
    ObjectText_TextLabel.TextTransparency = 1
    ObjectText_TextLabel.TextColor3 = Color3.new(0.7, 0.7, 0.7)
    ObjectText_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    ObjectText_TextLabel.Parent = Frame
    table.insert(
        list,
        TweenService:Create(ObjectText_TextLabel, tweenInfo_2, { TextTransparency = 1 })
    )
    table.insert(
        list_1,
        TweenService:Create(ObjectText_TextLabel, tweenInfo_2, { TextTransparency = 0 })
    )
    table.insert(
        list_2,
        TweenService:Create(ObjectText_TextLabel, tweenInfo_2, { TextTransparency = 1 })
    )
    table.insert(
        list_3,
        TweenService:Create(ObjectText_TextLabel, tweenInfo_2, { TextTransparency = 0 })
    )
    table.insert(
        list,
        TweenService:Create(
            Frame,
            tweenInfo_2,
            { Size = UDim2.fromScale(0.5, 1), BackgroundTransparency = 1 }
        )
    )
    table.insert(
        list_1,
        TweenService:Create(
            Frame,
            tweenInfo_2,
            { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }
        )
    )
    table.insert(
        list_2,
        TweenService:Create(
            Frame,
            tweenInfo_2,
            { Size = UDim2.fromScale(0.5, 1), BackgroundTransparency = 1 }
        )
    )
    table.insert(
        list_3,
        TweenService:Create(
            Frame,
            tweenInfo_2,
            { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }
        )
    )
    local RoundFrame_Frame = Instance.new("Frame")
    RoundFrame_Frame.Name = "RoundFrame"
    RoundFrame_Frame.Size = UDim2.fromOffset(48, 48)
    RoundFrame_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    RoundFrame_Frame.Position = UDim2.fromScale(0.5, 0.5)
    RoundFrame_Frame.BackgroundTransparency = 1
    RoundFrame_Frame.Parent = Frame_1
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = RoundFrame_Frame
    table.insert(
        list_2,
        TweenService:Create(RoundFrame_Frame, tweenInfo_3, { BackgroundTransparency = 1 })
    )
    table.insert(
        list_3,
        TweenService:Create(RoundFrame_Frame, tweenInfo_3, { BackgroundTransparency = 1 })
    )

    if arg4 == Enum.ProximityPromptInputType.Gamepad then
        if dictionary[arg3.GamepadKeyCode] then
            local ButtonImage_ImageLabel = Instance.new("ImageLabel")
            ButtonImage_ImageLabel.Name = "ButtonImage"
            ButtonImage_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            ButtonImage_ImageLabel.Size = UDim2.fromOffset(24, 24)
            ButtonImage_ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
            ButtonImage_ImageLabel.BackgroundTransparency = 1
            ButtonImage_ImageLabel.ImageTransparency = 1
            ButtonImage_ImageLabel.Image = dictionary[arg3.GamepadKeyCode]
            ButtonImage_ImageLabel.Parent = Frame_1
            table.insert(
                list_2,
                TweenService:Create(ButtonImage_ImageLabel, tweenInfo_3, { ImageTransparency = 1 })
            )
            table.insert(
                list_3,
                TweenService:Create(ButtonImage_ImageLabel, tweenInfo_3, { ImageTransparency = 0 })
            )
        end
    elseif arg4 == Enum.ProximityPromptInputType.Touch then
        local ButtonImage_ImageLabel = Instance.new("ImageLabel")
        ButtonImage_ImageLabel.Name = "ButtonImage"
        ButtonImage_ImageLabel.BackgroundTransparency = 1
        ButtonImage_ImageLabel.ImageTransparency = 1
        ButtonImage_ImageLabel.Size = UDim2.fromOffset(25, 31)
        ButtonImage_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ButtonImage_ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
        ButtonImage_ImageLabel.Image = "rbxasset://textures/ui/Controls/TouchTapIcon.png"
        ButtonImage_ImageLabel.Parent = Frame_1
        table.insert(
            list_2,
            TweenService:Create(ButtonImage_ImageLabel, tweenInfo_3, { ImageTransparency = 1 })
        )
        table.insert(
            list_3,
            TweenService:Create(ButtonImage_ImageLabel, tweenInfo_3, { ImageTransparency = 0 })
        )
    else
        do
            local ButtonImage_ImageLabel = Instance.new("ImageLabel")
            ButtonImage_ImageLabel.Name = "ButtonImage"
            ButtonImage_ImageLabel.BackgroundTransparency = 1
            ButtonImage_ImageLabel.ImageTransparency = 1
            ButtonImage_ImageLabel.Size = UDim2.fromOffset(28, 30)
            ButtonImage_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            ButtonImage_ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
            ButtonImage_ImageLabel.Image = "rbxasset://textures/ui/Controls/key_single.png"
            ButtonImage_ImageLabel.Parent = Frame_1
            table.insert(
                list_2,
                TweenService:Create(ButtonImage_ImageLabel, tweenInfo_3, { ImageTransparency = 1 })
            )
            table.insert(
                list_3,
                TweenService:Create(ButtonImage_ImageLabel, tweenInfo_3, { ImageTransparency = 0 })
            )
        end
        local Text = UserInputService:GetStringForKeyCode(arg3.KeyboardKeyCode)
        local Image = dictionary_1[arg3.KeyboardKeyCode]

        if Image == nil then
            Image = dictionary_2[Text]
        end

        if Image == nil then
            local v3 = dictionary_3[arg3.KeyboardKeyCode]

            if v3 then
                Text = v3
            end
        end

        if Image then
            local ButtonImage_ImageLabel = Instance.new("ImageLabel")
            ButtonImage_ImageLabel.Name = "ButtonImage"
            ButtonImage_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            ButtonImage_ImageLabel.Size = UDim2.fromOffset(36, 36)
            ButtonImage_ImageLabel.Position = UDim2.fromScale(0.5, 0.5)
            ButtonImage_ImageLabel.BackgroundTransparency = 1
            ButtonImage_ImageLabel.ImageTransparency = 1
            ButtonImage_ImageLabel.Image = Image
            ButtonImage_ImageLabel.Parent = Frame_1
            table.insert(
                list_2,
                TweenService:Create(ButtonImage_ImageLabel, tweenInfo_3, { ImageTransparency = 1 })
            )
            table.insert(
                list_3,
                TweenService:Create(ButtonImage_ImageLabel, tweenInfo_3, { ImageTransparency = 0 })
            )
        elseif Text ~= nil and Text ~= "" then
            local ButtonText_TextLabel = Instance.new("TextLabel")
            ButtonText_TextLabel.Name = "ButtonText"
            ButtonText_TextLabel.Position = UDim2.fromOffset(0, -1)
            ButtonText_TextLabel.Size = UDim2.fromScale(1, 1)
            ButtonText_TextLabel.Font = Enum.Font.GothamSemibold
            ButtonText_TextLabel.TextSize = 14

            if string.len(Text) > 2 then
                ButtonText_TextLabel.TextSize = 12
            end

            ButtonText_TextLabel.BackgroundTransparency = 1
            ButtonText_TextLabel.TextTransparency = 1
            ButtonText_TextLabel.TextColor3 = Color3.new(1, 1, 1)
            ButtonText_TextLabel.TextXAlignment = Enum.TextXAlignment.Center
            ButtonText_TextLabel.Text = Text
            ButtonText_TextLabel.Parent = Frame_1
            table.insert(
                list_2,
                TweenService:Create(ButtonText_TextLabel, tweenInfo_3, { TextTransparency = 1 })
            )
            table.insert(
                list_3,
                TweenService:Create(ButtonText_TextLabel, tweenInfo_3, { TextTransparency = 0 })
            )
        else
            error(
                "ProximityPrompt '" .. arg3.Name .. "' has an unsupported keycode for rendering UI: " .. tostring(
                    arg3.KeyboardKeyCode
                )
            )
        end
    end

    if arg4 == Enum.ProximityPromptInputType.Touch or arg3.ClickablePrompt then
        local TextButton = Instance.new("TextButton")
        TextButton.BackgroundTransparency = 1
        TextButton.TextTransparency = 1
        TextButton.Size = UDim2.fromScale(1, 1)
        TextButton.Parent = Prompt_BillboardGui
        local v4 = false
        TextButton.InputBegan:Connect(function(input: InputObject) -- line: 377
            -- upvalues: arg3 (copy), v4 (ref)

            if
                (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1)
                and input.UserInputState ~= Enum.UserInputState.Change
            then
                arg3:InputHoldBegin()
                v4 = true
            end
        end)
        TextButton.InputEnded:Connect(function(input: InputObject) -- line: 384
            -- upvalues: v4 (ref), arg3 (copy)

            if
                (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1)
                and v4
            then
                v4 = false
                arg3:InputHoldEnd()
            end
        end)
        Prompt_BillboardGui.Active = true
    end

    if arg3.HoldDuration > 0 then
        local v5 = createCircularProgressBar()
        v5.Parent = Frame_1
        table.insert(list, TweenService:Create(v5.Progress, tweenInfo, { Value = 1 }))
        table.insert(list_1, TweenService:Create(v5.Progress, tweenInfo_1, { Value = 0 }))
    end

    local PromptButtonHoldBeganConnection
    local PromptButtonHoldEndedConnection

    if arg3.HoldDuration > 0 then
        PromptButtonHoldBeganConnection = arg3.PromptButtonHoldBegan:Connect(function() -- line: 409
            -- upvalues: list (copy)

            for _, val in ipairs(list) do
                val:Play()
            end
        end)
        PromptButtonHoldEndedConnection = arg3.PromptButtonHoldEnded:Connect(function() -- line: 415
            -- upvalues: list_1 (copy)

            for _, val in ipairs(list_1) do
                val:Play()
            end
        end)
    end

    local TriggeredConnection = arg3.Triggered:Connect(function() -- line: 422
        -- upvalues: list_2 (copy)

        for _, val in ipairs(list_2) do
            val:Play()
        end
    end)
    local TriggerEndedConnection = arg3.TriggerEnded:Connect(function() -- line: 428
        -- upvalues: list_3 (copy)

        for _, val in ipairs(list_3) do
            val:Play()
        end
    end)

    local function updateUIFromPrompt() -- line: 434
        -- upvalues: TextService (copy), arg3 (copy), ActionText_TextLabel (copy), ObjectText_TextLabel (copy), Prompt_BillboardGui (copy)

        local textSize = TextService:GetTextSize(
            arg3.ActionText,
            19,
            Enum.Font.GothamSemibold,
            Vector2.new(1000, 1000)
        )
        local textSize_1 = TextService:GetTextSize(
            arg3.ObjectText,
            14,
            Enum.Font.GothamSemibold,
            Vector2.new(1000, 1000)
        )
        local maximum = math.max(textSize.X, textSize_1.X)
        local choice = if (arg3.ActionText == nil or arg3.ActionText == "") and (arg3.ObjectText == nil or arg3.ObjectText == "") then 72 else maximum + 72 + 24
        local choice_1 = if arg3.ObjectText == nil or arg3.ObjectText == "" then 0 else 9
        ActionText_TextLabel.Position = UDim2.new(0.5, 72 - choice / 2, 0, choice_1)
        ObjectText_TextLabel.Position = UDim2.new(0.5, 72 - choice / 2, 0, -10)
        ActionText_TextLabel.Text = arg3.ActionText
        ObjectText_TextLabel.Text = arg3.ObjectText
        ActionText_TextLabel.AutoLocalize = arg3.AutoLocalize
        ActionText_TextLabel.RootLocalizationTable = arg3.RootLocalizationTable
        ObjectText_TextLabel.AutoLocalize = arg3.AutoLocalize
        ObjectText_TextLabel.RootLocalizationTable = arg3.RootLocalizationTable
        Prompt_BillboardGui.Size = UDim2.fromOffset(choice, 72)
        Prompt_BillboardGui.SizeOffset = Vector2.new(
            arg3.UIOffset.X / Prompt_BillboardGui.Size.Width.Offset,
            arg3.UIOffset.Y / Prompt_BillboardGui.Size.Height.Offset
        )
    end

    local ChangedConnection = arg3.Changed:Connect(updateUIFromPrompt)
    updateUIFromPrompt()
    Prompt_BillboardGui.Adornee = arg3.Parent
    Prompt_BillboardGui.Parent = Parent

    for _, val in ipairs(list_3) do
        val:Play()
    end

    local function cleanup() -- line: 477
        -- upvalues: PromptButtonHoldBeganConnection (ref), PromptButtonHoldEndedConnection (ref), TriggeredConnection (ref), TriggerEndedConnection (ref), ChangedConnection (copy), list_2 (copy), Prompt_BillboardGui (copy)

        if PromptButtonHoldBeganConnection then
            PromptButtonHoldBeganConnection:Disconnect()
        end

        if PromptButtonHoldEndedConnection then
            PromptButtonHoldEndedConnection:Disconnect()
        end

        TriggeredConnection:Disconnect()
        TriggerEndedConnection:Disconnect()
        ChangedConnection:Disconnect()

        for _, val in ipairs(list_2) do
            val:Play()
        end

        wait(0.2)
        Prompt_BillboardGui.Parent = nil
    end

    return cleanup
end

local function onLoad() -- line: 502
    -- upvalues: ProximityPromptService (copy), Dead (copy), PlayerGui (copy), createPrompt (copy)

    ProximityPromptService.PromptShown:Connect(
        function(prompt: ProximityPrompt, inputType: ProximityPromptInputType) -- line: 504
            -- upvalues: Dead (copy), PlayerGui (copy), createPrompt (copy)

            if prompt.Style == Enum.ProximityPromptStyle.Default then
                return
            end

            if
                Dead.Value
                and prompt.Name == "NewPickupPrompt"
                and prompt:FindFirstAncestorOfClass("Tool") ~= nil
            then
                prompt.PromptHidden:Wait()

                return
            end

            local ProximityPrompts = PlayerGui:FindFirstChild("ProximityPrompts")

            if ProximityPrompts == nil then
                ProximityPrompts = Instance.new("ScreenGui")
                ProximityPrompts.Name = "ProximityPrompts"
                ProximityPrompts.ResetOnSpawn = false
                ProximityPrompts.Parent = PlayerGui
            end

            local fn = createPrompt(prompt, inputType, ProximityPrompts)
            prompt.PromptHidden:Wait()
            fn()
        end
    )
end

onLoad()
