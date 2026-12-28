-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {}
local v1
local dictionary = { Full = 1, Reduced = 0.5, Off = 0 }

function t1.tiltScale() -- line: 10
    -- upvalues: dictionary (copy)

    local Settings = _G.Settings

    return dictionary[Settings and Settings.CameraTilt] or 1
end

function t1.shakeEnabled() -- line: 17
    local Settings = _G.Settings

    return not (Settings and Settings.CameraShake == "Off")
end

function t1.ensureShaker() -- line: 22
    -- upvalues: v1 (ref), ReplicatedStorage (copy)

    if v1 then
        return v1
    end

    local CameraShaker = ReplicatedStorage:FindFirstChild("CameraShaker")

    if not CameraShaker then
        return nil
    end

    v1 = require(CameraShaker).new(Enum.RenderPriority.Camera.Value + 1, function(arg1) -- line: 33
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            CurrentCamera.CFrame *= arg1
        end
    end)
    v1:Start()

    return v1
end

function t1.playOnce(n1: number, n2: number, n3: number, n4: number, vec1: Vector3?, vec2: Vector3?) -- line: 43
    -- upvalues: t1 (copy)

    if not t1.shakeEnabled() then
        return
    end

    local v2 = t1.ensureShaker()

    if not v2 then
        return
    end

    v2:ShakeOnce(
        n1 * 1,
        n2,
        n3,
        n4,
        vec1 or Vector3.new(0.15, 0.15, 0.15),
        vec2 or Vector3.new(1, 1, 1)
    )
end

return t1
