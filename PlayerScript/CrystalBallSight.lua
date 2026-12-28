-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local CrystalSight = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("CrystalSight")
)
local LocalPlayer = Players.LocalPlayer
local color = Color3.fromRGB(140, 95, 255)
local instance
local instance_1
local total = 0
local connection

local function ensureSightEffects() -- line: 45
    -- upvalues: instance (ref), Lighting (copy), instance_1 (ref), SoundService (copy)

    if not instance or not instance.Parent then
        local CrystalBallSightColor_ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")
        CrystalBallSightColor_ColorCorrectionEffect.Name = "CrystalBallSightColor"
        CrystalBallSightColor_ColorCorrectionEffect.Parent = Lighting
        instance = CrystalBallSightColor_ColorCorrectionEffect
    end

    if not instance_1 or not instance_1.Parent then
        local CrystalBallRinging_Sound = Instance.new("Sound")
        CrystalBallRinging_Sound.Name = "CrystalBallRinging"
        CrystalBallRinging_Sound.SoundId = "rbxassetid://9125604415"
        CrystalBallRinging_Sound.Looped = true
        CrystalBallRinging_Sound.PlaybackSpeed = 0.8
        CrystalBallRinging_Sound.Volume = 0
        CrystalBallRinging_Sound.Parent = SoundService
        instance_1 = CrystalBallRinging_Sound
    end
end

local function clearSightEffects() -- line: 64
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

local function applySight(n1: number) -- line: 75
    -- upvalues: ensureSightEffects (copy), instance (ref), instance_1 (ref)

    ensureSightEffects()
    local v1 = instance

    if v1 then
        v1.Saturation = n1 * -0.6
        v1.Contrast = n1 * 0.1
    end

    local track = instance_1

    if track then
        local Volume = math.max(0, (n1 - 0.35) / 0.65) * 0.22
        track.Volume = Volume

        if Volume > 0 and not track.IsPlaying then
            track:Play()
        elseif Volume <= 0 and track.IsPlaying then
            track:Stop()
        end
    end
end

local function stepSight(n2: number) -- line: 94
    -- upvalues: CrystalSight (copy), LocalPlayer (copy), total (ref), instance (ref), instance_1 (ref), connection (ref), applySight (copy), clearSightEffects (copy)

    local minuend = CrystalSight.Level(LocalPlayer)
    total += (minuend - total) * math.min(1, n2 * 4)

    if minuend <= 0 and total < 0.005 then
        total = 0
        clearSightEffects()

        if connection then
            connection:Disconnect()
            connection = nil
        end
    else
        applySight(total)
    end
end

local function watchSight() -- line: 110
    -- upvalues: connection (ref), CrystalSight (copy), LocalPlayer (copy), RunService (copy), stepSight (copy)

    if connection or CrystalSight.Level(LocalPlayer) <= 0 then
        return
    end

    connection = RunService.RenderStepped:Connect(stepSight)
end

for _, val in { "CrystalSight", "CrystalSightAt" } do
    LocalPlayer:GetAttributeChangedSignal(val):Connect(watchSight)
end

watchSight()
local instance
local count = 0

local function floorPoint(vec1: Vector3, t1: {[any]: any}) -- line: 129
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = t1
    raycastParams.IgnoreWater = true
    local raycastResult = workspace:Raycast(
        vec1 + Vector3.new(0, 2, 0),
        Vector3.new(0, -12, 0),
        raycastParams
    )

    if raycastResult then
        return raycastResult.Position
    end

    return nil
end

local function trailPart(Name: string, Size: Vector3, u1: CFrame, Color: Color3, Parent: userdata) -- line: 141
    local Part = Instance.new("Part")
    Part.Name = Name
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Material = Enum.Material.Neon
    Part.Color = Color
    Part.Size = Size
    Part.CFrame = u1
    Part.Transparency = 1
    Part.Parent = Parent

    return Part
end

local function clearTrail() -- line: 158
    -- upvalues: count (ref), instance (ref)

    count += 1

    if instance then
        instance:Destroy()
        instance = nil
    end
end

