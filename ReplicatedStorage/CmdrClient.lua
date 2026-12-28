-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local RunService = game:GetService("RunService")
game:GetService("StarterGui")
local _ = game:GetService("Players").LocalPlayer
local Shared = script:WaitForChild("Shared")
local Util = require(Shared:WaitForChild("Util"))

if RunService:IsClient() == false then
    error(
        "Server scripts cannot require the client library. Please require the server library to use Cmdr in your own code."
    )
end

local t1 = setmetatable(
    {
        ReplicatedRoot = script,
        RemoteFunction = script:WaitForChild("CmdrFunction"),
        RemoteEvent = script:WaitForChild("CmdrEvent"),
        ActivationKeys = { [Enum.KeyCode.F2] = true },
        Enabled = true,
        MashToEnable = false,
        ActivationUnlocksMouse = false,
        HideOnLostFocus = true,
        PlaceName = "Cmdr",
        Util = Util,
        Events = {}
    },
    {
        __index = function(self, arg1) --[[ __index ]] -- line: 28
            local fn = self.Dispatcher[arg1]

            if fn and type(fn) == "function" then
                return function(_, ...) -- line: 31
                    -- upvalues: fn (copy), self (copy)

                    return fn(self.Dispatcher, ...)
                end
            end
        end
    }
)
t1.Registry = require(Shared.Registry)(t1)
t1.Dispatcher = require(Shared.Dispatcher)(t1)
local v1 = require(script.CmdrInterface)(t1)

function t1.SetActivationKeys(self, arg2) -- line: 49
    -- upvalues: Util (copy)

    self.ActivationKeys = Util.MakeDictionary(arg2)
end

function t1.SetPlaceName(self, PlaceName) -- line: 54
    -- upvalues: v1 (copy)

    self.PlaceName = PlaceName
    v1.Window:UpdateLabel()
end

function t1.SetEnabled(self, Enabled) -- line: 60
    self.Enabled = Enabled
end

function t1.SetActivationUnlocksMouse(self, ActivationUnlocksMouse) -- line: 65
    self.ActivationUnlocksMouse = ActivationUnlocksMouse
end

function t1.Show(self) -- line: 70
    -- upvalues: v1 (copy)

    if not self.Enabled then
        return
    end

    v1.Window:Show()
end

function t1.Hide(_) -- line: 79
    -- upvalues: v1 (copy)

    v1.Window:Hide()
end

function t1.Toggle(self) -- line: 84
    -- upvalues: v1 (copy)

    if not self.Enabled then
        return self:Hide()
    end

    v1.Window:SetVisible(not v1.Window:IsVisible())
end

function t1.SetMashToEnable(self, MashToEnable) -- line: 93
    self.MashToEnable = MashToEnable

    if MashToEnable then
        self:SetEnabled(false)
    end
end

function t1.SetHideOnLostFocus(self, HideOnLostFocus) -- line: 102
    self.HideOnLostFocus = HideOnLostFocus
end

function t1.HandleEvent(self, arg3, arg4) -- line: 107
    self.Events[arg3] = arg4
end

if RunService:IsServer() == false then
    t1.Registry:RegisterTypesIn(script:WaitForChild("Types"))
    t1.Registry:RegisterCommandsIn(script:WaitForChild("Commands"))
end

t1.RemoteEvent.OnClientEvent:Connect(function(arg5, ...) -- line: 118
    -- upvalues: t1 (ref)

    if t1.Events[arg5] then
        t1.Events[arg5](...)
    end
end)
require(script.DefaultEventHandlers)(t1)

return t1
