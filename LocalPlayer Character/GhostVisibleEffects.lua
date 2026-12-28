-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local Value = ReplicatedStorage.Disruption.Value
local LightingManager = require(ReplicatedStorage.ReplicatedModules.LightingManager)
local GhostVisibility = require(ReplicatedStorage.ReplicatedModules.GhostVisibility)
local HeartbeatBoost = require(ReplicatedStorage.ReplicatedModules.HeartbeatBoost)
local PlayerRelayKeys = require(ReplicatedStorage.ReplicatedModules.PlayerRelayKeys)
local Heartbeat = script:WaitForChild("heartbeat")
local track
local IsRadstorm = ReplicatedStorage.ReplicatedValues:FindFirstChild("isRadstorm")

local function isGhostInRange() -- line: 20
    -- upvalues: GhostVisibility (copy), LocalPlayer (copy), CurrentCamera (copy)

    local matches = _G.ViewingCameras == true

    return GhostVisibility.isGhostInRange(LocalPlayer, CurrentCamera, matches)
end

function calculatePlaybackSpeed(arg1) -- line: 27
    if arg1 <= 15 then
        return 1.8
    end

    if arg1 >= 30 then
        return 1
    end

    return (math.clamp(1.8 - (arg1 - 15) / 15 * 0.8, 1, 1.8))
end

function calculateRadstormIntensity(arg2) -- line: 47
    if arg2 <= 10 then
        return 1
    end

    if arg2 >= 50 then
        return 0
    end

    return (math.clamp(1 - (arg2 - 10) / 40 * 1, 0, 1))
end

local function runHeartbeatLoop() -- line: 69
    -- upvalues: LocalPlayer (copy), Heartbeat (copy), GhostVisibility (copy), CurrentCamera (copy), HeartbeatBoost (copy), ReplicatedStorage (copy), PlayerRelayKeys (copy), TweenService (copy)

    local list = {}

    local function isFading() -- line: 72
        -- upvalues: list (copy)

        for _, val in list do
            if val.PlaybackState == Enum.PlaybackState.Playing then
                return true
            end
        end

        return false
    end

    local function stopFading() -- line: 81
        -- upvalues: list (copy)

        for _, val in list do
            val:Cancel()
        end

        table.clear(list)
    end

    while LocalPlayer.Parent do
        if LocalPlayer.Dead.Value then
            stopFading()
            Heartbeat.Volume = 0
            Heartbeat.PlaybackSpeed = 1
            task.wait(0.1)
            continue
        end

        local matches = _G.ViewingCameras == true
        local v1, v2 = GhostVisibility.isGhostInRange(LocalPlayer, CurrentCamera, matches)
        local v3 = HeartbeatBoost.isActive()
        local Value = ReplicatedStorage.Disruption.Value

        if
            not ((LocalPlayer:GetAttribute(PlayerRelayKeys.CurseSong) or 0) > 0)
            and (v3 or Value and v1)
        then
            stopFading()
            Heartbeat.Volume = 1
            Heartbeat.PlaybackSpeed = if Value and v1 and v2 then calculatePlaybackSpeed(v2)
                elseif v3 then HeartbeatBoost.getPlaybackSpeed()
                else 1
        elseif Heartbeat.Volume > 0 and not isFading() then
            stopFading()
            local tweenInfo = TweenInfo.new(2, Enum.EasingStyle.Linear)
            table.insert(list, TweenService:Create(Heartbeat, tweenInfo, { Volume = 0 }))
            table.insert(list, TweenService:Create(Heartbeat, tweenInfo, { PlaybackSpeed = 1 }))

            for _, val in list do
                val:Play()
            end
        end

        task.wait()
    end
end

function Update() -- line: 130
    -- upvalues: ReplicatedStorage (copy), GhostVisibility (copy), LocalPlayer (copy), CurrentCamera (copy), IsRadstorm (copy), LightingManager (copy), track (ref), TweenService (copy)

    local v4 = false
    local v5 = false

    while ReplicatedStorage.Disruption.Value do
        local matches = _G.ViewingCameras == true
        local v6, v7 = GhostVisibility.isGhostInRange(LocalPlayer, CurrentCamera, matches)
        local alternative = IsRadstorm and IsRadstorm.Value or false

        if alternative and v6 and v7 then
            local v8 = calculateRadstormIntensity(v7)
            LightingManager.applyRadstormEffect(v8)
        elseif alternative and not v6 then
            LightingManager.applyRadstormEffect(0)
        elseif not alternative then
            LightingManager.removeRadstormEffect()
        end

        if alternative and track then
            if ReplicatedStorage.Disruption.Value and v6 then
                local PlaybackSpeed = calculatePlaybackSpeed(v7 or 0)
                track.Volume = 1
                track.PlaybackSpeed = PlaybackSpeed
                v4 = false
                v5 = false
            elseif not v4 then
                v4 = true
                TweenService:Create(
                    track,
                    TweenInfo.new(2, Enum.EasingStyle.Linear),
                    { Volume = 0 }
                ):Play()

                if not v5 then
                    v5 = true
                    TweenService:Create(
                        track,
                        TweenInfo.new(2, Enum.EasingStyle.Linear),
                        { PlaybackSpeed = 1 }
                    ):Play()
                end
            end
        end

        task.wait()
    end

    if track then
        track.Volume = 0
        track.PlaybackSpeed = 1
    end

    LightingManager.removeRadstormEffect()
