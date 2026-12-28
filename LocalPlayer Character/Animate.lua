-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Parent = script.Parent
local Humanoid = Parent:WaitForChild("Humanoid")
local v1 = "Standing"

local function getRigScale() -- line: 22
    -- upvalues: Parent (copy)

    return Parent:GetScale()
end

local ScaleDampeningPercent = script:FindFirstChild("ScaleDampeningPercent")
local Success, Result = pcall(function() -- line: 31
    return UserSettings():IsUserFeatureEnabled("UserAnimateRemoveEmoteChatHook")
end)
local key = ""
local tbl = {
    OwnIdleAnimation = { "idle" },
    OwnWalkAnimation = { "walk" },
    OwnRunAnimation = { "run" },
    OwnJumpAnimation = { "jump" },
    OwnFallAnimation = { "fall" },
    OwnClimbAnimation = { "climb" },
    OwnSwimAnimation = { "swim", "swimidle" }
}
local dictionary = {
    idle = true,
    walk = false,
    run = false,
    jump = false,
    fall = false,
    climb = false,
    swim = false,
    swimidle = false
}
local v2
local track
local v3
local v4 = 1
local track_1
local v5
local tbl_1 = {}
local tbl_2 = {
    idle = {
        { id = "http://www.roblox.com/asset/?id=507766666", weight = 1 },
        { id = "http://www.roblox.com/asset/?id=507766951", weight = 1 },
        { id = "http://www.roblox.com/asset/?id=507766388", weight = 9 }
    },
    walk = { { id = "http://www.roblox.com/asset/?id=913402848", weight = 10 } },
    run = { { id = "http://www.roblox.com/asset/?id=913376220", weight = 10 } },
    swim = { { id = "http://www.roblox.com/asset/?id=507784897", weight = 10 } },
    swimidle = { { id = "http://www.roblox.com/asset/?id=507785072", weight = 10 } },
    jump = { { id = "http://www.roblox.com/asset/?id=507765000", weight = 10 } },
    fall = { { id = "http://www.roblox.com/asset/?id=507767968", weight = 10 } },
    climb = { { id = "http://www.roblox.com/asset/?id=507765644", weight = 10 } },
    sit = { { id = "http://www.roblox.com/asset/?id=2506281703", weight = 10 } },
    toolnone = { { id = "http://www.roblox.com/asset/?id=507768375", weight = 10 } },
    toolslash = { { id = "http://www.roblox.com/asset/?id=522635514", weight = 10 } },
    toollunge = { { id = "http://www.roblox.com/asset/?id=522638767", weight = 10 } },
    wave = { { id = "http://www.roblox.com/asset/?id=507770239", weight = 10 } },
    point = { { id = "http://www.roblox.com/asset/?id=507770453", weight = 10 } },
    dance = {
        { id = "http://www.roblox.com/asset/?id=507771019", weight = 10 },
        { id = "http://www.roblox.com/asset/?id=507771955", weight = 10 },
        { id = "http://www.roblox.com/asset/?id=507772104", weight = 10 }
    },
    dance2 = {
        { id = "http://www.roblox.com/asset/?id=507776043", weight = 10 },
        { id = "http://www.roblox.com/asset/?id=507776720", weight = 10 },
        { id = "http://www.roblox.com/asset/?id=507776879", weight = 10 }
    },
    dance3 = {
        { id = "http://www.roblox.com/asset/?id=507777268", weight = 10 },
        { id = "http://www.roblox.com/asset/?id=507777451", weight = 10 },
        { id = "http://www.roblox.com/asset/?id=507777623", weight = 10 }
    },
    laugh = { { id = "http://www.roblox.com/asset/?id=507770818", weight = 10 } },
    cheer = { { id = "http://www.roblox.com/asset/?id=507770677", weight = 10 } }
}
local dictionary_1 = {
    wave = false,
    point = false,
    dance = true,
    dance2 = true,
    dance3 = true,
    laugh = false,
    cheer = false
}
local lookup = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local dictionary_2 = { walk = "PlayerWalk" }

local function getOverrideAnimation(arg1) -- line: 146
    -- upvalues: dictionary_2 (copy), ReplicatedStorage (copy)

    local v6 = dictionary_2[arg1]

    if not v6 then
        return nil
    end

    local Animations = ReplicatedStorage:FindFirstChild("Animations")
    local instance = Animations and Animations:FindFirstChild(v6)

    if instance and instance:IsA("Animation") then
        return instance
    end

    return nil
