-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LiveSettings = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
)
local v1 = true
local lookup = setmetatable({}, { __mode = "k" })
local v2 = false

local function enforce(u1: userdata) -- line: 14
    -- upvalues: v1 (ref), v2 (ref)

    if not v1 and u1.Enabled then
        v2 = true
        u1.Enabled = false
        v2 = false
    end
end

local function track(instance: userdata) -- line: 22
    -- upvalues: lookup (copy), v2 (ref), v1 (ref)

    if not instance:IsA("DepthOfFieldEffect") or lookup[instance] ~= nil then
        return
    end

    lookup[instance] = instance.Enabled
    instance:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 28
        -- upvalues: v2 (ref), lookup (copy), instance (copy), v1 (ref)

        if v2 then
            return
        end

        lookup[instance] = instance.Enabled

        if not v1 and instance.Enabled then
            v2 = true
            instance.Enabled = false
            v2 = false
        end
    end)

    if not v1 and instance.Enabled then
        v2 = true
        instance.Enabled = false
        v2 = false
    end
end

local function watch(instance: userdata) -- line: 38
    -- upvalues: track (copy)

    for _, descendant in instance:GetDescendants() do
        track(descendant)
    end

    instance.DescendantAdded:Connect(track)
end

for _, descendant in Lighting:GetDescendants() do
    track(descendant)
end

Lighting.DescendantAdded:Connect(track)

if workspace.CurrentCamera then
    local CurrentCamera = workspace.CurrentCamera

    for _, descendant in CurrentCamera:GetDescendants() do
        track(descendant)
    end

    CurrentCamera.DescendantAdded:Connect(track)
end

LiveSettings:Observe("DepthOfField", function(arg1) -- line: 50
    -- upvalues: v1 (ref), lookup (copy), v2 (ref)

    v1 = arg1 ~= false

    for key, val in lookup do
        if key.Parent then
            v2 = true
            key.Enabled = v1 and val
            v2 = false
        end
    end
end)
