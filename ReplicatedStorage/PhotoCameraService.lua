-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local PhotoCameraBackend
local RunService = game:GetService("RunService")
do
    local ServerScriptService = game:GetService("ServerScriptService")

    if RunService:IsServer() then
        PhotoCameraBackend = require(ServerScriptService.ServerHandler.PhotoCameraBackend)
        require(script.SubjectTypes)
    end
end
local t1 = {}

function t1.TakePhoto(_: {[any]: any}, u1: userdata, u2: CFrame) -- line: 28
    -- upvalues: RunService (copy), PhotoCameraBackend (ref)

    if RunService:IsClient() then
        return script.Events.TakePhoto:InvokeServer(u1, u2)
    end

    return PhotoCameraBackend:TakePhoto(u1, u2)
end

function t1.TakeFakePhoto(_: {[any]: any}, u3: userdata, s1: string) -- line: 47
    -- upvalues: RunService (copy), PhotoCameraBackend (ref)

    if RunService:IsClient() then
        return script.Events.TakeFakePhoto:InvokeServer(u3, s1)
    end

    return PhotoCameraBackend:TakeFakePhoto(u3, s1)
end

function t1.OnPhotoTaken() -- line: 65
    return script.Events.OnPhotoTaken.OnClientEvent
end

function t1.GetPhotographedObjects(_: {[any]: any}, b1: boolean?) -- line: 75
    -- upvalues: PhotoCameraBackend (ref)

    return PhotoCameraBackend:GetPhotographedObjects(b1)
end

t1.MaxPhotosAllowed = RunService:IsServer() and PhotoCameraBackend.MaxPhotosAllowed or nil
t1.CameraSettings = require(script.CameraSettings)
t1.InstanceBlacklist = require(script.InstanceBlacklist)
t1.ProvideLatePhotos = script.Events.ProvideLatePhotos
t1.ProvideNewPhoto = script.Events.ProvideNewPhoto
t1.SubjectTypes = require(script.SubjectTypes)
t1.ValidGhostBodyParts = {
    "HumanoidRootPart",
    "Head",
    "LeftHand",
    "RightHand",
    "LeftFoot",
    "RightFoot"
}
t1.ValidDeadBodyParts = {
    "HumanoidRootPart",
    "Head",
    "LeftHand",
    "RightHand",
    "LeftFoot",
    "RightFoot"
}

function t1.ForceRemove(_: {[any]: any}, n1: number) -- line: 103
    -- upvalues: RunService (copy), PhotoCameraBackend (ref)

    if RunService:IsClient() then
        script.Events.ForceRemovePhoto:FireServer(n1)
    else
        PhotoCameraBackend:ForceRemove(n1)
    end
end

function t1.OnPhotoRemoved() -- line: 121
    return script.Events.OnPhotoRemoved.OnClientEvent
end

function t1.VoteKeep(_: {[any]: any}, n2: number, u4: userdata?) -- line: 131
    -- upvalues: RunService (copy), PhotoCameraBackend (ref)

    if RunService:IsClient() then
        return script.Events.VoteOnPhoto:FireServer(n2, "Keep")
    end

    if not u4 then
        warn(
            "[PhotoCameraService]: A Player argument must be provided when calling :VoteKeep() from the server."
        )

        return
    end

    return PhotoCameraBackend:VoteKeep(n2, u4)
end

function t1.VoteRemove(_: {[any]: any}, n3: number, u5: userdata?) -- line: 154
    -- upvalues: RunService (copy), PhotoCameraBackend (ref)

    if RunService:IsClient() then
        return script.Events.VoteOnPhoto:FireServer(n3, "Remove")
    end

    if not u5 then
        warn(
            "[PhotoCameraService]: A Player argument must be provided when calling :VoteRemove() from the server."
        )

        return
    end

    return PhotoCameraBackend:VoteRemove(n3, u5)
end

function t1.OnPhotoVotesChanged() -- line: 177
    return script.Events.OnPhotoVotesChanged.OnClientEvent
end

function t1.OnRemoveVote() -- line: 187
    return script.Events.OnRemovePhotoVote.OnClientEvent
end

function t1.StartPhotoRemovalVote(_: {[any]: any}, n4: number) -- line: 196
    -- upvalues: RunService (copy)

    if RunService:IsClient() then
        return script.Events.StartPhotoRemovalVote:FireServer(n4)
    end
end

function t1.GetPhotoDataById(_: {[any]: any}, n5: number) -- line: 209
    -- upvalues: RunService (copy), PhotoCameraBackend (ref)

    if RunService:IsServer() then
        return PhotoCameraBackend:GetPhotoDataById(n5)
    end

    return script.Events.GetPhotoDataById:InvokeServer(n5)
end

function t1.OnPhotoVoteStart() -- line: 227
    return script.Events.OnPhotoVoteStart.OnClientEvent
end

function t1.OnPhotoVoteEnd() -- line: 237
    return script.Events.OnPhotoVoteEnd.OnClientEvent
end

function t1.HasActiveVoteLimitBeenReached(_) -- line: 247
    -- upvalues: RunService (copy), PhotoCameraBackend (ref)

    if RunService:IsServer() then
        return PhotoCameraBackend:HasActiveVoteLimitBeenReached()
    end

    return script.Events.HasActiveVoteLimitBeenReached:InvokeServer()
end

function t1.OnCreatePhotoFramesDirective() -- line: 264
    return script.Events.OnCreatePhotoFramesDirective.OnClientEvent
end

function t1.CanClientDeletePhoto(_: {[any]: any}, n6: number) -- line: 273
    -- upvalues: RunService (copy), PhotoCameraBackend (ref)

    if RunService:IsClient() then
        return script.Events.CanClientDeletePhoto:InvokeServer(n6)
    end

    return PhotoCameraBackend:CanClientDeletePhoto(n6)
end

return t1
