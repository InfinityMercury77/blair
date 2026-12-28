-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

repeat
    task.wait(1)
until ReplicatedStorage.ReplicatedValues.ServerLoaded.Value

for _, tagged in (CollectionService:GetTagged("SpecialEventPrompt")) do
    local Success, Result = pcall(function() -- line: 14
        -- upvalues: tagged (copy), LocalPlayer (copy)

        if not tagged:IsDescendantOf(workspace) then
            tagged:Destroy()
        end

        local EventAccess = tagged:FindFirstChild("EventAccess")

        if not EventAccess then
            tagged:Destroy()
        end

        if not require(EventAccess)(LocalPlayer) then
            tagged:Destroy()
        end
    end)

    if not Success then
        tagged:Destroy()
        warn(
            "Something went wrong when handling the " .. tostring(tagged.Name) .. " event prompt. Callback:\n" .. Result
        )
    end
end
