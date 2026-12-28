-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "alias",
    Aliases = {},
    Description = "Creates a new, single command out of a command and given arguments.",
    Group = "DefaultUtil",
    Args = {
        {
            Type = "string",
            Name = "Alias name",
            Description = "The key or input type you'd like to bind the command to."
        },
        {
            Type = "string",
            Name = "Command string",
            Description = "The command text you want to run. Separate multiple commands with \"&&\". Accept arguments with $1, $2, $3, etc."
        }
    },
    ClientRun = function(self, arg1, arg2) --[[ ClientRun ]] -- line: 19
        self.Cmdr.Registry:RegisterCommandObject(self.Cmdr.Util.MakeAliasCommand(arg1, arg2), true)

        return ("Created alias %q"):format(arg1)
    end
}
