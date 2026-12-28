-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local StarterGui = game:GetService("StarterGui")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FreeMouse = require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("FreeMouse"))
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local LogService = game:GetService("LogService")
local CurrentCamera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local BubbleChatHandler = require(script.BubbleChatHandler)
local DeathSequence = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("DeathSequence")
)
local ScreenFade = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("ScreenFade")
)
local SoundService = game:GetService("SoundService")
local color = Color3.fromRGB(255, 244, 228)
local color_1 = Color3.fromRGB(120, 86, 30)
local count = 0
local v1 = false
BubbleChatHandler:Initiate()
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.ExperienceShop, false)
RunService.Heartbeat:Connect(function() -- line: 38
    -- upvalues: FreeMouse (copy), v1 (ref), UserInputService (copy)

    if (FreeMouse:IsFree() or _G.ended) and v1 then
        UserInputService.MouseIcon = ""
        v1 = false
    elseif not (FreeMouse:IsFree() or _G.ended or v1) then
        UserInputService.MouseIcon = "rbxassetid://7099240428"
        v1 = true
    end
end)
ReplicatedStorage.Remotes.Reviving.OnClientEvent:Connect(function(arg1, arg2) -- line: 50
    -- upvalues: count (ref), LocalPlayer (copy), color (copy), DeathSequence (copy), SoundService (copy), Players (copy), color_1 (copy), TweenService (copy), ScreenFade (copy), ReplicatedStorage (copy), CurrentCamera (copy)

    if arg1 == "Close" then
        return
    end

    count += 1
    local v2 = count
    local ReviveCinematic_ScreenGui = Instance.new("ScreenGui")
    ReviveCinematic_ScreenGui.Name = "ReviveCinematic"
    ReviveCinematic_ScreenGui.DisplayOrder = 1000002
    ReviveCinematic_ScreenGui.ResetOnSpawn = false
    ReviveCinematic_ScreenGui.IgnoreGuiInset = true
    ReviveCinematic_ScreenGui.Parent = LocalPlayer.PlayerGui
    local Frame = Instance.new("Frame", ReviveCinematic_ScreenGui)
    Frame.ZIndex = 20
    Frame.BackgroundTransparency = 1
    Frame.BackgroundColor3 = color
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.Position = UDim2.new(0, 0, 0, 0)
    Frame.BorderSizePixel = 0
    local Character = LocalPlayer.Character
    local matches = arg2 == "Gift"
    local conditional = arg2 ~= nil and arg2 ~= "Cat"
    local list = {}
    local fn

    if conditional then
        fn = DeathSequence
        fn = fn.showPriestessVision
        fn = fn(ReviveCinematic_ScreenGui, 1.4)
        fn = fn or nil
    else
        fn = nil
    end

    local function endPriestess(n1: number) -- line: 97
        -- upvalues: fn (ref), list (copy), DeathSequence (copy)

        if fn then
            fn.fadeOut(n1)
            fn = nil
        end

        for _, val in list do
            DeathSequence.fadeOutSound(val, n1)
        end

        table.clear(list)
    end

    if conditional then
        for _, val in { "PriestessChoir", "PriestessAmbience", "PriestessShimmer" } do
            local v3 = DeathSequence.playCue(val, SoundService)

            if v3 then
                table.insert(list, v3)
            end
        end
    else
        script.Revive:Play()
    end

    local TextLabel

    if matches then
        local player = Players:GetPlayerByUserId(LocalPlayer:GetAttribute("SavedBy") or 0)
        TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "GiftLine"
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.Position = UDim2.fromScale(0.5, 0.78)
        TextLabel.Size = UDim2.fromScale(0.7, 0.06)
        TextLabel.BackgroundTransparency = 1
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/Kalam.json", Enum.FontWeight.Bold)
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = color_1
        TextLabel.TextTransparency = 1
        TextLabel.ZIndex = 40
        TextLabel.Text = if player then ("%* brought you back"):format(player.DisplayName) else "A teammate brought you back"
        TextLabel.Parent = ReviveCinematic_ScreenGui
        TweenService:Create(
            TextLabel,
            TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, false, 0.5),
            { TextTransparency = 0 }
        ):Play()
    end

    DeathSequence.hideCard(0.6)
    TweenService:Create(
        Frame,
        TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        { BackgroundTransparency = 0 }
    ):Play()
    task.wait(1.2)

    if v2 ~= count then
        endPriestess(0)
        ReviveCinematic_ScreenGui:Destroy()

        return
    end

    ScreenFade.clearImmediate()
    DeathSequence.hideCard(0)
    local sum = os.clock() + 4

    while sum > os.clock() and LocalPlayer.Character == Character do
        task.wait(0.05)
    end

    task.wait(0.15)

    if v2 ~= count then
        endPriestess(0)
        ReviveCinematic_ScreenGui:Destroy()

        return
    end

    if matches then
        local Character = LocalPlayer.Character
        local instance = Character and Character:WaitForChild("Humanoid", 2)
        local humanoid = instance and instance:WaitForChild("Animator", 2)
        local conditional = ReplicatedStorage:FindFirstChild("Animations") and ReplicatedStorage.Animations:FindFirstChild(
            "GiftRevive"
        )

        if humanoid and conditional then
            local animationTrack = humanoid:LoadAnimation(conditional)
            animationTrack.Priority = Enum.AnimationPriority.Action4
            animationTrack.Looped = false
            animationTrack:Play(0.1)
        end

        if TextLabel then
            TweenService:Create(
                TextLabel,
                TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.In, 0, false, 1),
                { TextTransparency = 1 }
            ):Play()
        end
    end

    if conditional then
        DeathSequence.playCue("PriestessWake", SoundService)

        if fn then
            fn.fadeOut(2.2)
            fn = nil
        end

        endPriestess(6)
    end

    local BlurEffect = Instance.new("BlurEffect", CurrentCamera)
    BlurEffect.Size = 18
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect", CurrentCamera)
    ColorCorrectionEffect.Brightness = 0.3
    ColorCorrectionEffect.Saturation = -1
    ColorCorrectionEffect.TintColor = color
    TweenService:Create(
        Frame,
        TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { BackgroundTransparency = 1 }
    ):Play()
    TweenService:Create(
        BlurEffect,
        TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        { Size = 0 }
    ):Play()
    local track = TweenService:Create(
        ColorCorrectionEffect,
        TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
        { Brightness = 0, Saturation = 0, TintColor = Color3.new(1, 1, 1) }
    )
    track:Play()
    track.Completed:Wait()
    ReviveCinematic_ScreenGui:Destroy()
    BlurEffect:Destroy()
    ColorCorrectionEffect:Destroy()
