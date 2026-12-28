-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "resolve",
    Aliases = {},
    Description = "Resolves Argument Value Operators into lists. E.g., resolve players * gives you a list of all players.",
    Group = "DefaultUtil",
    AutoExec = { "alias \"me|Displays your username\" resolve players ." },
    Args = {
        { Type = "type", Name = "Type", Description = "The type for which to resolve" },
        function(arg1) -- line: 15
            if arg1:GetArgument(1):Validate() == false then
                return
            end

            return {
                Type = arg1:GetArgument(1):GetValue(),
                Name = "Argument Value Operator",
                Description = "The value operator to resolve. One of: * ** . ? ?N",
                Optional = true
            }
        end
    },
    Run = function(self) --[[ Run ]] -- line: 29
        return table.concat(self:GetArgument(2).RawSegments, ",")
    end
}
