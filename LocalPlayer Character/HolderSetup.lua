-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local LocalPlayer = game.Players.LocalPlayer

repeat
    task.wait()
until LocalPlayer.Character

local HumanoidRootPart = LocalPlayer.Character:WaitForChild("HumanoidRootPart")
HumanoidRootPart.Anchored = true
workspace:WaitForChild("Map"):WaitForChild("Van"):WaitForChild("CoreElements"):WaitForChild(
    "SpawnLocation"
)
HumanoidRootPart.Anchored = false

if LocalPlayer:GetAttribute("AdminMode") then
    task.wait(5)
end
