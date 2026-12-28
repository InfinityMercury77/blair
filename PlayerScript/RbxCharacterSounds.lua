-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local AtomicBinding = require(script:WaitForChild("AtomicBinding"))

local function loadFlag(s1: string) -- line: 9
    local Success, Result = pcall(function() -- line: 10
        -- upvalues: s1 (copy)

        return UserSettings():IsUserFeatureEnabled(s1)
    end)

    return Success and Result
end

local conditional = loadFlag("UserSoundsUseRelativeVelocity2")
local tbl = {
    Climbing = { SoundId = "rbxasset://sounds/action_footsteps_plastic.mp3", Looped = true },
    Died = { SoundId = "rbxassetid://9114556833", Volume = 0 },
    FreeFalling = { SoundId = "rbxasset://sounds/action_falling.mp3", Looped = true },
    GettingUp = { SoundId = "rbxasset://sounds/action_get_up.mp3" },
    Jumping = { SoundId = "rbxasset://sounds/action_jump.mp3" },
    Landing = { SoundId = "rbxasset://sounds/action_jump_land.mp3" },
    Running = {
        SoundId = "rbxasset://sounds/action_footsteps_plastic.mp3",
        Looped = true,
        Pitch = 1.85,
        Volume = 0
    },
    Splash = { SoundId = "rbxasset://sounds/impact_water.mp3" },
    Swimming = { SoundId = "rbxasset://sounds/action_swim.mp3", Looped = true, Pitch = 1.6 }
}

local function map(n1: number, n2: number, n3: number, n4: number, n5: number) -- line: 57
    return (n1 - n2) * (n5 - n4) / (n3 - n2) + n4
end

local function getRelativeVelocity(arg1, arg2) -- line: 61
    if not arg1 then
        return arg2
    end

    local conditional = arg1.ActiveController and (arg1.ActiveController:IsA("GroundController") and arg1.GroundSensor or arg1.ActiveController:IsA(
        "ClimbController"
    ) and arg1.ClimbSensor)

    if conditional and conditional.SensedPart then
        return arg2 - conditional.SensedPart:GetVelocityAtPosition(arg1.RootPart.Position)
    end

    return arg2
end

local function playSound(u1: userdata) -- line: 78
    u1.TimePosition = 0
    u1.Playing = true
end

local function shallowCopy(tbl) -- line: 83
    local lookup = {}

    for key, val in pairs(tbl) do
        lookup[key] = val
    end

    return lookup
end

