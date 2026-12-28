-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FreeMouse = require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("FreeMouse"))
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local LiveSettings = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
)
local SettingsWidgets = require(
    ReplicatedStorage:WaitForChild("SharedData"):WaitForChild("SettingsWidgets")
)
local Palette = SettingsWidgets.Palette
local font = Font.fromName("Balthazar", Enum.FontWeight.Bold)
local font_1 = Font.fromName("SourceSansPro", Enum.FontWeight.Bold)
local font_2 = Font.fromName("SourceSansPro", Enum.FontWeight.Regular)
local dictionary = { [Enum.KeyCode.Tab] = true }
local dictionary_1 = { [Enum.KeyCode.ButtonB] = true }

local function new(s1: string, t1: {[any]: any}) -- line: 34
    local lookup = Instance.new(s1)
    local Parent = t1.Parent
    t1.Parent = nil

    for key, val in t1 do
        lookup[key] = val
    end

    lookup.Parent = Parent

    return lookup
end

local Parent = new(
    "ScreenGui",
    {
        Name = "MatchSettings",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 50,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Enabled = false
    }
)
local v1 = new(
    "TextButton",
    {
        Name = "Backdrop",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.45,
        AutoButtonColor = false,
        Text = "",
        Selectable = false,
        Parent = Parent
    }
)
local Parent_1 = new(
    "Frame",
    {
        Name = "Window",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.7, 0.78),
        BackgroundColor3 = Palette.Panel,
        BackgroundTransparency = 0.03,
        ClipsDescendants = true,
        Parent = Parent
    }
)
new(
    "UISizeConstraint",
    { MaxSize = Vector2.new(980, 760), MinSize = Vector2.new(320, 240), Parent = Parent_1 }
)
new("UICorner", { CornerRadius = UDim.new(0, 12), Parent = Parent_1 })
new(
    "UIStroke",
    {
        Color = Palette.Line,
        Thickness = 1.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = Parent_1
    }
)
new(
    "UIPadding",
    {
        PaddingTop = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 14),
        PaddingBottom = UDim.new(0, 10),
        PaddingLeft = UDim.new(0, 14),
        Parent = Parent_1
    }
)
new(
    "UIGradient",
    {
        Rotation = 90,
        Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromHex("#8c8c8c")),
        Parent = Parent_1
    }
)
local v2 = new("UIScale", { Parent = Parent_1 })
local Parent_2 = new(
    "Frame",
    {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, 44),
        BackgroundTransparency = 1,
        Parent = Parent_1
    }
)
new(
    "TextLabel",
    {
        Name = "Title",
        Size = UDim2.new(0, 220, 1, -6),
        BackgroundTransparency = 1,
        Text = "SETTINGS",
        FontFace = font,
        TextScaled = true,
        TextColor3 = Palette.Bone,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Parent_2
    }
)
do
    local Parent = new(
        "TextLabel",
        {
            Name = "InMatchTag",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 214, 0.5, -3),
            Size = UDim2.fromOffset(0, 22),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Palette.Raised,
            Text = "IN MATCH",
            FontFace = font_1,
            TextSize = 14,
            TextColor3 = Palette.BoneDim,
            Parent = Parent_2
        }
    )
    new("UICorner", { CornerRadius = UDim.new(0, 4), Parent = Parent })
    new(
        "UIPadding",
        { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = Parent }
    )
