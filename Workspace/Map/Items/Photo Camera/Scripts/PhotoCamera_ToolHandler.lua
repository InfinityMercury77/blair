-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local PhotoCameraService = require(game.ReplicatedStorage.PhotoCameraService)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
local MobileUI = PlayerGui:WaitForChild("MobileUI", 20)
local Tool = script:FindFirstAncestorOfClass("Tool")
local CameraSettings = PhotoCameraService.CameraSettings
local instance = PlayerGui and PlayerGui:WaitForChild("Objectives", 20)
local instance_1 = instance and instance:WaitForChild("PhotoCameraFrame", 10)
local instance = instance_1 and instance_1:FindFirstChild("MemoryCapacity")
local instance_2 = instance_1 and instance_1:FindFirstChild("Memory")
local instance_3 = instance_1 and instance_1:FindFirstChild("CameraIcon")

if instance_1 then
    instance_1.Visible = false
end

local v1 = false

local function TakePhoto() -- line: 27
    -- upvalues: PlayerGui (copy), v1 (ref), Tool (copy), CameraSettings (copy), PhotoCameraService (copy), LocalPlayer (copy)

    if
        _G.VideoCamera
        or PlayerGui.Journal.Enabled
        or v1
        or Tool:GetAttribute("PhotoCount") >= CameraSettings.MaxPhotosPerCamera
    then
        return
    end

    v1 = true
    task.delay(1, function() -- line: 35
        -- upvalues: v1 (ref)

        v1 = false
    end)

    if PhotoCameraService:TakePhoto(LocalPlayer, workspace.CurrentCamera.CFrame) then
        UpdateMemoryLabel()
    end
end

local v2 = false

local function TogglePictureButton(Visible: boolean) -- line: 51
    -- upvalues: UserInputService (copy), MobileUI (copy), v2 (ref), Tool (copy), TakePhoto (copy)

    if UserInputService.KeyboardEnabled or not UserInputService.TouchEnabled then
        return
    end

    if not MobileUI then
        warn("[" .. script.Name .. "]: Couldn't get MobileUI on equip.")

        return
    end

    local PictureButton = MobileUI:FindFirstChild("PictureButton")

    if not PictureButton then
        warn("[" .. script.Name .. "]: Couldn't get PictureButton on equip.")
    else
        if not v2 then
            v2 = true
            Tool.Remotes.ClientActivate.Event:Connect(TakePhoto)
        end

        PictureButton.Visible = Visible
    end
end

function UpdateMemoryLabel() -- line: 72
    -- upvalues: instance (copy), Tool (copy), CameraSettings (copy)

    if not instance or not instance:IsA("TextLabel") then
        return
    end

    instance.Text = (Tool:GetAttribute("PhotoCount") or 0) / CameraSettings.MaxPhotosPerCamera * 100 .. "/100 MB"
end

PhotoCameraService.OnPhotoRemoved():Connect(function(_: number) -- line: 84
    UpdateMemoryLabel()
end)
Tool.Activated:Connect(function() -- line: 90
    -- upvalues: UserInputService (copy), v2 (ref), TakePhoto (copy)

    if
        UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad
        and (not UserInputService.KeyboardEnabled and UserInputService.TouchEnabled or v2)
    then
        return
    end

    TakePhoto()
end)
Tool.Equipped:Connect(function() -- line: 103
    -- upvalues: TogglePictureButton (copy), instance_1 (copy), instance (copy), instance_3 (copy), instance_2 (copy), Tool (copy)

    UpdateMemoryLabel()
    TogglePictureButton(true)

    if not instance_1 then
        return
    end

    instance_1.Visible = true

    if instance and instance:IsA("GuiObject") then
        instance.Visible = true
    end

    if instance_3 and instance_3:IsA("GuiObject") then
        instance_3.Visible = true
    end

    if instance_2 and instance_2:IsA("ObjectValue") then
        instance_2.Value = Tool
    end
end)
Tool.Unequipped:Connect(function() -- line: 125
    -- upvalues: TogglePictureButton (copy), instance_1 (copy), instance_2 (copy)

    TogglePictureButton(false)

    if not instance_1 then
        return
    end

    instance_1.Visible = false

    if instance_2 and instance_2:IsA("ObjectValue") then
        instance_2.Value = nil
    end
end)
Tool:GetAttributeChangedSignal("PhotoCount"):Connect(UpdateMemoryLabel)