local function initializeSoundSystem(arg3) -- line: 91
    -- upvalues: conditional (copy), tbl (copy), getRelativeVelocity (copy), RunService (copy), shallowCopy (copy), playSound (copy)

    local _ = arg3.player
    local Humanoid = arg3.humanoid
    local RootPart = arg3.rootPart
    local ControllerManager

    if conditional then
        ControllerManager = Humanoid.Parent:FindFirstChild("ControllerManager")
    end

    local t1 = {}

    for key, val in pairs(tbl) do
        local Sound = Instance.new("Sound")
        Sound.Name = key
        Sound.Archivable = false
        Sound.RollOffMinDistance = 5
        Sound.RollOffMaxDistance = 150
        Sound.Volume = 0.65

        for key, val in pairs(val) do
            Sound[key] = val
        end

        Sound.Parent = RootPart
        t1[key] = Sound
    end

    local tbl = {}

    local function stopPlayingLoopedSounds(u2: userdata?) -- line: 125
        -- upvalues: tbl (copy), shallowCopy (copy)

        for key, _ in pairs((shallowCopy(tbl))) do
            if key ~= u2 then
                key.Playing = false
                tbl[key] = nil
            end
        end
    end

    local lookup = {}

    lookup[Enum.HumanoidStateType.FallingDown] = function() -- line: 136
        -- upvalues: tbl (copy), shallowCopy (copy)

        for key, _ in pairs((shallowCopy(tbl))) do
            if key ~= nil then
                key.Playing = false
                tbl[key] = nil
            end
        end
    end

    lookup[Enum.HumanoidStateType.GettingUp] = function() -- line: 140
        -- upvalues: tbl (copy), t1 (copy), shallowCopy (copy), playSound (copy)

        for key, _ in pairs((shallowCopy(tbl))) do
            if key ~= nil then
                key.Playing = false
                tbl[key] = nil
            end
        end

        playSound(t1.GettingUp)
    end

    lookup[Enum.HumanoidStateType.Jumping] = function() -- line: 145
        -- upvalues: tbl (copy), t1 (copy), shallowCopy (copy), playSound (copy)

        for key, _ in pairs((shallowCopy(tbl))) do
            if key ~= nil then
                key.Playing = false
                tbl[key] = nil
            end
        end

        playSound(t1.Jumping)
    end

    lookup[Enum.HumanoidStateType.Swimming] = function() -- line: 150
        -- upvalues: RootPart (copy), t1 (copy), tbl (copy), stopPlayingLoopedSounds (copy), playSound (copy)

        local absoluteValue = math.abs(RootPart.AssemblyLinearVelocity.Y)

        if absoluteValue > 0.1 then
            t1.Splash.Volume = math.clamp((absoluteValue - 100) * 0.72 / 250 + 0.28, 0, 1)
            playSound(t1.Splash)
        end

        stopPlayingLoopedSounds(t1.Swimming)
        t1.Swimming.Playing = true
        tbl[t1.Swimming] = true
    end

    lookup[Enum.HumanoidStateType.Freefall] = function() -- line: 161
        -- upvalues: t1 (copy), tbl (copy), stopPlayingLoopedSounds (copy)

        t1.FreeFalling.Volume = 0
        stopPlayingLoopedSounds(t1.FreeFalling)
        tbl[t1.FreeFalling] = true
    end

    lookup[Enum.HumanoidStateType.Landed] = function() -- line: 167
        -- upvalues: tbl (copy), RootPart (copy), t1 (copy), shallowCopy (copy), playSound (copy)

        for key, _ in pairs((shallowCopy(tbl))) do
            if key ~= nil then
                key.Playing = false
                tbl[key] = nil
            end
        end

        local absoluteValue = math.abs(RootPart.AssemblyLinearVelocity.Y)

        if absoluteValue > 75 then
            t1.Landing.Volume = math.clamp((absoluteValue - 50) * 1 / 50 + 0, 0, 1)
            playSound(t1.Landing)
        end
    end

    lookup[Enum.HumanoidStateType.Running] = function() -- line: 176
        -- upvalues: t1 (copy), tbl (copy), stopPlayingLoopedSounds (copy)

        stopPlayingLoopedSounds(t1.Running)
        t1.Running.Playing = true
        tbl[t1.Running] = true
    end

    lookup[Enum.HumanoidStateType.Climbing] = function() -- line: 182
        -- upvalues: t1 (copy), RootPart (copy), conditional (copy), getRelativeVelocity (copy), ControllerManager (ref), tbl (copy), stopPlayingLoopedSounds (copy), shallowCopy (copy)

        local Climbing = t1.Climbing
        local AssemblyLinearVelocity = RootPart.AssemblyLinearVelocity

        if math.abs(
            (if conditional then getRelativeVelocity(ControllerManager, AssemblyLinearVelocity) else AssemblyLinearVelocity).Y
        ) > 0.1 then
            Climbing.Playing = true
            stopPlayingLoopedSounds(Climbing)
        else
            for key, _ in pairs((shallowCopy(tbl))) do
                if key ~= nil then
                    key.Playing = false
                    tbl[key] = nil
                end
            end
        end

        tbl[Climbing] = true
    end

    lookup[Enum.HumanoidStateType.Seated] = function() -- line: 195
        -- upvalues: tbl (copy), shallowCopy (copy)

        for key, _ in pairs((shallowCopy(tbl))) do
            if key ~= nil then
                key.Playing = false
                tbl[key] = nil
            end
        end
    end

    lookup[Enum.HumanoidStateType.Dead] = function() -- line: 199
        -- upvalues: tbl (copy), t1 (copy), shallowCopy (copy), playSound (copy)

        for key, _ in pairs((shallowCopy(tbl))) do
            if key ~= nil then
                key.Playing = false
                tbl[key] = nil
            end
        end

        playSound(t1.Died)
    end

    local dictionary = {
        [t1.Climbing] = function(_: number, u3: userdata, vec1: Vector3) -- line: 207
            -- upvalues: conditional (copy), getRelativeVelocity (copy), ControllerManager (ref)

            u3.Playing = (if conditional then getRelativeVelocity(ControllerManager, vec1) else vec1).Magnitude > 0.1
        end,
        [t1.FreeFalling] = function(n6: number, u4: userdata, vec2: Vector3) -- line: 212
            if vec2.Magnitude > 75 then
                u4.Volume = math.clamp(u4.Volume + n6 * 0.9, 0, 1)
            else
                u4.Volume = 0
            end
        end,
        [t1.Running] = function(_: number, u5: userdata, vec3: Vector3) -- line: 220
            -- upvalues: Humanoid (copy)

            u5.Playing = vec3.Magnitude > 0.5 and Humanoid.MoveDirection.Magnitude > 0.5
        end
    }
    local dictionary_1 = {
        [Enum.HumanoidStateType.RunningNoPhysics] = Enum.HumanoidStateType.Running
    }
    local v1 = dictionary_1[Humanoid:GetState()]

    if not v1 then
        v1 = Humanoid:GetState()
    end

    local function transitionTo(arg4) -- line: 232
        -- upvalues: lookup (copy), v1 (ref)

        local fn = lookup[arg4]

        if fn then
            fn()
        end

        v1 = arg4
    end

    transitionTo(v1)
    local StateChangedConnection = Humanoid.StateChanged:Connect(function(_, new) -- line: 244
        -- upvalues: dictionary_1 (copy), v1 (ref), lookup (copy), transitionTo (copy)

        new = dictionary_1[new] or new

        if new ~= v1 then
            transitionTo(new)
        end
    end)
    local SteppedConnection = RunService.Stepped:Connect(
        function(_: number, n7: number) -- line: 252
            -- upvalues: tbl (copy), dictionary (copy), RootPart (copy)

            for key, _ in pairs(tbl) do
                local fn = dictionary[key]

                if fn then
                    fn(n7, key, RootPart.AssemblyLinearVelocity)
                end
            end
        end
    )

    local function terminate() -- line: 263
        -- upvalues: StateChangedConnection (copy), SteppedConnection (copy), t1 (copy)

        StateChangedConnection:Disconnect()
        SteppedConnection:Disconnect()

        for _, val in pairs(t1) do
            val:Destroy()
        end

        table.clear(t1)
    end

    return terminate
