-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "run",
    Aliases = { ">" },
    AutoExec = {
        "alias \"discard|Run a command and discard the output.\" replace ${run $1} .* \\\"\\\""
    },
    Description = "Runs a given command string (replacing embedded commands).",
    Group = "DefaultUtil",
    Args = { { Type = "string", Name = "Command", Description = "The command string to run" } },
    Run = function(self, arg1) --[[ Run ]] -- line: 17
        return self.Cmdr.Util.RunCommandString(self.Dispatcher, arg1)
    end
}
