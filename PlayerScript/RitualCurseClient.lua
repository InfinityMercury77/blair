-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local PlayerRelayKeys = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("PlayerRelayKeys")
)
local LocalPlayer = Players.LocalPlayer
local SFX = ReplicatedStorage:WaitForChild("SFX")
local RitualCurse_Folder = Instance.new("Folder")
RitualCurse_Folder.Name = "RitualCurse"
RitualCurse_Folder.Parent = SoundService

local function findSound(...) -- line: 46
    -- upvalues: SFX (copy)

    local instance = SFX

    for _, val in { ... } do
        instance = instance and instance:FindFirstChild(val)
    end

    if instance and instance:IsA("Sound") then
        return instance
    end

    warn(`[RitualCurse] Missing SFX.{table.concat({ ... }, ".")}`)

    return nil
end

local v1 = findSound("Death", "HorrorRiser")
local v2 = findSound("Ritual", "BOOM-Simple Ambient Thump 04")
local v3 = findSound("Ritual", "Horror Drum hit")
local v4 = findSound("Ritual", "Horror Drum Hit")
local v5 = findSound("GhostSinging", "Male", "CreepyHumming2")
local RitualHeartbeat_Sound = Instance.new("Sound")
RitualHeartbeat_Sound.Name = "RitualHeartbeat"
RitualHeartbeat_Sound.SoundId = "rbxassetid://91850156685798"

local function playOneShot(instance: userdata?, Volume: number, n1: number?) -- line: 68
    -- upvalues: RitualCurse_Folder (copy)

    if not instance then
        return
    end

    local track = instance:Clone()
    track.Looped = false
    track.Volume = Volume
    track.PlaybackSpeed = n1 or 1
    track.Parent = RitualCurse_Folder
    track.Ended:Once(function() -- line: 77
        -- upvalues: track (copy)

        track:Destroy()
    end)
    track:Play()
    task.delay(12, function() -- line: 81
        -- upvalues: track (copy)

        if track.Parent then
            track:Destroy()
        end
    end)
end

local function makeLoop(instance: userdata?, Name: string) -- line: 88
    -- upvalues: RitualCurse_Folder (copy)

    if not instance then
        return nil
    end

    local v6 = instance:Clone()
    v6.Name = Name
    v6.Looped = true
    v6.Volume = 0
    v6.Parent = RitualCurse_Folder

    return v6
end

local function getCurseLevel() -- line: 100
    -- upvalues: LocalPlayer (copy), PlayerRelayKeys (copy)

    return LocalPlayer:GetAttribute(PlayerRelayKeys.CurseLevel) or 0
end

local function isDead() -- line: 104
    -- upvalues: LocalPlayer (copy)

    local Dead = LocalPlayer:FindFirstChild("Dead")

    return Dead ~= nil and Dead.Value
end

local connection
local v7

local function applyHush(u1: userdata) -- line: 115
    -- upvalues: LocalPlayer (copy), PlayerRelayKeys (copy), getCurseLevel (copy)

    local Parent = u1.Parent

    if not Parent or Parent.Name ~= "LeftFoot" and Parent.Name ~= "RightFoot" then
        return
    end

    local alternative = getCurseLevel()

    if alternative < 33 or LocalPlayer:GetAttribute(PlayerRelayKeys.CurseHunt) ~= true then
        return
    end

    local sum = math.clamp((alternative - 33) / 67, 0, 1) * -18 + 32
    u1.RollOffMaxDistance = math.min(u1.RollOffMaxDistance, sum)
    u1.RollOffMinDistance = math.min(u1.RollOffMinDistance, sum * 0.25)
end

local function watchGhostFootsteps() -- line: 130
    -- upvalues: v7 (ref), connection (ref), applyHush (copy)

    local Ghost = workspace:FindFirstChild("Ghost")

    if Ghost == v7 then
        return
    end

    if connection then
        connection:Disconnect()
        connection = nil
    end

    v7 = Ghost

    if Ghost then
        connection = Ghost.DescendantAdded:Connect(function(descendant: Instance) -- line: 141
            -- upvalues: applyHush (copy)

            if descendant:IsA("Sound") then
                applyHush(descendant)
            end
        end)
    end
end

local function stopHush() -- line: 149
    -- upvalues: connection (ref), v7 (ref)

    if connection then
        connection:Disconnect()
        connection = nil
    end

    v7 = nil
end

local minuend = 0
local total = 0
local total_1 = 0
local count = 0
local v8 = false
local track
local instance
local instance_1

local function getScreenEffects() -- line: 169
    -- upvalues: instance (ref), instance_1 (ref)

    local CurrentCamera = workspace.CurrentCamera

    if not instance or instance.Parent ~= CurrentCamera then
        if instance then
            instance:Destroy()
        end

        instance = Instance.new("BlurEffect")
        instance.Name = "RitualCurseBlur"
        instance.Size = 0
        instance.Parent = CurrentCamera
    end

    if not instance_1 or instance_1.Parent ~= CurrentCamera then
        if instance_1 then
            instance_1:Destroy()
        end

        instance_1 = Instance.new("ColorCorrectionEffect")
        instance_1.Name = "RitualCurseDim"
        instance_1.Parent = CurrentCamera
    end

    return instance, instance_1
end

local function clearScreenEffects() -- line: 191
    -- upvalues: instance (ref), instance_1 (ref)

    if instance then
        instance:Destroy()
        instance = nil
    end

    if instance_1 then
        instance_1:Destroy()
        instance_1 = nil
    end
