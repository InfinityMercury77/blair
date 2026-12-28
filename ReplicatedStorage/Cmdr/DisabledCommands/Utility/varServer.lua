-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local DataStoreService = game:GetService("DataStoreService")
local list = {}
local v1
local v2
task.spawn(function() -- line: 5
    -- upvalues: v1 (ref), v2 (ref), DataStoreService (copy), list (copy)

    v1, v2 = pcall(function() -- line: 6
        -- upvalues: DataStoreService (copy)

        local dataStore = DataStoreService:GetDataStore("_package/eryn.io/Cmdr")
        dataStore:GetAsync("test_key")

        return dataStore
    end)

    while #list > 0 do
        coroutine.resume(table.remove(list, 1))
    end
end)

return function(arg1, arg2) -- line: 17
    -- upvalues: v1 (ref), list (copy), v2 (ref)

    if v1 == nil then
        table.insert(list, coroutine.running())
        coroutine.yield()
    end

    local v3 = false
    local v4 = true

    if arg2:sub(1, 1) == "$" then
        arg2 = arg2:sub(2)
        v3 = true
    end

    if arg2:sub(1, 1) == "." then
        arg2 = arg2:sub(2)
        v4 = false
    end

    if v4 and not v1 then
        return "# You must publish this place to the web to use saved keys."
    end

    local joinedText = "var_" .. (if v3 then "global" else tostring(arg1.Executor.UserId))

    if v4 then
        local joinedText_1 = joinedText .. "_" .. arg2
        local list = v2:GetAsync(joinedText_1) or ""

        if type(list) == "table" then
            return table.concat(list, ",") or ""
        end

        return list
    end

    local list = arg1:GetStore(joinedText)[arg2] or ""

    if type(list) == "table" then
        return table.concat(list, ",") or ""
    end

    return list
end
