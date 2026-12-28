-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}

function t1.new() -- line: 10
    local subtrahend
    local minuend
    local track = {}

    track.Start = function() -- line: 16
        -- upvalues: subtrahend (ref)

        subtrahend = os.clock()
    end

    track.Stop = function() -- line: 21
        -- upvalues: minuend (ref)

        minuend = os.clock()
    end

    track.GetResult = function() -- line: 27
        -- upvalues: subtrahend (ref), minuend (ref)

        if not subtrahend then
            warn("Cannot GetResult(); Benchmark has not started.")

            return
        end

        if not minuend then
            warn("Cannot GetResult(); Benchmark has not stopped.")

            return
        end

        local difference = minuend - subtrahend
        local choice = if difference < 60 then "s" elseif difference < 3600 then "m" else "h"

        return string.format(
            "%.4f%s",
            difference * ({ s = 1, m = 0.016666666666666666, h = 0.0002777777777777778 })[choice],
            choice
        )
    end

    return track
end

return t1