end

local total = 0
local instance
local v9

local function getPresenceRumble() -- line: 190
    -- upvalues: v9 (ref), ReplicatedStorage (copy)

    if v9 and v9.Parent then
        return v9
    end

    local Foley = ReplicatedStorage.SFX:FindFirstChild("Foley")
    local instance = Foley and Foley:FindFirstChild("MapAmbience")
    local instance_1 = instance and instance:FindFirstChild("Rummage")
    local instance = instance_1 and instance_1:FindFirstChild("Ambient_Rumble1")

    if not instance then
        warn("[GhostPresence] Missing SFX.Foley.MapAmbience.Rummage.Ambient_Rumble1")

        return nil
    end

    local track = instance:Clone()
    track.Name = "GhostPresenceRumble"
    track.Looped = true
    track.Volume = 0
    track.Parent = script
    track:Play()
    v9 = track

    return track
end

local function getPresenceTarget() -- line: 212
    -- upvalues: LocalPlayer (copy), instance (ref)

    do
        local Dead = LocalPlayer:FindFirstChild("Dead")

        if not Dead or Dead.Value then
            return 0
        end

        if not instance or instance.Parent ~= workspace then
            instance = workspace:FindFirstChild("Ghost")
        end
    end
    local part = instance and instance:FindFirstChild("HumanoidRootPart")
    local Character = LocalPlayer.Character
    local part_1 = Character and Character:FindFirstChild("HumanoidRootPart")

    if not part or not part_1 then
        return 0
    end

    local clampedValue = math.clamp((40 - (part.Position - part_1.Position).Magnitude) / 32, 0, 1)

    return clampedValue * clampedValue * (3 - clampedValue * 2)
end

local function updatePresence(n1: number) -- line: 231
    -- upvalues: getPresenceTarget (copy), total (ref), getPresenceRumble (copy), v9 (ref)

    local minuend = getPresenceTarget()
    local choice = if minuend > total then 4 else 1.5
    total += (minuend - total) * (1 - math.exp(-choice * n1))

    if total < 0.005 and minuend == 0 then
        total = 0
    end

    local choice = if total > 0 then getPresenceRumble() else v9

    if choice then
        choice.Volume = total * 0.6
    end
end

RunService.RenderStepped:Connect(updatePresence)
Heartbeat:Play()
task.spawn(runHeartbeatLoop)

local function setupRadioactiveSound() -- line: 250
    -- upvalues: track (ref), ReplicatedStorage (copy)

    if not track then
        local Radioactive = ReplicatedStorage.SFX:FindFirstChild("radioactive")

        if Radioactive then
            track = Radioactive:Clone()
            track.Parent = script
            track.Volume = 0
            track.Looped = true
            track:Play()
        end
    end
end

local function cleanupRadioactiveSound() -- line: 263
    -- upvalues: track (ref)

    if track then
        track:Stop()
        track:Destroy()
        track = nil
    end
end

ReplicatedStorage:WaitForChild("Disruption").Changed:Connect(function() -- line: 271
    -- upvalues: LocalPlayer (copy), Value (ref), ReplicatedStorage (copy)

    if LocalPlayer.Dead.Value then
        return
    end

    Value = ReplicatedStorage.Disruption.Value
    Update()
end)

if IsRadstorm then
    IsRadstorm.Changed:Connect(function() -- line: 278
        -- upvalues: IsRadstorm (copy), track (ref), ReplicatedStorage (copy), LightingManager (copy), cleanupRadioactiveSound (copy)

        if IsRadstorm.Value then
            if not track then
                local Radioactive = ReplicatedStorage.SFX:FindFirstChild("radioactive")

                if Radioactive then
                    track = Radioactive:Clone()
                    track.Parent = script
                    track.Volume = 0
                    track.Looped = true
                    track:Play()
                end
            end
        else
            cleanupRadioactiveSound()

            if not ReplicatedStorage.Disruption.Value then
                LightingManager.removeRadstormEffect()
            end
        end
    end)

    if IsRadstorm.Value and not track then
        local Radioactive = ReplicatedStorage.SFX:FindFirstChild("radioactive")

        if Radioactive then
            track = Radioactive:Clone()
            track.Parent = script
            track.Volume = 0
            track.Looped = true
            track:Play()
        end
    end
end