end

local function onBeat(n2: number) -- line: 202
    -- upvalues: count (ref), playOneShot (copy), RitualHeartbeat_Sound (copy), v4 (copy), v2 (copy), v3 (copy)

    count += 1

    if n2 >= 0.94 and count % 3 == 0 then
        return
    end

    playOneShot(RitualHeartbeat_Sound, n2 * 0.4 + 0.6, n2 * 0.15 + 1)

    if n2 >= 0.94 then
        return
    end

    local choice = if n2 >= 0.75 then 2 else 4

    if count % choice == 1 then
        playOneShot(v4, n2 * 0.3 + 0.35, 1)
    end

    if n2 >= 0.25 and (n2 >= 0.5 or count % 2 == 0) then
        playOneShot(v2, n2 * 0.25 + 0.35, 1)
    end

    if n2 >= 0.5 and (n2 >= 0.75 or count % 2 == 0) then
        playOneShot(v3, n2 * 0.3 + 0.4, 1)
    end
end

local function stopSong() -- line: 231
    -- upvalues: total (ref), total_1 (ref), count (ref), v8 (ref), track (ref), instance (ref), instance_1 (ref), clearScreenEffects (copy)

    total = 0
    total_1 = 0
    count = 0
    v8 = false

    if track then
        track:Destroy()
        track = nil
    end

    clearScreenEffects()
end

local function updateSong(n3: number) -- line: 243
    -- upvalues: total (ref), minuend (ref), total_1 (ref), count (ref), v8 (ref), track (ref), instance (ref), instance_1 (ref), onBeat (copy), v5 (copy), RitualCurse_Folder (copy), playOneShot (copy), v1 (copy), getScreenEffects (copy), stopSong (copy), makeLoop (copy)

    total += (minuend - total) * (1 - math.exp(n3 * -6))

    if minuend <= 0 and total < 0.005 then
        stopSong()

        return
    end

    local clampedValue = math.clamp(total, 0, 1)
    local sum = clampedValue * 90 + 70
    total_1 += n3
    local quotient = 60 / sum

    if quotient <= total_1 then
        total_1 -= quotient

        if quotient < total_1 then
            total_1 = 0
        end

        onBeat(clampedValue)
    end

    if not track then
        track = makeLoop(v5, "RitualChant")

        if track then
            track:Play()
        end
    end

    if track then
        local choice = if clampedValue >= 0.94 then 0 else math.clamp(
            (clampedValue - 0.25) / 0.25,
            0,
            1
        )
        track.Volume = choice * 0.55
        track.PlaybackSpeed = clampedValue * 0.25 + 0.85
    end

    if clampedValue >= 0.75 and not v8 then
        v8 = true
        playOneShot(v1, 0.5, 1)
    elseif clampedValue < 0.5 then
        v8 = false
    end

    local v9, v10 = getScreenEffects()
    v9.Size = math.clamp((clampedValue - 0.25) / 0.75, 0, 1) ^ 1.3 * 40
    local clampedValue_1 = math.clamp((clampedValue - 0.5) / 0.5, 0, 1)
    v10.Brightness = clampedValue_1 * -0.25
    v10.Saturation = clampedValue * -0.7
    v10.Contrast = clampedValue_1 * 0.15
end

LocalPlayer:GetAttributeChangedSignal(PlayerRelayKeys.CurseSong):Connect(function() -- line: 290
    -- upvalues: minuend (ref), LocalPlayer (copy), PlayerRelayKeys (copy)

    minuend = LocalPlayer:GetAttribute(PlayerRelayKeys.CurseSong) or 0
end)

local function watchDeath() -- line: 297
    -- upvalues: LocalPlayer (copy), connection (ref), v7 (ref), minuend (ref), total (ref), total_1 (ref), count (ref), v8 (ref), track (ref), instance (ref), instance_1 (ref), stopSong (copy), stopHush (copy)

    local Dead = LocalPlayer:WaitForChild("Dead", 30)

    if not Dead then
        return
    end

    Dead.Changed:Connect(function() -- line: 302
        -- upvalues: Dead (copy), connection (ref), v7 (ref), minuend (ref), total (ref), total_1 (ref), count (ref), v8 (ref), track (ref), instance (ref), instance_1 (ref), stopSong (copy), stopHush (copy)

        if not Dead.Value then
            return
        end

        stopHush()
        minuend = 0
        stopSong()
    end)
end

task.spawn(watchDeath)
RunService.RenderStepped:Connect(function(deltaTime: number) -- line: 315
    -- upvalues: LocalPlayer (copy), PlayerRelayKeys (copy), watchGhostFootsteps (copy), v7 (ref), connection (ref), minuend (ref), total (ref), total_1 (ref), count (ref), v8 (ref), track (ref), instance (ref), instance_1 (ref), updateSong (copy), isDead (copy), stopHush (copy)

    if LocalPlayer:GetAttribute(PlayerRelayKeys.CurseHunt) == true and not isDead() then
        watchGhostFootsteps()
    elseif v7 or connection then
        stopHush()
    end

    if minuend > 0 or total > 0 then
        if isDead() then
            minuend = 0
            total = 0
            total_1 = 0
            count = 0
            v8 = false

            if track then
                track:Destroy()
                track = nil
            end

            if instance then
                instance:Destroy()
                instance = nil
            end

            if instance_1 then
                instance_1:Destroy()
                instance_1 = nil
            end
        else
            updateSong(deltaTime)
        end
    end
end)
