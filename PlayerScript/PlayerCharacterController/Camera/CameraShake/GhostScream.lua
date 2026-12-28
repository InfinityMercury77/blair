-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local Shared = require(script.Parent.Shared)
local t1 = {}
local v1 = false

local function isLocalPlayerAlive() -- line: 18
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

local function isGhostScreamSound(u1: userdata) -- line: 30
    local lowerText = string.lower(u1.Name)

    if lowerText == "zozoroar" then
        return true
    end

    if lowerText == "crucifixfail" then
        local Parent = u1.Parent

        return Parent ~= nil and Parent:GetAttribute("DemonCrucifixAbility") == true
    end

    return false
end

local function play() -- line: 45
    -- upvalues: Players (copy), Shared (copy), isLocalPlayerAlive (copy)

    if not isLocalPlayerAlive() then
        return
    end

    Shared.playOnce(1.35, 4.5, 0.05, 1.1, Vector3.new(0.2, 0.2, 0.1), Vector3.new(1, 1, 0.7))
end

local lookup = {}

local function watchSound(u2: userdata) -- line: 53
    -- upvalues: lookup (copy), Players (copy), Shared (copy), isGhostScreamSound (copy), isLocalPlayerAlive (copy)

    if lookup[u2] then
        return
    end

    lookup[u2] = true

    local function onPlayingChanged() -- line: 59
        -- upvalues: u2 (copy), Players (copy), Shared (copy), isGhostScreamSound (copy), isLocalPlayerAlive (copy)

        if u2.IsPlaying and isGhostScreamSound(u2) then
            if not isLocalPlayerAlive() then
                return
            end

            Shared.playOnce(
                1.35,
                4.5,
                0.05,
                1.1,
                Vector3.new(0.2, 0.2, 0.1),
                Vector3.new(1, 1, 0.7)
            )
        end
    end

    u2:GetPropertyChangedSignal("Playing"):Connect(onPlayingChanged)

    if u2.IsPlaying and isGhostScreamSound(u2) and isLocalPlayerAlive() then
        Shared.playOnce(1.35, 4.5, 0.05, 1.1, Vector3.new(0.2, 0.2, 0.1), Vector3.new(1, 1, 0.7))
    end

    u2.Destroying:Connect(function() -- line: 69
        -- upvalues: lookup (copy), u2 (copy)

        lookup[u2] = nil
    end)
end

local function tryWatch(instance: userdata) -- line: 74
    -- upvalues: watchSound (copy)

    if instance:IsA("Sound") then
        local lowerText = string.lower(instance.Name)

        if lowerText == "zozoroar" or lowerText == "demonroar" then
            watchSound(instance)
        end
    end
end

local function watchTree(instance: userdata) -- line: 83
    -- upvalues: watchSound (copy), tryWatch (copy)

    for _, descendant in instance:GetDescendants() do
        tryWatch(descendant)
    end

    instance.DescendantAdded:Connect(tryWatch)
end

function t1.start() -- line: 90
    -- upvalues: v1 (ref), watchSound (copy), tryWatch (copy), Players (copy), watchTree (copy)

    if v1 then
        return
    end

    v1 = true
    watchTree(workspace)
    watchTree((game:GetService("ReplicatedStorage")))

    for _, player in Players:GetPlayers() do
        watchTree(player)
    end

    Players.PlayerAdded:Connect(watchTree)
end

return t1
