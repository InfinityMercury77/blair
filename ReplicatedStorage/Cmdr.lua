-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local RunService = game:GetService("RunService")
local Util = require(script.Shared:WaitForChild("Util"))

if RunService:IsServer() == false then
    error("Cmdr server module is somehow running on a client!")
end

local t1 = setmetatable(
    { ReplicatedRoot = nil, RemoteFunction = nil, RemoteEvent = nil, Util = Util },
    {
        __index = function(self, arg1) --[[ __index ]] -- line: 16
            local fn = self.Registry[arg1]

            if fn and type(fn) == "function" then
                return function(_, ...) -- line: 19
                    -- upvalues: fn (copy), self (copy)

                    return fn(self.Registry, ...)
                end
            end
        end
    }
)
t1.Registry = require(script.Shared.Registry)(t1)
t1.Dispatcher = require(script.Shared.Dispatcher)(t1)
require(script.Initialize)(t1)

t1.RemoteFunction.OnServerInvoke = function(arg2, arg3, arg4) -- line: 33
    -- upvalues: t1 (ref)

    if #arg3 > 100000 then
        return "Input too long"
    end

    return t1.Dispatcher:EvaluateAndRun(arg3, arg2, arg4)
end

return t1
