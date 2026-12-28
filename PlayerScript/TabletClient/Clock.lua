-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LiveSettings = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("LiveSettings")
)
local t1 = {}

function t1.Is12Hour() -- line: 13
    -- upvalues: LiveSettings (copy)

    return LiveSettings:Get("ClockFormat") == "12-hour"
end

function t1.Format(n1: number?, b1: boolean?) -- line: 18
    -- upvalues: t1 (copy)

    local date = os.date("*t", n1 or os.time())
    local choice = if b1 then string.format(":%02d", date.sec) else ""

    if t1.Is12Hour() then
        local remainder = date.hour % 12

        return string.format(
            "%d:%02d%s %s",
            if remainder == 0 then 12 else remainder,
            date.min,
            choice,
            if date.hour < 12 then "AM" else "PM"
        )
    end

    return string.format("%02d:%02d%s", date.hour, date.min, choice)
end

return t1
