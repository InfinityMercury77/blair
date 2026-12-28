-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Linear)
local LocalPlayer = Players.LocalPlayer
local Dead = LocalPlayer:WaitForChild("Dead")
local mouse = LocalPlayer:GetMouse()
local InventoryRemotes = ReplicatedStorage.Remotes.InventoryRemotes
local MaxSlots = LocalPlayer:WaitForChild("MaxSlots")
local dictionary = {
    CycleKeyCodes = { Enum.KeyCode.Q, Enum.KeyCode.ButtonR1 },
    ReverseCycleKeyCodes = { Enum.KeyCode.ButtonL1 },
    DropKeyCodes = { Enum.KeyCode.G, Enum.KeyCode.ButtonB },
    SlotKeyCodes = {
        [0] = Enum.KeyCode.Backquote,
        [1] = Enum.KeyCode.One,
        [2] = Enum.KeyCode.Two,
        [3] = Enum.KeyCode.Three,
        [4] = Enum.KeyCode.Four,
        [5] = Enum.KeyCode.Five
    }
}
local dictionary_1 = {
    Flashlight = true,
    ["Strong Flashlight"] = true,
    ["Strongest Flashlight"] = true
}
local lookup = {}
local v1
local v2
local lookup_1 = {}

function CreateHighlight(instance) -- line: 37
    -- upvalues: lookup (copy)

    if instance:FindFirstChild("SpecialHighlight", true) then
        return
    end

    local Highlight = Instance.new("Highlight")
    Highlight.FillTransparency = 1
    Highlight.OutlineTransparency = 1
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.Parent = instance
    lookup[instance] = Highlight

    return Highlight
end

function RemoveHighlight(arg1) -- line: 51
    -- upvalues: lookup (copy)

    if lookup[arg1] then
        lookup[arg1]:Destroy()
        lookup[arg1] = nil
    end
end

function SetHighlightColour(arg2, OutlineColor) -- line: 58
    arg2.OutlineColor = OutlineColor
    arg2.OutlineTransparency = 1
    arg2.Enabled = not (_G.Settings and not _G.Settings.ShowPickupSelection)
end

function SelectTool(instance) -- line: 65
    -- upvalues: lookup (copy), LocalPlayer (copy), dictionary_1 (copy), TweenService (copy), tweenInfo (copy), v2 (ref)

    if instance:FindFirstChild("Handle") then
        local v3 = lookup[instance]

        if not v3 then
            v3 = CreateHighlight(instance)
            lookup[instance] = v3
        end

        if v3 then
            v3.Adornee = instance
            SetHighlightColour(v3, Color3.new(1, 1, 1))
        end

        local count = 0
        local Value = LocalPlayer.MaxSlots.Value

        for index = 1, Value do
            local firstChild = LocalPlayer:FindFirstChild("Slot" .. index)

            if firstChild and firstChild.Value then
                count += 1
            end
        end

        local Slot0 = LocalPlayer:FindFirstChild("Slot0")
        local conditional = dictionary_1[instance.Name] == true and Slot0 ~= nil and Slot0.Value == nil

        if v3 then
            if count >= Value and not conditional then
                SetHighlightColour(v3, Color3.new(1, 0.4, 0.4))
            end

            TweenService:Create(v3, tweenInfo, { OutlineTransparency = 0 }):Play()
        end

        v2 = instance
    end
end

function DeselectTool(arg3) -- line: 107
    -- upvalues: lookup (copy), TweenService (copy), tweenInfo (copy), v2 (ref)

    local instance = lookup[arg3]

    if instance then
        TweenService:Create(instance, tweenInfo, { OutlineTransparency = 1 }):Play()
        task.delay(tweenInfo.Time, function() -- line: 114
            -- upvalues: lookup (copy), arg3 (copy), instance (copy)

            if lookup[arg3] == instance then
                instance:Destroy()
                lookup[arg3] = nil
            end
        end)
    end

    v2 = nil
end

function ToolCreated(instance) -- line: 124
    -- upvalues: Dead (copy), v2 (ref), v1 (ref)

    instance.AncestryChanged:Connect(function(_: Instance, parent: Instance) -- line: 125
        -- upvalues: instance (copy)

        if not parent then
            RemoveHighlight(instance)
        end
    end)
    local NewPickupPrompt = instance:FindFirstChild("NewPickupPrompt", true)

    if NewPickupPrompt then
        NewPickupPrompt.PromptShown:Connect(function() -- line: 133
            -- upvalues: Dead (copy), instance (copy)

            if Dead.Value then
                return
            end

            SelectTool(instance)
        end)
        NewPickupPrompt.PromptHidden:Connect(function() -- line: 139
            -- upvalues: v2 (ref), instance (copy)

            if v2 ~= instance then
                return
            end

            DeselectTool(instance)
        end)

        if not v1 and NewPickupPrompt.MaxActivationDistance > 0 then
            v1 = NewPickupPrompt.MaxActivationDistance
        end
    end
end

function Action(s1: string, ...) -- line: 150
    -- upvalues: InventoryRemotes (copy)

    InventoryRemotes.Action:FireServer(s1, ...)
end

lookup_1 = {}

function InputBegan(u1: userdata, b1: boolean) -- line: 157
    -- upvalues: lookup_1 (copy), dictionary (copy), LocalPlayer (copy), MaxSlots (copy)

    if b1 then
        return
    end

    local now = tick()
    local KeyCode = u1.KeyCode

    if lookup_1[KeyCode] and now - lookup_1[KeyCode] < 0.3 then
        return
    end

    lookup_1[KeyCode] = now

    if table.find(dictionary.DropKeyCodes, KeyCode) then
        if LocalPlayer:GetAttribute("IsHiding") == true then
            return
        end

        Action("Drop")
    elseif table.find(dictionary.CycleKeyCodes, KeyCode) then
        Action("Cycle")
    elseif table.find(dictionary.ReverseCycleKeyCodes, KeyCode) then
        Action("ReverseCycle")
    end

    for key, val in pairs(dictionary.SlotKeyCodes) do
        if val == KeyCode and key <= MaxSlots.Value then
            Action("Slot", key)
        end
    end
end

function OnMouseBackward() -- line: 185
    -- upvalues: lookup_1 (copy)

    local now = tick()

    if lookup_1.MouseWheel and now - lookup_1.MouseWheel < 0.3 then
        return
    end

    lookup_1["MouseWheel"] = now
    Action("Cycle")
end

function OnMouseForward() -- line: 194
    -- upvalues: lookup_1 (copy)

    local now = tick()

    if lookup_1.MouseWheel and now - lookup_1.MouseWheel < 0.3 then
        return
    end

    lookup_1["MouseWheel"] = now
    Action("ReverseCycle")
end

Dead.Changed:Connect(function() -- line: 203
    -- upvalues: Dead (copy), v2 (ref), lookup (copy)

    if not Dead.Value then
        return
    end

    if v2 then
        DeselectTool(v2)
    end

    for key in lookup do
        RemoveHighlight(key)
    end
end)
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
UserInputService.InputBegan:Connect(InputBegan)
ReplicatedStorage.Remotes.ToolCreated.OnClientEvent:Connect(ToolCreated)
mouse.WheelForward:Connect(OnMouseForward)
mouse.WheelBackward:Connect(OnMouseBackward)