end)

function glitch() -- line: 208
    -- upvalues: Lighting (copy)

    local CurrentCamera = workspace.CurrentCamera
    local CameraType = CurrentCamera.CameraType
    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    local Glitch = script:FindFirstChild("Glitch")
    Glitch.PlaybackSpeed = 1
    Glitch.Volume = 0.3
    Glitch:Play()
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect", Lighting)
    ColorCorrectionEffect.Brightness = 1
    ColorCorrectionEffect.Contrast = -10
    ColorCorrectionEffect.Saturation = -200
    ColorCorrectionEffect.TintColor = Color3.fromRGB(40, 20, 20)
    task.wait(0.7 + math.random(-20, 10) / 100)
    Glitch.PlaybackSpeed = 0.8
    Glitch.Volume = 0.7
    ColorCorrectionEffect.Brightness = 2.5
    ColorCorrectionEffect.Contrast = 5
    ColorCorrectionEffect.Saturation = -100
    ColorCorrectionEffect.TintColor = Color3.new(1, 1, 1)
    task.wait(0.45 + math.random(-20, 10) / 100)
    Glitch:Stop()
    ColorCorrectionEffect:Destroy()
    CurrentCamera.CameraType = CameraType
end

LocalPlayer.CharacterAdded:Connect(function(character: Model) -- line: 238
    local Humanoid = character:WaitForChild("Humanoid")
    Humanoid.StateChanged:Connect(function(_, new) -- line: 241
        -- upvalues: Humanoid (copy)

        if new == Enum.HumanoidStateType.Climbing then
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
        end
    end)
end)

ReplicatedStorage.Remotes.GetPlatform.OnClientInvoke = function() -- line: 248
    -- upvalues: UserInputService (copy), GuiService (copy)

    local v4 = if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then "Mobile" else "Desktop"

    if GuiService:IsTenFootInterface() then
        v4 = "Console"
    end

    return v4
end

ReplicatedStorage.Remotes.GetLocalChildren.OnClientInvoke = function(u1: userdata) -- line: 260
    local f
    f = function(instance: userdata) -- line: 262
        -- upvalues: f (ref)

        local list = {}

        for _, child in instance:GetChildren() do
            table.insert(
                list,
                { Name = child.Name, ClassName = child.ClassName, ["Children"] = f(child) }
            )
        end

        return list
    end

    return f(u1)
end

BubbleChatHandler = {}
LogService.MessageOut:Connect(function(arg3, arg4) -- line: 281
    -- upvalues: ReplicatedStorage (copy)

    ReplicatedStorage.Remotes.LogServiceReport:FireServer(arg3, arg4)
end)
local Kit = LocalPlayer:WaitForChild("Kit")

repeat
    task.wait(1)
until Kit.Value and Kit.Value ~= ""