end

local v2 = AtomicBinding.new(
    { humanoid = "Humanoid", rootPart = "HumanoidRootPart" },
    initializeSoundSystem
)
local lookup = {}

local function characterAdded(arg5) -- line: 286
    -- upvalues: v2 (copy)

    v2:bindRoot(arg5)
end

local function characterRemoving(arg6) -- line: 290
    -- upvalues: v2 (copy)

    v2:unbindRoot(arg6)
end

local function playerAdded(player: userdata) -- line: 294
    -- upvalues: lookup (copy), v2 (copy), characterAdded (copy), characterRemoving (copy)

    local list = lookup[player]

    if not list then
        list = {}
        lookup[player] = list
    end

    if player.Character then
        characterAdded(player.Character)
    end

    table.insert(list, player.CharacterAdded:Connect(characterAdded))
    table.insert(list, player.CharacterRemoving:Connect(characterRemoving))
end

local function playerRemoving(player: userdata) -- line: 308
    -- upvalues: lookup (copy), v2 (copy), characterRemoving (copy)

    local list = lookup[player]

    if list then
        for _, val in ipairs(list) do
            val:Disconnect()
        end

        lookup[player] = nil
    end

    if player.Character then
        characterRemoving(player.Character)
    end
end

for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(playerAdded, player)
end

Players.PlayerAdded:Connect(playerAdded)
Players.PlayerRemoving:Connect(playerRemoving)
