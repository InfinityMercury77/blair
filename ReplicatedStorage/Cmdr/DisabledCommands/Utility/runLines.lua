-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "run-lines",
    Aliases = {},
    Description = "Splits input by newlines and runs each line as its own command. This is used by the init-run command.",
    Group = "DefaultUtil",
    Args = {
        { Type = "string", Name = "Script", Description = "The script to parse.", Default = "" }
    },
    ClientRun = function(self, arg1) --[[ ClientRun ]] -- line: 15
        if #arg1 == 0 then
            return ""
        end

        local matches = self.Dispatcher:Run("var", "INIT_PRINT_OUTPUT") ~= ""
        local list = arg1:gsub("\n+", "\n"):split("\n")

        for _, val in ipairs(list) do
            if val:sub(1, 1) ~= "#" then
                local v1 = self.Dispatcher:EvaluateAndRun(val)

                if matches then
                    self:Reply(v1)
                end
            end
        end

        return ""
    end
}