end

local function hasOwnAnimation(instance, tbl) -- line: 161
    local lookup = {}

    for _, val in pairs(tbl) do
        local key = string.match(val.id, "(%d+)%s*$")

        if key then
            lookup[key] = true
        end
    end

    for _, child in pairs(instance:GetChildren()) do
        if child:IsA("Animation") then
            local key = string.match(child.AnimationId, "(%d+)%s*$")

            if key and not lookup[key] then
                return true
            end
        end
    end

    return false
end

local connection
local connection_1
local connection_2
local v7
local v8
local Success_1, Result_1 = pcall(function() -- line: 197
    return UserSettings():IsUserFeatureEnabled("UserAnimationAbilityManagerFixed")
end)
local conditional = Success_1 and Result_1

function resetManagerListeners() -- line: 204
    -- upvalues: connection (ref), connection_1 (ref), connection_2 (ref)

    if connection then
        connection:Disconnect()
        connection = nil
    end

    if connection_1 then
        connection_1:Disconnect()
        connection_1 = nil
    end

    if connection_2 then
        connection_2:Disconnect()
        connection_2 = nil
    end
end

function teardownManager() -- line: 220
    -- upvalues: v7 (ref), v8 (ref)

    resetManagerListeners()
    v7 = nil
    v8 = nil
end

function processIfManagerBelongsToCharacter(u1: userdata) -- line: 229
    -- upvalues: Parent (copy), v8 (ref), v7 (ref), connection (ref), connection_1 (ref), connection_2 (ref)

    if u1.RootPart == Parent.PrimaryPart then
        if v8 ~= u1 then
            resetManagerListeners()
            v7 = u1.GroundSensor
            connection = u1:GetPropertyChangedSignal("GroundSensor"):Connect(function() -- line: 234
                -- upvalues: u1 (copy), connection (ref)

                if processIfManagerBelongsToCharacter(u1) then
                    connection:Disconnect()
                    connection = nil
                end
            end)
            connection_1 = u1:GetPropertyChangedSignal("RootPart"):Connect(function() -- line: 240
                -- upvalues: u1 (copy), connection_1 (ref)

                if processIfManagerBelongsToCharacter(u1) then
                    connection_1:Disconnect()
                    connection_1 = nil
                end
            end)
            connection_2 = u1.AncestryChanged:Connect(
                function(_: Instance, parent: Instance) -- line: 246
                    if parent == nil then
                        resetManagerListeners()
                        lookForControllerManager()
                    end
                end
            )
            v8 = u1
        end

        return true
    end

    return false
end

function setupManager(u2: userdata) -- line: 261
    -- upvalues: v8 (ref), v7 (ref), connection (ref), connection_1 (ref), Parent (copy), connection_2 (ref)

    v8 = u2
    v7 = u2.GroundSensor
    connection = u2:GetPropertyChangedSignal("GroundSensor"):Connect(function() -- line: 265
        -- upvalues: v7 (ref), v8 (ref)

        v7 = v8.GroundSensor
    end)
    connection_1 = u2:GetPropertyChangedSignal("RootPart"):Connect(function() -- line: 269
        -- upvalues: u2 (copy), Parent (copy)

        if u2.RootPart ~= Parent.PrimaryPart then
            teardownManager()
            lookForControllerManager()
        end
    end)
    connection_2 = u2.AncestryChanged:Connect(function(_: Instance, parent: Instance) -- line: 276
        if parent == nil then
            teardownManager()
            lookForControllerManager()
        end
    end)
end

