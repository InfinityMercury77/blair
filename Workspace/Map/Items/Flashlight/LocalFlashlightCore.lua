-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer:GetMouse()
local Parent = script.Parent
mouse.TargetFilter = Parent
local Dummy = ReplicatedStorage.Dummy
local v1
local ReplicatedModules = ReplicatedStorage:FindFirstChild("ReplicatedModules")
local conditional = ReplicatedModules and ReplicatedModules:FindFirstChild("ToolMotion")

if conditional then
    v1 = require(conditional)
end

repeat
    wait()
until LocalPlayer.Character

local Character = LocalPlayer.Character
local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

repeat
    wait()
until HumanoidRootPart

local RightUpperArm = Character:FindFirstChild("RightUpperArm")

repeat
    wait()
until RightUpperArm

local _ = RightUpperArm:WaitForChild("RightShoulder").C0
local instance
local v2 = false
local product = Dummy.UpperTorso.CFrame:Inverse() * Dummy.RightUpperArm.CFrame * CFrame.new(
    1.5,
    0,
    0
)
local joinedText = "FlashlightPoint_" .. HttpService:GenerateGUID(false)
local conditional = v1 and v1.newAimSpring()
local conditional_1 = v1 and v1.newInspect()
local v3
local v4
local C0
local v5 = Vector3.new(-1, 0, 0)
local v6 = false

local function resolveGrip() -- line: 52
    -- upvalues: v1 (ref), Character (copy), Parent (copy), v3 (ref), v4 (ref), C0 (ref), v5 (ref)

    local grip, v7 = v1.getGrip(Character)
    local Handle = Parent:FindFirstChild("Handle")

    if not grip or not v7 or not Handle or grip.Part1 ~= Handle then
        return false
    end

    if grip ~= v3 then
        v3, v4, C0 = grip, v7, grip.C0
        local _, v8 = v1.getLensRay(Parent)

        if v8 then
            v5 = Handle.CFrame:VectorToObjectSpace(v8)
        end
    end

    return true
end

local function restoreGrip() -- line: 68
    -- upvalues: v6 (ref), v3 (ref), C0 (ref), v1 (ref), Parent (copy)

    if v6 and v3 and C0 and v3.Parent then
        v3.C0 = C0
    end

    v6 = false

    if v1 then
        v1.LensBlend[Parent] = nil
    end
end

local function updateInspectGrip(arg1, u1: CFrame) -- line: 78
    -- upvalues: v6 (ref), v3 (ref), C0 (ref), v1 (ref), Parent (copy), resolveGrip (copy), v4 (ref), v5 (ref), restoreGrip (copy)

    if not arg1 then
        restoreGrip()

        return
    end

    if not resolveGrip() then
        return
    end

    local v9 = v3
    local v10 = v4
    local v11 = C0
    local v12 = v1.restHandleCFrame(v9, v11, v10):VectorToWorldSpace(v5)
    v1.applyGripRotation(v9, v11, v10, v1.inspectRotation(arg1, u1, v12))
    v6 = true
    v1.LensBlend[Parent] = arg1.LensBlend
end

function Point(arg2) -- line: 93
    -- upvalues: v2 (ref), instance (ref), mouse (copy), conditional (copy), conditional_1 (copy), HumanoidRootPart (copy), product (copy), v1 (ref), updateInspectGrip (copy)

    if v2 == true and instance and instance.Parent then
        local v13 = workspace.CurrentCamera.CFrame
        local LookVector = mouse.Hit.LookVector

        if conditional then
            LookVector = conditional:Step(arg2, LookVector)
        end

        local conditional = conditional_1 and conditional_1:Sample()

        if conditional then
            LookVector = (CFrame.fromAxisAngle(v13.UpVector, conditional.ArmYaw) * CFrame.fromAxisAngle(
                v13.RightVector,
                -conditional.ArmDrop
            )):VectorToWorldSpace(LookVector)
        end

        local sum = LookVector * 10000 + Vector3.new(-1.75, 0, 0)
        local product_1 = CFrame.new(HumanoidRootPart.Position, sum) * CFrame.Angles(
            1.5707963267948966,
            0,
            0
        )
        instance.C0 = product * HumanoidRootPart.CFrame:ToObjectSpace(product_1)

        if v1 then
            updateInspectGrip(conditional, v13)
        end
    end
end

function OnEquipped() -- line: 119
    -- upvalues: instance (ref), HumanoidRootPart (copy), RightUpperArm (copy), Character (copy), v2 (ref), conditional (copy), RunService (copy), joinedText (copy)

    if instance then
        instance:Destroy()
        instance = nil
    end

    instance = Instance.new("Weld")
    instance.Name = "FlashlightArmWeld"
    instance.Part0 = HumanoidRootPart
    instance.Part1 = RightUpperArm
    instance.Parent = Character
    v2 = true

    if conditional then
        conditional.Direction = nil
    end

    RunService:UnbindFromRenderStep(joinedText)
    RunService:BindToRenderStep(joinedText, 200, Point)
end

function TearDownWeld() -- line: 143
    -- upvalues: v2 (ref), RunService (copy), joinedText (copy), conditional_1 (copy), v6 (ref), v3 (ref), C0 (ref), v1 (ref), Parent (copy), v4 (ref), instance (ref), restoreGrip (copy)

    v2 = false
    RunService:UnbindFromRenderStep(joinedText)

    if conditional_1 then
        conditional_1:Cancel()
    end

    restoreGrip()
    v3, v4, C0 = nil, nil, nil

    if instance then
        instance:Destroy()
        instance = nil
    end
end

Parent.Equipped:Connect(OnEquipped)
Parent.Unequipped:Connect(TearDownWeld)
Parent.Destroying:Connect(TearDownWeld)
UserInputService.InputBegan:Connect(
    function(input: InputObject, gameProcessedEvent: boolean) -- line: 162
        -- upvalues: v2 (ref), conditional_1 (copy), LocalPlayer (copy)

        if
            gameProcessedEvent
            or not v2
            or not conditional_1
            or conditional_1:IsPlaying()
            or input.UserInputType ~= Enum.UserInputType.MouseButton2 and input.KeyCode ~= Enum.KeyCode.DPadUp
        then
            return
        end

        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local instance = PlayerGui and PlayerGui:FindFirstChild("Journal")

        if instance and instance:IsA("LayerCollector") and instance.Enabled then
            return
        end

        conditional_1:Start()
    end
)
local Remotes = ReplicatedStorage:FindFirstChild("Remotes")

if Remotes then
    local ToolWeldTeardown = Remotes:WaitForChild("ToolWeldTeardown", 10)

    if ToolWeldTeardown then
        ToolWeldTeardown.OnClientEvent:Connect(function(arguments) -- line: 183
            -- upvalues: Parent (copy)

            if arguments == Parent then
                TearDownWeld()
            end
        end)
    end
end
