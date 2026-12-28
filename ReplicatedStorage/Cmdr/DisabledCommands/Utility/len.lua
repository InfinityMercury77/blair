-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "len",
    Aliases = {},
    Description = "Returns the length of a comma-separated list",
    Group = "DefaultUtil",
    Args = { { Type = "string", Name = "CSV", Description = "The comma-separated list" } },
    Run = function(_, arg1) --[[ Run ]] -- line: 14
        return #arg1:split(",")
    end
}
