-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local MatchConclusionClient = script:FindFirstAncestor("MatchConclusionClient")
local MatchSummary = require(MatchConclusionClient.Utility.GetSurfaceGui).PagesContainer.Pages.MatchSummary
local SharedFunctions = require(game.ReplicatedStorage.SharedData.SharedFunctions)
local GetXPStacks = require(script.GetXPStacks)
local TweenService = game:GetService("TweenService")

return function(t1: {[any]: any}) -- line: 24
    -- upvalues: MatchSummary (copy), SharedFunctions (copy), GetXPStacks (copy), TweenService (copy)

    local Header = MatchSummary.Header
    Header.Duration.MatchDurationLabel.Text = t1.PrettyDuration
    local v1 = require(script.GetDurationComment)(t1.Duration, t1.ObjectivesCompleted)

    if v1 then
        local firstChild = Header.Duration.DurationComments:FindFirstChild(v1)

        if firstChild then
            firstChild.Visible = true
        end
    end

    local Body = MatchSummary.Body
    local CorrectGhost = t1.CorrectGhost
    local GuessedGhost = t1.GuessedGhost
    local GhostReveal = Body.GhostReveal
    local ValueLabel = GhostReveal.GhostType.ValueLabel
    local ValueLabel_1 = GhostReveal.GhostGuess.ValueLabel
    ValueLabel.Text = CorrectGhost
    ValueLabel_1.Text = if GuessedGhost == "No Ghost Found" then "No Guess" else GuessedGhost

    if CorrectGhost == GuessedGhost then
        ValueLabel.TextColor3 = Color3.fromRGB(84, 255, 95)
        ValueLabel_1.TextColor3 = Color3.fromRGB(84, 255, 95)
    else
        ValueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        ValueLabel_1.TextColor3 = Color3.fromRGB(255, 103, 103)
    end

    local RewardTemplate = Body.RewardTemplate

    for _, val in t1.Rewards do
        if val and val.Title then
            local Success, _ = pcall(function() -- line: 85
                -- upvalues: RewardTemplate (copy), val (copy), Body (copy)

                local v2 = RewardTemplate:Clone()
                v2.StrikeThrough.Visible = not val.Ok
                local Title = v2.Content.Title
                local Reward = v2.Content.Reward
                Title.Text = val.Title or "No Title"
                Reward.Text = val.Reward or "No Reward"
                Title.TextTransparency = if val.Ok then 0 else 0.4
                Reward.TextTransparency = if val.Ok then 0 else 0.4
                Title.TextColor3 = val.OptionalColor or Color3.fromRGB(220, 220, 220)
                Reward.TextColor3 = val.OptionalColor or Color3.fromRGB(235, 235, 235)

                if val.CustomStroke then
                    if not val.CustomStroke.Color then
                        Color3.fromRGB(0, 0, 0)
                    end

                    local _ = val.CustomStroke.Thickness or 5.5
                    Title:FindFirstChildOfClass("UIStroke")
                    Reward:FindFirstChildOfClass("UIStroke")
                end

                for _, val_1 in val.SignificanceStyle or {} do
                    if not val.Ok then
                        break
                    end

                    local firstChild = script.Styles:FindFirstChild(val_1)
                    local dictionary = { Color = val.OptionalColor }

                    if firstChild then
                        local v3 = firstChild
                        local v4 = dictionary
                        task.spawn(function() -- line: 150
                            -- upvalues: v3 (copy), v2 (copy), v4 (copy)

                            require(v3)(v2.EffectContainer, v4)
                        end)
                    else
                        warn(`[LeaveHandlerV2]: No StyleModule for Style '{val_1}'`)
                    end
                end

                v2.Name = val.Title
                v2.Visible = true
                v2.Parent = Body.RewardsScroller
            end)

            if not Success then
                warn(
                    `Something went wrong when writing summary for challenge '{val.Key or "unknown"}'`
                )
            end
        end
    end

    local Footer = MatchSummary.Footer
    local Level = t1.Level
    local XP = t1.XP
    SharedFunctions:GetMaxXP(Level)
    local EarnedXP = t1.EarnedXP
    local EarnedCash = t1.EarnedCash
    local sequence = GetXPStacks(Level, XP)
    local dictionary = {
        Normal = Color3.fromRGB(46, 255, 63):ToHex(),
        ["Light"] = Color3.fromRGB(187, 255, 155):ToHex()
    }
    local dictionary_1 = {
        Normal = Color3.fromRGB(52, 160, 255):ToHex(),
        ["Light"] = Color3.fromRGB(155, 205, 255):ToHex()
    }
    Footer.Content.Right.TotalEarnings.Cash.Text = `<font color = "#{dictionary.Normal}">$</font> <font color="#{dictionary.Light}">{EarnedCash}</font>`
    Footer.Content.Right.TotalEarnings.XP.Text = `<font color = "#{dictionary_1.Light}">{EarnedXP}</font> <font color="#{dictionary_1.Normal}">XP</font>`
    local BarProgress = Footer.Content.Left.Level.LevelProgressBar.BarProgress
    task.spawn(function() -- line: 210
        -- upvalues: sequence (copy), Footer (copy), dictionary_1 (copy), BarProgress (copy), TweenService (copy)

        task.wait(1)

        for key, val in sequence do
            local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Linear)
            local tweenInfo_1 = TweenInfo.new(0.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            Footer.Content.Left.Level.LevelLabel.Text = `Lvl. <font color = "#{dictionary_1.Light}">{val.Level}</font>`
            Footer.Content.Left.XPRatio.Text = `<font color = "#{dictionary_1.Light}">{val.LevelUpXP}</font> / <font color = "#{dictionary_1.Light}">{val.MaxXP}</font> <font color = "#{dictionary_1.Normal}">XP</font>`
            BarProgress.Size = UDim2.fromScale(0, 1)
            local track = TweenService:Create(
                BarProgress,
                key ~= #sequence and tweenInfo or tweenInfo_1,
                { Size = UDim2.fromScale(val.LevelUpXP / val.MaxXP, 1) }
            )
            track:Play()
            track.Completed:Wait()
        end
    end)
end
