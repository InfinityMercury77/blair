-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

require(script.Parent.Types)
local lookup = {}

for key, val in { script.Ghosts, script.Gameplay } do
    if val:IsA("ModuleScript") then
        lookup[key] = { Name = val.Name, ["Options"] = require(val) }
    end
end

return lookup