function lookForControllerManager() -- line: 287
    -- upvalues: conditional (ref), Parent (copy), v7 (ref), v8 (ref)

    if conditional then
        local ControllerManager = Parent:FindFirstChildOfClass("ControllerManager")

        if ControllerManager then
            if ControllerManager.RootPart == Parent.PrimaryPart then
                setupManager(ControllerManager)

                return
            end

            local RootPartChangedConnection
            RootPartChangedConnection = ControllerManager:GetPropertyChangedSignal("RootPart"):Connect(
                function() -- line: 296
                    -- upvalues: ControllerManager (copy), Parent (copy), RootPartChangedConnection (ref)

                    if ControllerManager.RootPart == Parent.PrimaryPart then
                        RootPartChangedConnection:Disconnect()
                        setupManager(ControllerManager)
                    end
                end
            )

            return
        end

        local ChildAddedConnection
        ChildAddedConnection = Parent.ChildAdded:Connect(function(child: Instance) -- line: 305
            -- upvalues: ChildAddedConnection (ref)

            if child:IsA("ControllerManager") then
                ChildAddedConnection:Disconnect()
                lookForControllerManager()
            end
        end)

        return
    end

    v7 = nil
    v8 = nil
    local ControllerManager = Parent:FindFirstChildOfClass("ControllerManager")

    if ControllerManager then
        processIfManagerBelongsToCharacter(ControllerManager)
    end

    if v8 == nil then
        local ChildAddedConnection
        ChildAddedConnection = Parent.ChildAdded:Connect(function(child: Instance) -- line: 324
            -- upvalues: ChildAddedConnection (ref)

            if child:IsA("ControllerManager") and processIfManagerBelongsToCharacter(child) then
                ChildAddedConnection:Disconnect()
                ChildAddedConnection = nil
            end
        end)
    end
end

lookForControllerManager()
math.randomseed(tick())

function findExistingAnimationInSet(arg2, arg3) -- line: 339
    if arg2 == nil or arg3 == nil then
        return 0
    end

    for index = 1, arg2.count do
        if arg2[index].anim.AnimationId == arg3.AnimationId then
            return index
        end
    end

    return 0
end

function configureAnimationSet(Name, tbl) -- line: 353
    -- upvalues: tbl_1 (copy), dictionary (copy), dictionary_2 (copy), ReplicatedStorage (copy), hasOwnAnimation (copy), lookup (copy), Humanoid (copy), getOverrideAnimation (copy)

    if tbl_1[Name] ~= nil then
        for _, val in pairs(tbl_1[Name].connections) do
            val:disconnect()
        end
    end

    tbl_1[Name] = {}
    tbl_1[Name].count = 0
    tbl_1[Name].totalWeight = 0
    tbl_1[Name].connections = {}
    local v9 = true
    local Success, _ = pcall(function() -- line: 366
        -- upvalues: v9 (ref)

        v9 = game:GetService("StarterPlayer").AllowCustomAnimations
    end)

    if not Success then
        v9 = true
    end

    local instance = script:FindFirstChild(Name)

    if dictionary[Name] == false then
        instance = nil
    end

    local anim = getOverrideAnimation(Name)

    if anim and instance ~= nil and v9 then
        if dictionary[Name] and hasOwnAnimation(instance, tbl) then
            anim = nil
        else
            table.insert(
                tbl_1[Name].connections,
                instance.ChildAdded:connect(function(_: Instance) -- line: 383
                    -- upvalues: Name (copy), tbl (copy)

                    configureAnimationSet(Name, tbl)
                end)
            )
            table.insert(
                tbl_1[Name].connections,
                instance.ChildRemoved:connect(function(_: Instance) -- line: 384
                    -- upvalues: Name (copy), tbl (copy)

                    configureAnimationSet(Name, tbl)
                end)
            )

            for _, child in pairs(instance:GetChildren()) do
                if child:IsA("Animation") then
                    table.insert(
                        tbl_1[Name].connections,
                        child.Changed:connect(function(_) -- line: 387
                            -- upvalues: Name (copy), tbl (copy)

                            configureAnimationSet(Name, tbl)
                        end)
                    )
                end
            end
        end
    end

    if anim then
        tbl_1[Name][1] = {}
        tbl_1[Name][1].anim = anim
        tbl_1[Name][1].weight = 1
        tbl_1[Name].count = 1
        tbl_1[Name].totalWeight = 1
    end

    if anim == nil and v9 and instance ~= nil then
        table.insert(
            tbl_1[Name].connections,
            instance.ChildAdded:connect(function(_: Instance) -- line: 401
                -- upvalues: Name (copy), tbl (copy)

                configureAnimationSet(Name, tbl)
            end)
        )
        table.insert(
            tbl_1[Name].connections,
            instance.ChildRemoved:connect(function(_: Instance) -- line: 402
                -- upvalues: Name (copy), tbl (copy)

                configureAnimationSet(Name, tbl)
            end)
        )

        for _, child in pairs(instance:GetChildren()) do
            if child:IsA("Animation") then
                local Weight = child:FindFirstChild("Weight")
                local weight = if Weight ~= nil then Weight.Value else 1
                tbl_1[Name].count = tbl_1[Name].count + 1
                local Count = tbl_1[Name].count
                tbl_1[Name][Count] = {}
                tbl_1[Name][Count].anim = child
                tbl_1[Name][Count].weight = weight
                tbl_1[Name].totalWeight = tbl_1[Name].totalWeight + tbl_1[Name][Count].weight
                table.insert(tbl_1[Name].connections, child.Changed:connect(function(_) -- line: 418
                    -- upvalues: Name (copy), tbl (copy)

                    configureAnimationSet(Name, tbl)
                end))
                table.insert(
                    tbl_1[Name].connections,
                    child.ChildAdded:connect(function(_: Instance) -- line: 419
                        -- upvalues: Name (copy), tbl (copy)

                        configureAnimationSet(Name, tbl)
                    end)
                )
                table.insert(
                    tbl_1[Name].connections,
                    child.ChildRemoved:connect(function(_: Instance) -- line: 420
                        -- upvalues: Name (copy), tbl (copy)

                        configureAnimationSet(Name, tbl)
                    end)
                )
            end
        end
    end

    if tbl_1[Name].count <= 0 then
        for key, val in pairs(tbl) do
            tbl_1[Name][key] = {}
            tbl_1[Name][key].anim = Instance.new("Animation")
            tbl_1[Name][key].anim.Name = Name
            tbl_1[Name][key].anim.AnimationId = val.id
            tbl_1[Name][key].weight = val.weight
            tbl_1[Name].count = tbl_1[Name].count + 1
            tbl_1[Name].totalWeight = tbl_1[Name].totalWeight + val.weight
        end
    end

    for _, val in pairs(tbl_1) do
        for index = 1, val.count do
            if lookup[val[index].anim.AnimationId] == nil then
                Humanoid:LoadAnimation(val[index].anim)
                lookup[val[index].anim.AnimationId] = true
            end
        end
    end
