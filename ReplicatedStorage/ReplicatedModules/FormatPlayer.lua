-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")

return function(player: userdata?, list: {[any]: any}?) -- line: 17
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

    local function Includes(s1: string) -- line: 51
        -- upvalues: list (copy)

        return if list then table.find(list, s1) ~= nil else false
    end

    if Includes("DisplayName") or v1 then
        table.insert(list_1, player.DisplayName)
    end

    if Includes("Username") or v1 then
        table.insert(
            list_1,
            if Includes("DisplayName") then `(@{player.Name})` or `@{player.Name}` else `@{player.Name}`
        )
    end

    if Includes("UserId") then
        table.insert(list_1, `(#{player.UserId})`)
    end

    local list = {
        matches and player.DisplayName or "",
        if matches then `(@{player.Name})` or `@{player.Name}` else `@{player.Name}`,
        `(#{player.UserId})`
    }

    return table.concat(list_1, " "), table.concat(list, " ")
end
