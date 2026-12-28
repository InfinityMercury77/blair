-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
XtraMissions = {}
XtraMissions.List = {
    doubleTrouble = {
        Name = "Double Trouble",
        DescriptionPoints = {
            "- Play with \"-2 Evidences\" challenge on Nightmare difficulty",
            "- Ghost will switch between two ghost types after hunts",
            "- The two ghost types share an evidence, identify both ghost types"
        },
        StartTime = 1774630800,
        EndTime = 1774803600,
        Prizes = {
            [1] = {
                Cash = 10000,
                XP = 10000,
                Titles = { "Xtra First" },
                Skins = { "ss_expunged", "sb_golden", "mic_golden" },
                Attachments = { "emfa_xtracrown" },
                Trophies = { "XtraTop5" }
            },
            [2] = {
                Cash = 6000,
                XP = 5000,
                Titles = { "Xtra Second" },
                Kits = { "The Fox" },
                Skins = { "cr_bonesy", "pc_easter", "sb_easter" },
                Attachments = { "saa_saltshooter" }
            },
            [3] = {
                Cash = 2400,
                XP = 2000,
                Titles = { "Xtra Third" },
                Skins = { "emf_flesh", "the_xtrapink", "pc_xtrapink" },
                Attachments = { "thea_honey" }
            },
            [4] = { Cash = 120, XP = 100, Skins = { "cr_xtrapink", "fl_xtrapink" } }
        },
        Contract = {
            AllowedMaps = {
                "Roadhouse",
                "Farmhouse",
                "Orphanage",
                "Stillhouse",
                "Juniper Street",
                "The Aldridge Hotel",
                "Dunwich Sanatorium"
            },
            AllowedDifficulties = { "Nightmare" },
            ForcedChallenges = { "evidencelessTwo" }
        },
        GameRewardMultiplier = 2.5
    }
}

function XtraMissions.GetPrizes(self: {[any]: any}, s1: string) -- line: 85
    local alternative = self.List[s1].Prizes or {}

    return {
        [1] = alternative[1],
        [2] = alternative[2],
        [3] = alternative[3],
        [4] = alternative[4]
    }
end

local function GetCurrentXtra(_) -- line: 98
    -- upvalues: RunService (copy), ReplicatedStorage (copy)

    local v1 = RunService:IsServer() and os.time()

    if not v1 then
        local conditional = ReplicatedStorage:FindFirstChild("ReplicatedValues") and ReplicatedStorage.ReplicatedValues:FindFirstChild(
            "ServerTime"
        )
        v1 = conditional and conditional.Value
    end

    assert(v1, "Current server time could not be evaluated")

    for key, val in XtraMissions.List do
        if
            val.StartTime
            and val.EndTime
            and not (v1 < val.StartTime)
            and not (v1 > val.EndTime)
        then
            return key, val
        end
    end
end

XtraMissions.GetCurrentXtra = GetCurrentXtra

return XtraMissions