end

function configureAnimationSetOld(Name, tbl) -- line: 451
    -- upvalues: tbl_1 (copy), Humanoid (copy)

    if tbl_1[Name] ~= nil then
        for _, val in pairs(tbl_1[Name].connections) do
            val:disconnect()
        end
    end

    tbl_1[Name] = {}
    tbl_1[Name].count = 0
    tbl_1[Name].totalWeight = 0
    tbl_1[Name].connections = {}
    local v10 = true
    local Success, _ = pcall(function() -- line: 464
        -- upvalues: v10 (ref)

        v10 = game:GetService("StarterPlayer").AllowCustomAnimations
    end)

    if not Success then
        v10 = true
    end

    local instance = script:FindFirstChild(Name)

    if v10 and instance ~= nil then
        table.insert(
            tbl_1[Name].connections,
            instance.ChildAdded:connect(function(_: Instance) -- line: 472
                -- upvalues: Name (copy), tbl (copy)

                configureAnimationSet(Name, tbl)
            end)
        )
        table.insert(
            tbl_1[Name].connections,
            instance.ChildRemoved:connect(function(_: Instance) -- line: 473
                -- upvalues: Name (copy), tbl (copy)

                configureAnimationSet(Name, tbl)
            end)
        )
        local count = 1

        for _, child in pairs(instance:GetChildren()) do
            if child:IsA("Animation") then
                table.insert(tbl_1[Name].connections, child.Changed:connect(function(_) -- line: 477
                    -- upvalues: Name (copy), tbl (copy)

                    configureAnimationSet(Name, tbl)
                end))
                tbl_1[Name][count] = {}
                tbl_1[Name][count].anim = child
                local Weight = child:FindFirstChild("Weight")

                if Weight == nil then
                    tbl_1[Name][count].weight = 1
                else
                    tbl_1[Name][count].weight = Weight.Value
                end

                tbl_1[Name].count = tbl_1[Name].count + 1
                tbl_1[Name].totalWeight = tbl_1[Name].totalWeight + tbl_1[Name][count].weight
                count += 1
            end
        end
    end

    if tbl_1[Name].count <= 0 then
        for key, val in pairs(tbl) do
            tbl_1[Name][key] = {}
            tbl_1[Name][key].anim = Instance.new("Animation")
            tbl_1[Name][key].anim.Name = Name
            tbl_1[Name][key].anim.AnimationId = val.id
            tbl_1[Name][key].weight = val.weight
            tbl_1[Name].count = tbl_1[Name].count + 1
            tbl_1[Name].totalWeight = tbl_1[Name].totalWeight + val.weight
        end
    end

    for _, val in pairs(tbl_1) do
        for index = 1, val.count do
            Humanoid:LoadAnimation(val[index].anim)
        end
    end
