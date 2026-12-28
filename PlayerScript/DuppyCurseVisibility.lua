-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local PlayerRelayKeys = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("PlayerRelayKeys")
)
local LocalPlayer = Players.LocalPlayer
local connection
local v1
local v2
Players = {}

local function envelopeActive() -- line: 16
    -- upvalues: LocalPlayer (copy), PlayerRelayKeys (copy)

    return (LocalPlayer:GetAttribute(PlayerRelayKeys.EnvelopeBias) or 0) ~= 0
end

local function shouldHideGhost() -- line: 20
    -- upvalues: LocalPlayer (copy), PlayerRelayKeys (copy), envelopeActive (copy)

    if not envelopeActive() then
        return false
    end

    local Sanity = LocalPlayer:FindFirstChild("Sanity")

    if not Sanity or not Sanity:IsA("NumberValue") or Sanity.Value >= 50 then
        return false
    end

    return LocalPlayer:GetAttribute(PlayerRelayKeys.IsMoving) == true
end

local function hideRope(arg1) -- line: 35
    -- upvalues: Players (copy)

    if Players[arg1] == nil then
        Players[arg1] = arg1.Visible
    end

    arg1.Visible = false
end

local function restoreRopes() -- line: 42
    -- upvalues: Players (copy)

    for key, val in Players do
        if key.Parent then
            key.Visible = val
        end
    end

    table.clear(Players)
end

local function applyGhostTransparency(instance, arg2) -- line: 51
    -- upvalues: Players (copy), restoreRopes (copy), hideRope (copy)

    local localTransparencyModifier = if arg2 then 1 else 0

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = localTransparencyModifier
        elseif arg2 and descendant:IsA("RopeConstraint") then
            hideRope(descendant)
        end
    end

    if not arg2 then
        restoreRopes()
    end
end

local function disconnectGhostWatch() -- line: 65
    -- upvalues: connection (ref), v1 (ref)

    if connection then
        connection:Disconnect()
        connection = nil
    end

    v1 = nil
end

local function connectGhostWatch(arg3) -- line: 73
    -- upvalues: v1 (ref), connection (ref), shouldHideGhost (copy), Players (copy), disconnectGhostWatch (copy)

    if v1 == arg3 and connection then
        return
    end

    disconnectGhostWatch()
    v1 = arg3
    connection = arg3.DescendantAdded:Connect(function(descendant: Instance) -- line: 79
        -- upvalues: shouldHideGhost (copy), Players (copy)

        if shouldHideGhost() and descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 1
        elseif shouldHideGhost() and descendant:IsA("RopeConstraint") then
            if Players[descendant] == nil then
                Players[descendant] = descendant.Visible
            end

            descendant.Visible = false
        end
    end)
end

local function refresh() -- line: 88
    -- upvalues: shouldHideGhost (copy), connection (ref), v1 (ref), Players (copy), applyGhostTransparency (copy), connectGhostWatch (copy), restoreRopes (copy), disconnectGhostWatch (copy)

    local Ghost = workspace:FindFirstChild("Ghost")
    local v3 = shouldHideGhost()

    if not Ghost or not Ghost:IsA("Model") then
        disconnectGhostWatch()

        return
    end

    if v3 then
        connectGhostWatch(Ghost)
        applyGhostTransparency(Ghost, true)

        return
    end

    for _, descendant in Ghost:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 0
        end
    end

    restoreRopes()
    disconnectGhostWatch()
end

local function updateIsMovingFromHumanoid() -- line: 104
    -- upvalues: LocalPlayer (copy), v2 (ref), PlayerRelayKeys (copy)

    local Character = LocalPlayer.Character
    local conditional = Character and Character:FindFirstChildOfClass("Humanoid")
    local choice = if conditional then conditional.MoveDirection.Magnitude > 0.06 else false

    if choice ~= v2 then
        v2 = choice
        LocalPlayer:SetAttribute(PlayerRelayKeys.IsMoving, choice)
    end
end

local Sanity = LocalPlayer:WaitForChild("Sanity", 120)

if not Sanity then
    return
end

LocalPlayer:SetAttribute(PlayerRelayKeys.IsMoving, false)
v2 = false
RunService.Heartbeat:Connect(function() -- line: 125
    -- upvalues: LocalPlayer (copy), v2 (ref), PlayerRelayKeys (copy), updateIsMovingFromHumanoid (copy)

    updateIsMovingFromHumanoid()
end)
refresh()
Sanity.Changed:Connect(refresh)
LocalPlayer:GetAttributeChangedSignal(PlayerRelayKeys.EnvelopeBias):Connect(refresh)
LocalPlayer:GetAttributeChangedSignal(PlayerRelayKeys.IsMoving):Connect(refresh)
workspace.ChildAdded:Connect(function(child: Instance) -- line: 133
    -- upvalues: refresh (copy)

    if child.Name == "Ghost" then
        refresh()
    end
end)
LocalPlayer.CharacterAdded:Connect(function() -- line: 139
    -- upvalues: v2 (ref), LocalPlayer (copy), PlayerRelayKeys (copy), refresh (copy)

    v2 = nil
    LocalPlayer:SetAttribute(PlayerRelayKeys.IsMoving, false)
    refresh()
end)
