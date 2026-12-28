-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return function(t1: {[any]: any}) -- line: 10
    local text = string.split(debug.traceback(), "\n")[2]
    local text_1 = string.split(text, ":")[1]
    local parts = string.split(text_1, ".")
    local v1 = parts[#parts]

    local function GetPathString() -- line: 23
        -- upvalues: t1 (copy)

        if not t1.Path or typeof(t1.Path) ~= "table" or #t1.Path == 0 then
            return
        end

        local text = ""

        for key, val in t1.Path or {} do
            if key ~= #t1.Path then
            end

            text ..= `{val}{if key ~= #t1.Path then "/" else ""}`
        end

        return text
    end

    return `{if t1.Success then "✅ — " else ""}{t1.Emoji and `[{t1.Emoji}]` or ""} {`[{v1}]{if GetPathString() then " — " else ""}`}{GetPathString() and `[{GetPathString()}]` or ""}{t1.Description and ` — {t1.Description}` or " — No description given."}`
end
