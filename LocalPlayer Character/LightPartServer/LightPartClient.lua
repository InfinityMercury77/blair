-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Backpack = LocalPlayer:WaitForChild("Backpack")
local LightPartRemote = script.Parent:WaitForChild("LightPartRemote")
local v1 = false
local v2
local UVPartInteraction = ReplicatedStorage.Remotes.UVPartInteraction
local v3
local connection
local Parent = script.Parent.Parent

local function tryResolveLightRig() -- line: 17
    -- upvalues: Parent (copy)

    for _, child in Parent:GetChildren() do
        if child.Name == "LightPart" then
            local instance = child:FindFirstChild("InnerLight") or child:FindFirstChild(
                "CenterSpotLight"
            )
            local instance_1 = child:FindFirstChild("OuterLight") or child:FindFirstChild(
                "WideSpotLight"
            )

            if instance and instance:IsA("Light") and instance_1 and instance_1:IsA("Light") then
                return child, instance, instance_1
            end
        end
    end

    return nil
end

local clockTime = os.clock()
local v4 = false
local part, v5, v6

while true do
    local v7, v8, v9 = tryResolveLightRig()

    if v7 then
        part = v7
        v5 = v8
        v6 = v9
        break
    end

    if not v4 and os.clock() - clockTime >= 5 then
        v4 = true
        local LightPart = Parent:FindFirstChild("LightPart")
        local list = {}

        if LightPart then
            for _, child in LightPart:GetChildren() do
                table.insert(list, child.ClassName .. ":" .. child.Name)
            end
        end

        warn(
            (("[LightPart] still waiting for spotlights on %* [%*]"):format(
                LightPart and LightPart:GetFullName() or "nil",
                (table.concat(list, ", "))
            ))
        )
    end

    task.wait(0.1)
end

local RaycastPart_Part = Instance.new("Part")
RaycastPart_Part.Name = "RaycastPart"
RaycastPart_Part.Anchored = true
RaycastPart_Part.Size = Vector3.new(0.1, 0.1, 10)
RaycastPart_Part.Transparency = 1
RaycastPart_Part.CanCollide = false
RaycastPart_Part.Parent = workspace
local list = {}
local list_1 = {}

local function isUVPartInRange(part_1) -- line: 72
    -- upvalues: part (ref)

    if not part_1 or not part_1:IsA("BasePart") then
        return false
    end

    local Position = part.Position

    return (part_1.Position - Position).Magnitude <= 5
end

local function isUVLightOn() -- line: 84
    -- upvalues: v1 (ref), v2 (ref), v6 (ref), v5 (ref)

    return v1 and v2 == "UV" and v6.Enabled and not v5.Enabled
end

local function checkNewUVPart(part_1) -- line: 89
    -- upvalues: v1 (ref), v2 (ref), v6 (ref), v5 (ref), part (ref), UVPartInteraction (copy), list (ref), list_1 (ref)

    task.spawn(function() -- line: 91
        -- upvalues: part_1 (copy), v1 (ref), v2 (ref), v6 (ref), v5 (ref), part (ref), UVPartInteraction (copy), list (ref), list_1 (ref)

        task.wait()

        if
            not part_1:IsA("BasePart")
            or not part_1:GetAttribute("IsUVPart")
            or not (v1 and v2 == "UV" and v6.Enabled and not v5.Enabled)
        then
            return
        end

        local v10

        if not part_1 or not part_1:IsA("BasePart") then
            v10 = false
        else
            local Position = part.Position
            v10 = (part_1.Position - Position).Magnitude <= 5
        end

        if v10 then
            UVPartInteraction:FireServer(part_1, true)

            if not table.find(list, part_1) then
                table.insert(list, part_1)
            end

            if not table.find(list_1, part_1) then
                table.insert(list_1, part_1)
            end
        end
    end)
end

local function clearAllUVParts() -- line: 121
    -- upvalues: UVPartInteraction (copy), list_1 (ref), list (ref)

    local Map = workspace:FindFirstChild("Map")

    if not Map then
        return
    end

    local Prints = Map.Prints

    if not Prints then
        return
    end

    for _, child in ipairs(Prints:GetChildren()) do
        if child:IsA("BasePart") and child:GetAttribute("IsUVPart") then
            UVPartInteraction:FireServer(child, false)
        end
    end

    list_1 = {}
    list = {}