if Kit.Value == "Whisperwalk" then
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect", Lighting)
    ColorCorrectionEffect.Saturation = 0
    local BlurEffect = Instance.new("BlurEffect", Lighting)
    BlurEffect.Size = 0
    local v5 = false
    local WhisperwalkGui_ScreenGui = Instance.new("ScreenGui", LocalPlayer.PlayerGui)
    WhisperwalkGui_ScreenGui.Name = "WhisperwalkGui"
    WhisperwalkGui_ScreenGui.DisplayOrder = 1
    WhisperwalkGui_ScreenGui.ResetOnSpawn = false
    local CrouchLabel_TextLabel = Instance.new("TextLabel", WhisperwalkGui_ScreenGui)
    CrouchLabel_TextLabel.Name = "CrouchLabel"
    CrouchLabel_TextLabel.BackgroundTransparency = 1
    CrouchLabel_TextLabel.TextScaled = true
    CrouchLabel_TextLabel.Position = UDim2.new(0, 5, 0.97, -75)
    CrouchLabel_TextLabel.Size = UDim2.new(0.1, 0, 0.03, 0)
    CrouchLabel_TextLabel.Text = ""
    CrouchLabel_TextLabel.TextColor3 = Color3.new(1, 1, 1)
    CrouchLabel_TextLabel.FontFace = Font.fromName("SourceSansPro", Enum.FontWeight.SemiBold)

    local function setCrouching(Visible) -- line: 313
        -- upvalues: v5 (ref), TweenService (copy), ColorCorrectionEffect (copy), BlurEffect (copy), CrouchLabel_TextLabel (copy), LocalPlayer (copy)

        if Visible and v5 or not (Visible or v5) then
            return
        end

        v5 = Visible ~= false
        local tweenInfo = TweenInfo.new(
            if Visible then 4 else 0.5,
            Enum.EasingStyle.Linear,
            Enum.EasingDirection.InOut
        )
        TweenService:Create(
            ColorCorrectionEffect,
            tweenInfo,
            { Saturation = if Visible then -0.8 else 0 }
        ):Play()
        TweenService:Create(BlurEffect, tweenInfo, { Size = if Visible then 6 else 0 }):Play()
        CrouchLabel_TextLabel.Visible = Visible
        LocalPlayer:SetAttribute("WhisperwalkCrouch", Visible)
    end

    local function onCharacterAdded(instance: userdata) -- line: 331
        -- upvalues: setCrouching (copy), CrouchLabel_TextLabel (copy)

        setCrouching(false)
        local v6 = false
        local HumanoidRootPart = instance:WaitForChild("HumanoidRootPart")
        HumanoidRootPart:GetAttributeChangedSignal("Crouching"):Connect(function() -- line: 337
            -- upvalues: HumanoidRootPart (copy), setCrouching (copy), v6 (ref), CrouchLabel_TextLabel (copy)

            setCrouching((HumanoidRootPart:GetAttribute("Crouching")))

            if v6 then
                return
            end

            v6 = true
            local total = 0

            while HumanoidRootPart:GetAttribute("Crouching") do
                local product = total / 12 * 100
                CrouchLabel_TextLabel.TextTransparency = 0.9 - product / 100
                CrouchLabel_TextLabel.Text = ("Hidden: %*%%"):format(
                    (math.clamp(math.floor(product), 0, 100))
                )
                task.wait(0.1)
                total += 0.1
            end

            v6 = false
        end)
        instance:WaitForChild("Humanoid").Died:Connect(function() -- line: 363
            -- upvalues: setCrouching (copy)

            setCrouching(false)
        end)
    end

    LocalPlayer.CharacterAdded:Connect(onCharacterAdded)

    if LocalPlayer.Character then
        onCharacterAdded(LocalPlayer.Character)
    end
end

ReplicatedStorage.Remotes.KitHighlightGhost.OnClientEvent:Connect(function() -- line: 376
    -- upvalues: LocalPlayer (copy), TweenService (copy)

    local Ghost = workspace:FindFirstChild("Ghost")

    if not Ghost then
        return
    end

    local Magnitude = (Ghost:GetPivot().Position - LocalPlayer.Character:GetPivot().Position).Magnitude

    if Magnitude > 71.4 then
        return
    end

    local KitHighlight_Highlight = Instance.new("Highlight", Ghost)
    KitHighlight_Highlight.Adornee = Ghost
    KitHighlight_Highlight.Name = "KitHighlight"
    KitHighlight_Highlight.OutlineColor = Color3.new(0.5, 0, 0)
    KitHighlight_Highlight.OutlineTransparency = math.clamp(
        (Magnitude - 20) / 15.700000000000003,
        0,
        1
    )
    KitHighlight_Highlight.FillTransparency = 1
    TweenService:Create(
        KitHighlight_Highlight,
        TweenInfo.new(
            1 - KitHighlight_Highlight.OutlineTransparency,
            Enum.EasingStyle.Quad,
            Enum.EasingDirection.In
        ),
        { OutlineTransparency = 1 }
    ):Play()
end)
