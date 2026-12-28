-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ProximityPromptService = game:GetService("ProximityPromptService")
local Shared = require(script.Parent.Shared)
local t1 = {}
local v1 = false

local function isDoorTogglePrompt(u1: userdata) -- line: 18
    if u1.Name ~= "ProximityPrompt" then
        return false
    end

    local Map = workspace:FindFirstChild("Map")
    local conditional = Map and Map:FindFirstChild("Doors")

    return conditional ~= nil and u1:IsDescendantOf(conditional)
end

local function play() -- line: 28
    -- upvalues: Players (copy), Shared (copy)

    local LocalPlayer = Players.LocalPlayer
    local instance = LocalPlayer and LocalPlayer:FindFirstChild("Dead")

    if instance and instance:IsA("BoolValue") and instance.Value then
        print("[CameraShake.Door] Skipped — player is dead")
    elseif not Shared.shakeEnabled() then
        print("[CameraShake.Door] Skipped — CameraShake is Off")
    else
        print(
            string.format(
                "[CameraShake.Door] Shaking — magnitude=%.3f (base=%.3f * tilt=%.2f) roughness=%.1f fadeIn=%.2f fadeOut=%.2f",
                5,
                5,
                1,
                2,
                0.3,
                0.2
            )
        )
        Shared.playOnce(5, 2, 0.3, 0.2, Vector3.new(0.04, 0.04, 0.02), Vector3.new(0.3, 0.3, 0.15))
    end
end

function t1.start() -- line: 58
    -- upvalues: v1 (ref), ProximityPromptService (copy), Players (copy), play (copy), isDoorTogglePrompt (copy)

    if v1 then
        return
    end

    v1 = true
    print("[CameraShake.Door] Started — listening for Map.Doors ProximityPrompt triggers")
    ProximityPromptService.PromptTriggered:Connect(
        function(prompt: ProximityPrompt, playerWhoTriggered: Player) -- line: 65
            -- upvalues: Players (copy), play (copy), isDoorTogglePrompt (copy)

            if
                playerWhoTriggered ~= Players.LocalPlayer
                or not prompt:IsA("ProximityPrompt")
                or not isDoorTogglePrompt(prompt)
            then
                return
            end

            print("[CameraShake.Door] Door prompt triggered:", prompt:GetFullName())
            play()
        end
    )
end

return t1