end

local function PerformSphereCast() -- line: 140
    -- upvalues: part (ref), list (ref), list_1 (ref), UVPartInteraction (copy)

    local Position = part.Position
    local parts = workspace:GetPartBoundsInRadius(Position, 5)
    list = {}

    for _, val in ipairs(parts) do
        if val:IsA("BasePart") and val:GetAttribute("IsUVPart") then
            table.insert(list, val)

            if not table.find(list_1, val) then
                UVPartInteraction:FireServer(val, true)
            end
        end
    end

    for _, val in ipairs(list_1) do
        if not table.find(list, val) then
            UVPartInteraction:FireServer(val, false)
        end
    end

    list_1 = list
end

local v11 = false
local v12 = false
local v13

local function suppressLightsForCameras() -- line: 173
    -- upvalues: v11 (ref), v12 (ref), v5 (ref), v6 (ref), v13 (ref), v2 (ref)

    if not v11 then
        v11 = true
        v12 = v5.Enabled or v6.Enabled

        if v12 then
            v13 = v2

            if not v13 then
                v13 = CheckLight() or "Normal"
            end

            Disable()
        else
            v13 = nil
        end
    elseif v5.Enabled or v6.Enabled then
        Disable()
    end
end

local function restoreLightsAfterCameras() -- line: 192
    -- upvalues: v11 (ref), v12 (ref), v13 (ref)

    if not v11 then
        return
    end

    v11 = false
    local v14 = v13
    local v15 = v12
    v12 = false
    v13 = nil

    if v15 and v14 and type(CheckLight) == "function" and CheckLight() then
        Enable(v14)
    end
end

local ToolMotion = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("ToolMotion")
)
local cframe = CFrame.new(0.45, 0.35, -0.62)
local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
local subtrahend = -math.huge

local function refreshAimFilter() -- line: 220
    -- upvalues: subtrahend (ref), Parent (copy), RaycastPart_Part (copy), raycastParams (copy)

    do
        local clockTime = os.clock()

        if clockTime - subtrahend < 1 then
            return
        end

        subtrahend = clockTime
    end
    local list = { Parent, RaycastPart_Part }
    local Map = workspace:FindFirstChild("Map")
    local conditional = Map and Map:FindFirstChild("Zones")

    if conditional then
        table.insert(list, conditional)
    end

    raycastParams.FilterDescendantsInstances = list
end

local function placeBeam(part_1: CFrame) -- line: 235
    -- upvalues: refreshAimFilter (copy), raycastParams (copy), v3 (ref), Parent (copy), ToolMotion (copy), cframe (copy), part (ref)

    refreshAimFilter()
    local Position = part_1.Position
    local LookVector = part_1.LookVector
    local raycastResult = workspace:Raycast(Position, LookVector * 80, raycastParams)
    local alternative = raycastResult and raycastResult.Position or Position + LookVector * 80
    local v16
    local v17
    local alternative_1
    local key = v3

    if key and key.Parent == Parent then
        v16, v17 = ToolMotion.getLensRay(key)
        alternative_1 = ToolMotion.LensBlend[key] or 0.2
    end

    if not v16 then
        local part = Parent:FindFirstChild("UpperTorso") or Parent:FindFirstChild("Torso")
        v16 = if part then (part.CFrame * cframe).Position else Position + LookVector
    end

    local difference = v16 - Position

    if difference.Magnitude > 0.01 then
        local raycastResult = workspace:Raycast(Position, difference, raycastParams)

        if raycastResult then
            v16 = raycastResult.Position - difference.Unit * 0.15
        end
    end

    local difference = alternative - v16
    local addend = if difference.Magnitude > 0.5 then difference.Unit else LookVector

    if v17 and alternative_1 > 0 then
        local v18 = addend:Lerp(v17, alternative_1)
        addend = if v18.Magnitude > 0.001 then v18.Unit else v17
    end

    part.CFrame = CFrame.lookAt(v16, v16 + addend)
end