end
local Parent_3 = new(
    "TextButton",
    {
        Name = "Close",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 2),
        Size = UDim2.fromOffset(34, 34),
        BackgroundColor3 = Palette.Raised,
        AutoButtonColor = true,
        Text = "X",
        FontFace = font_1,
        TextSize = 20,
        TextColor3 = Palette.Bone,
        Parent = Parent_2
    }
)
new("UICorner", { CornerRadius = UDim.new(0, 6), Parent = Parent_3 })
new(
    "Frame",
    {
        Name = "FootLine",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = Palette.Bone,
        BackgroundTransparency = 0.85,
        BorderSizePixel = 0,
        Parent = Parent_2
    }
)
local v3 = new(
    "Frame",
    {
        Name = "Content",
        Position = UDim2.fromOffset(0, 52),
        Size = UDim2.new(1, 0, 1, -82),
        BackgroundTransparency = 1,
        Parent = Parent_1
    }
)
local v4 = new(
    "TextLabel",
    {
        Name = "Hint",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, 22),
        BackgroundTransparency = 1,
        FontFace = font_2,
        TextSize = 15,
        TextColor3 = Palette.BoneDim,
        TextXAlignment = Enum.TextXAlignment.Left,
        Text = "",
        Parent = Parent_1
    }
)
local v5 = SettingsWidgets.new(
    v3,
    {
        Definitions = LiveSettings:GetInMatchDefinitions(),
        Values = LiveSettings:GetAll(),
        OnChanged = function(s2: string, arg1) --[[ OnChanged ]] -- line: 167
            -- upvalues: LiveSettings (copy)

            LiveSettings:Set(s2, arg1)
        end,
        OnPreview = function(s3: string, arg2) --[[ OnPreview ]] -- line: 170
            -- upvalues: LiveSettings (copy)

            LiveSettings:Preview(s3, arg2)
        end
    }
)
Parent.Parent = PlayerGui

local function rescale() -- line: 179
    -- upvalues: v2 (copy), Parent_1 (copy)

    local alternative = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(
        1280,
        720
    )
    local clampedValue = math.clamp(math.min(alternative.X / 1280, alternative.Y / 720), 0.7, 1.4)
    v2.Scale = clampedValue
    Parent_1.Size = UDim2.fromScale(0.7 / clampedValue, 0.78 / clampedValue)

    if alternative.X < 900 then
        Parent_1.Size = UDim2.fromScale(0.96 / clampedValue, 0.9 / clampedValue)
    end
end

local function updateHint() -- line: 190
    -- upvalues: UserInputService (copy), v4 (copy)

    local conditional = UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled
    v4.Text = ("Press %* to close. More settings are in the Lobby menu. Changes save automatically."):format(
        if not (not UserInputService.TouchEnabled or UserInputService.KeyboardEnabled or conditional) then "the gear"
            elseif conditional then "B"
            else "Tab"
    )
end

local v6 = false

local function blocked() -- line: 202
    -- upvalues: LocalPlayer (copy), PlayerGui (copy)

    if LocalPlayer:GetAttribute("CutsceneActive") or _G.IntroCutscene then
        return true
    end

    local Rewards = PlayerGui:FindFirstChild("Rewards")

    if
        Rewards
        and Rewards:IsA("ScreenGui")
        and Rewards.Enabled
        and (_G.ended or Rewards:FindFirstChild("Frame") and Rewards.Frame.Visible)
    then
        return true
    end

    return false
end

local function setOpen(b1: boolean) -- line: 213
    -- upvalues: v6 (ref), blocked (copy), rescale (copy), UserInputService (copy), v4 (copy), Parent (copy), v5 (copy), FreeMouse (copy), GuiService (copy), updateHint (copy)

    if b1 == v6 or b1 and blocked() then
        return
    end

    v6 = b1

    if b1 then
        rescale()
        updateHint()
        Parent.Enabled = true
        v5:UpdateActiveTab()
        FreeMouse:AddInfluence("MatchSettings")

        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            for _, val in v5.TabFrames do
                if val.LayoutOrder == 1 then
                    GuiService.SelectedObject = val:FindFirstChild("ClickDetector")
                end
            end
        end
    else
        Parent.Enabled = false

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(Parent) then
            GuiService.SelectedObject = nil
        end

        FreeMouse:RemoveInfluence("MatchSettings")
    end
end

