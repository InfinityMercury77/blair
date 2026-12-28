-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
local array = {}

function t1.add(t2: {[any]: any}) -- line: 10
    -- upvalues: array (copy)

    table.insert(array, t2)

    return function() -- line: 13
        -- upvalues: array (copy), t2 (copy)

        local index = table.find(array, t2)

        if index then
            table.remove(array, index)
        end
    end
end

function t1.check(s1: string, n1: number) -- line: 21
    -- upvalues: array (copy)

    local v1 = false

    for _, val in (table.clone(array)) do
        local Success, Result = pcall(val.IsUseful, s1, n1)

        if not Success then
            warn("[PlayerAudioController] IsUseful failed:", Result)
        elseif Result == true then
            v1 = true
            local Success, Result = pcall(val.Trigger, s1, n1)

            if not Success then
                warn("[PlayerAudioController] Trigger failed:", Result)
            end
        end
    end

    return v1
end

return t1