local function holsterBeam() -- line: 274
    -- upvalues: Parent (copy), part (ref), cframe (copy)

    local part_1 = Parent:FindFirstChild("UpperTorso") or Parent:FindFirstChild("Torso")

    if part_1 then
        part.CFrame = part_1.CFrame * cframe
    end
end

function Point() -- line: 281
    -- upvalues: suppressLightsForCameras (copy), Parent (copy), part (ref), cframe (copy), v11 (ref), v12 (ref), v13 (ref), v5 (ref), v6 (ref), placeBeam (copy), v1 (ref), v2 (ref), PerformSphereCast (copy), list_1 (ref), UVPartInteraction (copy), list (ref), restoreLightsAfterCameras (copy), holsterBeam (copy)

    if _G.ViewingCameras == true then
        suppressLightsForCameras()
        holsterBeam()
        part.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        part.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

        return
    end

    restoreLightsAfterCameras()

    if v5.Enabled or v6.Enabled then
        placeBeam(workspace.CurrentCamera.CFrame)
    else
        holsterBeam()
    end

    part.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    part.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

    if v1 and v2 == "UV" and v6.Enabled and not v5.Enabled then
        PerformSphereCast()
    elseif v1 and v2 == "UV" and not v6.Enabled then
        for _, val in ipairs(list_1) do
            UVPartInteraction:FireServer(val, false)
        end

        list_1 = {}
        list = {}
    end
end

RunService:BindToRenderStep("LightPart", Enum.RenderPriority.Camera.Value + 2, Point)
task.spawn(function() -- line: 320
    -- upvalues: v1 (ref), v2 (ref), v6 (ref), v5 (ref), part (ref), UVPartInteraction (copy), list (ref), list_1 (ref), checkNewUVPart (copy)

    workspace:WaitForChild("Map").Prints.ChildAdded:Connect(function(child: Instance) -- line: 324
        -- upvalues: v1 (ref), v2 (ref), v6 (ref), v5 (ref), part (ref), UVPartInteraction (copy), list (ref), list_1 (ref), checkNewUVPart (copy)

        checkNewUVPart(child)
    end)
end)

local function findNormalFlashlightInBackpack() -- line: 330
    -- upvalues: Backpack (copy)

    for _, val in ipairs({ "Flashlight", "Strong Flashlight", "Strongest Flashlight" }) do
        local firstChild = Backpack:FindFirstChild(val)

        if firstChild then
            return firstChild
        end
    end

    return nil
end

local function findNormalFlashlightInItems() -- line: 340
    local Map = workspace:FindFirstChild("Map")

    if not Map then
        return nil
    end

    local Items = Map:FindFirstChild("Items")

    if not Items then
        return nil
    end

    for _, val in ipairs({ "Flashlight", "Strong Flashlight", "Strongest Flashlight" }) do
        local instance = Items:FindFirstChild(val)

        if instance and instance:IsA("Tool") then
            return instance
        end
    end

    return nil
end

local function updateFlashlightBoolValue(Value, arg1) -- line: 359
    -- upvalues: LocalPlayer (copy), Backpack (copy), findNormalFlashlightInBackpack (copy), findNormalFlashlightInItems (copy)

    local instance
    local Tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")

    if arg1 == "UV" then
        if Tool and Tool.Name == "UV Light" then
            instance = Tool
        end

        if not instance then
            local UVLight = Backpack:FindFirstChild("UV Light")

            if UVLight then
                instance = UVLight
            end
        end

        if not instance then
            local Map = workspace:FindFirstChild("Map")

            if Map then
                local Items = Map:FindFirstChild("Items")

                if Items then
                    for _, child in ipairs(Items:GetChildren()) do
                        if child:IsA("Tool") and child.Name == "UV Light" then
                            instance = child
                            break
                        end
                    end
                end
            end
        end
    else
        instance = (if Tool and (Tool.Name == "Flashlight" or Tool.Name == "Strong Flashlight" or Tool.Name == "Strongest Flashlight") then Tool else instance) or findNormalFlashlightInBackpack() or findNormalFlashlightInItems()
    end

    if instance then
        local instance_1 = instance:FindFirstChild("IsEnabled") or instance:FindFirstChild("IsOn") or instance:FindFirstChild(
            "Enabled"
        )

        if instance_1 and instance_1:IsA("BoolValue") then
            instance_1.Value = Value
        else
            local IsEnabled_BoolValue = Instance.new("BoolValue")
            IsEnabled_BoolValue.Name = "IsEnabled"
            IsEnabled_BoolValue.Value = Value
            IsEnabled_BoolValue.Parent = instance
        end
    end
