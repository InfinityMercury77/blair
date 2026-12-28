-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local conditional = ReplicatedStorage:FindFirstChild("Client") and ReplicatedStorage.Client:FindFirstChild(
    "FreeMouse"
)
local conditional_1 = conditional and require(conditional)

local function SetFreeMouse(b1: boolean) -- line: 8
    -- upvalues: conditional_1 (copy)

    if conditional_1 then
        conditional_1:SetInfluence("SpiritBox", b1)
    end
end

local Parent = script.Parent
local Screen = Parent.Screen

local function TextEnabled() -- line: 18
    return _G.Settings ~= nil and _G.Settings.TextSpiritBox == true
end

local SpiritBoxText = Parent:FindFirstChild("SpiritBoxText")
local Frame = SpiritBoxText.Frame
local ButtonA = Frame.ButtonA
local ButtonB = Frame.ButtonB
local ButtonC = Frame.ButtonC
local Warning = Frame.Warning
local AskQuestion = Parent.AskQuestion
local Enabled = false

local function UsingGamepad() -- line: 33
    -- upvalues: UserInputService (copy)

    return UserInputService:GetLastInputType().Name:sub(1, 7) == "Gamepad"
end

local function SyncGamepadSelection() -- line: 39
    -- upvalues: SpiritBoxText (copy), LocalPlayer (copy), UserInputService (copy), GuiService (copy), Frame (copy), ButtonA (copy), UsingGamepad (copy)

    if
        SpiritBoxText.Enabled
        and SpiritBoxText.Parent == LocalPlayer.PlayerGui
        and UsingGamepad()
    then
        if GuiService.SelectedObject then
            if not GuiService.SelectedObject:IsDescendantOf(Frame) then
                GuiService.SelectedObject = ButtonA
            end
        else
            GuiService.SelectedObject = ButtonA
        end
    elseif
        GuiService.SelectedObject
        and GuiService.SelectedObject:IsDescendantOf(SpiritBoxText)
    then
        GuiService.SelectedObject = nil
    end
end

local function IsInBackpack() -- line: 49
    -- upvalues: LocalPlayer (copy), Parent (copy)

    return LocalPlayer.Backpack:FindFirstChild(Parent.Name) ~= nil
end

local function SyncGuiState() -- line: 53
    -- upvalues: LocalPlayer (copy), Parent (copy), SpiritBoxText (copy), Enabled (ref), conditional_1 (copy), SyncGamepadSelection (copy), TextEnabled (copy), IsInBackpack (copy), SetFreeMouse (copy)

    local matches = IsInBackpack()

    if LocalPlayer.PlayerGui:FindFirstChild("Journal") then
        local _ = LocalPlayer.PlayerGui.Journal.Enabled
    end

    if TextEnabled() and not matches then
        SpiritBoxText.Enabled = Enabled

        if SpiritBoxText.Enabled and SpiritBoxText.Parent == LocalPlayer.PlayerGui then
            if conditional_1 then
                conditional_1:SetInfluence("SpiritBox", true)
            end
        elseif conditional_1 then
            conditional_1:SetInfluence("SpiritBox", false)
        end
    else
        SpiritBoxText.Enabled = false
        SetFreeMouse(false)
    end

    SyncGamepadSelection()
end

Parent.Equipped:Connect(function() -- line: 70
    -- upvalues: SpiritBoxText (copy), LocalPlayer (copy), Screen (copy), Enabled (ref), SyncGuiState (copy), Frame (copy), TextEnabled (copy)

    if TextEnabled() then
        SpiritBoxText.Parent = LocalPlayer.PlayerGui

        if Screen.Material == Enum.Material.Neon then
            Enabled = true
        else
            Enabled = false
        end

        SyncGuiState()

        for _, child in ipairs(Frame:GetChildren()) do
            if child.Name ~= "Warning" and child.Name ~= "UIListLayout" then
                child.Visible = true
            end
        end
    end
end)
Parent.Unequipped:Connect(function() -- line: 88
    -- upvalues: SpiritBoxText (copy), Parent (copy), Enabled (ref), conditional_1 (copy), SetFreeMouse (copy)

    SpiritBoxText.Enabled = false
    SpiritBoxText.Parent = Parent
    Enabled = false
    SetFreeMouse(false)
end)
Parent.Activated:Connect(function() -- line: 95
    -- upvalues: Enabled (ref), SyncGuiState (copy), TextEnabled (copy)

    if TextEnabled() then
        Enabled = not Enabled
        SyncGuiState()
    end
end)
Parent.AncestryChanged:Connect(function(_: Instance, parent: Instance) -- line: 102
    -- upvalues: Enabled (ref), SpiritBoxText (copy), conditional_1 (copy), SetFreeMouse (copy)

    if not parent or not parent:IsDescendantOf(game) then
        Enabled = false
        SpiritBoxText.Enabled = false
        SetFreeMouse(false)
        print("Ensuring freemouse is reset if the tool leaves the game")
    end
end)
SpiritBoxText:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 111
    -- upvalues: SpiritBoxText (copy), conditional_1 (copy), SyncGamepadSelection (copy), SetFreeMouse (copy)

    if not SpiritBoxText.Enabled then
        task.delay(0.1, function() -- line: 113
            -- upvalues: conditional_1 (copy), SetFreeMouse (copy)

            SetFreeMouse(false)
        end)
    end

    SyncGamepadSelection()
