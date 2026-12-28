-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local controls = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()
local dictionary = {
    [Enum.KeyCode.W] = true,
    [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true,
    [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Up] = true,
    [Enum.KeyCode.Down] = true,
    [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.Right] = true
}
local subtrahend = 0
local v1 = false

local function fireExitRequest() -- line: 33
    -- upvalues: Remotes (copy)

    local RequestClosetExit = Remotes:FindFirstChild("RequestClosetExit")

    if RequestClosetExit and RequestClosetExit:IsA("RemoteEvent") then
        RequestClosetExit:FireServer()
    end
end

local function tryFireExit() -- line: 40
    -- upvalues: subtrahend (ref), Remotes (copy), fireExitRequest (copy)

    if os.clock() - subtrahend < 0.4 then
        return
    end

    subtrahend = os.clock()
    fireExitRequest()
end

local function isSealedHiding() -- line: 48
    -- upvalues: LocalPlayer (copy)

    if LocalPlayer:GetAttribute("IsHiding") ~= true then
        return false
    end

    local Character = LocalPlayer.Character

    if not Character or Character:GetAttribute("HidingTransition") ~= nil then
        return false
    end

    return Character:GetAttribute("Hiding") == true or Character:GetAttribute("Tagged") == true
end

local function leftStickDeflected() -- line: 62
    -- upvalues: UserInputService (copy)

    for _, val in UserInputService:GetConnectedGamepads() do
        for _, val in (UserInputService:GetGamepadState(val)) do
            if
                val.KeyCode == Enum.KeyCode.Thumbstick1
                and Vector2.new(val.Position.X, val.Position.Y).Magnitude > 0.2
            then
                return true
            end
        end
    end

    return false
end

local function movementPressed() -- line: 76
    -- upvalues: controls (copy), leftStickDeflected (copy), dictionary (copy), UserInputService (copy)

    if controls:GetMoveVector().Magnitude > 0.2 or leftStickDeflected() then
        return true
    end

    for key in dictionary do
        if UserInputService:IsKeyDown(key) then
            return true
        end
    end

    return false
end

local function keepMoveControlsAlive() -- line: 95
    -- upvalues: isSealedHiding (copy), controls (copy), UserInputService (copy), GuiService (copy), LocalPlayer (copy)

    if not isSealedHiding() then
        return
    end

    controls:Enable()

    if not UserInputService.TouchEnabled then
        return
    end

    GuiService.TouchControlsEnabled = true
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return
    end

    local TouchGui = PlayerGui:FindFirstChild("TouchGui")

    if not TouchGui or not TouchGui:IsA("LayerCollector") then
        return
    end

    TouchGui.Enabled = true
    local TouchControlFrame = TouchGui:FindFirstChild("TouchControlFrame")

    if TouchControlFrame and TouchControlFrame:IsA("GuiObject") then
        TouchControlFrame.Visible = true

        for _, child in TouchControlFrame:GetChildren() do
            if child:IsA("GuiObject") then
                local Name = child.Name

                if
                    string.find(Name, "Thumbstick", 1, true)
                    or string.find(Name, "Dynamic", 1, true)
                    or Name == "JumpButton"
                then
                    child.Visible = true
                end
            end
        end
    end
end

local function debugPrint(...) -- line: 129
end

local function isMobileClient() -- line: 135
    -- upvalues: UserInputService (copy)

    return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
end

local function isHiding() -- line: 139
    -- upvalues: LocalPlayer (copy)

    local Character = LocalPlayer.Character

    return Character ~= nil and (Character:GetAttribute("Hiding") == true or Character:GetAttribute(
        "Tagged"
    ) == true)
end

local v2
local v3 = false
local track

local function getVignette() -- line: 148
    -- upvalues: v2 (ref), LocalPlayer (copy)

    if v2 and v2.Parent then
        return v2
    end

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local instance = PlayerGui and PlayerGui:FindFirstChild("Stamina")
    local instance_1 = instance and instance:FindFirstChild("HidingVignette")

    if instance_1 and instance_1:IsA("ImageLabel") then
        v2 = instance_1

        return v2
    end

    v2 = nil

    return nil
end

local function refreshVignette() -- line: 163
    -- upvalues: LocalPlayer (copy), UserInputService (copy), v3 (ref), getVignette (copy), refreshVignette (copy), track (ref), TweenService (copy), isHiding (copy), isMobileClient (copy)

    local Character = LocalPlayer.Character
    local v4 = false

    if not isMobileClient() and Character then
        local HidingTransition = Character:GetAttribute("HidingTransition")
        v4 = HidingTransition == "Enter" or (if HidingTransition ~= "Exit" and isHiding() then true else v4)
    end

    if v4 == v3 then
        return
    end

    v3 = v4
    local v5 = getVignette()

    if not v5 then
        if isMobileClient() then
            return
        end

        task.spawn(function() -- line: 182
            -- upvalues: LocalPlayer (copy), v3 (ref), v4 (ref), refreshVignette (copy)

            local Stamina = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Stamina", 10)

            if Stamina and Stamina:WaitForChild("HidingVignette", 10) then
                v3 = not v4
                refreshVignette()
            end
        end)

        return
    end

    if track then
        track:Cancel()
    end

    if v4 then
        track = TweenService:Create(
            v5,
            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { ImageTransparency = 0 }
        )
    else
        track = TweenService:Create(
            v5,
            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { ImageTransparency = 1 }
        )
    end

    track:Play()
end

local v6 = false
local alternative
local product
local part
local subtrahend_1 = 0
local v7
local v8
local v9 = false
local subtrahend_2 = 0
local alternative_1
local total = 0
local total_1 = 0
local v10 = 0
local v11 = 0
local addend = 0
local addend_1 = 0
local v12
local list = {}
local v13
local connection

local function captureHeadOffset(instance: userdata) -- line: 237
    -- upvalues: v12 (ref)

    if v12 then
        return v12
    end

    local HumanoidRootPart = instance:FindFirstChild("HumanoidRootPart")
    local Head = instance:FindFirstChild("Head")

    if HumanoidRootPart and HumanoidRootPart:IsA("BasePart") and Head and Head:IsA("BasePart") then
        v12 = Vector3.new(0, HumanoidRootPart.CFrame:PointToObjectSpace(Head.Position).Y, 0)
    else
        v12 = Vector3.new(0, 1.4, 0)
    end

    return v12
end

local function bindBodyCache(instance: userdata) -- line: 249
    -- upvalues: v13 (ref), connection (ref), list (copy)

    if v13 == instance then
        return
    end

    if connection then
        connection:Disconnect()
    end

    table.clear(list)
    v13 = instance

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(list, descendant)
        end
    end

    connection = instance.DescendantAdded:Connect(function(descendant: Instance) -- line: 261
        -- upvalues: list (copy)

        if descendant:IsA("BasePart") then
            table.insert(list, descendant)
        end
    end)
end

local function restoreBodyVisibility() -- line: 270
    -- upvalues: list (copy), v13 (ref), LocalPlayer (copy)

    for _, val in list do
        if val.Parent then
            val.LocalTransparencyModifier = 0
        end
    end

    local instance = v13 or LocalPlayer.Character

    if instance then
        for _, descendant in instance:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 0
            end
        end
    end
end

local list_1 = {}
local v14 = 0

local function setCharacterLocalHidden(instance: userdata, b1: boolean) -- line: 293
    local localTransparencyModifier = if b1 then 1 else 0

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = localTransparencyModifier
        end
    end
end

local function restoreCoHiders() -- line: 302
    -- upvalues: list_1 (ref), setCharacterLocalHidden (copy)

    for key in list_1 do
        if key.Parent then
            setCharacterLocalHidden(key, false)
        end
    end

    table.clear(list_1)
end

local function refreshCoHiders() -- line: 311
    -- upvalues: LocalPlayer (copy), list_1 (ref), setCharacterLocalHidden (copy), Players (copy), restoreCoHiders (copy)

    local Character = LocalPlayer.Character
    local part = Character and Character:FindFirstChild("HumanoidRootPart")

    if not part or not part:IsA("BasePart") then
        restoreCoHiders()

        return
    end

    local lookup = {}

    for _, player in Players:GetPlayers() do
        local Character = player.Character

        if
            player ~= LocalPlayer
            and Character
            and (Character:GetAttribute("Hiding") == true or Character:GetAttribute("Tagged") == true)
        then
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

            if
                HumanoidRootPart
                and HumanoidRootPart:IsA("BasePart")
                and (HumanoidRootPart.Position - part.Position).Magnitude <= 4
            then
                lookup[Character] = true
                setCharacterLocalHidden(Character, true)
            end
        end
    end

    for key in list_1 do
        if not lookup[key] and key.Parent then
            setCharacterLocalHidden(key, false)
        end
    end

    list_1 = lookup
end

local list_2 = {}

local function setSpotPromptsSuppressed(b2: boolean) -- line: 342
    -- upvalues: list_2 (copy)

    if not b2 then
        for _, val in list_2 do
            if val.Parent then
                val.Enabled = true
            end
        end

        table.clear(list_2)

        return
    end

    local Map = workspace:FindFirstChild("Map")
    local instance = Map and Map:FindFirstChild("HidingSpots")

    if not instance then
        return
    end

    for _, child in instance:GetChildren() do
        local instance = child:FindFirstChild(child.Name)
        local conditional = instance and (instance:FindFirstChild("Main") or instance:FindFirstChild(
            "Door"
        ))
        local conditional_1 = conditional and conditional:FindFirstChildOfClass("ProximityPrompt")

        if conditional_1 and conditional_1.Enabled then
            conditional_1.Enabled = false
            table.insert(list_2, conditional_1)
        end
    end
end

local function releaseCamera() -- line: 368
    -- upvalues: RunService (copy), restoreBodyVisibility (copy), list_1 (ref), setCharacterLocalHidden (copy), v6 (ref), v9 (ref), alternative_1 (ref), v8 (ref), alternative (ref), product (ref), part (ref), v7 (ref), total (ref), total_1 (ref), v10 (ref), v11 (ref), addend (ref), addend_1 (ref), v12 (ref), connection (ref), list (copy), v13 (ref), restoreCoHiders (copy)

    RunService:UnbindFromRenderStep("HidingHideBody")
    restoreBodyVisibility()
    restoreCoHiders()
    v6 = false
    v9 = false
    alternative_1 = nil
    v8 = nil
    alternative = nil
    product = nil
    part = nil
    v7 = nil
    total = 0
    total_1 = 0
    v10 = 0
    v11 = 0
    addend = 0
    addend_1 = 0
    v12 = nil

    if connection then
        connection:Disconnect()
        connection = nil
    end

    table.clear(list)
    v13 = nil
    RunService:UnbindFromRenderStep("HidingCameraLock")
end

local function refreshCameraLock() -- line: 396
    -- upvalues: LocalPlayer (copy), v7 (ref), v9 (ref), alternative_1 (ref), alternative (ref), part (ref), product (ref), captureHeadOffset (copy), subtrahend_1 (ref), v10 (ref), v11 (ref), total (ref), total_1 (ref), v6 (ref), bindBodyCache (copy), RunService (copy), releaseCamera (copy), subtrahend_2 (ref), addend (ref), addend_1 (ref), v8 (ref), list (copy), v14 (ref), refreshCoHiders (copy)

    local Character = LocalPlayer.Character
    local part_1 = Character and Character:GetAttribute("HidingCameraCFrame")
    local matches = typeof(part_1) == "CFrame"

    if matches and typeof(part_1) == "CFrame" then
        if part_1 ~= v7 and Character then
            v9 = false
            alternative_1 = nil
            v7 = part_1
            local CurrentCamera = workspace.CurrentCamera
            alternative = part or CurrentCamera and CurrentCamera.CFrame or part_1
            product = CFrame.new(part_1:PointToWorldSpace((captureHeadOffset(Character)))) * (part_1 - part_1.Position)
            part = alternative
            subtrahend_1 = os.clock()
            v10 = 0
            v11 = 0
            total = 0
            total_1 = 0
        end

        if not v6 and Character then
            v6 = true
            bindBodyCache(Character)
            RunService:BindToRenderStep(
                "HidingCameraLock",
                Enum.RenderPriority.Camera.Value + 1,
                function(n1: number) -- line: 419
                    -- upvalues: LocalPlayer (copy), releaseCamera (copy), v9 (ref), alternative_1 (ref), subtrahend_2 (ref), alternative (ref), product (ref), subtrahend_1 (ref), part (ref), total (ref), v10 (ref), addend (ref), total_1 (ref), v11 (ref), addend_1 (ref), v8 (ref)

                    local CurrentCamera = workspace.CurrentCamera

                    if not CurrentCamera then
                        return
                    end

                    local Dead = LocalPlayer:FindFirstChild("Dead")

                    if
                        LocalPlayer:GetAttribute("IsHiding") ~= true
                        or Dead and Dead:IsA("BoolValue") and Dead.Value
                    then
                        releaseCamera()

                        return
                    end

                    if v9 then
                        if not alternative_1 then
                            releaseCamera()

                            return
                        end

                        local clampedValue = math.clamp((os.clock() - subtrahend_2) / 0.35, 0, 1)
                        local difference = 1 - (1 - clampedValue) * (1 - clampedValue)
                        CurrentCamera.CFrame = alternative_1:Lerp(CurrentCamera.CFrame, difference)

                        if clampedValue >= 1 then
                            releaseCamera()
                        end

                        return
                    end

                    if not alternative or not product then
                        return
                    end

                    local difference = os.clock() - subtrahend_1
                    local clampedValue = math.clamp(difference / 0.9, 0, 1)
                    local difference_1 = 1 - (1 - clampedValue) * (1 - clampedValue)
                    part = alternative:Lerp(product, difference_1)
                    local difference_1 = 1 - math.exp(n1 * -12)
                    total += (math.clamp(v10 + addend, -0.4886921905584123, 0.4886921905584123) - total) * difference_1
                    total_1 += (math.clamp(v11 + addend_1, -0.3141592653589793, 0.3141592653589793) - total_1) * difference_1
                    do
                        local cframe = CFrame.new()

                        if clampedValue < 1 then
                            local conditional = _G.Settings and _G.Settings.CameraShake
                            local product = (1 - clampedValue) * (if conditional == "Off" then 0
                                elseif conditional == "Reduced" then 0.5
                                else 1)
                            cframe = CFrame.new(
                                math.sin(difference * 19) * 0.07 * product,
                                math.sin(difference * 23 + 2) * 0.07 * product,
                                0
                            ) * CFrame.Angles(
                                math.sin(difference * 21) * 0.038397243543875255 * product,
                                math.sin(difference * 16 + 1.3) * 0.038397243543875255 * product,
                                math.sin(difference * 13 + 0.6) * 0.026179938779914945 * product
                            )
                        end

                        if CurrentCamera.CameraType ~= Enum.CameraType.Custom then
                            CurrentCamera.CameraType = Enum.CameraType.Custom
                        end

                        CurrentCamera.CFrame = part * cframe * CFrame.Angles(total_1, total, 0)
                        v8 = CurrentCamera.CFrame
                    end
                    local Character = LocalPlayer.Character
                    local part_1 = Character and Character:FindFirstChild("HumanoidRootPart")

                    if part_1 and part_1:IsA("BasePart") then
                        part_1.CFrame = CFrame.new(part_1.Position) * (part - part.Position)
                    end
                end
            )
            RunService:BindToRenderStep(
                "HidingHideBody",
                Enum.RenderPriority.Character.Value + 1,
                function() -- line: 476
                    -- upvalues: list (copy), v14 (ref), refreshCoHiders (copy)

                    for index = #list, 1, -1 do
                        local v15 = list[index]

                        if v15.Parent then
                            v15.LocalTransparencyModifier = 1
                        else
                            table.remove(list, index)
                        end
                    end

                    local clockTime = os.clock()

                    if clockTime >= v14 then
                        v14 = clockTime + 0.25
                        refreshCoHiders()
                    end
                end
            )
        end
    elseif not (matches or not v6 or v9) then
        v9 = true
        subtrahend_2 = os.clock()
        alternative_1 = v8 or part

        if alternative_1 then
            local LookVector = alternative_1.LookVector
            local degrees = math.deg((math.asin((math.clamp(LookVector.Y, -1, 1)))))
            local degrees_1 = math.deg((math.atan2(-LookVector.X, -LookVector.Z)))
            LocalPlayer:SetAttribute("CameraAngleSync", Vector2.new(degrees, degrees_1))
        else
            releaseCamera()
        end
    end
end

local function watchCharacter(u1: userdata) -- line: 507
    -- upvalues: debugPrint (copy), LocalPlayer (copy), refreshCameraLock (copy), refreshVignette (copy), getVignette (copy), isHiding (copy)

    u1:GetAttributeChangedSignal("Hiding"):Connect(function() -- line: 508
        -- upvalues: debugPrint (copy), u1 (copy), LocalPlayer (copy)

        debugPrint(
            "C3 character Hiding =",
            u1:GetAttribute("Hiding"),
            "| player IsHiding =",
            LocalPlayer:GetAttribute("IsHiding")
        )
    end)
    u1:GetAttributeChangedSignal("Tagged"):Connect(function() -- line: 511
        -- upvalues: debugPrint (copy), u1 (copy), LocalPlayer (copy)

        debugPrint(
            "C3 character Tagged =",
            u1:GetAttribute("Tagged"),
            "| player Tagged =",
            LocalPlayer:GetAttribute("Tagged")
        )
    end)
    refreshCameraLock()
    refreshVignette()
    local v16 = getVignette()

    if v16 and not isHiding() then
        v16.ImageTransparency = 1
    end

    u1:GetAttributeChangedSignal("Hiding"):Connect(refreshCameraLock)
    u1:GetAttributeChangedSignal("Tagged"):Connect(refreshCameraLock)
    u1:GetAttributeChangedSignal("HidingTransition"):Connect(refreshCameraLock)
    u1:GetAttributeChangedSignal("HidingCameraCFrame"):Connect(refreshCameraLock)
    u1:GetAttributeChangedSignal("Hiding"):Connect(refreshVignette)
    u1:GetAttributeChangedSignal("Tagged"):Connect(refreshVignette)
    u1:GetAttributeChangedSignal("HidingTransition"):Connect(refreshVignette)
end

if LocalPlayer.Character then
    watchCharacter(LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(function(character: Model) -- line: 532
    -- upvalues: releaseCamera (copy), watchCharacter (copy)

    releaseCamera()
    watchCharacter(character)
end)
LocalPlayer.CharacterRemoving:Connect(function() -- line: 536
    -- upvalues: debugPrint (copy), releaseCamera (copy)

    debugPrint("C5 CharacterRemoving: hard-releasing hiding camera")
    releaseCamera()
end)
LocalPlayer:GetAttributeChangedSignal("IsHiding"):Connect(function() -- line: 540
    -- upvalues: LocalPlayer (copy), debugPrint (copy), releaseCamera (copy), list_2 (copy), refreshCameraLock (copy), setSpotPromptsSuppressed (copy)

    if LocalPlayer:GetAttribute("IsHiding") ~= true then
        debugPrint("C6 IsHiding cleared on player: releasing camera")
        releaseCamera()

        for _, val in list_2 do
            if val.Parent then
                val.Enabled = true
            end
        end

        table.clear(list_2)
    else
        refreshCameraLock()
        setSpotPromptsSuppressed(true)
    end
end)
task.spawn(function() -- line: 551
    -- upvalues: LocalPlayer (copy), debugPrint (copy), releaseCamera (copy)

    local Dead = LocalPlayer:WaitForChild("Dead", 30)

    if Dead and Dead:IsA("BoolValue") then
        Dead.Changed:Connect(function() -- line: 554
            -- upvalues: Dead (copy), debugPrint (copy), releaseCamera (copy)

            if Dead.Value then
                debugPrint("C7 Dead=true: hard-releasing hiding camera")
                releaseCamera()
            end
        end)

        if Dead.Value then
            releaseCamera()
        end
    end
end)
UserInputService.InputChanged:Connect(function(input: InputObject) -- line: 566
    -- upvalues: v6 (ref), v1 (ref), isSealedHiding (copy), debugPrint (copy), subtrahend (ref), Remotes (copy), LocalPlayer (copy), v10 (ref), v11 (ref), addend (ref), addend_1 (ref), fireExitRequest (copy), tryFireExit (copy)

    if not v6 then
        return
    end

    if input.KeyCode == Enum.KeyCode.Thumbstick1 then
        if
            v1
            and isSealedHiding()
            and Vector2.new(input.Position.X, input.Position.Y).Magnitude > 0.2
        then
            debugPrint("C8 Thumbstick1 exit request fired")
            tryFireExit()
        end
    elseif
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    then
        if input.UserInputType == Enum.UserInputType.Touch then
            local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            local instance = PlayerGui and PlayerGui:FindFirstChild("TouchGui")

            if instance and instance:IsA("LayerCollector") and instance.Enabled then
                for _, val in PlayerGui:GetGuiObjectsAtPosition(input.Position.X, input.Position.Y) do
                    if val:IsDescendantOf(instance) then
                        return
                    end
                end
            end
        end

        v10 = math.clamp(v10 - input.Delta.X * 0.0022, -0.4886921905584123, 0.4886921905584123)
        v11 = math.clamp(v11 - input.Delta.Y * 0.0022, -0.3141592653589793, 0.3141592653589793)
    elseif input.KeyCode == Enum.KeyCode.Thumbstick2 then
        local Position = input.Position

        if Vector2.new(Position.X, Position.Y).Magnitude > 0.15 then
            addend = -Position.X * 0.4886921905584123
            addend_1 = Position.Y * 0.3141592653589793
        else
            addend = 0
            addend_1 = 0
        end
    end
end)
RunService:BindToRenderStep(
    "HidingMoveControls",
    Enum.RenderPriority.Last.Value,
    keepMoveControlsAlive
)
task.spawn(function() -- line: 606
    -- upvalues: LocalPlayer (copy), isSealedHiding (copy), debugPrint (copy), subtrahend (ref), Remotes (copy), fireExitRequest (copy)

    local MobileUI = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MobileUI", 60)

    if not MobileUI then
        return
    end

    local SprintButton = MobileUI:WaitForChild("SprintButton", 30)

    if not SprintButton or not SprintButton:IsA("GuiButton") then
        return
    end

    local function onSprintPressed() -- line: 616
        -- upvalues: isSealedHiding (copy), debugPrint (copy), subtrahend (ref), Remotes (copy), fireExitRequest (copy)

        if isSealedHiding() then
            debugPrint("C8 SprintButton exit request fired")

            if os.clock() - subtrahend < 0.4 then
                return
            end

            subtrahend = os.clock()
            fireExitRequest()
        end
    end

    SprintButton.MouseButton1Down:Connect(onSprintPressed)
    SprintButton.Activated:Connect(onSprintPressed)
end)
task.spawn(function() -- line: 626
    -- upvalues: keepMoveControlsAlive (copy), isSealedHiding (copy), v1 (ref), UserInputService (copy), movementPressed (copy), debugPrint (copy), subtrahend (ref), Remotes (copy), tryFireExit (copy)

    while true do
        task.wait(0.05)
        keepMoveControlsAlive()

        if not isSealedHiding() then
            v1 = false
            continue
        end

        if UserInputService:GetFocusedTextBox() then
            continue
        end

        if not movementPressed() then
            v1 = true
        elseif v1 then
            debugPrint("C8 movement exit request fired")
            tryFireExit()
        end
    end
end)