end

function scriptChildModified(arg4) -- line: 516
    -- upvalues: tbl_2 (copy)

    local v11 = tbl_2[arg4.Name]

    if v11 ~= nil then
        configureAnimationSet(arg4.Name, v11)
    end
end

script.ChildAdded:connect(scriptChildModified)
script.ChildRemoved:connect(scriptChildModified)
local choice = if Humanoid then Humanoid:FindFirstChildOfClass("Animator") else nil

if choice then
    local animationTracks = choice:GetPlayingAnimationTracks()

    for _, val in ipairs(animationTracks) do
        val:Stop(0)
        val:Destroy()
    end
end

for key, val in pairs(tbl_2) do
    configureAnimationSet(key, val)
end

local v12 = "None"
local v13 = 0
local total = 0
local v14 = false

function stopAllAnimations() -- line: 557
    -- upvalues: key (ref), dictionary_1 (copy), v14 (ref), v2 (ref), v3 (ref), track (ref), v5 (ref), track_1 (ref)

    local key_1 = key

    if dictionary_1[key_1] ~= nil and dictionary_1[key_1] == false then
        key_1 = "idle"
    end

    if v14 then
        key_1 = "idle"
        v14 = false
    end

    key = ""
    v2 = nil

    if v3 ~= nil then
        v3:disconnect()
    end

    if track ~= nil then
        track:Stop()
        track:Destroy()
        track = nil
    end

    if v5 ~= nil then
        v5:disconnect()
    end

    if track_1 ~= nil then
        track_1:Stop()
        track_1:Destroy()
        track_1 = nil
    end

    return key_1
end

function getHeightScale() -- line: 596
    -- upvalues: Humanoid (copy), getRigScale (copy), ScaleDampeningPercent (ref)

    if Humanoid then
        if not Humanoid.AutomaticScalingEnabled then
            return getRigScale()
        end

        local v15 = Humanoid.HipHeight / 2

        if ScaleDampeningPercent == nil then
            ScaleDampeningPercent = script:FindFirstChild("ScaleDampeningPercent")
        end

        if ScaleDampeningPercent ~= nil then
            v15 = 1 + (Humanoid.HipHeight - 2) * ScaleDampeningPercent.Value / 2
        end

        return v15
    end

    return getRigScale()
end

local function rootMotionCompensation(arg5) -- line: 616
    return arg5 * 1.25 / getHeightScale()
end

local function setRunSpeed(arg6) -- line: 624
    -- upvalues: track (ref), track_1 (ref), rootMotionCompensation (copy)

    local quotient = rootMotionCompensation(arg6)
    local v16 = 0.0001
    local v17 = 0.0001
    local v18 = 1

    if quotient <= 0.5 then
        v16 = 1
        v18 = quotient / 0.5
    elseif quotient < 1 then
        local quotient_1 = (quotient - 0.5) / 0.5
        v16 = 1 - quotient_1
        v17 = quotient_1
    else
        v18 = quotient / 1
        v17 = 1
    end

    track:AdjustWeight(v16)
    track_1:AdjustWeight(v17)
    track:AdjustSpeed(v18)
    track_1:AdjustSpeed(v18)
end

function setAnimationSpeed(arg7) -- line: 650
    -- upvalues: key (ref), setRunSpeed (copy), v4 (ref), track (ref)

    if key == "walk" then
        setRunSpeed(arg7)
    elseif arg7 ~= v4 then
        v4 = arg7
        track:AdjustSpeed(v4)
    end
end

function keyFrameReachedFunc(arg8) -- line: 661
    -- upvalues: key (ref), track_1 (ref), track (ref), dictionary_1 (copy), v14 (ref), v4 (ref), Humanoid (copy)

    if arg8 == "End" then
        if key == "walk" then
            if track_1.Looped ~= true then
                track_1.TimePosition = 0
            end

            if track.Looped ~= true then
                track.TimePosition = 0
            end
        else
            local key_1 = key

            if dictionary_1[key_1] ~= nil and dictionary_1[key_1] == false then
                key_1 = "idle"
            end

            if v14 then
                if track.Looped then
                    return
                end

                key_1 = "idle"
                v14 = false
            end

            local v19 = v4
            playAnimation(key_1, 0.15, Humanoid)
            setAnimationSpeed(v19)
        end
    end
