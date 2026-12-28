-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local controls = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()

local function isSealed() -- line: 21
    -- upvalues: LocalPlayer (copy)

    local Character = LocalPlayer.Character

    if not Character or Character:GetAttribute("HidingTransition") ~= nil then
        return false
    end

    return Character:GetAttribute("Hiding") == true or Character:GetAttribute("Tagged") == true
end

local function syncControls() -- line: 29
    -- upvalues: LocalPlayer (copy), controls (copy), isSealed (copy)

    if LocalPlayer:GetAttribute("IsHiding") == true and not isSealed() then
        controls:Disable()
    else
        controls:Enable()
    end
end

LocalPlayer:GetAttributeChangedSignal("IsHiding"):Connect(syncControls)
RunService.Heartbeat:Connect(syncControls)

if LocalPlayer:GetAttribute("IsHiding") == true and not isSealed() then
    controls:Disable()
else
    controls:Enable()
end
