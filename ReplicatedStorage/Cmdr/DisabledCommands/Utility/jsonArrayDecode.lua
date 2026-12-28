-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    Name = "json-array-decode",
    Aliases = {},
    Description = "Decodes a JSON Array into a comma-separated list",
    Group = "DefaultUtil",
    Args = { { Type = "json", Name = "JSON", Description = "The JSON array." } },
    ClientRun = function(_, list) --[[ ClientRun ]] -- line: 14
        if type(list) ~= "table" then
            list = { list }
        end

        return table.concat(list, ",")
    end
}
