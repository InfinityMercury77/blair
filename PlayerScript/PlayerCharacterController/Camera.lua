-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local LookTilt = require(script.LookTilt)
local Lean = require(script.Lean)
local Sway = require(script.Sway)
local Door = require(script.CameraShake.Door)
local GhostScream = require(script.CameraShake.GhostScream)
local SpiritBoardBurn = require(script.CameraShake.SpiritBoardBurn)
local t1 = {}
Door.start()
GhostScream.start()
SpiritBoardBurn.start()
SpiritBoardBurn = { Full = 1, Reduced = 0.5, Off = 0 }
local factor = 0
local total = 0
local addend = 0
local factor_1 = 0
local addend_1 = 0

local function readAttributes() -- line: 24
    -- upvalues: factor (ref)

    local BobStrength = script:GetAttribute("BobStrength")
    factor = if typeof(BobStrength) == "number" then BobStrength else 0
end

readAttributes()
script.AttributeChanged:Connect(readAttributes)

local function tiltScale() -- line: 32
    -- upvalues: SpiritBoardBurn (copy)

    local Settings = _G.Settings

    return SpiritBoardBurn[Settings and Settings.CameraTilt] or 1
end

local function bobScale() -- line: 39
    -- upvalues: SpiritBoardBurn (copy)

    local Settings = _G.Settings

    return SpiritBoardBurn[Settings and Settings.HeadBob] or 1
end

local function cutsceneBlocked() -- line: 44
    return _G.IntroCutscene == true or _G.StormCutscene == true or _G.ViewingEndStage == true or _G.ViewingCameras == true
end

local function gameplayCamera(part: userdata, instance: userdata) -- line: 48
    -- upvalues: cutsceneBlocked (copy)

    if cutsceneBlocked() then
        return false
    end

    if part.CameraType ~= Enum.CameraType.Scriptable then
        return true
    end

    local Head = instance:FindFirstChild("Head")

    if not Head or not Head:IsA("BasePart") then
        return false
    end

    local difference = part.CFrame.Position - Head.Position

    return difference.X * difference.X + difference.Y * difference.Y + difference.Z * difference.Z <= 16
end

function t1.sway(n1: number) -- line: 63
    -- upvalues: addend (ref), factor_1 (ref), addend_1 (ref), Sway (copy)

    addend, factor_1, addend_1 = Sway.step(n1)

    return math.rad(addend), (math.rad(factor_1))
end

function t1.apply(n2: number) -- line: 68
    -- upvalues: Players (copy), gameplayCamera (copy), LookTilt (copy), Lean (copy), factor (ref), total (ref), SpiritBoardBurn (copy), addend (ref), factor_1 (ref), addend_1 (ref), tiltScale (copy), bobScale (copy)

    local Character = Players.LocalPlayer.Character
    local CurrentCamera = workspace.CurrentCamera
    local humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local conditional = CurrentCamera ~= nil and Character ~= nil and humanoid ~= nil and humanoid.Health > 0 and gameplayCamera(
        CurrentCamera,
        Character
    )
    local addend_2 = LookTilt.step(n2, conditional)
    local choice = if CurrentCamera then Lean.step(n2, CurrentCamera, humanoid, conditional) else Lean.step(
        n2,
        nil,
        humanoid,
        false
    )

    if not conditional or not CurrentCamera then
        return
    end

    local addend_3 = 0

    if factor ~= 0 and humanoid then
        local clampedValue = math.clamp(humanoid.MoveDirection.Magnitude, 0, 1)
        total += n2 * (clampedValue * 8 + 6)
        addend_3 = math.sin(total) * factor * clampedValue
    end

    local alternative = bobScale()
    local product = (addend + addend_3) * alternative
    local product_1 = factor_1 * alternative
    local product_2 = (addend_2 + choice + addend_1) * tiltScale()

    if
        math.abs(product) < 0.001
        and math.abs(product_1) < 0.001
        and math.abs(product_2) < 0.001
    then
        return
    end

    CurrentCamera.CFrame *= CFrame.Angles(
        math.rad(product),
        math.rad(product_1),
        (math.rad(product_2))
    )
end

return t1