local function drawEcho(arg1) -- line: 168
    -- upvalues: count (ref), instance (ref), Players (copy), color (copy), SoundService (copy), Debris (copy), RunService (copy), trailPart (copy), clearTrail (copy)

    if typeof(arg1) ~= "table" then
        return
    end

    clearTrail()
    local v2 = count
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local CrystalBallEcho_Folder = Instance.new("Folder")
    CrystalBallEcho_Folder.Name = "CrystalBallEcho"
    CrystalBallEcho_Folder.Parent = CurrentCamera
    instance = CrystalBallEcho_Folder
    local list = { CrystalBallEcho_Folder }

    for _, player in Players:GetPlayers() do
        if player.Character then
            table.insert(list, player.Character)
        end
    end

    local list_1 = {}
    local Hunt = arg1.hunt

    if typeof(Hunt) == "table" and typeof(Hunt.points) == "table" then
        local alternative
        local order = 0

        for _, val in Hunt.points do
            if typeof(val) == "Vector3" then
                local raycastParams = RaycastParams.new()
                raycastParams.FilterType = Enum.RaycastFilterType.Exclude
                raycastParams.FilterDescendantsInstances = list
                raycastParams.IgnoreWater = true
                local raycastResult = workspace:Raycast(
                    val + Vector3.new(0, 2, 0),
                    Vector3.new(0, -12, 0),
                    raycastParams
                )
                local choice = if raycastResult then raycastResult.Position else nil

                if
                    choice
                    and alternative
                    and (choice - alternative).Magnitude > 0.3
                    and (choice - alternative).Magnitude < 20
                then
                    local sum = (choice + alternative) / 2 + Vector3.new(0, 0.06, 0)
                    local part = trailPart(
                        "Trail",
                        Vector3.new(0.7, 0.05, (choice - alternative).Magnitude + 0.35),
                        CFrame.lookAt(sum, choice + Vector3.new(0, 0.06, 0)),
                        color,
                        CrystalBallEcho_Folder
                    )
                    order += 1
                    table.insert(list_1, { part = part, base = 0.55, order = order })
                end

                alternative = choice or alternative
            end
        end
    end

    if #list_1 == 0 then
        CrystalBallEcho_Folder:Destroy()
        instance = nil

        return
    end

    do
        local Sound = Instance.new("Sound")
        Sound.SoundId = "rbxassetid://9125604415"
        Sound.Volume = 0.35
        Sound.Parent = SoundService
        Sound:Play()
        Debris:AddItem(Sound, 10)
    end
    local clockTime = os.clock()
    local RenderSteppedConnection
    RenderSteppedConnection = RunService.RenderStepped:Connect(function() -- line: 226
        -- upvalues: v2 (copy), count (ref), CrystalBallEcho_Folder (copy), RenderSteppedConnection (ref), clockTime (copy), instance (ref), list_1 (copy), clearTrail (copy)

        if v2 ~= count or not CrystalBallEcho_Folder.Parent then
            RenderSteppedConnection:Disconnect()

            return
        end

        local difference = os.clock() - clockTime

        if difference >= 120 then
            RenderSteppedConnection:Disconnect()
            clearTrail()
        else
            local product = math.min(1, difference / 1.2) * math.min(1, (120 - difference) / 10)

            for _, val in list_1 do
                local choice = if val.order > 0 then (math.sin(difference * 2.2 - val.order * 0.35) + 1) * 0.12 else 0
                val.part.Transparency = 1 - (1 - val.base - choice) * product
            end
        end
    end)
end

local function onRemote(remoteEvent: userdata) -- line: 246
    -- upvalues: drawEcho (copy)

    remoteEvent.OnClientEvent:Connect(function(s1: string, arg2) -- line: 247
        -- upvalues: drawEcho (copy)

        if s1 == "Echo" then
            drawEcho(arg2)
        end
    end)
end

local Remotes = ReplicatedStorage:WaitForChild("Remotes", 30)

if Remotes then
    local CrystalBall = Remotes:FindFirstChild("CrystalBall")

    if CrystalBall and CrystalBall:IsA("RemoteEvent") then
        onRemote(CrystalBall)
    else
        local ChildAddedConnection
        ChildAddedConnection = Remotes.ChildAdded:Connect(function(child: Instance) -- line: 261
            -- upvalues: ChildAddedConnection (ref), drawEcho (copy), onRemote (copy)

            if child.Name == "CrystalBall" and child:IsA("RemoteEvent") then
                ChildAddedConnection:Disconnect()
                onRemote(child)
            end
        end)
    end
end

LocalPlayer.CharacterAdded:Connect(clearTrail)
local dictionary = {
    OccultHum = { 0, 4 },
    OccultBreath = { 4, 5 },
    OccultChoir = { 9, 6 },
    OccultWail = { 16, 8 }
}
local tbl = {}
local connection