end

function rollAnimation(arg9) -- line: 694
    -- upvalues: tbl_1 (copy)

    local randomValue = math.random(1, tbl_1[arg9].totalWeight)
    local count = 1

    while randomValue > tbl_1[arg9][count].weight do
        randomValue -= tbl_1[arg9][count].weight
        count += 1
    end

    return count
end

local function switchToAnim(arg10, arg11, arg12, humanoid) -- line: 705
    -- upvalues: v2 (ref), track (ref), track_1 (ref), v4 (ref), key (ref), v3 (ref), tbl_1 (copy), v5 (ref)

    if arg10 ~= v2 then
        if track ~= nil then
            track:Stop(arg12)
            track:Destroy()
        end

        if track_1 ~= nil then
            track_1:Stop(arg12)
            track_1:Destroy()
            track_1 = nil
        end

        v4 = 1
        track = humanoid:LoadAnimation(arg10)
        track.Priority = Enum.AnimationPriority.Core
        track:Play(arg12)
        key = arg11
        v2 = arg10

        if v3 ~= nil then
            v3:disconnect()
        end

        v3 = track.KeyframeReached:connect(keyFrameReachedFunc)

        if arg11 == "walk" then
            local key = rollAnimation("run")
            track_1 = humanoid:LoadAnimation(tbl_1.run[key].anim)
            track_1.Priority = Enum.AnimationPriority.Core
            track_1:Play(arg12)

            if v5 ~= nil then
                v5:disconnect()
            end

            v5 = track_1.KeyframeReached:connect(keyFrameReachedFunc)
        end
    end
end

function playAnimation(arg13, arg14, arg15) -- line: 754
    -- upvalues: tbl_1 (copy), switchToAnim (copy), v14 (ref)

    local key = rollAnimation(arg13)
    switchToAnim(tbl_1[arg13][key].anim, arg13, arg14, arg15)
    v14 = false
end

function playEmote(arg16, arg17, arg18) -- line: 762
    -- upvalues: switchToAnim (copy), v14 (ref)

    switchToAnim(arg16, arg16.Name, arg17, arg18)
    v14 = true
end

local v20 = ""
local track_1
local v21
local v22

function toolKeyFrameReachedFunc(arg19) -- line: 775
    -- upvalues: v20 (ref), Humanoid (copy)

    if arg19 == "End" then
        playToolAnimation(v20, 0, Humanoid)
    end
end

function playToolAnimation(arg20, arg21, humanoid, Priority) -- line: 782
    -- upvalues: tbl_1 (copy), v21 (ref), track_1 (ref), v20 (ref), v22 (ref)

    local key = rollAnimation(arg20)
    local Anim = tbl_1[arg20][key].anim

    if v21 ~= Anim then
        if track_1 ~= nil then
            track_1:Stop()
            track_1:Destroy()
            arg21 = 0
        end

        track_1 = humanoid:LoadAnimation(Anim)

        if Priority then
            track_1.Priority = Priority
        end

        track_1:Play(arg21)
        v20 = arg20
        v21 = Anim
        v22 = track_1.KeyframeReached:connect(toolKeyFrameReachedFunc)
    end
end

function stopToolAnimations() -- line: 809
    -- upvalues: v20 (ref), v22 (ref), v21 (ref), track_1 (ref)

    local v23 = v20

    if v22 ~= nil then
        v22:disconnect()
    end

    v20 = ""
    v21 = nil

    if track_1 ~= nil then
        track_1:Stop()
        track_1:Destroy()
        track_1 = nil
    end

    return v23
end