end

function Enable(arg2) -- line: 414
    -- upvalues: ReplicatedStorage (copy), clearAllUVParts (copy), v2 (ref), list_1 (ref), UVPartInteraction (copy), LightPartRemote (copy), updateFlashlightBoolValue (copy), v5 (ref), v6 (ref), PerformSphereCast (copy)

    if ReplicatedStorage.ActiveChallenges:FindFirstChild("noLights") then
        Disable()

        return
    end

    if arg2 == "Normal" then
        clearAllUVParts()
    end

    local v19 = v2

    if v19 and v19 ~= arg2 then
        for _, val in ipairs(list_1) do
            UVPartInteraction:FireServer(val, false)
        end

        list_1 = {}
    end

    v2 = arg2
    LightPartRemote:FireServer(true, arg2)
    updateFlashlightBoolValue(true, arg2)

    if arg2 == "Normal" then
        v5.Enabled = true
        v6.Enabled = true
    elseif arg2 == "UV" then
        v5.Enabled = false
        v6.Enabled = true
        PerformSphereCast()
    end
end

function Disable() -- line: 453
    -- upvalues: v5 (ref), v6 (ref), v2 (ref), LightPartRemote (copy), updateFlashlightBoolValue (copy), clearAllUVParts (copy), list_1 (ref), UVPartInteraction (copy)

    local conditional = not v5.Enabled and v6.Enabled
    local choice = if conditional or not (v5.Enabled or v6.Enabled) and v2 == "UV" then "UV" else "Normal"
    LightPartRemote:FireServer(false)
    updateFlashlightBoolValue(false, choice)
    v5.Enabled = false
    v6.Enabled = false

    if conditional or v2 == "UV" then
        clearAllUVParts()
    else
        for _, val in ipairs(list_1) do
            UVPartInteraction:FireServer(val, false)
        end

        list_1 = {}
    end
end

function ToggleLight() -- line: 495
    -- upvalues: v11 (ref), v12 (ref), v13 (ref), v5 (ref), v6 (ref)

    local v20 = CheckLight()

    if not v20 then
        return
    end

    if v11 or _G.ViewingCameras == true then
        if v12 then
            v12 = false
            v13 = nil
        else
            v12 = true
            v13 = v20
            v11 = true
        end
    elseif v5.Enabled == true or v6.Enabled == true then
        Disable()
    else
        Enable(v20)
    end
end

function OnLightToolActivated() -- line: 525
    -- upvalues: UserInputService (copy)

    if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
        return
    end

    ToggleLight()
end

