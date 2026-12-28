-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "rand",
    Aliases = {},
    Description = "Returns a random number between min and max",
    Group = "DefaultUtil",
    Args = {
        {
            Type = "integer",
            Name = "First number",
            Description = "If second number is nil, random number is between 1 and this value. If second number is provided, number is between this number and the second number."
        },
        {
            Type = "integer",
            Name = "Second number",
            Description = "The upper bound.",
            Optional = true
        }
    },
    Run = function(_, arg1, arg2) --[[ Run ]] -- line: 20
        return (tostring(arg2 and math.random(arg1, arg2) or math.random(arg1)))
    end
}
