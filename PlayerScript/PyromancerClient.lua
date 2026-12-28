-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local PyromancerSounds = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("PyromancerSounds")
)
local LocalPlayer = Players.LocalPlayer
local LightCandle = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("LightCandle")
local cframe = CFrame.new(0, -1.1, -4)
local instance

local function heldCrucifix() -- line: 21
    -- upvalues: LocalPlayer (copy)

    local Kit = LocalPlayer:FindFirstChild("Kit")
    do
        local Dead = LocalPlayer:FindFirstChild("Dead")

        if
            not Kit
            or not Kit:IsA("StringValue")
            or Kit.Value ~= "The Pyromancer"
            or Dead and Dead:IsA("BoolValue") and Dead.Value
        then
            return nil
        end
    end
    local Character = LocalPlayer.Character
    local conditional = Character and Character:FindFirstChildOfClass("Tool")

    if conditional and conditional.Name == "Crucifix" then
        return conditional
    end

    return nil
end

local function hide() -- line: 38
    -- upvalues: instance (ref), RunService (copy)

    if not instance then
        return
    end

    RunService:UnbindFromRenderStep("PyromancerBurnPrompt")
    instance:Destroy()
    instance = nil
end

local function show() -- line: 47
    -- upvalues: instance (ref), cframe (copy), heldCrucifix (copy), LightCandle (copy), RunService (copy)

    if instance then
        return
    end

    local PyromancerBurnAnchor_Part = Instance.new("Part")
    PyromancerBurnAnchor_Part.Name = "PyromancerBurnAnchor"
    PyromancerBurnAnchor_Part.Size = Vector3.new(0.05, 0.05, 0.05)
    PyromancerBurnAnchor_Part.Transparency = 1
    PyromancerBurnAnchor_Part.Anchored = true
    PyromancerBurnAnchor_Part.CanCollide = false
    PyromancerBurnAnchor_Part.CanQuery = false
    PyromancerBurnAnchor_Part.CanTouch = false
    PyromancerBurnAnchor_Part.CastShadow = false
    PyromancerBurnAnchor_Part.CFrame = workspace.CurrentCamera.CFrame * cframe
    local BurnCrucifixPrompt_ProximityPrompt = Instance.new("ProximityPrompt")
    BurnCrucifixPrompt_ProximityPrompt.Name = "BurnCrucifixPrompt"
    BurnCrucifixPrompt_ProximityPrompt.ActionText = "Burn"
    BurnCrucifixPrompt_ProximityPrompt.HoldDuration = 1
    BurnCrucifixPrompt_ProximityPrompt.KeyboardKeyCode = Enum.KeyCode.B
    BurnCrucifixPrompt_ProximityPrompt.GamepadKeyCode = Enum.KeyCode.DPadUp
    BurnCrucifixPrompt_ProximityPrompt.MaxActivationDistance = 20
    BurnCrucifixPrompt_ProximityPrompt.RequiresLineOfSight = false
    BurnCrucifixPrompt_ProximityPrompt.Exclusivity = Enum.ProximityPromptExclusivity.AlwaysShow
    BurnCrucifixPrompt_ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom
    BurnCrucifixPrompt_ProximityPrompt.Triggered:Connect(function() -- line: 72
        -- upvalues: heldCrucifix (copy), LightCandle (copy)

        local v1 = heldCrucifix()

        if v1 then
            LightCandle:FireServer(v1)
        end
    end)
    BurnCrucifixPrompt_ProximityPrompt.Parent = PyromancerBurnAnchor_Part
    PyromancerBurnAnchor_Part.Parent = workspace
    instance = PyromancerBurnAnchor_Part
    RunService:BindToRenderStep(
        "PyromancerBurnPrompt",
        Enum.RenderPriority.Camera.Value + 1,
        function() -- line: 82
            -- upvalues: PyromancerBurnAnchor_Part (copy), cframe (copy)

            PyromancerBurnAnchor_Part.CFrame = workspace.CurrentCamera.CFrame * cframe
        end
    )
end

local function refresh() -- line: 87
    -- upvalues: heldCrucifix (copy), show (copy), instance (ref), RunService (copy)

    if heldCrucifix() then
        show()

        return
    end

    if not instance then
        return
    end

    RunService:UnbindFromRenderStep("PyromancerBurnPrompt")
    instance:Destroy()
    instance = nil
end

local list = {}

local function watchCharacter(u1: userdata) -- line: 97
    -- upvalues: list (copy), refresh (copy), heldCrucifix (copy), show (copy), instance (ref), RunService (copy)

    for _, val in list do
        val:Disconnect()
    end

    table.clear(list)
    table.insert(list, u1.ChildAdded:Connect(refresh))
    table.insert(list, u1.ChildRemoved:Connect(refresh))

    if heldCrucifix() then
        show()

        return
    end

    if not instance then
        return
    end

    RunService:UnbindFromRenderStep("PyromancerBurnPrompt")
    instance:Destroy()
    instance = nil
end

local function watchValue(instance_1: userdata) -- line: 107
    -- upvalues: refresh (copy), heldCrucifix (copy), show (copy), instance (ref), RunService (copy)

    if instance_1:IsA("ValueBase") and (instance_1.Name == "Kit" or instance_1.Name == "Dead") then
        instance_1.Changed:Connect(refresh)

        if heldCrucifix() then
            show()

            return
        end

        if not instance then
            return
        end

        RunService:UnbindFromRenderStep("PyromancerBurnPrompt")
        instance:Destroy()
        instance = nil
    end
end

LocalPlayer.ChildAdded:Connect(watchValue)

for _, child in LocalPlayer:GetChildren() do
    if child:IsA("ValueBase") and (child.Name == "Kit" or child.Name == "Dead") then
        child.Changed:Connect(refresh)

        if heldCrucifix() then
            show()
        else
            hide()
        end
    end
end

LocalPlayer.CharacterAdded:Connect(watchCharacter)

if LocalPlayer.Character then
    watchCharacter(LocalPlayer.Character)
end

local function anyPyromancer() -- line: 124
    -- upvalues: Players (copy)

    for _, player in Players:GetPlayers() do
        local Kit = player:FindFirstChild("Kit")

        if Kit and Kit:IsA("StringValue") and Kit.Value == "The Pyromancer" then
            return true
        end
    end

    return false
end

task.spawn(function() -- line: 134
    -- upvalues: anyPyromancer (copy), PyromancerSounds (copy)

    while not anyPyromancer() do
        task.wait(5)
    end

    PyromancerSounds.Preload()
end)
