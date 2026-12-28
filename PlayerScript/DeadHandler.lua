-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Assets = ReplicatedStorage.Assets
local Workspace = game:GetService("Workspace")
local LightingManager = require(ReplicatedStorage.ReplicatedModules.LightingManager)
local DeathSequence = require(ReplicatedStorage.ReplicatedModules.DeathSequence)
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Afterlife_Sound = Instance.new("Sound")
Afterlife_Sound.SoundId = "rbxassetid://9125351901"
Afterlife_Sound.Name = "Afterlife"
Afterlife_Sound.Looped = true
Afterlife_Sound.Volume = 0
Afterlife_Sound.Parent = script
local track

local function fadeAfterlifeMusic(b1: boolean) -- line: 42
    -- upvalues: track (ref), Afterlife_Sound (copy), TweenService (copy)

    if track then
        track:Cancel()
        track = nil
    end

    if b1 then
        if not Afterlife_Sound.IsPlaying then
            Afterlife_Sound.Volume = 0
            Afterlife_Sound:Play()
        end

        track = TweenService:Create(
            Afterlife_Sound,
            TweenInfo.new(5, Enum.EasingStyle.Sine),
            { Volume = 0.5 }
        )
        track:Play()

        return
    end

    if not Afterlife_Sound.IsPlaying then
        return
    end

    local track_1 = TweenService:Create(Afterlife_Sound, TweenInfo.new(1.2), { Volume = 0 })
    track = track_1
    track_1.Completed:Once(function(arg1) -- line: 60
        -- upvalues: track (ref), track_1 (copy), Afterlife_Sound (copy)

        if arg1 == Enum.PlaybackState.Completed and track == track_1 then
            Afterlife_Sound:Stop()
        end
    end)
    track_1:Play()
end

local function waitForAfterlifeCharacter(u1: userdata?) -- line: 71
    -- upvalues: LocalPlayer (copy)

    local sum = os.clock() + 12

    while sum > os.clock() do
        do
            local Dead = LocalPlayer:FindFirstChild("Dead")

            if not Dead or not Dead.Value then
                return
            end
        end
        local Character = LocalPlayer.Character

        if Character and Character ~= u1 and Character:FindFirstChild("HumanoidRootPart") then
            return
        end

        task.wait(0.1)
    end
end

local count = 0
local count_1 = 0

local function playerHasDyingFlag() -- line: 89
    -- upvalues: LocalPlayer (copy)

    return LocalPlayer:GetAttribute("dying") == true or LocalPlayer:GetAttribute("Dying") == true
end

local function waitUntilDyingFlagOrTimeout() -- line: 94
    -- upvalues: LocalPlayer (copy), playerHasDyingFlag (copy)

    local sum = os.clock() + 6

    while sum > os.clock() do
        if playerHasDyingFlag() then
            return true
        end

        task.wait(0.05)
    end

    return (playerHasDyingFlag())
end

local dictionary = {
    ["Video Camera"] = true,
    ["EMF Reader"] = true,
    Thermometer = true,
    Flashlight = true,
    Crucifix = true,
    ["Ghost Writing Book"] = true,
    Glowstick = true,
    ["Incense Burner"] = true,
    Lighter = true,
    Laptop = true,
    ["Parabolic Microphone"] = true,
    ["Photo Camera"] = true,
    Salt = true,
    ["Sanity Soda"] = true,
    ["Spirit Box"] = true,
    ["Strong Flashlight"] = true,
    ["Strongest Flashlight"] = true,
    ["Tarot Cards"] = true,
    ["UV Light"] = true,
    UsedCrucifix = true,
    MP7 = true,
    Holylamp = true,
    ["Trail Camera"] = true,
    ["SLS Camera"] = true
}

local function cloneDragDetector(Parent) -- line: 133
    -- upvalues: Assets (copy)

    local PlayerDrag = Assets:FindFirstChild("PlayerDrag")

    if PlayerDrag then
        local v1 = PlayerDrag:Clone()
        v1.Parent = Parent
        v1.Enabled = true

        return
    end
end

