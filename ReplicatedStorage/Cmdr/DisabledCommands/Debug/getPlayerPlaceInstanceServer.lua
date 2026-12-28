-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local TeleportService = game:GetService("TeleportService")

return function(_, arg1, arg2) -- line: 3
    -- upvalues: TeleportService (copy)

    arg2 = arg2 or "PlaceIdJobId"
    local Success, _, sequence, prefix, suffix = pcall(function() -- line: 6
        -- upvalues: TeleportService (copy), arg1 (copy)

        return TeleportService:GetPlayerPlaceInstanceAsync(arg1)
    end)

    if not Success or sequence and #sequence > 0 then
        if arg2 == "PlaceIdJobId" then
            return "0 -"
        end

        if arg2 == "PlaceId" then
            return "0"
        end

        if arg2 == "JobId" then
            return "-"
        end
    end

    if arg2 == "PlaceIdJobId" then
        return prefix .. " " .. suffix
    end

    if arg2 == "PlaceId" then
        return (tostring(prefix))
    end

    if arg2 == "JobId" then
        return (tostring(suffix))
    end
end
