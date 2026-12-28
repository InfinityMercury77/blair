-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local t1 = {}

local function tweenInfo(arg1) -- line: 11
    return TweenInfo.new(
        arg1.Duration,
        arg1.EasingStyle or Enum.EasingStyle.Linear,
        arg1.EasingDirection or Enum.EasingDirection.Out
    )
end

function t1.playTween(list, arg2, arg3, arg4) -- line: 19
    -- upvalues: TweenService (copy), tweenInfo (copy)

    local track = TweenService:Create(arg2, tweenInfo(arg3), arg4)
    table.insert(list, track)
    track:Play()

    return track
end

function t1.applyStandardCameraLook(arg5, arg6, arg7) -- line: 26
    -- upvalues: t1 (copy), Lighting (copy)

    t1.playTween(arg5, arg6, arg7.ColorCorrectionTween, arg7.ColorCorrection)

    if arg7.Atmosphere then
        local Atmosphere = Lighting:FindFirstChild("Atmosphere")

        if Atmosphere then
            t1.playTween(arg5, Atmosphere, arg7.AtmosphereTween, arg7.Atmosphere)
        end
    end

    if arg7.Lighting then
        t1.playTween(arg5, Lighting, arg7.LightingTween, arg7.Lighting)
    end

    if arg7.Bloom then
        t1.playTween(arg5, Lighting.Bloom, arg7.BloomTween, arg7.Bloom)
    end
end

return t1
