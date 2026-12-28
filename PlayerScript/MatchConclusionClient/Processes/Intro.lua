-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local MatchConclusionClient = script:FindFirstAncestor("MatchConclusionClient")
local GetScreenGui = require(MatchConclusionClient.Utility.GetScreenGui)
local TweenService = game:GetService("TweenService")
local t1 = {}
t1.PlayingIntro = false

function t1.PlayStaticIntro(_) -- line: 13
    -- upvalues: GetScreenGui (copy), t1 (copy), TweenService (copy)

    if not GetScreenGui then
        return
    end

    t1.PlayingIntro = true
    GetScreenGui.Enabled = true
    GetScreenGui.Overlay.Visible = true
    task.spawn(function() -- line: 28
        -- upvalues: t1 (copy), GetScreenGui (copy)

        while t1.PlayingIntro do
            GetScreenGui.Overlay.ImageRectOffset = Vector2.new(
                math.random(0, 200),
                math.random(0, 200)
            )
            task.wait(0.1)
        end
    end)
    local Static = script.Static
    Static.TimePosition = 3
    Static.SoundId = `rbxassetid://{8028069841}`
    Static.Volume = 0.5
    Static:Play()
    task.wait(1.5)
    GetScreenGui.Container.Visible = true
    TweenService:Create(
        GetScreenGui.Overlay,
        TweenInfo.new(4, Enum.EasingStyle.Linear),
        { ImageTransparency = 1 }
    ):Play()
    local track = TweenService:Create(
        Static,
        TweenInfo.new(5.5, Enum.EasingStyle.Exponential),
        { Volume = 0 }
    )
    track:Play()
    track.Completed:Once(function() -- line: 71
        -- upvalues: Static (copy), t1 (copy)

        Static:Stop()
        t1.PlayingIntro = false
    end)
end

function t1.PlayBlackFadeIntro(_) -- line: 80
    -- upvalues: GetScreenGui (copy), t1 (copy), TweenService (copy)

    if not GetScreenGui then
        return
    end

    t1.PlayingIntro = true
    GetScreenGui.Enabled = true
    GetScreenGui.Overlay.Visible = true
    GetScreenGui.Overlay.ImageTransparency = 1
    GetScreenGui.Overlay.BackgroundTransparency = 1
    GetScreenGui.Overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    TweenService:Create(
        GetScreenGui.Overlay,
        TweenInfo.new(1, Enum.EasingStyle.Linear),
        { BackgroundTransparency = 0 }
    ):Play()
    task.wait(2.5)
    GetScreenGui.Container.Visible = true
    local track = TweenService:Create(
        GetScreenGui.Overlay,
        TweenInfo.new(1, Enum.EasingStyle.Linear),
        { BackgroundTransparency = 1 }
    )
    track:Play()
    track.Completed:Once(function() -- line: 112
        -- upvalues: t1 (copy)

        t1.PlayingIntro = false
    end)
end

return t1
