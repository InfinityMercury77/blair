-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

return {
    fastGhost = {
        Name = "Fast Ghost",
        Description = "Ghosts move 15% faster, chases included.",
        Weight = 0.6
    },
    slowPlayer = {
        Name = "Slow Players",
        Description = "Player speed is reduced by 25%.",
        Weight = 0.4
    },
    noGracePeriod = {
        Name = "No Grace Period",
        Description = "Ghosts will move and attack immediately after starting a hunt.",
        Weight = 0.3
    },
    noLights = {
        Name = "No Lights",
        Description = "Regular and strong flashlights will not function. Night vision disabled. Breaker destroyed.",
        Weight = 0.3
    },
    noCrucifixes = {
        Name = "No Crucifixes",
        Description = "Crucifixes will not prevent a hunt. Pocket crucifixes disabled.",
        Weight = 0.1
    },
    noSanity = {
        Name = "No Sanity",
        Description = "Players start with 0% sanity. Regeneration disabled. Cannot be regained in any way.",
        Weight = 0.25
    },
    noHiding = {
        Name = "No Hiding Spots",
        Description = "All closets and additional furniture hiding spots are blocked regardless of difficulty.",
        Weight = 0.2
    },
    evidencelessOne = {
        Name = "-1 Evidence",
        Description = "Ghosts will hide one of their evidences. Rely on their traits. Stacks with \"-2 Evidences\".",
        Weight = 0.35
    },
    ["evidencelessTwo"] = {
        Name = "-2 Evidences",
        Description = "Ghosts will hide two of their evidences. Rely on their traits. Stacks with \"-1 Evidence\".",
        Weight = 0.7
    },
    radStorm = {
        Name = "Rad Storm",
        Description = "A radioactive storm engulfs the site. Looking at the ghost permanently burns away your maximum stamina.",
        Weight = 0.25,
        Maps = { "Area 51" },
        Weather = "RadStorm"
    }
}
