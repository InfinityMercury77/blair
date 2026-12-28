-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "pick",
    Aliases = {},
    Description = "Picks a value out of a comma-separated list.",
    Group = "DefaultUtil",
    Args = {
        {
            Type = "integer",
            Name = "Index to pick",
            Description = "The index of the item you want to pick"
        },
        { Type = "string", Name = "CSV", Description = "The comma-separated list" }
    },
    Run = function(_, arg1, arg2) --[[ Run ]] -- line: 19
        return arg2:split(",")[arg1] or ""
    end
}
