-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local SettingsDefinitions = require(
    ReplicatedStorage:WaitForChild("SharedData"):WaitForChild("SettingsDefinitions")
)
local BindableEvent = Instance.new("BindableEvent")
local t1 = {}
t1.Changed = BindableEvent.Event

local function isTouchOrGamepadPrimary() -- line: 18
    -- upvalues: GuiService (copy), UserInputService (copy)

    if GuiService:IsTenFootInterface() then
        return true
    end

    return not UserInputService.KeyboardEnabled and (UserInputService.TouchEnabled or UserInputService.GamepadEnabled)
end

local function getTable() -- line: 29
    if typeof(_G.Settings) ~= "table" then
        local clockTime = os.clock()

        while typeof(_G.Settings) ~= "table" and os.clock() - clockTime < 10 do
            task.wait()
        end

        if typeof(_G.Settings) ~= "table" then
            _G.Settings = {}
        end
    end

    return _G.Settings
end

local lookup = getTable()
local v1 = isTouchOrGamepadPrimary()

for _, val in SettingsDefinitions.List do
    if SettingsDefinitions.Normalize then
        lookup[val.ID] = SettingsDefinitions.Normalize(val.ID, lookup[val.ID], v1)
    elseif lookup[val.ID] == nil then
        lookup[val.ID] = SettingsDefinitions.ResolveDefault(val, v1)
    end
end

local remoteEvent
task.spawn(function() -- line: 55
    -- upvalues: remoteEvent (ref), ReplicatedStorage (copy)

    remoteEvent = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("UpdatePlayerSetting", 30)

    if not remoteEvent then
        warn(
            "[LiveSettings] Remotes.UpdatePlayerSetting is missing; in-match setting changes will not be saved"
        )
    end
end)

function t1.Get(_: {[any]: any}, s1: string) -- line: 62
    -- upvalues: lookup (copy)

    return lookup[s1]
end

function t1.GetAll(_) -- line: 67
    -- upvalues: lookup (copy)

    return lookup
end

function t1.GetInMatchDefinitions(_) -- line: 72
    -- upvalues: SettingsDefinitions (copy)

    local list = {}

    for _, val in SettingsDefinitions.List do
        if SettingsDefinitions.IsInMatch(val) then
            table.insert(list, val)
        end
    end

    return list
end

function t1.Set(_: {[any]: any}, s2: string, arg1) -- line: 83
    -- upvalues: SettingsDefinitions (copy), lookup (copy), BindableEvent (copy), remoteEvent (ref)

    local v2 = SettingsDefinitions.ById[s2]

    if not v2 or not SettingsDefinitions.IsInMatch(v2) then
        return false
    end

    local v3 = SettingsDefinitions.Validate(s2, arg1)

    if v3 == nil then
        return false
    end

    lookup[s2] = v3
    BindableEvent:Fire(s2, v3)

    if remoteEvent then
        remoteEvent:FireServer(s2, v3)
    end

    return true
end

function t1.Preview(_: {[any]: any}, s3: string, arg2) -- line: 101
    -- upvalues: SettingsDefinitions (copy), lookup (copy), BindableEvent (copy)

    local v4 = SettingsDefinitions.Validate(s3, arg2)

    if v4 == nil or lookup[s3] == v4 then
        return
    end

    lookup[s3] = v4
    BindableEvent:Fire(s3, v4)
end

function t1.Observe(_: {[any]: any}, s4: string, callback: (...any) -> ...any) -- line: 111
    -- upvalues: lookup (copy), BindableEvent (copy)

    task.spawn(callback, lookup[s4])

    return BindableEvent.Event:Connect(function(arg3, arg4) -- line: 113
        -- upvalues: s4 (copy), callback (copy)

        if arg3 == s4 then
            callback(arg4)
        end
    end)
end

return t1