function ChildUpdated(_) -- line: 532
    -- upvalues: LocalPlayer (copy), Backpack (copy), v2 (ref), connection (ref), v3 (ref), v1 (ref), v5 (ref), v6 (ref), list_1 (ref), UVPartInteraction (copy), PerformSphereCast (copy)

    local Tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
    local conditional = Tool and (Tool.Name == "Flashlight" or Tool.Name == "Strong Flashlight" or Tool.Name == "Strongest Flashlight")
    local alternative = Backpack:FindFirstChild("Flashlight") or Backpack:FindFirstChild(
        "Strong Flashlight"
    ) or Backpack:FindFirstChild("Strongest Flashlight")
    local v21 = v2

    if connection then
        connection:Disconnect()
        connection = nil
    end

    v3 = nil

    if Tool and Tool.Name == "UV Light" then
        v1 = true
        v2 = "UV"
        v3 = Tool
        connection = Tool.Activated:Connect(OnLightToolActivated)

        if v21 == "Normal" and (v5.Enabled or v6.Enabled) then
            for _, val in ipairs(list_1) do
                UVPartInteraction:FireServer(val, false)
            end

            list_1 = {}
        end

        local instance = Tool:FindFirstChild("IsEnabled") or Tool:FindFirstChild("IsOn") or Tool:FindFirstChild(
            "Enabled"
        )

        if not (if instance and instance:IsA("BoolValue") then instance.Value else false) then
            if v6.Enabled and not v5.Enabled then
                task.spawn(function() -- line: 575
                    -- upvalues: v6 (ref), v5 (ref), PerformSphereCast (copy)

                    local now = tick()

                    while tick() - now < 0.5 do
                        if v6.Enabled and not v5.Enabled then
                            PerformSphereCast()

                            return
                        end

                        task.wait(0.05)
                    end

                    if v6.Enabled and not v5.Enabled then
                        PerformSphereCast()
                    end
                end)
            end
        else
            task.spawn(function() -- line: 575
                -- upvalues: v6 (ref), v5 (ref), PerformSphereCast (copy)

                local now = tick()

                while tick() - now < 0.5 do
                    if v6.Enabled and not v5.Enabled then
                        PerformSphereCast()

                        return
                    end

                    task.wait(0.05)
                end

                if v6.Enabled and not v5.Enabled then
                    PerformSphereCast()
                end
            end)
        end
    elseif conditional then
        if v21 == "UV" then
            Disable()
        end

        v1 = true
        v2 = "Normal"
        v3 = Tool
        connection = Tool.Activated:Connect(OnLightToolActivated)
    elseif alternative then
        if v21 == "UV" then
            Disable()
        end

        v1 = true
        v2 = "Normal"
    else
        v1 = false
        Disable()
        v2 = nil
    end
end

Parent.ChildRemoved:Connect(function(child: Instance) -- line: 626
    -- upvalues: v5 (ref), v6 (ref)

    if
        child:IsA("Tool")
        and (child.Name == "Flashlight" or child.Name == "Strong Flashlight" or child.Name == "Strongest Flashlight" or child.Name == "UV Light")
    then
        local Value = v5.Enabled == true or v6.Enabled == true
        local instance = child:FindFirstChild("IsEnabled") or child:FindFirstChild("IsOn") or child:FindFirstChild(
            "Enabled"
        )

        if instance and instance:IsA("BoolValue") then
            instance.Value = Value
        else
            local IsEnabled_BoolValue = Instance.new("BoolValue")
            IsEnabled_BoolValue.Name = "IsEnabled"
            IsEnabled_BoolValue.Value = Value
            IsEnabled_BoolValue.Parent = child
        end
    end

    ChildUpdated(child)
end)
Parent.ChildAdded:Connect(ChildUpdated)
task.wait(0.1)
ChildUpdated()

function CheckLight() -- line: 651
    -- upvalues: LocalPlayer (copy), Backpack (copy)

    local Tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")

    if Tool and Tool.Name == "UV Light" then
        return "UV"
    end

    if
        Tool
        and (Tool.Name == "Flashlight" or Tool.Name == "Strong Flashlight" or Tool.Name == "Strongest Flashlight")
    then
        return "Normal"
    end

    for _, child in ipairs(Backpack:GetChildren()) do
        if
            child.Name == "Flashlight"
            or child.Name == "Strong Flashlight"
            or child.Name == "Strongest Flashlight"
        then
            return "Normal"
        end
    end

    return false
end

function OnInputBegan(arg3, arg4) -- line: 672
    -- upvalues: LocalPlayer (copy)

    if
        arg4 == false
        and (arg3.KeyCode == Enum.KeyCode.T or arg3.KeyCode == Enum.KeyCode.ButtonY)
    then
        local Tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")

        if not (Tool and (Tool.Name == "Flashlight" or Tool.Name == "Strong Flashlight" or Tool.Name == "Strongest Flashlight" or Tool.Name == "UV Light")) then
            ToggleLight()
        end
    end
end

UserInputService.InputBegan:Connect(OnInputBegan)
local FlashlightButton = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MobileUI"):WaitForChild(
    "FlashlightButton"
)

function OnFlashlightButton() -- line: 699
    ToggleLight()
end

FlashlightButton.Activated:Connect(OnFlashlightButton)
