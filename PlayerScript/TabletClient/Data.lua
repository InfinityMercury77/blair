-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GetGhostInformation = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild(
    "GetGhostInformation"
)
local t1 = {}
t1.Evidence = {
    "Ultraviolet",
    "Ghost Writing",
    "Spirit Box",
    "Freezing Temp.",
    "EMF Level 5",
    "Ghost Orb",
    "SLS Anomaly"
}
table.sort(t1.Evidence)
t1.GhostTypes = {}
t1.TeaserCount = 0
t1.GhostEvidence = {}
t1.GhostProfiles = {}
t1.Equipment = {}

function t1.UpcomingCount() -- line: 28
    -- upvalues: GetGhostInformation (copy)

    local UpcomingGhostCount = GetGhostInformation:GetAttribute("UpcomingGhostCount")

    return if typeof(UpcomingGhostCount) == "number" then UpcomingGhostCount else 0
end

function t1.Load() -- line: 33
    -- upvalues: GetGhostInformation (copy), t1 (copy), ReplicatedStorage (copy)

    local Success, Result = pcall(function() -- line: 34
        -- upvalues: GetGhostInformation (copy)

        return GetGhostInformation.GetGhostTypes:InvokeServer()
    end)
    local Success_1, Result_1 = pcall(function() -- line: 37
        -- upvalues: GetGhostInformation (copy)

        return GetGhostInformation.GetGhostEvidences:InvokeServer()
    end)
    local Success_2, Result_2 = pcall(function() -- line: 40
        -- upvalues: GetGhostInformation (copy)

        return GetGhostInformation.GetGhostData:InvokeServer()
    end)

    if Success and typeof(Result) == "table" then
        t1.GhostTypes = table.clone(Result)
        table.sort(t1.GhostTypes)
    end

    t1.TeaserCount = GetGhostInformation:GetAttribute("TeaserGhostCount") or 0

    if Success_1 and typeof(Result_1) == "table" then
        for key, val in Result_1 do
            local list = {}

            for _, val in val do
                table.insert(list, if val == "Freezing Temperatures" then "Freezing Temp." else val)
            end

            t1.GhostEvidence[key] = list
        end
    end

    if Success_2 and typeof(Result_2) == "table" then
        t1.GhostProfiles = Result_2
    end

    local Success, Result = pcall(
        require,
        ReplicatedStorage:WaitForChild("SharedData"):WaitForChild("EquipmentData")
    )

    if Success and typeof(Result) == "table" then
        for key, val in Result do
            if typeof(val) == "table" then
                table.insert(
                    t1.Equipment,
                    { Name = key, Description = val.Description or "", Image = val.Image or "" }
                )
            end
        end

        table.sort(t1.Equipment, function(arg1, arg2) -- line: 74
            return arg1.Name < arg2.Name
        end)
    end
end

return t1
