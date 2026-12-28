-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("StarterGui")
game:GetService("Players")

return function(arg1) -- line: 6
    -- upvalues: ReplicatedStorage (copy)

    local CmdrClient

    local function Create(arg2, Name, arg3) -- line: 9
        -- upvalues: CmdrClient (ref)

        local v1 = Instance.new(arg2)
        v1.Name = Name
        v1.Parent = arg3 or CmdrClient

        return v1
    end

    CmdrClient = script.Parent.CmdrClient
    CmdrClient.Parent = ReplicatedStorage
    local CmdrFunction_RemoteFunction = Instance.new("RemoteFunction")
    CmdrFunction_RemoteFunction.Name = "CmdrFunction"
    CmdrFunction_RemoteFunction.Parent = CmdrClient
    local CmdrEvent_RemoteEvent = Instance.new("RemoteEvent")
    CmdrEvent_RemoteEvent.Name = "CmdrEvent"
    CmdrEvent_RemoteEvent.Parent = CmdrClient
    do
        local Folder = Instance.new("Folder")
        Folder.Name = "Commands"
        Folder.Parent = CmdrClient
        Folder = Instance.new("Folder")
        Folder.Name = "Types"
        Folder.Parent = CmdrClient
        script.Parent.Shared.Parent = CmdrClient
        arg1.ReplicatedRoot = CmdrClient
        arg1.RemoteFunction = CmdrFunction_RemoteFunction
        arg1.RemoteEvent = CmdrEvent_RemoteEvent
    end
    arg1:RegisterTypesIn(script.Parent.BuiltInTypes)
    arg1:RegisterTypesIn(script.Parent.CustomTypes)
    script.Parent.BuiltInTypes:Destroy()
    script.Parent.CustomTypes:Destroy()
end
