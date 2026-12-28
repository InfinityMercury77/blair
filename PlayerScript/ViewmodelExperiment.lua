-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

if not (game.PlaceId == 7200194263 or RunService:IsStudio()) then
    return
end

local LocalPlayer = Players.LocalPlayer

local function waitForOn() -- line: 37
    -- upvalues: LocalPlayer (copy)

    while LocalPlayer:GetAttribute("ViewmodelExperiment") ~= true do
        LocalPlayer:GetAttributeChangedSignal("ViewmodelExperiment"):Wait()
    end
end

waitForOn()
local ViewmodelState = require(script.ViewmodelState)
local Viewmodel = require(script.Viewmodel)
local ToolAnims = require(script.ToolAnims)
RunService:BindToRenderStep(
    "ViewmodelExperimentHide",
    Enum.RenderPriority.Character.Value + 2,
    function() -- line: 53
        -- upvalues: ViewmodelState (copy)

        if not ViewmodelState.Active then
            return
        end

        for key in ViewmodelState.HiddenParts do
            key.LocalTransparencyModifier = 1
        end
    end
)
Viewmodel.Start()
ToolAnims.Start()
print("[ViewmodelExperiment] started for", LocalPlayer.Name)
