-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Debug = require(script.Parent.Debug)

local function write(...) -- line: 3
    -- upvalues: Debug (copy)

    if not Debug.Enabled then
        return
    end

    print("[PlayerAudio]", ...)
end

return write
