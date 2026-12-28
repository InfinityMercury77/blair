-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Parent = script.Parent
local BookRemote = Parent:WaitForChild("BookRemote")
local Mobile = Parent:WaitForChild("Mobile")
local Handle = Parent:WaitForChild("Handle")
local v1 = false

if UserInputService.KeyboardEnabled == false then
    v1 = UserInputService.TouchEnabled == true
end

Mobile:FireServer("IsMobile", v1)
local ReplicatedModules = ReplicatedStorage:FindFirstChild("ReplicatedModules")
local conditional = ReplicatedModules and ReplicatedModules:FindFirstChild("PlacementPreview")

if not conditional then
    return
end

local v2 = require(conditional)
local instance
local list = {}

local function placementCFrame(part: RaycastResult, arg1) -- line: 30
    return CFrame.new(part.Position) * CFrame.new(0, 0.3, 0) * CFrame.Angles(
        0,
        math.rad(arg1.Rotation),
        0
    )
end

local function stopPreview() -- line: 34
    -- upvalues: instance (ref), list (copy)

    if instance then
        instance:Destroy()
        instance = nil
    end

    for _, val in list do
        val:Disconnect()
    end

    table.clear(list)
end

local function setMobileGui(Enabled: boolean) -- line: 46
    -- upvalues: v1 (copy), LocalPlayer (copy), list (copy), instance (ref)

    if not v1 then
        return
    end

    local GhostWritingBookPlacement = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild(
        "GhostWritingBookPlacement"
    )
    GhostWritingBookPlacement.Enabled = Enabled

    if not Enabled then
        return
    end

    local Frame = GhostWritingBookPlacement:WaitForChild("Frame")
    table.insert(list, Frame:WaitForChild("PlaceButton").Activated:Connect(function() -- line: 52
        -- upvalues: instance (ref)

        if instance then
            instance:TryPlace()
        end
    end))
    table.insert(list, Frame:WaitForChild("Left").Activated:Connect(function() -- line: 55
        -- upvalues: instance (ref)

        if instance then
            instance:Rotate(-45)
        end
    end))
    table.insert(list, Frame:WaitForChild("Right").Activated:Connect(function() -- line: 58
        -- upvalues: instance (ref)

        if instance then
            instance:Rotate(45)
        end
    end))
end

Parent.Equipped:Connect(function() -- line: 63
    -- upvalues: instance (ref), list (copy), v2 (copy), Parent (copy), Handle (copy), placementCFrame (copy), BookRemote (copy), setMobileGui (copy), stopPreview (copy)

    stopPreview()
    local dictionary = {
        Tool = Parent,
        Parts = { Handle },
        MaxDistance = 25,
        DistanceFrom = function() --[[ DistanceFrom ]] -- line: 69
            -- upvalues: Handle (copy)

            return Handle.Position
        end,
        Orient = placementCFrame,
        PlaceKeys = nil,
        RotateKeys = nil,
        Hints = nil,
        OnPlace = nil
    }
    local New = v2.new
    dictionary.PlaceKeys = { Enum.KeyCode.F, Enum.KeyCode.ButtonA }
    dictionary.RotateKeys = { Enum.UserInputType.MouseButton2, Enum.KeyCode.ButtonY }
    dictionary.Hints = {
        { Action = "Place", Keys = { Mouse = "F", Gamepad = "A" } },
        { Action = "Rotate", Keys = { Mouse = "RMB", Gamepad = "Y" } }
    }

    function dictionary.OnPlace(arg2) -- line: 79
        -- upvalues: BookRemote (copy)

        BookRemote:FireServer(arg2)
    end

    instance = New(dictionary)
    setMobileGui(true)
end)
Parent.Unequipped:Connect(function() -- line: 86
    -- upvalues: instance (ref), list (copy), v1 (copy), LocalPlayer (copy), stopPreview (copy)

    stopPreview()

    if not v1 then
        return
    end

    LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("GhostWritingBookPlacement").Enabled = false
end)
