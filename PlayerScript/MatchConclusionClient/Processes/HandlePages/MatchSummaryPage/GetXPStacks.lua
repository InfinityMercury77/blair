-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local SharedFunctions = require(game.ReplicatedStorage.SharedData.SharedFunctions)

return function(n1: number, n2: number) -- line: 11
    -- upvalues: SharedFunctions (copy)

    local list = {}
    local Level = n1
    local RemainingXP = n2

    local function Update() -- line: 18
        -- upvalues: SharedFunctions (copy), Level (ref), RemainingXP (ref), list (copy), Update (copy)

        local MaxXP = SharedFunctions:GetMaxXP(Level)
        local clampedValue = math.clamp(RemainingXP - MaxXP, 0, MaxXP)

        local function Stack() -- line: 23
            -- upvalues: list (copy), Level (ref), RemainingXP (ref), clampedValue (copy), MaxXP (copy)

            table.insert(
                list,
                {
                    Level = Level,
                    RemainingXP = RemainingXP,
                    ["LevelUpXP"] = clampedValue,
                    MaxXP = MaxXP
                }
            )
        end

        RemainingXP -= clampedValue

        if MaxXP <= RemainingXP then
            Level += 1
            Stack()
            Update()
        else
            Stack()
        end
    end

    return list
end
