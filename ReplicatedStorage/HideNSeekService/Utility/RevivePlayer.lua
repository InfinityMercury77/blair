-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

return function(instance: userdata) -- line: 4
    -- upvalues: ReplicatedStorage (copy), ServerStorage (copy)

    if instance:GetAttribute("AdminMode") then
        return
    end

    do
        local Dead = instance:FindFirstChild("Dead")

        if not Dead then
            warn("Unable to revive @" .. instance.Name .. "; they have no Dead BoolValue.")

            return
        end

        if not Dead.Value then
            return
        end

        instance:SetAttribute("Revive", true)
        instance:SetAttribute("dying", false)
        Dead.Value = false
        ReplicatedStorage.Remotes.Reviving:FireClient(instance)
        task.wait(1.5)
        instance:LoadCharacter()
        task.wait(1)
        instance:SetAttribute("Revive", false)
    end
    local ServerValues = ServerStorage:FindFirstChild("ServerValues")

    if not ServerValues then
        return
    end

    local Unrated = ServerValues:FindFirstChild("Unrated")

    if not Unrated then
        return
    end

    Unrated.Value = true
    _G.UnratedByAction = true
end
