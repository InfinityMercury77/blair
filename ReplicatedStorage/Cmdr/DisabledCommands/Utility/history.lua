-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "history",
    Aliases = {},
    AutoExec = {
        "alias \"!|Displays previous command from history.\" run ${history $1{number|Line Number}}",
        "alias \"^|Runs the previous command, replacing all occurrences of A with B.\" run ${run replace ${history -1} $1{string|A} $2{string|B}}",
        "alias \"!!|Reruns the last command.\" ! -1"
    },
    Description = "Displays previous commands from history.",
    Group = "DefaultUtil",
    Args = {
        {
            Type = "integer",
            Name = "Line Number",
            Description = "Command line number (can be negative to go from end)"
        }
    },
    ClientRun = function(self, arg1) --[[ ClientRun ]] -- line: 19
        local history = self.Dispatcher:GetHistory()

        if arg1 <= 0 then
            arg1 = #history + arg1
        end

        return history[arg1] or ""
    end
}
