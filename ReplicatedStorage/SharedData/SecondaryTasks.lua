-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local sequence = {
    {
        Map = "Random",
        Difficulty = "Random",
        Key = "takeGhostPhoto",
        Steps = NumberRange.new(1, 3),
        Text = "Take a picture of the ghost"
    },
    {
        Map = "Random",
        Difficulty = "Random",
        Key = "surviveHunt",
        Steps = NumberRange.new(3, 5),
        Text = "Survive a ghost hunt"
    },
    {
        Map = "Random",
        Difficulty = "Random",
        Key = "incenseHunt",
        Steps = NumberRange.new(4, 6),
        Text = "Incense the ghost during a hunt"
    }
}

if not sequence or #sequence == 0 then
    warn("Tasks table is empty or nil. Populating with default task.")
    sequence = {
        {
            Map = "Fallback",
            Difficulty = "Easy",
            Key = "defaultTask",
            Steps = NumberRange.new(1, 1),
            Text = "Complete the fallback task"
        }
    }
end

return sequence