end)

local function DisableOtherElements() -- line: 118
    -- upvalues: Frame (copy), conditional_1 (copy), SyncGuiState (copy), SetFreeMouse (copy)

    for _, child in ipairs(Frame:GetChildren()) do
        if child.Name ~= "Warning" and child.Name ~= "UIListLayout" then
            child.Visible = false
        end
    end

    SetFreeMouse(false)
    task.delay(3, function() -- line: 125
        -- upvalues: Frame (copy), SyncGuiState (copy)

        for _, child in ipairs(Frame:GetChildren()) do
            if child.Name ~= "Warning" and child.Name ~= "UIListLayout" then
                child.Visible = true
            end
        end

        SyncGuiState()
    end)
end

local function ButtonClickHandler(u1: userdata) -- line: 135
    -- upvalues: AskQuestion (copy), DisableOtherElements (copy)

    AskQuestion:FireServer(u1.Text)
    DisableOtherElements()
end

ButtonA.Activated:Connect(function() -- line: 140
    -- upvalues: ButtonA (copy), AskQuestion (copy), DisableOtherElements (copy), ButtonClickHandler (copy)

    ButtonClickHandler(ButtonA)
end)
ButtonB.Activated:Connect(function() -- line: 141
    -- upvalues: ButtonB (copy), AskQuestion (copy), DisableOtherElements (copy), ButtonClickHandler (copy)

    ButtonClickHandler(ButtonB)
end)
ButtonC.Activated:Connect(function() -- line: 142
    -- upvalues: ButtonC (copy), AskQuestion (copy), DisableOtherElements (copy), ButtonClickHandler (copy)

    ButtonClickHandler(ButtonC)
end)

function SpiritBoxError() -- line: 145
    -- upvalues: TweenService (copy), Warning (copy)

    local tweenInfo = TweenInfo.new(
        1,
        Enum.EasingStyle.Linear,
        Enum.EasingDirection.InOut,
        0,
        false
    )
    local track = TweenService:Create(Warning, tweenInfo, { TextTransparency = 0 })
    local track_1 = TweenService:Create(Warning, tweenInfo, { TextTransparency = 1 })
    track:Play()
    track.Completed:Connect(function() -- line: 150
        -- upvalues: track_1 (copy)

        track_1:Play()
    end)
end

Parent.SpiritBoxError.OnClientEvent:Connect(SpiritBoxError)
local PlayerAudioController = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("PlayerAudioController")
)
PlayerAudioController:Start()
local Frame = Screen:WaitForChild("SurfaceGUI"):WaitForChild("Display"):WaitForChild("Frame")
local VoiceIcon = Frame:WaitForChild("VoiceIcon")
local GhostIcon = Frame:WaitForChild("GhostIcon")
VoiceIcon.Visible = false
local v1 = false

local function refreshVoiceIcon() -- line: 167
    -- upvalues: Parent (copy), LocalPlayer (copy), Screen (copy), VoiceIcon (copy), v1 (ref), GhostIcon (copy)

    local matches = Parent.Parent == LocalPlayer.Character
    local matches_1 = Screen.Material == Enum.Material.Neon
    VoiceIcon.Visible = v1 and matches_1 and matches and not GhostIcon.Visible
end

PlayerAudioController:OnSpeakingChanged(function(b2: boolean) -- line: 173
    -- upvalues: v1 (ref), Parent (copy), LocalPlayer (copy), Screen (copy), VoiceIcon (copy), GhostIcon (copy), refreshVoiceIcon (copy)

    v1 = b2
    refreshVoiceIcon()
end)
GhostIcon:GetPropertyChangedSignal("Visible"):Connect(refreshVoiceIcon)
Screen:GetPropertyChangedSignal("Material"):Connect(refreshVoiceIcon)
Parent.Equipped:Connect(refreshVoiceIcon)
Parent.Unequipped:Connect(refreshVoiceIcon)
