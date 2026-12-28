-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Dead = LocalPlayer:WaitForChild("Dead")
local Parent = script.Parent
local VideoCameraRemote = Parent:WaitForChild("VideoCameraRemote")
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

local function tripodMount(u1: RaycastResult) -- line: 35
    local Parent = u1.Instance.Parent

    if not Parent or Parent.Name ~= "Tripod" then
        return nil
    end

    local Swivel = Parent:FindFirstChild("Swivel")
    local instance = Swivel and Swivel:FindFirstChild("VideoCameraAttachment")

    if instance and instance:IsA("Attachment") then
        return instance.WorldCFrame
    end

    return nil
end

local function stopPreview() -- line: 43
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

local function setMobileGui(Enabled: boolean) -- line: 55
    -- upvalues: v1 (copy), LocalPlayer (copy), list (copy), instance (ref), Dead (copy), UserInputService (copy)

    if not v1 then
        return
    end

    local VideoCameraPlacement = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild(
        "VideoCameraPlacement"
    )
    VideoCameraPlacement.Enabled = Enabled

    if not Enabled then
        return
    end

    local Frame = VideoCameraPlacement:WaitForChild("Frame")

    local function hold(u2: userdata, n1: number) -- line: 61
        -- upvalues: list (copy), instance (ref)

        table.insert(list, u2.MouseButton1Down:Connect(function() -- line: 62
            -- upvalues: instance (ref), n1 (copy)

            if instance then
                instance:SetRotating(n1)
            end
        end))
        table.insert(list, u2.MouseButton1Up:Connect(function() -- line: 65
            -- upvalues: instance (ref)

            if instance then
                instance:SetRotating(0)
            end
        end))
    end

    hold(Frame:WaitForChild("Left"), -1)
    hold(Frame:WaitForChild("Right"), 1)
    table.insert(list, Frame:WaitForChild("PlaceButton").Activated:Connect(function() -- line: 71
        -- upvalues: instance (ref), Dead (copy)

        if instance and not Dead.Value then
            instance:TryPlace()
        end
    end))
    table.insert(
        list,
        UserInputService.TouchRotate:Connect(
            function(_, _: number, velocity: number, state: UserInputState) -- line: 74
                -- upvalues: instance (ref)

                if not instance then
                    return
                end

                if state == Enum.UserInputState.End then
                    instance:SetRotating(0)
                elseif velocity ~= 0 then
                    instance:SetRotating(if velocity > 0 then 1 else -1)
                end
            end
        )
    )
end

local function stripIfDead() -- line: 85
    -- upvalues: Dead (copy), instance (ref), list (copy), v1 (copy), LocalPlayer (copy), Parent (copy), stopPreview (copy), setMobileGui (copy)

    if not Dead.Value then
        return false
    end

    stopPreview()
    setMobileGui(false)
    local Backpack = LocalPlayer:FindFirstChild("Backpack")

    if Backpack and Parent.Parent == LocalPlayer.Character then
        Parent.Parent = Backpack
    end

    return true
end

Parent.Equipped:Connect(function() -- line: 96
    -- upvalues: instance (ref), list (copy), Dead (copy), v1 (copy), LocalPlayer (copy), Parent (copy), v2 (copy), Handle (copy), placementCFrame (copy), tripodMount (copy), CollectionService (copy), VideoCameraRemote (copy), setMobileGui (copy), stripIfDead (copy), stopPreview (copy)

    stopPreview()

    if _G.ViewingCameras or stripIfDead() then
        return
    end

    local dictionary = {
        Tool = Parent,
        Parts = { Handle },
        MaxDistance = 25,
        DistanceFrom = function() --[[ DistanceFrom ]] -- line: 103
            local CurrentCamera = workspace.CurrentCamera

            return CurrentCamera and CurrentCamera.CFrame.Position
        end,
        Orient = placementCFrame,
        Snap = tripodMount,
        IncludeItems = true,
        CollisionGroup = "Tool",
        ExtraFilter = function() --[[ ExtraFilter ]] -- line: 111
            -- upvalues: CollectionService (copy)

            return CollectionService:GetTagged("ByPassRayCast")
        end,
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

    function dictionary.OnPlace(arg2) -- line: 120
        -- upvalues: Dead (copy), VideoCameraRemote (copy)

        if Dead.Value then
            return
        end

        VideoCameraRemote:FireServer(arg2)
    end

    instance = New(dictionary)
    setMobileGui(true)
end)
Parent.Unequipped:Connect(function() -- line: 128
    -- upvalues: instance (ref), list (copy), v1 (copy), LocalPlayer (copy), stopPreview (copy)

    stopPreview()

    if not v1 then
        return
    end

    LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("VideoCameraPlacement").Enabled = false
end)
Dead:GetPropertyChangedSignal("Value"):Connect(stripIfDead)
