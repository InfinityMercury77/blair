-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local LiveSettings = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
)
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local Crosshair_ScreenGui = Instance.new("ScreenGui")
Crosshair_ScreenGui.Name = "Crosshair"
Crosshair_ScreenGui.ResetOnSpawn = false
Crosshair_ScreenGui.IgnoreGuiInset = true
Crosshair_ScreenGui.DisplayOrder = 5
Crosshair_ScreenGui.Enabled = false

local function bar(Name: string, Size: UDim2) -- line: 19
    -- upvalues: Crosshair_ScreenGui (copy)

    local Frame = Instance.new("Frame")
    Frame.Name = Name
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = UDim2.fromScale(0.5, 0.5)
    Frame.Size = Size
    Frame.BackgroundColor3 = Color3.fromHex("#f4f1e4")
    Frame.BackgroundTransparency = 0.15
    Frame.BorderSizePixel = 0
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.new(0, 0, 0)
    UIStroke.Transparency = 0.5
    UIStroke.Parent = Frame
    Frame.Parent = Crosshair_ScreenGui

    return Frame
end

local Parent = bar("Dot", UDim2.fromOffset(4, 4))
do
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Parent
end
local v1 = bar("Horizontal", UDim2.fromOffset(14, 2))
local v2 = bar("Vertical", UDim2.fromOffset(2, 14))
Crosshair_ScreenGui.Parent = PlayerGui
local v3 = "Off"

local function refresh() -- line: 47
    -- upvalues: UserInputService (copy), Crosshair_ScreenGui (copy), v3 (ref), Parent (copy), v1 (copy), v2 (copy)

    local matches = UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter
    Crosshair_ScreenGui.Enabled = v3 ~= "Off" and matches
    Parent.Visible = v3 == "Dot"
    v1.Visible = v3 == "Cross"
    v2.Visible = v3 == "Cross"
end

LiveSettings:Observe("Crosshair", function(arg1) -- line: 55
    -- upvalues: v3 (ref), UserInputService (copy), Crosshair_ScreenGui (copy), Parent (copy), v1 (copy), v2 (copy), refresh (copy)

    v3 = if typeof(arg1) == "string" then arg1 else "Off"
    refresh()
end)
UserInputService:GetPropertyChangedSignal("MouseBehavior"):Connect(refresh)
