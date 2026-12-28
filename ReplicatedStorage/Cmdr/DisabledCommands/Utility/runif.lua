-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local dictionary = {
    startsWith = function(self, arg1) --[[ startsWith ]] -- line: 2
        if self:sub(1, #arg1) == arg1 then
            return self:sub(#arg1 + 1)
        end
    end
}

return {
    Name = "runif",
    Aliases = {},
    Description = "Runs a given command string if a certain condition is met.",
    Group = "DefaultUtil",
    Args = {
        { Type = "conditionFunction", Name = "Condition", Description = "The condition function" },
        {
            Type = "string",
            Name = "Argument",
            Description = "The argument to the condition function"
        },
        { Type = "string", Name = "Test against", Description = "The text to test against." },
        {
            Type = "string",
            Name = "Command",
            Description = "The command string to run if requirements are met. If omitted, return value from condition function is used.",
            Optional = true
        }
    },
    Run = function(self, arg2, arg3, arg4, arg5) --[[ Run ]] -- line: 38
        -- upvalues: dictionary (copy)

        local fn = dictionary[arg2]

        if not fn then
            return ("Condition %q is not valid."):format(arg2)
        end

        local v1 = fn(arg4, arg3)

        if v1 then
            return self.Dispatcher:EvaluateAndRun(
                self.Cmdr.Util.RunEmbeddedCommands(self.Dispatcher, arg5 or v1)
            )
        end

        return ""
    end
}
