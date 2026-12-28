-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local TweenService = game:GetService("TweenService")
game:GetService("TeleportService")
local _ = game.Players.LocalPlayer

local function FadeOutAndDisable(arg1) -- line: 5
    -- upvalues: TweenService (copy)

    if not arg1 then
        warn("arrivingGui is nil, cannot fade out and disable.")

        return
    end

    local Frame = arg1.Frame
    local alternative = Frame:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")

    if not alternative.Parent then
        alternative.Parent = Frame
    end

    local track = TweenService:Create(
        alternative,
        TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out),
        { Scale = 0.001 }
    )
    track:Play()
    track.Completed:Connect(function() -- line: 22
        -- upvalues: arg1 (copy)

        arg1.Enabled = false
    end)
end