local function number(u2: userdata, s2: string) -- line: 314
    local attribute = u2:GetAttribute(s2)

    return if typeof(attribute) == "number" then attribute else 0
end

local function silence(t2: {[any]: any}) -- line: 319
    for key, val in t2.sounds do
        t2.volumes[key] = 0
        val.Volume = 0

        if val.IsPlaying then
            val:Stop()
        end
    end
end

local function targets(t3: {[any]: any}, n3: number, n4: number) -- line: 329
    -- upvalues: dictionary (copy), number (copy)

    local Tool = t3.tool
    local conditional = Tool.Parent ~= nil and Tool.Parent:FindFirstChildOfClass("Humanoid") ~= nil
    local matches = Tool:GetAttribute("Broken") == true
    local matches_1 = Tool:GetAttribute("IsViewing") == true
    local choice = number(Tool, "Stage")
    local choice_1 = number(Tool, "Strain")
    local choice_2 = number(Tool, "GhostNear")
    local GazeStartedAt = Tool:GetAttribute("GazeStartedAt")
    local choice_3 = if matches_1 and typeof(GazeStartedAt) == "number" then math.max(
        0,
        workspace:GetServerTimeNow() - GazeStartedAt
    ) else 0
    t3.pressure += (number(Tool, "OmenPressure") - t3.pressure) * math.min(1, n3 * 1.5)
    local choice_4 = if choice >= 3 then t3.pressure else 0
    local difference = 1 - choice_1 * 0.35 * (math.sin(n4 * (choice_1 * 10 + 4)) * 0.5 + 0.5)
    local minimum = math.min(1, choice_3 / 0.8)

    if conditional and not matches then
        t3.heldSince = t3.heldSince or n4
    else
        t3.heldSince = nil
    end

    local choice_5 = if t3.heldSince then n4 - t3.heldSince else 0
    local dictionary_1 = {
        Rumble = if conditional and not matches then math.min(1, choice_5 / 45) * 0.55 + math.min(
            1,
            choice_3 / 15
        ) * 0.44999999999999996 else 0,
        Hold = if not conditional or matches or matches_1 then 0 else 1,
        Scry = if matches_1 and not matches then minimum * (choice_2 * 0.45 + 0.55) * (if choice >= 2 then 0.45 else 1) * difference else 0,
        Echo = if matches_1 and choice == 2 then difference
            elseif matches_1 and choice >= 3 then difference * 0.3
            else 0,
        ["OmenCalm"] = if matches_1 and choice >= 3 then math.max(0, 1 - choice_4 / 0.45) else 0,
        OmenUneasy = if not (matches_1 and choice >= 3) then 0
            elseif choice_4 < 0.45 then choice_4 / 0.45
            else math.max(0, 1 - (choice_4 - 0.45) / 0.4),
        OmenDanger = if matches_1 and choice >= 3 then math.max(0, (choice_4 - 0.45) / 0.55) else 0
    }
    local difference = 1 - math.min(0.5, choice_3 / 40) * (math.sin(
        n4 * 0.8 * 3.141592653589793 * 2
    ) * 0.5 + 0.5)

    for key, val in dictionary do
        dictionary_1[key] = if matches_1 and not matches then math.clamp(
            (choice_3 - val[1]) / val[2],
            0,
            1
        ) * difference else 0
    end

    local PlaybackSpeed = 1 - math.min(choice_3, 30) * 0.2 / 30 - choice_1 * 0.06
    local Sounds = t3.sounds

    for key in dictionary do
        local v3 = Sounds[key]

        if v3 then
            v3.PlaybackSpeed = PlaybackSpeed
        end
    end

    local Rumble = Sounds.Rumble

    if Rumble then
        Rumble.PlaybackSpeed = 0.8 - math.min(choice_5, 60) * 0.15 / 60 - choice_1 * 0.05
    end

    local Scry = Sounds.Scry

    if Scry then
        Scry.PlaybackSpeed = math.min(choice_3, 10) * 0.12 / 10 + 0.9 + choice_2 * 0.12 - choice_1 * 0.08
    end

    local Echo = Sounds.Echo

    if Echo then
        Echo.PlaybackSpeed = 1 - choice_1 * 0.12
    end

    local OmenDanger = Sounds.OmenDanger

    if OmenDanger then
        OmenDanger.PlaybackSpeed = 1 + math.sin(n4 * 1.7) * 0.05 * dictionary_1.OmenDanger - choice_1 * 0.06
    end

    return dictionary_1
