-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local instance = {}
local color = Color3.fromRGB(236, 229, 212)
local color_1 = Color3.fromRGB(42, 36, 30)
local color_2 = Color3.fromRGB(104, 94, 80)
local Font_SpecialElite = Enum.Font.SpecialElite

local function label(Parent: userdata, t1: {[any]: any}) -- line: 33
    -- upvalues: Font_SpecialElite (copy), color_1 (copy)

    local TextLabel = Instance.new("TextLabel")
    TextLabel.BackgroundTransparency = 1
    TextLabel.Font = Font_SpecialElite
    TextLabel.TextColor3 = color_1
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top
    TextLabel.TextWrapped = true

    for key, val in t1 do
        TextLabel[key] = val
    end

    TextLabel.Parent = Parent

    return TextLabel
end

local function tween(u1: userdata, n1: number, t2: {[any]: any}) -- line: 48
    -- upvalues: TweenService (copy)

    TweenService:Create(
        u1,
        TweenInfo.new(n1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
        t2
    ):Play()
end

function instance.Build() -- line: 52
    -- upvalues: color (copy), color_2 (copy), Font_SpecialElite (copy), color_1 (copy), Players (copy), label (copy)

    local VanIntroExperimentUI_ScreenGui = Instance.new("ScreenGui")
    VanIntroExperimentUI_ScreenGui.Name = "VanIntroExperimentUI"
    VanIntroExperimentUI_ScreenGui.IgnoreGuiInset = true
    VanIntroExperimentUI_ScreenGui.ResetOnSpawn = false
    VanIntroExperimentUI_ScreenGui.DisplayOrder = 4
    VanIntroExperimentUI_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local function bar(n2: number) -- line: 60
        -- upvalues: VanIntroExperimentUI_ScreenGui (copy)

        local Frame = Instance.new("Frame")
        Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        Frame.BorderSizePixel = 0
        Frame.AnchorPoint = Vector2.new(0, n2)
        Frame.Size = UDim2.fromScale(1, 0.1)
        Frame.Position = UDim2.fromScale(0, if n2 == 0 then -0.1 else 1.1)
        Frame.Parent = VanIntroExperimentUI_ScreenGui

        return Frame
    end

    local top = bar(0)
    local bottom = bar(1)
    local CaseCard_Frame = Instance.new("Frame")
    CaseCard_Frame.Name = "CaseCard"
    CaseCard_Frame.BackgroundColor3 = color
    CaseCard_Frame.BorderSizePixel = 0
    CaseCard_Frame.AnchorPoint = Vector2.new(0, 1)
    CaseCard_Frame.Size = UDim2.fromOffset(300, 176)
    CaseCard_Frame.Position = UDim2.new(0, -340, 0.9, -24)
    CaseCard_Frame.Rotation = -1.2
    CaseCard_Frame.Parent = VanIntroExperimentUI_ScreenGui
    do
        local UICorner = Instance.new("UICorner")
        UICorner.CornerRadius = UDim.new(0, 3)
        UICorner.Parent = CaseCard_Frame
    end
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingLeft = UDim.new(0, 16)
    UIPadding.PaddingRight = UDim.new(0, 16)
    UIPadding.PaddingTop = UDim.new(0, 12)
    UIPadding.Parent = CaseCard_Frame
    label(
        CaseCard_Frame,
        {
            Text = "BLAIR INC.  /  CASE FILE",
            TextSize = 13,
            TextColor3 = color_2,
            Size = UDim2.new(1, 0, 0, 16)
        }
    )
    local map = label(
        CaseCard_Frame,
        {
            Text = "Contract incoming",
            TextSize = 24,
            Size = UDim2.new(1, 0, 0, 30),
            Position = UDim2.fromOffset(0, 20),
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextWrapped = false
        }
    )
    local difficulty = label(
        CaseCard_Frame,
        {
            Text = "",
            TextSize = 15,
            TextColor3 = color_2,
            Size = UDim2.new(1, 0, 0, 18),
            Position = UDim2.fromOffset(0, 52)
        }
    )
    local crew = label(
        CaseCard_Frame,
        {
            Text = "",
            TextSize = 15,
            Size = UDim2.new(1, 0, 0, 58),
            Position = UDim2.fromOffset(0, 78)
        }
    )
    local status = label(
        CaseCard_Frame,
        {
            Text = "On the road",
            TextSize = 13,
            TextColor3 = color_2,
            Size = UDim2.new(1, 0, 0, 16),
            Position = UDim2.new(0, 0, 1, -28)
        }
    )
    local speaker = label(
        VanIntroExperimentUI_ScreenGui,
        {
            Text = "",
            TextSize = 14,
            TextColor3 = Color3.fromRGB(214, 196, 160),
            TextTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 1),
            Size = UDim2.new(0.6, 0, 0, 18),
            Position = UDim2.new(0.5, 0, 0.9, -62),
            TextXAlignment = Enum.TextXAlignment.Center
        }
    )
    local line = label(
        VanIntroExperimentUI_ScreenGui,
        {
            Text = "",
            TextSize = 22,
            TextColor3 = Color3.fromRGB(240, 236, 226),
            TextTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 1),
            Size = UDim2.new(0.6, 0, 0, 56),
            Position = UDim2.new(0.5, 0, 0.9, -6),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Bottom,
            TextStrokeTransparency = 0.6,
            TextStrokeColor3 = Color3.new(0, 0, 0)
        }
    )
    local title = label(
        VanIntroExperimentUI_ScreenGui,
        {
            Text = "",
            TextSize = 56,
            TextColor3 = color,
            TextTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0.8, 0, 0, 70),
            Position = UDim2.fromScale(0.5, 0.42),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextStrokeTransparency = 0.7,
            TextStrokeColor3 = Color3.new(0, 0, 0)
        }
    )
    local subtitle = label(
        VanIntroExperimentUI_ScreenGui,
        {
            Text = "",
            TextSize = 20,
            TextColor3 = Color3.fromRGB(214, 196, 160),
            TextTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0.8, 0, 0, 26),
            Position = UDim2.new(0.5, 0, 0.42, 50),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        }
    )
    VanIntroExperimentUI_ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

    return {
        gui = VanIntroExperimentUI_ScreenGui,
        top = top,
        bottom = bottom,
        card = CaseCard_Frame,
        map = map,
        difficulty = difficulty,
        crew = crew,
        status = status,
        speaker = speaker,
        line = line,
        title = title,
        subtitle = subtitle,
        sayToken = 0
    }
