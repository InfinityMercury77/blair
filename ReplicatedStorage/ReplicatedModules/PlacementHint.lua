-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local color = Color3.fromRGB(255, 95, 95)
local instance = {}
instance.__index = instance

local function inputKind(arg1) -- line: 30
    if arg1 == Enum.UserInputType.Touch then
        return "Touch"
    end

    if arg1.Name:find("Gamepad") then
        return "Gamepad"
    end

    return "Mouse"
end

local function findTemplate() -- line: 40
    -- upvalues: Players (copy)

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local instance = PlayerGui and PlayerGui:FindFirstChild("KeybindHints")
    local instance_1 = instance and instance:FindFirstChild("HintFrame", true)

    if instance_1 and instance_1:IsA("Frame") then
        return instance_1
    end

    return nil
end

local function buildFrame() -- line: 48
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.AutomaticSize = Enum.AutomaticSize.XY
    do
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        UIListLayout.Padding = UDim.new(0, 4)
        UIListLayout.Parent = Frame
    end
    local KeyContainer_Frame = Instance.new("Frame")
    KeyContainer_Frame.Name = "KeyContainer"
    KeyContainer_Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    KeyContainer_Frame.BackgroundTransparency = 0.2
    KeyContainer_Frame.AutomaticSize = Enum.AutomaticSize.XY
    Instance.new("UICorner").Parent = KeyContainer_Frame
    KeyContainer_Frame.Parent = Frame

    for _, val in { "KeyLabel", "ActionLabel" } do
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = val
        TextLabel.AutomaticSize = Enum.AutomaticSize.XY
        TextLabel.BackgroundTransparency = if val == "ActionLabel" then 0.5 else 1
        TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
        TextLabel.TextColor3 = Color3.fromRGB(255, 239, 215)
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/Inconsolata.json")
        TextLabel.TextSize = 14
        local UIPadding = Instance.new("UIPadding")
        local udim = UDim.new(0, 4)
        local udim_1 = UDim.new(0, 4)
        UIPadding.PaddingLeft = udim
        UIPadding.PaddingRight = udim_1
        UIPadding.Parent = TextLabel
        TextLabel.Parent = if val == "KeyLabel" then KeyContainer_Frame else Frame
    end

    return Frame
end

function instance.new(t1: {[any]: any}) -- line: 83
    -- upvalues: instance (copy), Players (copy), buildFrame (copy), UserInputService (copy), findTemplate (copy), inputKind (copy)

    local t2 = setmetatable({}, instance)
    t2._rows = {}
    local PlacementHint_ScreenGui = Instance.new("ScreenGui")
    PlacementHint_ScreenGui.Name = "PlacementHint"
    PlacementHint_ScreenGui.ResetOnSpawn = false
    PlacementHint_ScreenGui.IgnoreGuiInset = true
    PlacementHint_ScreenGui.DisplayOrder = 5
    local Frame = Instance.new("Frame")
    Frame.BackgroundTransparency = 1
    Frame.AnchorPoint = Vector2.new(0.5, 0)
    Frame.Position = UDim2.new(0.5, 0, 0.5, 44)
    Frame.Size = UDim2.fromOffset(0, 0)
    Frame.AutomaticSize = Enum.AutomaticSize.XY
    do
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Padding = UDim.new(0, 4)
        UIListLayout.Parent = Frame
        Frame.Parent = PlacementHint_ScreenGui
    end
    do
        local instance = findTemplate()

        for key, val in t1 do
            local instance_1 = if instance then instance:Clone() else buildFrame()
            instance_1.Visible = true
            instance_1.LayoutOrder = key
            instance_1.Parent = Frame
            local ActionLabel = instance_1:FindFirstChild("ActionLabel", true)

            if ActionLabel then
                ActionLabel.Text = val.Action
            end

            table.insert(
                t2._rows,
                {
                    Row = val,
                    KeyContainer = instance_1:FindFirstChild("KeyContainer", true),
                    KeyLabel = instance_1:FindFirstChild("KeyLabel", true),
                    ActionLabel = ActionLabel,
                    ActionColor = ActionLabel and ActionLabel.TextColor3
                }
            )
        end
    end

    local function refreshKeys(arg2) -- line: 125
        -- upvalues: t2 (copy), inputKind (copy)

        local key = inputKind(arg2)

        for key_1, val in t2._rows do
            local Text = val.Row.Keys[key]

            if val.KeyContainer then
                val.KeyContainer.Visible = Text ~= nil and not (key_1 == 1 and t2._blocked ~= nil)
            end

            if val.KeyLabel and Text then
                val.KeyLabel.Text = Text
            end
        end
    end

    t2._refreshKeys = refreshKeys
    refreshKeys(UserInputService:GetLastInputType())
    t2._inputConnection = UserInputService.LastInputTypeChanged:Connect(refreshKeys)
    PlacementHint_ScreenGui.Parent = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    t2._gui = PlacementHint_ScreenGui
    t2:SetBlocked(nil)

    return t2
end

function instance.SetBlocked(self: {[any]: any}, _blocked: string?) -- line: 148
    -- upvalues: color (copy), UserInputService (copy)

    if self._initialised and self._blocked == _blocked then
        return
    end

    self._blocked = _blocked
    self._initialised = true
    local v1 = self._rows[1]

    if not v1 then
        return
    end

    if v1.ActionLabel then
        v1.ActionLabel.Text = _blocked or v1.Row.Action
        v1.ActionLabel.TextColor3 = if _blocked then color else v1.ActionColor
    end

    self._refreshKeys(UserInputService:GetLastInputType())
end

function instance.SetVisible(self: {[any]: any}, Enabled: boolean) -- line: 162
    if self._gui then
        self._gui.Enabled = Enabled
    end
end

function instance.Destroy(self) -- line: 168
    if self._inputConnection then
        self._inputConnection:Disconnect()
        self._inputConnection = nil
    end

    if self._gui then
        self._gui:Destroy()
        self._gui = nil
    end
end

return instance
