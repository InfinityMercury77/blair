-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local HideNSeekBackend
require(game.ReplicatedStorage.HideNSeekService.Types)
local RunService = game:GetService("RunService")
do
    local ServerScriptService = game:GetService("ServerScriptService")

    if RunService:IsServer() then
        HideNSeekBackend = require(ServerScriptService.HideNSeekBackend)
    end
end
local Events = script.Events
local track = {}

function track.Start(
    _: {[any]: any},
    n1: number,
    n2: number,
    t1: {[any]: any},
    t2: {[any]: any},
    t3: {[any]: any}
) -- line: 19
    -- upvalues: RunService (copy), Events (copy), HideNSeekBackend (ref)

    if RunService:IsClient() then
        return Events.StartMatch:InvokeServer(n1, n2, t1, t2, t3)
    end

    return HideNSeekBackend:Start(n1, n2, t1, t2, t3)
end

function track.Stop(_) -- line: 33
    -- upvalues: RunService (copy), Events (copy), HideNSeekBackend (ref)

    if RunService:IsClient() then
        return Events.StopMatch:InvokeServer()
    end

    return HideNSeekBackend:Stop()
end

function track.OnMatchStarted(_: string, _) -- line: 47
    -- upvalues: Events (copy)

    return Events.OnMatchStarted.OnClientEvent
end

function track.OnMatchEnded(_, _) -- line: 53
    -- upvalues: Events (copy)

    return Events.OnMatchEnded.OnClientEvent
end

function track.OnHiderFound(_: userdata, _: userdata) -- line: 59
    -- upvalues: Events (copy)

    return Events.OnHiderFound.OnClientEvent
end

return track
