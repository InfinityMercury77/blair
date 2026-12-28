-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local HttpService = game:GetService("HttpService")

return {
    Name = "json-array-encode",
    Aliases = {},
    Description = "Encodes a comma-separated list into a JSON array",
    Group = "DefaultUtil",
    Args = { { Type = "string", Name = "CSV", Description = "The comma-separated list" } },
    Run = function(_, arg1) --[[ Run ]] -- line: 16
        -- upvalues: HttpService (copy)

        return HttpService:JSONEncode(arg1:split(","))
    end
}