function onRunning(arg22) -- line: 831
    -- upvalues: v7 (ref), Humanoid (copy), v8 (ref), v14 (ref), v1 (ref), dictionary_1 (copy), key (ref)

    local heightScale = getHeightScale()

    if v7 ~= nil and Humanoid.EvaluateStateMachine == false then
        local RootPart = Humanoid.RootPart
        local SensedPart = v7.SensedPart

        if SensedPart then
            local velocity = SensedPart:GetVelocityAtPosition(v7.HitFrame.Position)
            local AssemblyLinearVelocity = RootPart.AssemblyLinearVelocity
            local Magnitude = Vector3.new(
                AssemblyLinearVelocity.X - velocity.X,
                0,
                AssemblyLinearVelocity.Z - velocity.Z
            ).Magnitude
            local Magnitude_1 = v8.MovingDirection.Magnitude

            if Magnitude_1 < 0.1 then
                Magnitude = 0
                Magnitude_1 = 0
            elseif Magnitude_1 > 1 then
                Magnitude_1 = 1
            end

            arg22 = Magnitude * Magnitude_1
        end
    end

    if arg22 > (v14 and Humanoid.MoveDirection == Vector3.new(0, 0, 0) and Humanoid.WalkSpeed / heightScale or 0.75) * heightScale then
        playAnimation("walk", 0.2, Humanoid)
        setAnimationSpeed(arg22 / 16)
        v1 = "Running"
    elseif dictionary_1[key] == nil and not v14 then
        playAnimation("idle", 0.2, Humanoid)
        v1 = "Standing"
    end
end

function onDied() -- line: 874
    -- upvalues: v1 (ref)

    v1 = "Dead"
end

function onJumping() -- line: 878
    -- upvalues: Humanoid (copy), total (ref), v1 (ref)

    playAnimation("jump", 0.1, Humanoid)
    total = 0.31
    v1 = "Jumping"
end

function onClimbing(arg23) -- line: 884
    -- upvalues: Humanoid (copy), v1 (ref)

    arg23 /= getHeightScale()
    playAnimation("climb", 0.1, Humanoid)
    setAnimationSpeed(arg23 / 5)
    v1 = "Climbing"
end

function onGettingUp() -- line: 892
    -- upvalues: v1 (ref)

    v1 = "GettingUp"
end

function onFreeFall() -- line: 896
    -- upvalues: total (ref), Humanoid (copy), v1 (ref)

    if total <= 0 then
        playAnimation("fall", 0.2, Humanoid)
    end

    v1 = "FreeFall"
end

function onFallingDown() -- line: 903
    -- upvalues: v1 (ref)

    v1 = "FallingDown"
end

function onSeated() -- line: 907
    -- upvalues: v1 (ref)

    v1 = "Seated"
end

function onPlatformStanding() -- line: 911
    -- upvalues: v1 (ref)

    v1 = "PlatformStanding"
end

function onSwimming(arg24) -- line: 918
    -- upvalues: Humanoid (copy), v1 (ref)

    arg24 /= getHeightScale()

    if arg24 > 1 then
        playAnimation("swim", 0.4, Humanoid)
        setAnimationSpeed(arg24 / 10)
        v1 = "Swimming"
    else
        playAnimation("swimidle", 0.4, Humanoid)
        v1 = "Standing"
    end
end

function animateTool() -- line: 931
    -- upvalues: v12 (ref), Humanoid (copy)

    if v12 == "None" then
        playToolAnimation("toolnone", 0.1, Humanoid, Enum.AnimationPriority.Idle)
    elseif v12 == "Slash" then
        playToolAnimation("toolslash", 0, Humanoid, Enum.AnimationPriority.Action)
    elseif v12 == "Lunge" then
        playToolAnimation("toollunge", 0, Humanoid, Enum.AnimationPriority.Action)

        return
    end
end

function getToolAnim(instance) -- line: 948
    for _, child in ipairs(instance:GetChildren()) do
        if child.Name == "toolanim" and child.className == "StringValue" then
            return child
        end
    end

    return nil
end

local subtrahend = 0

function stepAnimate(arg25) -- line: 959
    -- upvalues: subtrahend (ref), total (ref), v1 (ref), Humanoid (copy), Parent (copy), v12 (ref), v13 (ref), v21 (ref)

    local difference = arg25 - subtrahend
    subtrahend = arg25

    if total > 0 then
        total -= difference
    end

    if v1 == "FreeFall" and total <= 0 then
        playAnimation("fall", 0.2, Humanoid)
    else
        if v1 == "Seated" then
            playAnimation("sit", 0.5, Humanoid)

            return
        end

        if v1 == "Running" then
            playAnimation("walk", 0.2, Humanoid)
        elseif
            v1 == "Dead"
            or v1 == "GettingUp"
            or v1 == "FallingDown"
            or v1 == "Seated"
            or v1 == "PlatformStanding"
        then
            stopAllAnimations()
        end
    end

    local Tool = Parent:FindFirstChildOfClass("Tool")

    if Tool and Tool:FindFirstChild("Handle") then
        local toolAnim = getToolAnim(Tool)

        if toolAnim then
            v12 = toolAnim.Value
            toolAnim.Parent = nil
            v13 = arg25 + 0.3
        end

        if arg25 > v13 then
            v13 = 0
            v12 = "None"
        end

        animateTool()
    else
        stopToolAnimations()
        v12 = "None"
        v21 = nil
        v13 = 0
    end
