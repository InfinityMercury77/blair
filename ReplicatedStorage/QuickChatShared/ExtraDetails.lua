-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

require(script.Parent.Types)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local SharedData = ReplicatedStorage.SharedData
local EquipmentData = require(SharedData.EquipmentData)
local MapInfo = require(SharedData.MapInfo)
local SubjectTypes = require(game.ReplicatedStorage.PhotoCameraService.SubjectTypes)
local Challenges = require(SharedData.Challenges)
local Ghosts = if RunService:IsClient() then ReplicatedStorage.Remotes.GetGhostInformation.GetGhostTypes:InvokeServer() else require(
    game.ServerScriptService.ServerHandler.GhostHandler.Modules.Globals
).GhostTypes
table.sort(Ghosts)
RunService = {}

for key, _ in EquipmentData do
    table.insert(RunService, key)
end

table.sort(RunService)
EquipmentData = {}

for key, val in MapInfo do
    if val.Enabled and not val.Testing then
        table.insert(EquipmentData, key)
    end
end

table.sort(EquipmentData)
MapInfo = {}

for _, player in Players:GetPlayers() do
    if not (player:GetAttribute("AdminMode") or MapInfo[player.UserId]) then
        MapInfo[player.UserId] = player.DisplayName
        table.sort(MapInfo)
        player:GetAttributeChangedSignal("AdminMode"):Connect(function() -- line: 54
            -- upvalues: player (copy), MapInfo (copy)

            if not player:GetAttribute("AdminMode") then
                return
            end

            MapInfo[player.UserId] = nil
            table.sort(MapInfo)
        end)
    end
end

Players.PlayerAdded:Connect(function(player: Player) -- line: 64
    -- upvalues: MapInfo (copy)

    if player:GetAttribute("AdminMode") or MapInfo[player.UserId] then
        return
    end

    MapInfo[player.UserId] = player.DisplayName
    table.sort(MapInfo)
    player:GetAttributeChangedSignal("AdminMode"):Connect(function() -- line: 73
        -- upvalues: player (copy), MapInfo (copy)

        if not player:GetAttribute("AdminMode") then
            return
        end

        MapInfo[player.UserId] = nil
        table.sort(MapInfo)
    end)
end)
Players.PlayerRemoving:Connect(function(player) -- line: 83
    -- upvalues: MapInfo (copy)

    MapInfo[player.UserId] = nil
    table.sort(MapInfo)
end)
Players = {}

for key, _ in SubjectTypes do
    table.insert(Players, key)
end

table.sort(Players)
SubjectTypes = {}
local Map = workspace:FindFirstChild("Map")
local instance = Map and Map:FindFirstChild("Zones") or nil

if not instance then
    return
end

for _, child in instance:GetChildren() do
    if
        child:IsA("BasePart")
        and string.sub(child.Name, 1, 1) ~= "_"
        and (not child:FindFirstChild("Exclude") or not child.Exclude.Value)
    then
        local function FormatRoomName(text: string) -- line: 110
            local replacedText = string.gsub(text, "(%u)(%u%l)", "%1 %2")
            local replacedText_1 = string.gsub(replacedText, "(%l)(%u)", "%1 %2")
            local replacedText = string.gsub(replacedText_1, "(%a)(%d)", "%1 %2")

            return string.gsub(replacedText, "(%d)(%a)", "%1 %2") or ""
        end

        if not table.find(SubjectTypes, (FormatRoomName(child.Name))) then
            table.insert(SubjectTypes, (FormatRoomName(child.Name)))
        end
    end
end

table.sort(SubjectTypes)
local Challenges_1 = {}

for _, val in Challenges do
    table.insert(Challenges_1, val.Name)
end

table.sort(Challenges_1)

return {
    Ghosts = Ghosts,
    Evidence = {
        "Ultraviolet",
        "Ghost Writing",
        "Spirit Box",
        "Freezing Temp.",
        "EMF Level 5",
        "Ghost Orb",
        "SLS Anomaly"
    },
    Equipment = RunService,
    Maps = EquipmentData,
    GhostEvent = {
        "Candle",
        "Car Alarm",
        "Cry",
        "Door",
        "Fake Hunt",
        "Flash",
        "Manifestation",
        "Light",
        "Hallucination",
        "Phone",
        "Red Light",
        "Poltergeist Explosion",
        "Sing",
        "Generator",
        "Throw",
        "Water",
        "Wraith Float",
        "Vuultsplosion",
        "Demon Crucifix"
    },
    Players = MapInfo,
    CursedObjects = { "Spirit Board", "Tarot Cards", "Summoning Circle", "Music Box" },
    Rooms = SubjectTypes,
    ["ObjectiveNumber"] = { "one", "two", "three" },
    Challenges = Challenges_1,
    SaltSpeedType = { "fast", "normal" },
    BlinkSpeedType = { "fast", "normal", "slow", "very slow" },
    GhostSpeedType = { "very fast", "fast", "normal" }
}
