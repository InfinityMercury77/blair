-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "convertTimestamp",
    Aliases = { "date" },
    Description = "Convert a timestamp to a human-readable format.",
    Group = "DefaultUtil",
    Args = {
        {
            Type = "number",
            Name = "timestamp",
            Description = "A numerical representation of a specific moment in time.",
            Optional = true
        }
    },
    ClientRun = function(_, arg1) --[[ ClientRun ]] -- line: 14
        local alternative = arg1 or os.time()

        return `{os.date("%x", alternative)} {os.date("%X", alternative)}`
    end
}
