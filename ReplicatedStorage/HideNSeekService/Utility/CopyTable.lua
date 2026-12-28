-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return function(t1: {[any]: any}) -- line: 4
    local t2 = {}

    local function CopyTable(t3: {[any]: any}, t4: {[any]: any}) -- line: 7
        -- upvalues: CopyTable (copy)

        for key, val in t3 do
            if type(val) == "table" then
                t4[key] = {}
                CopyTable(val, t4[key])
            else
                t4[key] = val
            end
        end
    end

    CopyTable(t1, t2)

    return t2
end
