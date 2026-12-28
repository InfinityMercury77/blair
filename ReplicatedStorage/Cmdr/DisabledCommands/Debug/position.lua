-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "position",
    Aliases = { "pos" },
    Description = "Returns Vector3 position of you or other players. Empty string is the player has no character.",
    Group = "DefaultDebug",
    Args = {
        {
            Type = "player",
            Name = "Player",
            Description = "The player to report the position of. Omit for your own position.",
            Default = game:GetService("Players").LocalPlayer
        }
    },
    ClientRun = function(_, player) --[[ ClientRun ]] -- line: 17
        local Character = player.Character

        if not Character or not Character:FindFirstChild("HumanoidRootPart") then
            return ""
        end

        return tostring(Character.HumanoidRootPart.Position):gsub("%s", "")
    end
}
