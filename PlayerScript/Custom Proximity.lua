-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local UserInputService = game:GetService("UserInputService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Dead = LocalPlayer:WaitForChild("Dead")

local function debugInteract(...) -- line: 16
end

local function isLocalPlayerDead() -- line: 22
    -- upvalues: Dead (copy)

    return Dead.Value
end

local track
local track_1
local v1
local v2
local list = {}

local function disconnectProximityAnimationConnections() -- line: 32
    -- upvalues: list (copy)

    for _, val in list do
        val:Disconnect()
    end

    table.clear(list)
end

local function getProximityAnimationAsset(s1: string) -- line: 39
    -- upvalues: v1 (ref), v2 (ref), ReplicatedStorage (copy), debugInteract (copy)

    local choice = if s1 == "Interact" then v1 elseif s1 == "LightCandle" then v2 else nil

    if choice then
        return choice
    end

    local Animations = ReplicatedStorage:WaitForChild("Animations")
    local instance = Animations:FindFirstChild(s1, true)

    if instance == nil then
        debugInteract(
            "getProximityAnimationAsset:",
            s1,
            "not found under",
            Animations:GetFullName()
        )

        return nil
    end

    if not instance:IsA("Animation") then
        debugInteract(
            "getProximityAnimationAsset:",
            s1,
            "exists but is a",
            instance.ClassName,
            "not an Animation"
        )

        return nil
    end

    if s1 == "Interact" then
        v1 = instance
    elseif s1 == "LightCandle" then
        v2 = instance
    end

    debugInteract("getProximityAnimationAsset: found", instance:GetFullName())

    return instance
end

local function bindProximityAnimations(instance: userdata?) -- line: 84
    -- upvalues: list (copy), track (ref), track_1 (ref), debugInteract (copy), getProximityAnimationAsset (copy), disconnectProximityAnimationConnections (copy)

    disconnectProximityAnimationConnections()
    track = nil
    track_1 = nil

    if instance == nil then
        debugInteract("bindProximityAnimations: no character")

        return false
    end

    debugInteract("bindProximityAnimations: binding to", instance:GetFullName())
    local Humanoid = instance:WaitForChild("Humanoid", 10)

    if Humanoid == nil or not Humanoid:IsA("Humanoid") then
        debugInteract("bindProximityAnimations: Humanoid not ready within timeout")

        return false
    end

    local Animator = Humanoid:WaitForChild("Animator", 10)

    if Animator == nil or not Animator:IsA("Animator") then
        debugInteract("bindProximityAnimations: Animator not ready within timeout")

        return false
    end

    local v3 = false

    for _, val in { "Interact", "LightCandle" } do
        local v4 = getProximityAnimationAsset(val)

        if v4 then
            local animationTrack = Animator:LoadAnimation(v4)
            animationTrack.Priority = Enum.AnimationPriority.Action

            if val == "Interact" then
                track = animationTrack
            else
                track_1 = animationTrack
            end

            v3 = true
            debugInteract(
                "bindProximityAnimations: loaded",
                val,
                "| Length =",
                animationTrack.Length
            )
        end
    end

    if track then
        table.insert(list, track.Stopped:Connect(function() -- line: 128
            -- upvalues: debugInteract (copy)

            debugInteract("Interact animation Stopped")
        end))
        table.insert(list, track.Ended:Connect(function() -- line: 131
            -- upvalues: debugInteract (copy)

            debugInteract("Interact animation Ended")
        end))
    end

    if track_1 then
        table.insert(list, track_1.Stopped:Connect(function() -- line: 137
            -- upvalues: debugInteract (copy)

            debugInteract("LightCandle animation Stopped")
        end))
        table.insert(list, track_1.Ended:Connect(function() -- line: 140
            -- upvalues: debugInteract (copy)

            debugInteract("LightCandle animation Ended")
        end))
    end

    return v3
end

local function ensureInteractAnimationTrack() -- line: 148
    -- upvalues: track (ref), LocalPlayer (copy), debugInteract (copy), bindProximityAnimations (copy)

    if track ~= nil then
        return true
    end

    local Character = LocalPlayer.Character

    if Character == nil then
        debugInteract("ensureInteractAnimationTrack: no character to bind to")

        return false
    end

    debugInteract("ensureInteractAnimationTrack: track was nil, retrying bind")
    bindProximityAnimations(Character)

    return track ~= nil
end

local function ensureLightCandleAnimationTrack() -- line: 164
    -- upvalues: track_1 (ref), LocalPlayer (copy), debugInteract (copy), bindProximityAnimations (copy)

    if track_1 ~= nil then
        return true
    end

    local Character = LocalPlayer.Character

    if Character == nil then
        debugInteract("ensureLightCandleAnimationTrack: no character to bind to")

        return false
    end

    debugInteract("ensureLightCandleAnimationTrack: track was nil, retrying bind")
    bindProximityAnimations(Character)

    return track_1 ~= nil
end

local function playInteractAnimation(u1: userdata?) -- line: 180
    -- upvalues: debugInteract (copy), Dead (copy), track (ref), LocalPlayer (copy), bindProximityAnimations (copy), ensureInteractAnimationTrack (copy), isLocalPlayerDead (copy)

    debugInteract("playInteractAnimation called", u1 and "| prompt = " .. u1:GetFullName() or "")

    if isLocalPlayerDead() then
        debugInteract("playInteractAnimation: skipped, local player is dead")
    elseif not ensureInteractAnimationTrack() then
        debugInteract(
            "playInteractAnimation: skipped, interactAnimationTrack is nil after bind retry"
        )
    else
        debugInteract(
            "playInteractAnimation: playing | IsPlaying(before) =",
            track.IsPlaying,
            "| Length =",
            track.Length
        )
        track:Play()
        debugInteract(
            "playInteractAnimation: Play() called | IsPlaying(after) =",
            track.IsPlaying,
            "| TimePosition =",
            track.TimePosition
        )
    end
end

local function playLightCandleAnimation(u2: userdata?) -- line: 213
    -- upvalues: debugInteract (copy), Dead (copy), track_1 (ref), LocalPlayer (copy), bindProximityAnimations (copy), ensureLightCandleAnimationTrack (copy), isLocalPlayerDead (copy)

    debugInteract("playLightCandleAnimation called", u2 and "| prompt = " .. u2:GetFullName() or "")

    if isLocalPlayerDead() then
        debugInteract("playLightCandleAnimation: skipped, local player is dead")
    elseif not ensureLightCandleAnimationTrack() then
        debugInteract(
            "playLightCandleAnimation: skipped, lightCandleAnimationTrack is nil after bind retry"
        )
    else
        track_1:Play()
        debugInteract("playLightCandleAnimation: playing | IsPlaying =", track_1.IsPlaying)
    end
end

local function stopLightCandleAnimation() -- line: 233
    -- upvalues: track_1 (ref), debugInteract (copy)

    if track_1 and track_1.IsPlaying then
        track_1:Stop()
        debugInteract("stopLightCandleAnimation: stopped")
    end
end

LocalPlayer.CharacterAdded:Connect(function(character: Model) -- line: 240
    -- upvalues: debugInteract (copy), bindProximityAnimations (copy)

    debugInteract("CharacterAdded")
    task.defer(function() -- line: 242
        -- upvalues: bindProximityAnimations (copy), character (copy)

        bindProximityAnimations(character)
    end)
end)
task.defer(function() -- line: 247
    -- upvalues: LocalPlayer (copy), debugInteract (copy), bindProximityAnimations (copy)

    if LocalPlayer.Character then
        debugInteract("Initial character bind")
        bindProximityAnimations(LocalPlayer.Character)
    else
        debugInteract("Initial character bind: no character yet, waiting for CharacterAdded")
    end
end)

local function isToolPickupPrompt(u3: userdata) -- line: 256
    return u3.Name == "NewPickupPrompt" and u3:FindFirstAncestorOfClass("Tool") ~= nil
end

local function clearDeadToolPickupVisuals() -- line: 260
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

Dead.Changed:Connect(function() -- line: 285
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

local function getScreenGui() -- line: 344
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

local function setUpCircularProgressBar(arg1) -- line: 355
    local UIGradient = arg1.LeftGradient.ProgressBarImage.UIGradient
    local UIGradient_1 = arg1.RightGradient.ProgressBarImage.UIGradient
    arg1.Progress.Changed:Connect(function(arg2) -- line: 360
        -- upvalues: UIGradient (copy), UIGradient_1 (copy)

        local clampedValue = math.clamp(arg2 * 360, 0, 360)
        UIGradient.Rotation = math.clamp(clampedValue, 180, 360)
        UIGradient_1.Rotation = math.clamp(clampedValue, 0, 180)
    end)
end

local function findHighlightTarget(arg3) -- line: 367
    local instance = arg3
    local instance_1

    while instance ~= nil do
        if instance:IsA("Model") then
            local Name = instance.Name

            if Name == "LightGroup" or Name == "LightSet" then
                instance_1 = instance
                break
            end
        end

        instance = instance.Parent
    end

    if instance_1 then
        for _, child in ipairs(instance_1:GetChildren()) do
            if child:IsA("Model") and arg3:IsDescendantOf(child) then
                local Name = child.Name

                if Name == "Switch" or Name:sub(1, 6) == "Switch" and Name ~= "Switches" then
                    return child
                end
            end
        end
    end

    local instance = arg3

    while instance ~= nil do
        if instance:IsA("Model") then
            local Name = instance.Name

            if
                Name == "Door"
                or Name == "Switch"
                or Name == "DoubleDoors"
                or Name == "Closet"
                or Name == "Locker"
                or Name == "Spirit Board"
                or Name:sub(1, 6) == "Switch" and Name ~= "Switches"
                or instance:GetAttribute("IsDeadBody")
            then
                return instance
            end
        elseif instance:IsA("MeshPart") and instance.Name == "Door" then
            return instance
        end

        instance = instance.Parent
    end

    return arg3
end

local function isSwitchName(s2: string) -- line: 421
    return s2 == "Switch" or s2:sub(1, 6) == "Switch" and s2 ~= "Switches"
end

local function isDoorOrLightSwitchPrompt(u4: userdata) -- line: 425
    -- upvalues: isSwitchName (copy)

    local Parent = u4.Parent

    if Parent == nil then
        return false
    end

    local instance = Parent
    local instance_1

    while instance ~= nil do
        if instance:IsA("Model") then
            local Name = instance.Name

            if Name == "LightGroup" or Name == "LightSet" then
                instance_1 = instance
                break
            end
        end

        instance = instance.Parent
    end

    if instance_1 then
        for _, child in ipairs(instance_1:GetChildren()) do
            if child:IsA("Model") and Parent:IsDescendantOf(child) and isSwitchName(child.Name) then
                return true
            end
        end
    end

    local instance = Parent

    while instance ~= nil do
        if instance:IsA("Model") then
            local Name = instance.Name

            if
                Name ~= "Door"
                and Name ~= "DoubleDoors"
                and Name ~= "Closet"
                and Name ~= "Locker"
            then
                if isSwitchName(Name) then
                    return true
                end
            else
                return true
            end
        elseif instance:IsA("MeshPart") and instance.Name == "Door" then
            return true
        end

        instance = instance.Parent
    end

    return false
end

local function isCandlePrompt(u5: userdata) -- line: 469
    if u5.Name == "IgniteCandlePrompt" then
        return true
    end

    local Parent = u5.Parent

    while Parent ~= nil do
        if
            Parent.Name == "Candles" and Parent.Parent and Parent.Parent.Name == "Map"
            or Parent.Name == "SummoningCircle"
        then
            return true
        end

        Parent = Parent.Parent
    end

    return false
end

local function createPrompt(arg4, arg5, Parent) -- line: 488
    -- upvalues: findHighlightTarget (copy), TweenService (copy), dictionary (copy), UserInputService (copy), dictionary_1 (copy), dictionary_2 (copy), dictionary_3 (copy), TextService (copy), setUpCircularProgressBar (copy)

    local list = {}
    local list_1 = {}
    local list_2 = {}
    local list_3 = {}
    local tweenInfo = TweenInfo.new(
        arg4.HoldDuration,
        Enum.EasingStyle.Linear,
        Enum.EasingDirection.Out
    )
    TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tweenInfo_1 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tweenInfo_2 = TweenInfo.new(0.06, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
    local tweenInfo_3 = TweenInfo.new(0, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
    local v5 = findHighlightTarget(arg4.Parent)
    local conditional = v5 and v5:FindFirstAncestorOfClass("Tool")
    local conditional_1 = v5.Name == "BooBooDoll" and v5.Parent == workspace and v5
    local instance = conditional or conditional_1
    local Highlight = v5:FindFirstChildOfClass("Highlight")

    if not instance or not instance:FindFirstChild("SpecialHighlight", true) then
        if not Highlight then
            Highlight = Instance.new("Highlight")
            Highlight.Name = "ProximityPromptHighlight"
            Highlight.FillTransparency = 1
            Highlight.OutlineTransparency = 0.6
            Highlight.OutlineColor = Color3.fromRGB(255, 239, 215)
            Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            Highlight.Parent = v5
        end

        Highlight.Enabled = true
        Highlight.Adornee = v5
    end

    local v6
    do
        local Theme = arg4:GetAttribute("Theme")

        if Theme then
            local instance = script:FindFirstChild(Theme)

            if instance then
                v6 = instance:Clone()
            end
        end

        if v6 == nil then
            v6 = script.Default:Clone()
        end

        v6.Enabled = true
    end
    local PromptFrame = v6.PromptFrame
    local InputFrame = PromptFrame.InputFrame
    local ActionText = PromptFrame.ActionText
    local ObjectText = PromptFrame.ObjectText
    local ProxyFrame = PromptFrame.ProxyFrame
    local _ = PromptFrame.BackgroundTransparency
    local _ = PromptFrame.ImageTransparency
    PromptFrame.BackgroundTransparency = 1
    PromptFrame.ImageTransparency = 1
    table.insert(list_2, TweenService:Create(ProxyFrame, tweenInfo_1, { Rotation = -0 }))
    table.insert(list_3, TweenService:Create(ProxyFrame, tweenInfo_1, { Rotation = -0 }))

    local function setupUIStrokeTweens(part) -- line: 560
        -- upvalues: list (copy), TweenService (copy), tweenInfo_1 (copy), list_1 (copy), list_2 (copy), list_3 (copy)

        local Transparency = part.Transparency
        part.Transparency = 1
        table.insert(list, TweenService:Create(part, tweenInfo_1, { Transparency = 1 }))
        table.insert(
            list_1,
            TweenService:Create(part, tweenInfo_1, { Transparency = Transparency })
        )
        table.insert(list_2, TweenService:Create(part, tweenInfo_1, { Transparency = 1 }))
        table.insert(
            list_3,
            TweenService:Create(part, tweenInfo_1, { Transparency = Transparency })
        )
    end

    local function setupGUIObjectTweens(arg6) -- line: 569
        -- upvalues: list_2 (copy), TweenService (copy), tweenInfo_1 (copy), list_3 (copy)

        local BackgroundTransparency = arg6.BackgroundTransparency
        arg6.BackgroundTransparency = 1
        table.insert(list_2, TweenService:Create(arg6, tweenInfo_1, { BackgroundTransparency = 1 }))
        table.insert(
            list_3,
            TweenService:Create(
                arg6,
                tweenInfo_1,
                { BackgroundTransparency = BackgroundTransparency }
            )
        )
    end

    local function setupTextLabelTweens(arg7) -- line: 578
        -- upvalues: list_2 (copy), TweenService (copy), tweenInfo_1 (copy), list_3 (copy)

        local TextTransparency = arg7.TextTransparency
        local TextStrokeTransparency = arg7.TextStrokeTransparency
        arg7.TextTransparency = 1
        arg7.TextStrokeTransparency = 1
        table.insert(
            list_2,
            TweenService:Create(
                arg7,
                tweenInfo_1,
                { TextTransparency = 1, TextStrokeTransparency = 1 }
            )
        )
        table.insert(
            list_3,
            TweenService:Create(
                arg7,
                tweenInfo_1,
                {
                    TextTransparency = TextTransparency,
                    TextStrokeTransparency = TextStrokeTransparency
                }
            )
        )
    end

    local function setupImageLabelTweens(arg8) -- line: 589
        -- upvalues: list_2 (copy), TweenService (copy), tweenInfo_1 (copy), list_3 (copy)

        local ImageTransparency = arg8.ImageTransparency
        arg8.ImageTransparency = 1
        table.insert(list_2, TweenService:Create(arg8, tweenInfo_1, { ImageTransparency = 1 }))
        table.insert(
            list_3,
            TweenService:Create(arg8, tweenInfo_1, { ImageTransparency = ImageTransparency })
        )
    end

    local function setupUnexpectedChildTweens(instance) -- line: 598
        -- upvalues: setupUIStrokeTweens (copy), setupGUIObjectTweens (copy), setupTextLabelTweens (copy), setupImageLabelTweens (copy), setupUnexpectedChildTweens (copy)

        if instance:IsA("UIStroke") then
            setupUIStrokeTweens(instance)
        elseif not instance:IsA("UIGradient") and instance:IsA("GuiObject") then
            setupGUIObjectTweens(instance)

            if instance:IsA("TextLabel") then
                setupTextLabelTweens(instance)
            elseif instance:IsA("ImageLabel") then
                setupImageLabelTweens(instance)
            end
        end

        for _, child in pairs(instance:GetChildren()) do
            setupUnexpectedChildTweens(child)
        end
    end

    local dictionary_4 = { [InputFrame] = false, [ActionText] = true, [ObjectText] = true }

    for _, child in pairs(PromptFrame:GetChildren()) do
        if dictionary_4[child] == nil then
            setupUnexpectedChildTweens(child)
        elseif dictionary_4[child] == true then
            for _, child in pairs(child:GetChildren()) do
                setupUnexpectedChildTweens(child)
            end
        end
    end

    local Frame = InputFrame.Frame
    local UIScale = Frame.UIScale
    table.insert(
        list,
        TweenService:Create(
            UIScale,
            tweenInfo_1,
            { Scale = if arg5 == Enum.ProximityPromptInputType.Touch then 1.6 else 1.33 }
        )
    )
    table.insert(list_1, TweenService:Create(UIScale, tweenInfo_1, { Scale = 1 }))
    setupTextLabelTweens(ActionText)
    setupTextLabelTweens(ObjectText)
    local ButtonFrame = Frame.ButtonFrame

    local function setupButtonFrameTweens() -- line: 645
        -- upvalues: ButtonFrame (copy), list_2 (copy), TweenService (copy), tweenInfo_2 (copy), list_3 (copy)

        local BackgroundTransparency = ButtonFrame.BackgroundTransparency
        local ImageTransparency = ButtonFrame.ImageTransparency
        table.insert(
            list_2,
            TweenService:Create(
                ButtonFrame,
                tweenInfo_2,
                { BackgroundTransparency = 1, ImageTransparency = 1 }
            )
        )
        table.insert(
            list_3,
            TweenService:Create(
                ButtonFrame,
                tweenInfo_2,
                {
                    BackgroundTransparency = BackgroundTransparency,
                    ImageTransparency = ImageTransparency
                }
            )
        )

        for _, val in pairs(ButtonFrame:getChildren()) do
            if val:IsA("UIStroke") then
                local Transparency = val.Transparency
                table.insert(list_2, TweenService:Create(val, tweenInfo_2, { Transparency = 1 }))
                table.insert(
                    list_3,
                    TweenService:Create(val, tweenInfo_2, { Transparency = Transparency })
                )
            end
        end
    end

    setupButtonFrameTweens()
    local ButtonImage = Frame.ButtonImage
    local ButtonText = Frame.ButtonText
    local ButtonTextImage = Frame.ButtonTextImage

    local function setupButtonTextTweens() -- line: 667
        -- upvalues: ButtonText (copy), list_2 (copy), TweenService (copy), tweenInfo_2 (copy), list_3 (copy)

        local TextTransparency = ButtonText.TextTransparency
        local TextStrokeTransparency = ButtonText.TextStrokeTransparency
        local BackgroundTransparency = ButtonText.BackgroundTransparency
        ButtonText.BackgroundTransparency = 1
        ButtonText.TextStrokeTransparency = 1
        ButtonText.TextTransparency = 1
        table.insert(
            list_2,
            TweenService:Create(
                ButtonText,
                tweenInfo_2,
                { TextTransparency = 1, TextStrokeTransparency = 1, BackgroundTransparency = 1 }
            )
        )
        table.insert(
            list_3,
            TweenService:Create(
                ButtonText,
                tweenInfo_2,
                {
                    TextTransparency = TextTransparency,
                    TextStrokeTransparency = TextStrokeTransparency,
                    BackgroundTransparency = BackgroundTransparency
                }
            )
        )

        for _, val in pairs(ButtonText:getChildren()) do
            if val:IsA("UIStroke") then
                local Transparency = val.Transparency
                table.insert(list_2, TweenService:Create(val, tweenInfo_2, { Transparency = 1 }))
                table.insert(
                    list_3,
                    TweenService:Create(val, tweenInfo_2, { Transparency = Transparency })
                )
            end
        end
    end

    local function setupButtonImageTweens() -- line: 687
        -- upvalues: ButtonImage (copy), list_2 (copy), TweenService (copy), tweenInfo_2 (copy), list_3 (copy)

        local ImageTransparency = ButtonImage.ImageTransparency
        local BackgroundTransparency = ButtonImage.BackgroundTransparency
        ButtonImage.BackgroundTransparency = 1
        ButtonImage.ImageTransparency = 1
        table.insert(
            list_2,
            TweenService:Create(
                ButtonImage,
                tweenInfo_2,
                { ImageTransparency = 1, BackgroundTransparency = 1 }
            )
        )
        table.insert(
            list_3,
            TweenService:Create(
                ButtonImage,
                tweenInfo_2,
                {
                    ImageTransparency = ImageTransparency,
                    BackgroundTransparency = BackgroundTransparency
                }
            )
        )
    end

    local function setupIconTweens() -- line: 696
        -- upvalues: ButtonTextImage (copy), list_2 (copy), TweenService (copy), tweenInfo_2 (copy), list_3 (copy)

        local BackgroundTransparency = ButtonTextImage.BackgroundTransparency
        local ImageTransparency = ButtonTextImage.ImageTransparency
        ButtonTextImage.BackgroundTransparency = 1
        ButtonTextImage.ImageTransparency = 1
        table.insert(
            list_2,
            TweenService:Create(
                ButtonTextImage,
                tweenInfo_2,
                { ImageTransparency = 1, BackgroundTransparency = 1 }
            )
        )
        table.insert(
            list_3,
            TweenService:Create(
                ButtonTextImage,
                tweenInfo_2,
                {
                    ImageTransparency = ImageTransparency,
                    BackgroundTransparency = BackgroundTransparency
                }
            )
        )
    end

    if arg5 == Enum.ProximityPromptInputType.Gamepad then
        if dictionary[arg4.GamepadKeyCode] then
            setupIconTweens()
            ButtonTextImage.Image = dictionary[arg4.GamepadKeyCode]
            ButtonText.Visible = false
            ButtonImage.Visible = false
            ButtonTextImage.Visible = true
        end
    elseif arg5 == Enum.ProximityPromptInputType.Touch then
        setupButtonImageTweens()
        ButtonText.Visible = false
        ButtonTextImage.Visible = false
        ButtonImage.Visible = true
    else
        setupButtonImageTweens()
        ButtonImage.Visible = false
        local Text = UserInputService:GetStringForKeyCode(arg4.KeyboardKeyCode)
        local Image = dictionary_1[arg4.KeyboardKeyCode]

        if Image == nil then
            Image = dictionary_2[Text]
        end

        if Image == nil then
            local v7 = dictionary_3[arg4.KeyboardKeyCode]

            if v7 then
                Text = v7
            end
        end

        if Image then
            setupIconTweens()
            ButtonTextImage.Image = Image
            ButtonText.Visible = false
            ButtonTextImage.Visible = true
        elseif Text ~= nil and Text ~= "" then
            if string.len(Text) > 2 then
                ButtonText.TextSize = math.round(ButtonText.TextSize * 6 / 7)
            end

            setupButtonTextTweens()
            ButtonText.Text = Text
            ButtonTextImage.Visible = false
            ButtonText.Visible = true
        else
            error(
                "ProximityPrompt '" .. arg4.Name .. "' has an unsupported keycode for rendering UI: " .. tostring(
                    arg4.KeyboardKeyCode
                )
            )
        end
    end

    if arg5 == Enum.ProximityPromptInputType.Touch or arg4.ClickablePrompt then
        local TextButton = v6.TextButton
        local v8 = false
        TextButton.InputBegan:Connect(function(input: InputObject) -- line: 769
            -- upvalues: arg4 (copy), v8 (ref)

            if
                (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1)
                and input.UserInputState ~= Enum.UserInputState.Change
            then
                arg4:InputHoldBegin()
                v8 = true
            end
        end)
        TextButton.InputEnded:Connect(function(input: InputObject) -- line: 776
            -- upvalues: v8 (ref), arg4 (copy)

            if
                (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1)
                and v8
            then
                v8 = false
                arg4:InputHoldEnd()
            end
        end)
        v6.Active = true
    end

    if arg4.HoldDuration > 0 then
        local ProgressBar = Frame.ProgressBar
        setUpCircularProgressBar(ProgressBar)
        table.insert(list, TweenService:Create(ProgressBar.Progress, tweenInfo, { Value = 1 }))
        table.insert(list_1, TweenService:Create(ProgressBar.Progress, tweenInfo_3, { Value = 0 }))
    end

    local PromptButtonHoldBeganConnection
    local PromptButtonHoldEndedConnection

    if arg4.HoldDuration > 0 then
        PromptButtonHoldBeganConnection = arg4.PromptButtonHoldBegan:Connect(function() -- line: 801
            -- upvalues: TweenService (copy), PromptFrame (copy), list (copy)

            TweenService:Create(
                PromptFrame.UIScale,
                TweenInfo.new(0.2, Enum.EasingStyle.Sine),
                { Scale = 0.8 }
            ):Play()

            for _, val in ipairs(list) do
                val:Play()
            end
        end)
        PromptButtonHoldEndedConnection = arg4.PromptButtonHoldEnded:Connect(function() -- line: 808
            -- upvalues: TweenService (copy), PromptFrame (copy), list_1 (copy)

            TweenService:Create(
                PromptFrame.UIScale,
                TweenInfo.new(0.2, Enum.EasingStyle.Sine),
                { Scale = 1 }
            ):Play()

            for _, val in ipairs(list_1) do
                val:Play()
            end
        end)
    end

    local TriggeredConnection = arg4.Triggered:Connect(function() -- line: 816
        -- upvalues: TweenService (copy), PromptFrame (copy)

        TweenService:Create(
            PromptFrame.UIScale,
            TweenInfo.new(0.1, Enum.EasingStyle.Sine),
            { Scale = 0.5 }
        ):Play()
    end)
    local TriggerEndedConnection = arg4.TriggerEnded:Connect(function() -- line: 823
        -- upvalues: TweenService (copy), PromptFrame (copy)

        TweenService:Create(
            PromptFrame.UIScale,
            TweenInfo.new(0.1, Enum.EasingStyle.Sine),
            { Scale = 1 }
        ):Play()
    end)

    local function updateUIFromPrompt() -- line: 830
        -- upvalues: arg4 (copy), ActionText (copy), TextService (copy), ObjectText (copy)

        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
        GetTextBoundsParams.Text = arg4.ActionText
        GetTextBoundsParams.Font = ActionText.FontFace
        GetTextBoundsParams.Size = ActionText.TextSize
        GetTextBoundsParams.Width = 1000
        local textBounds = TextService:GetTextBoundsAsync(GetTextBoundsParams)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
        GetTextBoundsParams.Text = arg4.ObjectText
        GetTextBoundsParams.Font = ObjectText.FontFace
        GetTextBoundsParams.Size = ObjectText.TextSize
        GetTextBoundsParams.Width = 1000
        local textBounds_1 = TextService:GetTextBoundsAsync(GetTextBoundsParams)
        local maximum = math.max(textBounds.X, textBounds_1.X)

        if
            arg4.ActionText ~= nil and arg4.ActionText ~= ""
            or arg4.ObjectText ~= nil and arg4.ObjectText ~= ""
        then
            local _ = maximum + 72 + 24
        end

        if arg4.ObjectText ~= nil and arg4.ObjectText ~= "" then
        end

        ActionText.Text = arg4.ActionText
        ObjectText.Text = arg4.ObjectText
        ActionText.AutoLocalize = arg4.AutoLocalize
        ActionText.RootLocalizationTable = arg4.RootLocalizationTable
        ObjectText.AutoLocalize = arg4.AutoLocalize
        ObjectText.RootLocalizationTable = arg4.RootLocalizationTable
    end

    local ChangedConnection = arg4.Changed:Connect(updateUIFromPrompt)
    updateUIFromPrompt()
    v6.Adornee = arg4.Parent
    v6.Parent = Parent

    for _, val in ipairs(list_3) do
        val:Play()
    end

    local function cleanup() -- line: 885
        -- upvalues: PromptButtonHoldBeganConnection (ref), PromptButtonHoldEndedConnection (ref), TriggeredConnection (ref), TriggerEndedConnection (ref), ChangedConnection (copy), list_2 (copy), Highlight (ref), v6 (ref)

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

        if Highlight then
            Highlight.Enabled = false
        end

        wait(0.2)
        v6.Parent = nil
    end

    return cleanup
end

local function onLoad() -- line: 915
    -- upvalues: ProximityPromptService (copy), debugInteract (copy), LocalPlayer (copy), isDoorOrLightSwitchPrompt (copy), playInteractAnimation (copy), isCandlePrompt (copy), playLightCandleAnimation (copy), track_1 (ref), Dead (copy), PlayerGui (copy), createPrompt (copy), getScreenGui (copy), stopLightCandleAnimation (copy), isToolPickupPrompt (copy), isLocalPlayerDead (copy)

    ProximityPromptService.PromptTriggered:Connect(
        function(prompt: ProximityPrompt, playerWhoTriggered: Player) -- line: 916
            -- upvalues: debugInteract (copy), LocalPlayer (copy), isDoorOrLightSwitchPrompt (copy), playInteractAnimation (copy)

            debugInteract(
                "PromptTriggered",
                "| prompt =",
                prompt:GetFullName(),
                "| ActionText =",
                prompt.ActionText,
                "| Style =",
                prompt.Style.Name,
                "| player =",
                playerWhoTriggered and playerWhoTriggered.Name or "nil"
            )

            if playerWhoTriggered ~= LocalPlayer then
                debugInteract("PromptTriggered: ignored, not local player")
            elseif not isDoorOrLightSwitchPrompt(prompt) then
                debugInteract(
                    "PromptTriggered: skipped, not a door, closet, locker, or light switch"
                )
            else
                playInteractAnimation(prompt)
            end
        end
    )
    ProximityPromptService.PromptButtonHoldBegan:Connect(
        function(prompt: ProximityPrompt, playerWhoTriggered: Player) -- line: 938
            -- upvalues: LocalPlayer (copy), isCandlePrompt (copy), debugInteract (copy), playLightCandleAnimation (copy)

            if playerWhoTriggered ~= LocalPlayer or not isCandlePrompt(prompt) then
                return
            end

            debugInteract("PromptButtonHoldBegan | candle prompt =", prompt:GetFullName())
            playLightCandleAnimation(prompt)
        end
    )
    ProximityPromptService.PromptButtonHoldEnded:Connect(
        function(prompt: ProximityPrompt, playerWhoTriggered: Player) -- line: 951
            -- upvalues: LocalPlayer (copy), isCandlePrompt (copy), debugInteract (copy), track_1 (ref), stopLightCandleAnimation (copy)

            if playerWhoTriggered ~= LocalPlayer or not isCandlePrompt(prompt) then
                return
            end

            debugInteract("PromptButtonHoldEnded | candle prompt =", prompt:GetFullName())
            stopLightCandleAnimation()
        end
    )
    ProximityPromptService.PromptShown:Connect(
        function(prompt: ProximityPrompt, inputType: ProximityPromptInputType) -- line: 964
            -- upvalues: Dead (copy), PlayerGui (copy), createPrompt (copy), getScreenGui (copy), isToolPickupPrompt (copy), isLocalPlayerDead (copy)

            if prompt.Style == Enum.ProximityPromptStyle.Default then
                return
            end

            if isLocalPlayerDead() and isToolPickupPrompt(prompt) then
                prompt.PromptHidden:Wait()
            else
                local fn = createPrompt(prompt, inputType, (getScreenGui()))
                prompt.PromptHidden:Wait()
                fn()
            end
        end
    )
end

onLoad()