local function removeDragDetectors() -- line: 145
    -- upvalues: Workspace (copy)

    for _, child in pairs(Workspace:FindFirstChild("Map"):FindFirstChild("Items"):GetChildren()) do
        local DragDetector = child:FindFirstChildOfClass("DragDetector")

        if DragDetector then
            DragDetector:Destroy()
        end
    end
end

local function updateDragDetectors() -- line: 155
    -- upvalues: Workspace (copy), dictionary (copy), Assets (copy), cloneDragDetector (copy)

    local Items = Workspace:FindFirstChild("Map"):FindFirstChild("Items")

    if Items then
        for _, child in ipairs(Items:GetChildren()) do
            if not (dictionary[child.Name] or child:FindFirstChildOfClass("DragDetector")) then
                cloneDragDetector(child)
            end
        end

        return
    end
end

local list = {}
local list_1 = {}
local count_2 = 0

local function cleanupAfterlifeEffects() -- line: 178
    -- upvalues: count_2 (ref), list (copy), list_1 (copy)

    count_2 += 1

    for _, val in ipairs(list) do
        if val.Parent then
            val:Destroy()
        end
    end

    table.clear(list)

    for _, val in ipairs(list_1) do
        if val.Parent then
            val:Stop()
            val:Destroy()
        end
    end

    table.clear(list_1)
end

local function getZonesFolder() -- line: 197
    local Map = workspace:FindFirstChild("Map")

    if not Map then
        return nil
    end

    return Map:FindFirstChild("Zones")
end

local function shouldAttachSoulsToPart(u2: userdata, u3: userdata?) -- line: 205
    if u3 and u2:IsDescendantOf(u3) then
        return false
    end

    return true
end

