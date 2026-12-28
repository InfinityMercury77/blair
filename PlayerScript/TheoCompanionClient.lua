-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")
do
    local IsTutorial = ReplicatedStorage:WaitForChild("IsTutorial", 600)

    if not IsTutorial or not IsTutorial.Value then
        return
    end
end
local TheoSays = ReplicatedStorage:WaitForChild("TheoSays", 600)

if not TheoSays or not TheoSays:IsA("RemoteEvent") then
    return
end

local LocalPlayer = Players.LocalPlayer
local color = Color3.fromRGB(196, 222, 240)
local font = Font.new("rbxasset://fonts/families/SourceSansPro.json")
local TheoCompanion_ScreenGui = Instance.new("ScreenGui")
TheoCompanion_ScreenGui.Name = "TheoCompanion"
TheoCompanion_ScreenGui.ResetOnSpawn = false
TheoCompanion_ScreenGui.IgnoreGuiInset = true
TheoCompanion_ScreenGui.DisplayOrder = 20
TheoCompanion_ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
local Sound = Instance.new("Sound")
Sound.SoundId = "rbxassetid://12222170"
Sound.Volume = 0.25
Sound.Parent = TheoCompanion_ScreenGui
local count = 0

local function build(Text: string) -- line: 49
    -- upvalues: TheoCompanion_ScreenGui (copy), font (copy), TextService (copy), color (copy)

    local floorValue = math.floor(TheoCompanion_ScreenGui.AbsoluteSize.X * 0.62)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
    GetTextBoundsParams.Text = Text
    GetTextBoundsParams.Font = font
    GetTextBoundsParams.Size = 26
    GetTextBoundsParams.Width = floorValue
    local Success, Result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams)
    local maximum = math.max(40, (if Success then Result.Y else 52) * 1.25 + 14)
    local sum = math.min(floorValue, if Success then Result.X else floorValue) + 120
    local TheoLine_Frame = Instance.new("Frame")
    TheoLine_Frame.Name = "TheoLine"
    TheoLine_Frame.AnchorPoint = Vector2.new(0.5, 1)
    TheoLine_Frame.Position = UDim2.new(0.5, 0, 1, -150)
    TheoLine_Frame.Size = UDim2.fromOffset(sum, maximum)
    TheoLine_Frame.BackgroundTransparency = 1
    local list = {}
    local Frame = Instance.new("Frame")
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = UDim2.new(1, -40, 1, 0)
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = 0.35
    Frame.BorderSizePixel = 0
    Frame.Parent = TheoLine_Frame
    table.insert(list, Frame)

    for key, val in { 0, 1 } do
        local ImageLabel = Instance.new("ImageLabel")
        ImageLabel.Image = "rbxassetid://10556172833"
        ImageLabel.ImageColor3 = Color3.new(0, 0, 0)
        ImageLabel.ImageTransparency = 0.35
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.Size = UDim2.new(0, 21, 1, 0)
        ImageLabel.AnchorPoint = Vector2.new(val, 0)
        ImageLabel.Position = UDim2.fromScale(val, 0)
        ImageLabel.Rotation = if key == 1 then 180 else 0
        ImageLabel.Parent = TheoLine_Frame
        table.insert(list, ImageLabel)
    end

    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(1, -40, 1, -10)
    TextLabel.Position = UDim2.fromOffset(20, 5)
    TextLabel.FontFace = font
    TextLabel.TextSize = 26
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextWrapped = true
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center
    TextLabel.AutoLocalize = false
    TextLabel.Text = ""
    TextLabel.Parent = Frame
    table.insert(list, TextLabel)
    local Frame = Instance.new("Frame")
    Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame.BackgroundTransparency = 0.35
    Frame.BorderSizePixel = 0
    Frame.AutomaticSize = Enum.AutomaticSize.X
    Frame.Size = UDim2.fromOffset(0, 24)
    Frame.AnchorPoint = Vector2.new(0, 1)
    Frame.Position = UDim2.new(0, 22, 0, -2)
    Frame.Parent = TheoLine_Frame
    table.insert(list, Frame)
    do
        local UIPadding = Instance.new("UIPadding")
        UIPadding.PaddingLeft = UDim.new(0, 10)
        UIPadding.PaddingRight = UDim.new(0, 10)
        UIPadding.Parent = Frame
    end
    local TextLabel_1 = Instance.new("TextLabel")
    TextLabel_1.BackgroundTransparency = 1
    TextLabel_1.AutomaticSize = Enum.AutomaticSize.X
    TextLabel_1.Size = UDim2.fromScale(0, 1)
    TextLabel_1.FontFace = font
    TextLabel_1.TextSize = 18
    TextLabel_1.TextColor3 = color
    TextLabel_1.AutoLocalize = false
    TextLabel_1.Text = "Theo Marsh"
    TextLabel_1.Parent = Frame
    table.insert(list, TextLabel_1)
    GetTextBoundsParams:Destroy()

    return TheoLine_Frame, TextLabel, list
end

local function fadeOut(instance: userdata, t1: {[any]: any}) -- line: 137
    -- upvalues: TweenService (copy)

    local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

    for _, val in t1 do
        local t2 = {}

        if val:IsA("TextLabel") then
            t2.TextTransparency = 1
        elseif val:IsA("ImageLabel") then
            t2.ImageTransparency = 1
        else
            t2.BackgroundTransparency = 1
        end

        TweenService:Create(val, tweenInfo, t2):Play()
    end

    task.delay(0.45, function() -- line: 150
        -- upvalues: instance (copy)

        instance:Destroy()
    end)
end

local dictionary
TheoSays.OnClientEvent:Connect(function(arguments) -- line: 157
    -- upvalues: count (ref), dictionary (ref), fadeOut (copy), build (copy), TheoCompanion_ScreenGui (copy), Sound (copy)

    if type(arguments) ~= "table" or type(arguments.Text) ~= "string" then
        return
    end

    count += 1
    local v1 = count

    if dictionary then
        fadeOut(dictionary.Box, dictionary.Fading)
        dictionary = nil
    end

    local Box, v2, Fading = build(arguments.Text)
    Box.Parent = TheoCompanion_ScreenGui
    dictionary = { Box = Box, Fading = Fading }
    local count_1 = 0

    for _, part in arguments.Text:split("") do
        if v1 ~= count then
            return
        end

        v2.Text ..= part

        if part ~= " " then
            count_1 += 1

            if count_1 % 3 == 1 then
                Sound.PlaybackSpeed = 1.1 * (0.95 + math.random() * 0.1)
                Sound.TimePosition = 0
                Sound:Play()
            end
        end

        task.wait(0.012)
    end

    local choice = if type(arguments.Seconds) == "number" then math.clamp(arguments.Seconds, 1, 20) else 5
    task.wait(choice)

    if v1 == count and dictionary and dictionary.Box == Box then
        fadeOut(Box, Fading)
        dictionary = nil
    end
end)