end

Humanoid.Died:connect(onDied)
Humanoid.Running:connect(onRunning)
Humanoid.Jumping:connect(onJumping)
Humanoid.Climbing:connect(onClimbing)
Humanoid.GettingUp:connect(onGettingUp)
Humanoid.FreeFalling:connect(onFreeFall)
Humanoid.FallingDown:connect(onFallingDown)
Humanoid.Seated:connect(onSeated)
Humanoid.PlatformStanding:connect(onPlatformStanding)
Humanoid.Swimming:connect(onSwimming)

if not (Success and Result) then
    game:GetService("Players").LocalPlayer.Chatted:connect(function(text) -- line: 1026
        -- upvalues: v1 (ref), dictionary_1 (copy), Humanoid (copy)

        local key = ""

        if string.sub(text, 1, 3) == "/e " then
            key = string.sub(text, 4)
        elseif string.sub(text, 1, 7) == "/emote " then
            key = string.sub(text, 8)
        end

        if v1 == "Standing" and dictionary_1[key] ~= nil then
            playAnimation(key, 0.1, Humanoid)
        end
    end)
end

script:WaitForChild("PlayEmote").OnInvoke = function(self) -- line: 1041
    -- upvalues: v1 (ref), dictionary_1 (copy), Humanoid (copy), track (ref)

    if v1 ~= "Standing" then
        return
    end

    if dictionary_1[self] ~= nil then
        playAnimation(self, 0.1, Humanoid)

        return true, track
    end

    if typeof(self) == "Instance" and self:IsA("Animation") then
        playEmote(self, 0.1, Humanoid)

        return true, track
    end

    return false
end

local function applyOwnAnimationSetting(arg26, arg27) -- line: 1065
    -- upvalues: tbl (copy), Parent (copy), dictionary (copy), tbl_2 (copy), key (ref), v2 (ref), Humanoid (copy)

    local list = tbl[arg26]

    if not list or type(arg27) ~= "boolean" or not Parent.Parent then
        return
    end

    for _, val in ipairs(list) do
        if dictionary[val] ~= arg27 then
            dictionary[val] = arg27
            configureAnimationSet(val, tbl_2[val])

            if key == val or val == "run" and key == "walk" then
                v2 = nil
                playAnimation(key, 0.2, Humanoid)
            end
        end
    end
end

task.spawn(function() -- line: 1084
    -- upvalues: Parent (copy), tbl (copy), applyOwnAnimationSetting (copy)

    local ReplicatedModules = game:GetService("ReplicatedStorage"):WaitForChild(
        "ReplicatedModules",
        10
    )
    local conditional = ReplicatedModules and ReplicatedModules:WaitForChild("LiveSettings", 10)

    if not conditional then
        return
    end

    local Success, Result = pcall(require, conditional)

    if not Success or type(Result) ~= "table" or not Parent.Parent then
        return
    end

    local list = {}

    for key, _ in pairs(tbl) do
        table.insert(list, Result:Observe(key, function(arg28) -- line: 1096
            -- upvalues: applyOwnAnimationSetting (copy), key (copy)

            applyOwnAnimationSetting(key, arg28)
        end))
    end

    local AncestryChangedConnection
    AncestryChangedConnection = Parent.AncestryChanged:Connect(
        function(_: Instance, parent: Instance) -- line: 1102
            -- upvalues: AncestryChangedConnection (ref), list (copy)

            if parent == nil then
                AncestryChangedConnection:Disconnect()

                for _, val in ipairs(list) do
                    val:Disconnect()
                end
            end
        end
    )
end)

if Parent.Parent ~= nil then
    playAnimation("idle", 0.1, Humanoid)
    v1 = "Standing"
end

while Parent.Parent ~= nil do
    local _, v24 = wait(0.1)
    stepAnimate(v24)
end
