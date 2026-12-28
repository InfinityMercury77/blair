-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local alternative = script:FindFirstAncestor("MatchConclusionClient"):FindFirstChild("EndStage") or workspace:FindFirstChild(
    "EndStage"
)

if not alternative then
    return nil
end

return alternative.SurfaceGui
