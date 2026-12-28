-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local Shared = require(script.Parent.Shared)
local t1 = {}
local v1 = false

local function isLocalPlayerAlive() -- line: 19
    -- upvalues: Players (copy)

    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return false
    end

    local Dead = LocalPlayer:FindFirstChild("Dead")

    if Dead and Dead:IsA("BoolValue") and Dead.Value then
        return false
    end

    return true
end

local function isSpiritBoardBurnSound(u1: userdata) -- line: 31
    if string.lower(u1.Name) ~= "burn" then
        return false
    end

    return u1:GetAttribute("SpiritBoardSfx") == true or u1:FindFirstAncestor("Spirit Board") ~= nil
end

local function isNearBurn(u2: userdata) -- line: 40
    -- upvalues: Players (copy)

    local instance = Players.LocalPlayer and Players.LocalPlayer.Character
    local part = instance and instance:FindFirstChild("HumanoidRootPart")
    local Parent = u2.Parent

    if not part or not part:IsA("BasePart") or not Parent or not Parent:IsA("BasePart") then
        return false
    end

    return (part.Position - Parent.Position).Magnitude <= 45
end

local function play() -- line: 53
    -- upvalues: Players (copy), Shared (copy), isLocalPlayerAlive (copy)

    if not isLocalPlayerAlive() then
        return
    end

    Shared.playOnce(5, 6.5, 0.05, 3.75, Vector3.new(0.3, 0.3, 0.18), Vector3.new(1.35, 1.35, 1))
end

local lookup = {}

local function watchSound(u3: userdata) -- line: 61
    -- upvalues: lookup (copy), isNearBurn (copy), Players (copy), Shared (copy), isSpiritBoardBurnSound (copy), isLocalPlayerAlive (copy)

    if lookup[u3] then
        return
    end

    lookup[u3] = true

    local function onPlayingChanged() -- line: 67
        -- upvalues: u3 (copy), isNearBurn (copy), Players (copy), Shared (copy), isSpiritBoardBurnSound (copy), isLocalPlayerAlive (copy)

        if u3.IsPlaying and isSpiritBoardBurnSound(u3) and isNearBurn(u3) then
            if not isLocalPlayerAlive() then
                return
            end

            Shared.playOnce(
                5,
                6.5,
                0.05,
                3.75,
                Vector3.new(0.3, 0.3, 0.18),
                Vector3.new(1.35, 1.35, 1)
            )
        end
    end

    u3:GetPropertyChangedSignal("Playing"):Connect(onPlayingChanged)

    if u3.IsPlaying and isSpiritBoardBurnSound(u3) and isNearBurn(u3) and isLocalPlayerAlive() then
        Shared.playOnce(5, 6.5, 0.05, 3.75, Vector3.new(0.3, 0.3, 0.18), Vector3.new(1.35, 1.35, 1))
    end

    u3.Destroying:Connect(function() -- line: 76
        -- upvalues: lookup (copy), u3 (copy)

        lookup[u3] = nil
    end)
end

local function tryWatch(instance: userdata) -- line: 81
    -- upvalues: watchSound (copy)

    if instance:IsA("Sound") and string.lower(instance.Name) == "burn" then
        watchSound(instance)
    end
end

function t1.start() -- line: 87
    -- upvalues: v1 (ref), watchSound (copy), tryWatch (copy)

    if v1 then
        return
    end

    v1 = true

    for _, descendant in workspace:GetDescendants() do
        tryWatch(descendant)
    end

    workspace.DescendantAdded:Connect(tryWatch)
end

return t1