end

local dictionary = {
    Hold = 0.2,
    Scry = 0.5,
    Echo = 0.5,
    OmenCalm = 0.45,
    OmenUneasy = 0.45,
    OmenDanger = 0.65,
    OccultHum = 0.4,
    OccultBreath = 0.35,
    OccultChoir = 0.45,
    OccultWail = 0.22,
    Rumble = 0.6
}

local function stepVoice(t4: {[any]: any}, n5: number, n6: number, vec2: Vector3) -- line: 403
    -- upvalues: silence (copy), targets (copy), dictionary (copy), LocalPlayer (copy), total (ref)

    if (t4.handle.Position - vec2).Magnitude > 70 then
        silence(t4)

        return
    end

    local dictionary_1 = targets(t4, n5, n6)
    do
        local minimum = math.min(1, n5 * 5)

        for key, val in t4.sounds do
            local total = t4.volumes[key] or 0
            total += ((dictionary_1[key] or 0) - total) * minimum
            t4.volumes[key] = total
            local Volume = total * (dictionary[key] or 0.5)
            val.Volume = Volume

            if Volume > 0.005 and not val.IsPlaying then
                val:Play()
            elseif Volume <= 0.005 and (dictionary_1[key] or 0) <= 0 and val.IsPlaying then
                val:Stop()
            end
        end
    end
    local Parent = t4.tool.Parent
    local choice = if Parent ~= nil and Parent == LocalPlayer.Character then total else 0

    for _, val in t4.muffle do
        val.HighGain = choice * -28
        val.MidGain = choice * -8
    end
end

local function stepVoices(n7: number) -- line: 432
    -- upvalues: tbl (copy), stepVoice (copy)

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local clockTime = os.clock()
    local Position = CurrentCamera.CFrame.Position

    for _, val in tbl do
        stepVoice(val, n7, clockTime, Position)
    end
end

local array = {
    "Hold",
    "Scry",
    "Echo",
    "OmenCalm",
    "OmenUneasy",
    "OmenDanger",
    "OccultHum",
    "OccultBreath",
    "OccultChoir",
    "OccultWail",
    "Rumble"
}

local function addVoice(instance: userdata) -- line: 444
    -- upvalues: tbl (copy), array (copy), connection (ref), RunService (copy), stepVoices (copy)

    if not instance:IsA("Tool") or tbl[instance] then
        return
    end

    local Handle = instance:WaitForChild("Handle", 10)

    if not Handle or not Handle:IsA("BasePart") or not instance:HasTag("CrystalBall") then
        return
    end

    local dictionary = {
        tool = instance,
        handle = Handle,
        sounds = {},
        volumes = {},
        pressure = 0,
        muffle = {}
    }

    for _, val in array do
        local instance = Handle:FindFirstChild(val)

        if instance and instance:IsA("Sound") then
            dictionary.sounds[val] = instance
            dictionary.volumes[val] = 0
            instance.Looped = true
            local CrystalBallFog_EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")
            CrystalBallFog_EqualizerSoundEffect.Name = "CrystalBallFog"
            CrystalBallFog_EqualizerSoundEffect.HighGain = 0
            CrystalBallFog_EqualizerSoundEffect.MidGain = 0
            CrystalBallFog_EqualizerSoundEffect.LowGain = 0
            CrystalBallFog_EqualizerSoundEffect.Parent = instance
            table.insert(dictionary.muffle, CrystalBallFog_EqualizerSoundEffect)
        end
    end

    tbl[instance] = dictionary

    if not connection then
        connection = RunService.Heartbeat:Connect(stepVoices)
    end
end

local function removeVoice(u3: userdata) -- line: 475
    -- upvalues: tbl (copy), silence (copy), connection (ref)

    local v4 = tbl[u3]

    if not v4 then
        return
    end

    silence(v4)

    for _, val in v4.muffle do
        val:Destroy()
    end

    tbl[u3] = nil

    if next(tbl) == nil and connection then
        connection:Disconnect()
        connection = nil
    end
end

CollectionService:GetInstanceAddedSignal("CrystalBall"):Connect(function(arg3) -- line: 491
    -- upvalues: addVoice (copy)

    task.spawn(addVoice, arg3)
end)
CollectionService:GetInstanceRemovedSignal("CrystalBall"):Connect(removeVoice)

for _, tagged in CollectionService:GetTagged("CrystalBall") do
    task.spawn(addVoice, tagged)
end
