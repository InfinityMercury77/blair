-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Developers = require(script.Parent.Developers)
require("@game/ReplicatedStorage/GlobalSharedTypes")
local t1 = {}

function t1.FormatPlayer(_: {[any]: any}, player: userdata?, list: {[any]: any}?) -- line: 10
    -- upvalues: Players (copy)

    if typeof(player) == "number" then
        player = Players:GetPlayerByUserId(player)
    elseif not player or typeof(player) ~= "Instance" or not player:IsA("Player") then
        warn("Cannot FormatPlayer(); Player is not a Player object or Number type.")
        player = nil
    end

    if not player then
        return "@Bad Arguments", "@Bad Arguments (#0)"
    end

    local list_1 = {}
    local matches = player.Name ~= player.DisplayName
    local v1 = list == nil

    if list then
        local v2 = true
        local list_1 = { "DisplayName", "Username", "UserId" }

        for _, val in list do
            if table.find(list_1, val) then
                v2 = false
            end
        end

        v1 = v2
    end

    local function Includes(arg1) -- line: 44
        -- upvalues: list (copy)

        return if list then table.find(list, arg1) ~= nil else false
    end

    if (if list then table.find(list, "DisplayName") ~= nil else false) or v1 then
        table.insert(list_1, player.DisplayName)
    end

    if (if list then table.find(list, "Username") ~= nil else false) or v1 then
        table.insert(
            list_1,
            (if list then table.find(list, "DisplayName") ~= nil else false) and ("(@%*)"):format(
                player.Name
            ) or ("@%*"):format(player.Name)
        )
    end

    if if list then table.find(list, "UserId") ~= nil else false then
        table.insert(list_1, (("(#%*)"):format(player.UserId)))
    end

    local list = {
        matches and player.DisplayName or "",
        matches and ("(@%*)"):format(player.Name) or ("@%*"):format(player.Name),
        (("(#%*)"):format(player.UserId))
    }

    return table.concat(list_1, " "), table.concat(list, " ")
end

function t1.GetMaxXP(_, arg2) -- line: 84
    return (math.clamp(math.floor(arg2 / 20) * 20 + 100, 50, 3000))
end

function t1.GetRecentFlag(_: {[any]: any}, u1: userdata) -- line: 91
    local Data = _G.Profiles[u1].Data
    local ACFlags = Data.ACFlags

    if not ACFlags then
        Data.ACFlags = {}
        ACFlags = Data.ACFlags
    end

    local v3

    for _, val in ACFlags do
        if not v3 or v3.Time < val.Time then
            v3 = val
        end
    end

    return v3
end

function t1.Flag(_: {[any]: any}, u2: userdata, Reason: string) -- line: 113
    local Data = _G.Profiles[u2].Data
    local ACFlags = Data.ACFlags

    if not ACFlags then
        Data.ACFlags = {}
        ACFlags = Data.ACFlags
    end

    table.insert(ACFlags, { Time = os.time(), Reason = Reason, PID = game.PlaceId })
end

function t1.IsPlayerPermitted(_: {[any]: any}, player: userdata, list: {[any]: any}, b1: boolean?) -- line: 129
    -- upvalues: Developers (copy)

    if b1 and not player:GetAttribute("GroupRank") then
        local clockTime = os.clock()

        repeat
            task.wait()
        until player:GetAttribute("GroupRank") or not player or os.clock() - clockTime >= 10
    end

    local function HasPermissionGroup(arg3) -- line: 141
        -- upvalues: list (copy)

        return table.find(list, arg3) ~= nil
    end

    if
        table.find(list, "Everyone") ~= nil
        or player:GetAttribute("Developer") and table.find(Developers, player.UserId)
        or table.find(list, "QualityAssurance") ~= nil and player:GetAttribute("QualityAssurance") and game.GameId ~= 2239430935
        or table.find(list, "QualityAssuranceUnrestricted") ~= nil and player:GetAttribute(
            "QualityAssurance"
        )
        or table.find(list, "GameModerator") ~= nil and player:GetAttribute("GameModerator")
        or table.find(list, "ModerationTeam") ~= nil and (player:GetAttribute("ModerationTeam") or player:GetAttribute(
            "GameModerator"
        ))
        or table.find(list, "EventHost") ~= nil and player:GetAttribute("EventHost")
    then
        return true
    end

    return false
end

function t1.StudioPrint(_, ...) -- line: 171
    -- upvalues: RunService (copy)

    if not RunService:IsStudio() then
        return
    end

    print(...)
end

function t1.StudioWarn(_, ...) -- line: 177
    -- upvalues: RunService (copy)

    if not RunService:IsStudio() then
        return
    end

    warn(...)
end

function t1.StudioError(_, ...) -- line: 183
    -- upvalues: RunService (copy)

    if not RunService:IsStudio() then
        return
    end

    error(...)
end

function t1.GetSecondsFromString(_: {[any]: any}, text: string) -- line: 193
    if typeof(text) == "number" then
        return (math.clamp(text, 10, 315576000))
    end

    local dictionary = {
        y = 31536000,
        mo = 2592000,
        w = 604800,
        d = 86400,
        h = 3600,
        m = 60,
        s = 1
    }
    local total = 0

    for key, val in string.gmatch(text, "(%d+)([a-z]+)") do
        local factor = dictionary[val]

        if factor then
            total += tonumber(key) * factor
        else
            return ("Invalid time unit: %*"):format(val), false
        end
    end

    if total < 10 then
        return "Invalid or too short time duration", false
    end

    return math.clamp(total, 10, 315576000), true
end

return t1
