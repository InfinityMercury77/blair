-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "unbind",
    Aliases = {},
    Description = "Unbinds an input previously bound with Bind",
    Group = "DefaultUtil",
    Args = {
        {
            Type = "userInput ! bindableResource @ player",
            Name = "Input/Key",
            Description = "The key or input type you'd like to unbind."
        }
    },
    ClientRun = function(self, arg1) --[[ ClientRun ]] -- line: 14
        local CMDRBinds = self:GetStore("CMDR_Binds")

        if CMDRBinds[arg1] then
            CMDRBinds[arg1]:Disconnect()
            CMDRBinds[arg1] = nil

            return "Unbound command from input."
        end

        return "That input wasn't bound."
    end
}
