-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local CollectionService = game:GetService("CollectionService")
local UserId = game:GetService("Players").LocalPlayer.UserId
local math_clamp = math.clamp
local lookup = {}

local function ApplyFade(arg1, arg2) -- line: 13
    -- upvalues: math_clamp (copy)

    local quotient = (math_clamp(arg1.CurrentDistance, 5, 25) - 5) / 20
    arg2.TextTransparency = quotient
    arg2.TextStrokeTransparency = quotient
end

local function OnTagAdded(instance) -- line: 19
    -- upvalues: lookup (copy), UserId (copy), math_clamp (copy), ApplyFade (copy)

    if lookup[instance] then
        return
    end

    lookup[instance] = true

    if instance:GetAttribute("UserId") == UserId then
        instance.Enabled = false

        return
    end

    local UsernameLabel = instance:FindFirstChild("UsernameLabel")

    if UsernameLabel then
        instance.DistanceStep = 0.5
        ApplyFade(instance, UsernameLabel)
        instance:GetPropertyChangedSignal("CurrentDistance"):Connect(function() -- line: 35
            -- upvalues: instance (copy), UsernameLabel (copy), math_clamp (copy), ApplyFade (copy)

            ApplyFade(instance, UsernameLabel)
        end)
    end

    local Adornee = instance.Adornee
    local alternative = Adornee and Adornee.Parent or instance.Parent and instance.Parent.Parent
    local humanoid = alternative and alternative:FindFirstChildOfClass("Humanoid")

    if humanoid then
        if humanoid.Health <= 0 then
            instance:Destroy()
        else
            humanoid.Died:Once(function() -- line: 48
                -- upvalues: instance (copy)

                if instance.Parent then
                    instance:Destroy()
                end
            end)
        end
    end
end

local function OnTagRemoved(arg3) -- line: 56
    -- upvalues: lookup (copy)

    lookup[arg3] = nil
end

CollectionService:GetInstanceAddedSignal("Nametag"):Connect(OnTagAdded)
CollectionService:GetInstanceRemovedSignal("Nametag"):Connect(OnTagRemoved)

for _, tagged in ipairs(CollectionService:GetTagged("Nametag")) do
    OnTagAdded(tagged)
end
