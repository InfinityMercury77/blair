-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "echo",
    Aliases = { "=" },
    Description = "Echoes your text back to you.",
    Group = "DefaultUtil",
    Args = { { Type = "string", Name = "Text", Description = "The text." } },
    Run = function(_, arg1) --[[ Run ]] -- line: 14
        return arg1
    end
}