Parent_3.Activated:Connect(function() -- line: 245
    -- upvalues: v6 (ref), Parent (copy), GuiService (copy), FreeMouse (copy)

    if v6 == false then
        return
    end

    v6 = false
    Parent.Enabled = false

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(Parent) then
        GuiService.SelectedObject = nil
    end

    FreeMouse:RemoveInfluence("MatchSettings")
end)
v1.Activated:Connect(function() -- line: 248
    -- upvalues: v6 (ref), Parent (copy), GuiService (copy), FreeMouse (copy)

    if v6 == false then
        return
    end

    v6 = false
    Parent.Enabled = false

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(Parent) then
        GuiService.SelectedObject = nil
    end

    FreeMouse:RemoveInfluence("MatchSettings")
end)
local subtrahend = 0
RunService.Heartbeat:Connect(function() -- line: 256
    -- upvalues: PlayerGui (copy), subtrahend (ref)

    local VideoCamera = PlayerGui:FindFirstChild("VideoCamera")

    if
        _G.ViewingCameras == true
        or VideoCamera and VideoCamera:IsA("ScreenGui") and VideoCamera.Enabled
    then
        subtrahend = os.clock()
    end
end)
UserInputService.InputBegan:Connect(
    function(input: InputObject, gameProcessedEvent: boolean) -- line: 263
        -- upvalues: dictionary_1 (copy), v6 (ref), Parent (copy), GuiService (copy), FreeMouse (copy), dictionary (copy), UserInputService (copy), PlayerGui (copy), subtrahend (ref), setOpen (copy)

        if dictionary_1[input.KeyCode] then
            if v6 then
                if v6 == false then
                    return
                end

                v6 = false
                Parent.Enabled = false

                if
                    GuiService.SelectedObject
                    and GuiService.SelectedObject:IsDescendantOf(Parent)
                then
                    GuiService.SelectedObject = nil
                end

                FreeMouse:RemoveInfluence("MatchSettings")
            end

            return
        end

        if not dictionary[input.KeyCode] or UserInputService:GetFocusedTextBox() then
            return
        end

        local VideoCamera = PlayerGui:FindFirstChild("VideoCamera")

        if
            not v6 and (_G.ViewingCameras == true or VideoCamera and VideoCamera:IsA("ScreenGui") and VideoCamera.Enabled or os.clock() - subtrahend < 0.5)
            or gameProcessedEvent
        then
            return
        end

        setOpen(not v6)
    end
)

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 290
        -- upvalues: v6 (ref), rescale (copy)

        if v6 then
            rescale()
        end
    end)
end

local function addTopbarButton(instance: userdata) -- line: 300
    -- upvalues: setOpen (copy), v6 (ref)

    local TopbarHandler = instance:WaitForChild("TopbarHandler", 10)
    local conditional = TopbarHandler and TopbarHandler:WaitForChild("CreateButton", 10)
    local Topbar = instance:WaitForChild("Topbar", 10)

    if not conditional or not Topbar or Topbar:FindFirstChild("MatchSettings") then
        return
    end

    local Success, Result = pcall(require, conditional)

    if not Success or type(Result) ~= "function" then
        return
    end

    Result("MatchSettings", "gear", function() -- line: 311
        -- upvalues: setOpen (copy), v6 (ref)

        setOpen(not v6)
    end)
    local MatchSettings = Topbar:FindFirstChild("MatchSettings")

    if MatchSettings and MatchSettings:IsA("GuiObject") then
        MatchSettings.LayoutOrder = 90
    end
end

PlayerGui.ChildAdded:Connect(function(child: Instance) -- line: 320
    -- upvalues: addTopbarButton (copy)

    if child.Name == "Topbar" and child:IsA("ScreenGui") then
        task.spawn(addTopbarButton, child)
    end
end)
local Topbar = PlayerGui:FindFirstChild("Topbar")

if Topbar and Topbar:IsA("ScreenGui") then
    task.spawn(addTopbarButton, Topbar)
end