end

function instance.Show(self: {[any]: any}) -- line: 131
    -- upvalues: TweenService (copy), tween (copy)

    tween(self.top, 1.2, { Position = UDim2.fromScale(0, 0) })
    tween(self.bottom, 1.2, { Position = UDim2.fromScale(0, 1) })
    task.delay(1.4, function() -- line: 134
        -- upvalues: self (copy), TweenService (copy), tween (copy)

        local Card = self.card
        local udim2 = UDim2.new(0, 34, 0.9, -24)
        tween(Card, 0.9, { Position = udim2 })
    end)
end

function instance.HideCard(self: {[any]: any}) -- line: 139
    -- upvalues: TweenService (copy), tween (copy)

    local Card = self.card
    local udim2 = UDim2.new(0, -340, 0.9, -24)
    tween(Card, 0.7, { Position = udim2 })
end

function instance.HideBars(self: {[any]: any}, n3: number) -- line: 143
    -- upvalues: TweenService (copy), tween (copy)

    tween(self.top, n3, { Position = UDim2.fromScale(0, -0.1) })
    local Bottom = self.bottom
    local udim2 = UDim2.fromScale(0, 1.1)
    tween(Bottom, n3, { Position = udim2 })
end

function instance.SetContract(self: {[any]: any}, Text: string?, s1: string?) -- line: 148
    if Text and self.map.Text ~= Text then
        self.map.Text = Text
    end

    local Text = if s1 then `Difficulty: {s1}` else ""

    if self.difficulty.Text ~= Text then
        self.difficulty.Text = Text
    end
end

function instance.SetCrew(self: {[any]: any}, t3: {[any]: any}) -- line: 158
    local list = {}

    for _, val in t3 do
        table.insert(list, `{val}  -  in the van`)
    end

    local text = table.concat(list, "\n")

    if self.crew.Text ~= text then
        self.crew.Text = text
    end
end

function instance.SetStatus(self: {[any]: any}, Text: string) -- line: 169
    self.status.Text = Text
end

function instance.Say(self: {[any]: any}, Text: string, Text_1: string, n4: number) -- line: 174
    -- upvalues: TweenService (copy), tween (copy)

    self.sayToken += 1
    local SayToken = self.sayToken
    self.speaker.Text = Text
    self.line.Text = ""
    self.line.MaxVisibleGraphemes = 0
    self.line.Text = Text_1
    tween(self.speaker, 0.4, { TextTransparency = 0 })
    self.line.TextTransparency = 0
    local alternative = utf8.len(Text_1) or #Text_1
    local clockTime = os.clock()

    while SayToken == self.sayToken do
        local floorValue = math.floor((os.clock() - clockTime) * 38)
        self.line.MaxVisibleGraphemes = math.min(floorValue, alternative)

        if alternative <= floorValue then
            break
        end

        task.wait()
    end

    self.line.MaxVisibleGraphemes = -1
    task.wait(n4)

    if SayToken == self.sayToken then
        tween(self.speaker, 0.6, { TextTransparency = 1 })
        tween(self.line, 0.6, { TextTransparency = 1 })
    end
end

function instance.Hush(self: {[any]: any}) -- line: 201
    -- upvalues: TweenService (copy), tween (copy)

    self.sayToken += 1
    tween(self.speaker, 0.4, { TextTransparency = 1 })
    tween(self.line, 0.4, { TextTransparency = 1 })
end

function instance.Title(self: {[any]: any}, Text: string, Text_1: string, n5: number) -- line: 207
    -- upvalues: TweenService (copy), tween (copy)

    self.title.Text = Text
    self.subtitle.Text = Text_1
    tween(self.title, 0.8, { TextTransparency = 0, TextStrokeTransparency = 0.7 })
    tween(self.subtitle, 1.1, { TextTransparency = 0 })
    task.delay(n5, function() -- line: 212
        -- upvalues: self (copy), TweenService (copy), tween (copy)

        tween(self.title, 0.9, { TextTransparency = 1, TextStrokeTransparency = 1 })
        tween(self.subtitle, 0.9, { TextTransparency = 1 })
    end)
end

function instance.Destroy(self: {[any]: any}?) -- line: 218
    if self then
        self.gui:Destroy()
    end
end

return instance
