-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

require(script.Parent.Types)

return function(player: userdata) -- line: 4
    repeat
        task.wait(1)
    until player:GetAttribute("GroupRank")

    local Success, Result = pcall(function() -- line: 10
        -- upvalues: player (copy)

        if player.UserId == 1826193 then
            return "RYE"
        end

        if player.UserId == 503112435 then
            return "rt"
        end

        if player:GetAttribute("Developer") then
            return "Developer"
        end

        if player:GetAttribute("HeadModerator") or player:GetAttribute("CommunityManager") then
            return "Moderator+"
        end

        if player:GetAttribute("Contributor") then
            return "Contributor"
        end

        if player:GetAttribute("ContentCreator") then
            return "Content Creator"
        end

        if player:GetAttribute("QualityAssurance") then
            return "Quality Assurance"
        end

        if player:GetAttribute("SpecialFan") then
            return "Special Fan"
        end

        return "Default"
    end)

    return Success and Result or "Default"
end