local function attachSoulsToZoneParts() -- line: 212
    -- upvalues: ReplicatedStorage (copy), list (copy), getZonesFolder (copy), shouldAttachSoulsToPart (copy)

    local instance = getZonesFolder()

    if not instance then
        return
    end

    local Particles = ReplicatedStorage.Assets:FindFirstChild("Particles")
    local instance_1 = Particles and Particles:FindFirstChild("Souls")

    if not instance_1 then
        return
    end

    local Hitboxes = instance:FindFirstChild("Hitboxes")

    for _, descendant in ipairs(instance:GetDescendants()) do
        if descendant:IsA("BasePart") and shouldAttachSoulsToPart(descendant, Hitboxes) then
            local instance = instance_1:Clone()
            instance.Parent = descendant

            if instance:IsA("ParticleEmitter") then
                instance.Enabled = true
            else
                for _, descendant in ipairs(instance:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true
                    end
                end
            end

            table.insert(list, instance)
        end
    end
end

local function getNearestZonePartToPlayer() -- line: 244
    -- upvalues: LocalPlayer (copy), getZonesFolder (copy), shouldAttachSoulsToPart (copy)

    local Character = LocalPlayer.Character

    if not Character then
        return nil
    end

    local part = Character:FindFirstChild("HumanoidRootPart") or Character.PrimaryPart

    if not part then
        return nil
    end

    local instance = getZonesFolder()

    if not instance then
        return nil
    end

    local Hitboxes = instance:FindFirstChild("Hitboxes")
    local Position = part.Position
    local v2
    local v3 = math.huge

    for _, descendant in ipairs(instance:GetDescendants()) do
        if descendant:IsA("BasePart") and shouldAttachSoulsToPart(descendant, Hitboxes) then
            local Magnitude = (descendant.Position - Position).Magnitude

            if v3 > Magnitude then
                v3 = Magnitude
                v2 = descendant
            end
        end
    end

    return v2
end

local function playRandomAfterlifeAmbient(n1: number) -- line: 280
    -- upvalues: ReplicatedStorage (copy), LocalPlayer (copy), count_2 (ref), getNearestZonePartToPlayer (copy), list_1 (copy)

    local SFX = ReplicatedStorage:FindFirstChild("SFX")
    local instance = SFX and SFX:FindFirstChild("AfterlifeAmbience")

    if not instance then
        return
    end

    SFX = {}

    for _, child in ipairs(instance:GetChildren()) do
        if child:IsA("Sound") then
            table.insert(SFX, child)
        end
    end

    if #SFX == 0 then
        return
    end

    do
        local Dead = LocalPlayer:FindFirstChild("Dead")

        if n1 ~= count_2 or not Dead or not Dead.Value then
            return
        end
    end
    local Parent = getNearestZonePartToPlayer()

    if not Parent then
        return
    end

    local track = SFX[math.random(1, #SFX)]:Clone()
    track.Looped = false
    track.Parent = Parent
    table.insert(list_1, track)
    track.Ended:Connect(function() -- line: 313
        -- upvalues: list_1 (copy), track (copy)

        for key, val in ipairs(list_1) do
            if val == track then
                table.remove(list_1, key)
                break
            end
        end

        if track.Parent then
            track:Destroy()
        end
    end)
    track:Play()
end

local function startAfterlifeAmbientLoop() -- line: 328
    -- upvalues: LocalPlayer (copy), count_2 (ref), playRandomAfterlifeAmbient (copy)

    do
        local Dead = LocalPlayer:FindFirstChild("Dead")

        if not Dead or not Dead.Value then
            return
        end

        count_2 += 1
    end
    local v4 = count_2
    task.spawn(function() -- line: 337
        -- upvalues: LocalPlayer (copy), v4 (copy), count_2 (ref), playRandomAfterlifeAmbient (copy)

        local Dead = LocalPlayer:WaitForChild("Dead")

        while Dead.Value and v4 == count_2 do
            task.wait(150)

            if not Dead.Value or v4 ~= count_2 then
                break
            end

            playRandomAfterlifeAmbient(v4)
        end
    end)
end

local function HandleDoor(_) -- line: 349
end

local function HandleSlidingWindows() -- line: 384
end

local lookup = {}

function updateDeath() -- line: 409
    -- upvalues: LocalPlayer (copy), count (ref), count_1 (ref), LightingManager (copy), waitUntilDyingFlagOrTimeout (copy), DeathSequence (copy), waitForAfterlifeCharacter (copy), track (ref), Afterlife_Sound (copy), TweenService (copy), count_2 (ref), playRandomAfterlifeAmbient (copy), PlayerGui (copy), lookup (copy), ReplicatedStorage (copy), updateDragDetectors (copy), Workspace (copy), dictionary (copy), Assets (copy), attachSoulsToZoneParts (copy), cleanupAfterlifeEffects (copy), fadeAfterlifeMusic (copy), removeDragDetectors (copy)

    local Dead = LocalPlayer:FindFirstChild("Dead")

    if Dead ~= nil and Dead.Value == true then
        if LocalPlayer:GetAttribute("AdminMode") or not Dead.Value then
            return
        end

        local alternative = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

        if not Dead.Value then
            return
        end

        count += 1
        count_1 += 1
        local v5 = count
        local v6 = count_1
        local matches = LocalPlayer:GetAttribute("RejoinAfterlife") == true

        if matches then
            LocalPlayer:SetAttribute("RejoinAfterlife", nil)
        end

        task.spawn(function() -- line: 437
            -- upvalues: LocalPlayer (copy), v5 (copy), count (ref), matches (copy), LightingManager (copy), waitUntilDyingFlagOrTimeout (copy), count_1 (ref), v6 (copy), DeathSequence (copy)

            do
                local Dead = LocalPlayer:FindFirstChild("Dead")

                if not Dead or not Dead.Value or v5 ~= count then
                    return
                end

                if matches then
                    LightingManager.tweenScreenToBlack({ duration = 0.35 })

                    return
                end

                waitUntilDyingFlagOrTimeout()
            end
            do
                local Dead = LocalPlayer:FindFirstChild("Dead")

                if not Dead or not Dead.Value or v5 ~= count then
                    return
                end

                task.wait(3)
            end
            local Dead = LocalPlayer:FindFirstChild("Dead")

            if
                not Dead
                or not Dead.Value
                or v5 ~= count
                or count_1 ~= v6
                or DeathSequence.isKillActive()
                or DeathSequence.isCardShowing()
            then
                return
            end

            LightingManager.tweenScreenToBlack({ duration = 1.35 })
        end)
        local v7 = alternative
        task.spawn(function() -- line: 474
            -- upvalues: matches (copy), waitForAfterlifeCharacter (copy), v7 (copy), DeathSequence (copy), LocalPlayer (copy), v5 (copy), count (ref), count_1 (ref), LightingManager (copy), track (ref), Afterlife_Sound (copy), TweenService (copy), count_2 (ref), playRandomAfterlifeAmbient (copy)

            if matches then
                task.wait(0.5)
            else
                waitForAfterlifeCharacter(v7)
                task.wait(0.5)
                DeathSequence.waitForCard(3.2)
            end

            local function stillThisAfterlife() -- line: 483
                -- upvalues: LocalPlayer (copy), v5 (copy), count (ref)

                local Dead = LocalPlayer:FindFirstChild("Dead")

                if not Dead or not Dead.Value then
                    print(
                        "[DeadHandler] Afterlife bundle skipped: Player.Dead is not true after delay."
                    )

                    return false
                end

                if v5 ~= count then
                    print(
                        "[DeadHandler] Afterlife bundle skipped: stale lighting session (revived or new death)."
                    )

                    return false
                end

                return true
            end

            if not stillThisAfterlife() then
                return
            end

            count_1 += 1

            if DeathSequence.isCardShowing() then
                DeathSequence.hideCard(0.9)
                task.wait(0.9)

                if not stillThisAfterlife() then
                    return
                end
            end

            LightingManager.applyAfterlifeWorldLighting()
            DeathSequence.applyVeil({ fade = 2.6, wake = not matches })
            LightingManager.tweenScreenFromBlack(
                { duration = 2.6, easingStyle = Enum.EasingStyle.Sine }
            )

            if track then
                track:Cancel()
                track = nil
            end

            if not Afterlife_Sound.IsPlaying then
                Afterlife_Sound.Volume = 0
                Afterlife_Sound:Play()
            end

            track = TweenService:Create(
                Afterlife_Sound,
                TweenInfo.new(5, Enum.EasingStyle.Sine),
                { Volume = 0.5 }
            )
            track:Play()
            local Dead = LocalPlayer:FindFirstChild("Dead")

            if Dead then
                if not Dead.Value then
                    return
                end

                count_2 += 1
                local v8 = count_2
                task.spawn(function() -- line: 337
                    -- upvalues: LocalPlayer (copy), v8 (copy), count_2 (ref), playRandomAfterlifeAmbient (copy)

                    local Dead = LocalPlayer:WaitForChild("Dead")

                    while Dead.Value and v8 == count_2 do
                        task.wait(150)

                        if not Dead.Value or v8 ~= count_2 then
                            break
                        end

                        playRandomAfterlifeAmbient(v8)
                    end
                end)
            end
        end)
        do
            local ToolBarGui = PlayerGui:FindFirstChild("ToolBarGui")

            if ToolBarGui and ToolBarGui:IsA("ScreenGui") then
                ToolBarGui.Enabled = false
            end

            for _, _ in pairs(workspace:FindFirstChild("Map"):FindFirstChild("Doors"):GetChildren()) do
            end
        end
        local Map = workspace:FindFirstChild("Map")
        local dictionary_1 = {
            Closet = true,
            Locker = true,
            WoodenStorageShed = true,
            Coffin = true
        }

        local function collectClosetLockerModels() -- line: 538
            -- upvalues: Map (copy), dictionary_1 (copy)

            local list = {}
            local instance = Map and Map:FindFirstChild("ClosetDoors")
            local instance_1 = Map and Map:FindFirstChild("Lockers")

            if
                instance and #instance:GetChildren() > 0
                or instance_1 and #instance_1:GetChildren() > 0
            then
                if instance then
                    for _, child in instance:GetChildren() do
                        table.insert(list, child)
                    end
                end

                if instance_1 then
                    for _, child in instance_1:GetChildren() do
                        table.insert(list, child)
                    end

                    return list
                end
            else
                local instance = Map and Map:FindFirstChild("HidingSpots")

                if instance then
                    for _, child in instance:GetChildren() do
                        if dictionary_1[child.Name] then
                            local firstChild = child:FindFirstChild(child.Name)

                            if firstChild then
                                table.insert(list, firstChild)
                            end
                        end
                    end
                end
            end

            return list
        end

        for _, _ in collectClosetLockerModels() do
        end

        do
            local FrontGate = workspace.Map.Doors:FindFirstChild("FrontGate")

            if FrontGate then
                lookup[FrontGate] = FrontGate.Parent
                FrontGate.Parent = ReplicatedStorage:WaitForChild("DoorStorage")
            end

            workspace:FindFirstChild("Map"):FindFirstChild("Doors").ChildAdded:Connect(
                function(_: Instance) -- line: 587
                end
            )
        end
        local conditional = Map and Map:FindFirstChild("ClosetDoors")

        if conditional then
            conditional.ChildAdded:Connect(function(_: Instance) -- line: 593
            end)
        end

        local conditional = Map and Map:FindFirstChild("Lockers")

        if conditional then
            conditional.ChildAdded:Connect(function(_: Instance) -- line: 600
            end)
        end

        do
            local Environment = workspace:FindFirstChild("Map"):FindFirstChild("Environment")

            if Environment then
                Environment.ChildAdded:Connect(function(child: Instance) -- line: 610
                    -- upvalues: lookup (copy), ReplicatedStorage (copy)

                    if child:IsA("BasePart") and child:FindFirstChild("SlidingDoor") then
                        lookup[child] = child.Parent
                        child.Parent = ReplicatedStorage:WaitForChild("DoorStorage")
                    end
                end)
            end
        end
        local Windows = workspace:FindFirstChild("Map"):FindFirstChild("Windows")

        if Windows then
            Windows.ChildAdded:Connect(function(child: Instance) -- line: 622
                -- upvalues: lookup (copy), ReplicatedStorage (copy)

                if child:IsA("BasePart") and child:FindFirstChild("SlidingDoor") then
                    lookup[child] = child.Parent
                    child.Parent = ReplicatedStorage:WaitForChild("DoorStorage")
                end
            end)
        end

        updateDragDetectors()
        Workspace:FindFirstChild("Map"):FindFirstChild("Items").ChildAdded:Connect(
            function(child: Instance) -- line: 632
                -- upvalues: dictionary (copy), Assets (copy)

                if not (dictionary[child.Name] or child:FindFirstChildOfClass("DragDetector")) then
                    local PlayerDrag = Assets:FindFirstChild("PlayerDrag")

                    if PlayerDrag then
                        local v9 = PlayerDrag:Clone()
                        v9.Parent = child
                        v9.Enabled = true

                        return
                    end
                end
            end
        )
        attachSoulsToZoneParts()

        return
    end

    count += 1
    count_1 += 1
    cleanupAfterlifeEffects()
    fadeAfterlifeMusic(false)
    DeathSequence.removeVeil({ fade = 0.95 })
    DeathSequence.hideCard(0)
    local ToolBarGui = PlayerGui:FindFirstChild("ToolBarGui")

    if ToolBarGui and ToolBarGui:IsA("ScreenGui") then
        ToolBarGui.Enabled = true
    end

    LightingManager.restoreLivingWorldLighting()
    LightingManager.tweenScreenFromBlack({ duration = 0.95 })
    workspace:WaitForChild("Map"):WaitForChild("Items")
    removeDragDetectors()

    for _, child in pairs(ReplicatedStorage:WaitForChild("DoorStorage"):GetChildren()) do
        if child:FindFirstChild("SlidingDoor") then
            local v10 = lookup[child]

            if v10 and v10.Name == "Windows" then
                child.Parent = Workspace:FindFirstChild("Map"):FindFirstChild("Windows")
            else
                child.Parent = Workspace:FindFirstChild("Map"):FindFirstChild("Environment")
            end
        else
            child.Parent = Workspace:FindFirstChild("Map"):FindFirstChild("Doors")
        end
    end
end

LocalPlayer:WaitForChild("Dead"):GetPropertyChangedSignal("Value"):Connect(updateDeath)
updateDeath()
