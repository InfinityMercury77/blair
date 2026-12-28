-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

require(script.Types)
local KeycardLooks = require(script.KeycardLooks)
local BuildKeycardCell = require(script.BuildKeycardCell)

local function sanityColour(n1: number) -- line: 5
    if n1 > 60 then
        return Color3.fromRGB(117, 255, 181)
    end

    if n1 > 30 then
        return Color3.fromRGB(255, 196, 77)
    end

    return Color3.fromRGB(255, 90, 77)
end

return function(Parent: userdata) -- line: 15
    -- upvalues: KeycardLooks (copy), BuildKeycardCell (copy), sanityColour (copy)

    local instance = {}
    instance["Enabled"] = false
    instance["Instance"] = script.Cell:Clone()
    instance["Player"] = nil

    function instance.Assign(self: {[any]: any}, player: userdata) -- line: 24
        -- upvalues: KeycardLooks (copy), BuildKeycardCell (copy), sanityColour (copy), instance (copy), Parent (copy)

        task.spawn(function() -- line: 26
            -- upvalues: player (copy), self (copy), KeycardLooks (copy), BuildKeycardCell (copy), sanityColour (copy), instance (copy), Parent (copy)

            if not player then
                return
            end

            self.Player = player
            self.Instance.Name = ("SanityCell-%*"):format(player.UserId)
            player:GetAttributeChangedSignal("Stalking"):Connect(function() -- line: 34
                -- upvalues: player (copy), self (copy)

                if player:GetAttribute("Stalking") then
                    self:Disable()
                else
                    self:Enable()
                end
            end)

            repeat
                task.wait(1)
            until player:FindFirstChild("Sanity")

            repeat
                task.wait(1)
            until player:FindFirstChild("Dead")

            local Sanity = self.Player.Sanity
            local Dead = self.Player.Dead
            local Kit = player:WaitForChild("Kit", 15)
            local KitName = Kit and Kit.Value or ""
            local conditional = _G.Profiles and _G.Profiles[player]
            local alternative = conditional and conditional.Data or {}
            local Level = alternative.Level or 0
            local v1, v2 = KeycardLooks.Resolve(
                Level,
                alternative.SelectedKeycard,
                alternative.Keycards
            )
            local conditional = v2.Guild and KeycardLooks.GuildChampionFromTitles(
                typeof(alternative.Titles) == "table" and alternative.Titles or nil
            )
            local num = tonumber(alternative.MonthlyRank)
            local TitleText = if alternative.SelectedTitle == "Monthly Rank" and num and num > 0 then ("Hunt #%*"):format(
                num
            ) else nil
            BuildKeycardCell(
                self.Instance,
                v1,
                v2,
                {
                    DisplayName = player.DisplayName,
                    Thumbnail = string.format(
                        "rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150",
                        player.UserId
                    ),
                    Level = Level,
                    TitleKey = alternative.SelectedTitle,
                    TitleText = TitleText,
                    KitName = KitName,
                    KitColor = require(script.KitColors)[KitName] or Color3.fromRGB(161, 161, 161),
                    GuildCrown = conditional ~= nil and conditional.Crown
                }
            )
            local SanityBar = self.Instance.SanityBar
            local SanityPercentLabel = self.Instance.SanityPlate.SanityPercentLabel

            local function UpdateSanity() -- line: 89
                -- upvalues: sanityColour (copy), Sanity (copy), SanityPercentLabel (copy), SanityBar (copy)

                do
                    local v3 = sanityColour((math.round(Sanity.Value)))
                    SanityPercentLabel.Text = math.round(Sanity.Value) .. "%"
                    SanityPercentLabel.TextColor3 = v3
                    SanityBar.BarFill.BackgroundColor3 = v3
                end
                local clampedValue = math.clamp(Sanity.Value / 100, 0, 1)
                SanityBar.BarFill.Size = UDim2.fromScale(clampedValue, 1)
            end

            UpdateSanity()
            Sanity:GetPropertyChangedSignal("Value"):Connect(UpdateSanity)
            Dead:GetPropertyChangedSignal("Value"):Connect(function() -- line: 102
                -- upvalues: SanityBar (copy), SanityPercentLabel (copy), Dead (copy), sanityColour (copy), Sanity (copy), UpdateSanity (copy)

                SanityBar.BarFill.Visible = false
                SanityBar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                SanityPercentLabel.TextColor3 = Color3.fromRGB(255, 90, 77)
                local parts = string.split("unknown", "")

                while true do
                    if not Dead or not Dead.Value then
                        SanityBar.BarFill.Visible = true
                        local color = Color3.fromRGB(14, 15, 14)
                        SanityBar.BackgroundColor3 = color
                        UpdateSanity()

                        return
                    end

                    local Text = ""

                    for _, val in parts do
                        if math.random(1, #parts + 1) == 1 then
                            Text ..= val:upper()
                        else
                            Text ..= val:lower()
                        end
                    end

                    SanityPercentLabel.Text = Text
                    task.wait(math.random(10, 100) / 100)
                end
            end)
            player:GetPropertyChangedSignal("Parent"):Connect(function() -- line: 143
                -- upvalues: player (copy), instance (copy)

                if player.Parent == game.Players then
                    return
                end

                instance.Instance.BackgroundTransparency = 1 - (1 - instance.Instance.BackgroundTransparency) * 0.32499999999999996

                for _, descendant in instance.Instance:GetDescendants() do
                    if descendant:IsA("Frame") then
                        descendant.BackgroundTransparency = 1 - (1 - descendant.BackgroundTransparency) * 0.32499999999999996
                    elseif descendant:IsA("ImageLabel") then
                        descendant.ImageTransparency = 1 - (1 - descendant.ImageTransparency) * 0.32499999999999996
                    elseif descendant:IsA("TextLabel") then
                        descendant.TextTransparency = 1 - (1 - descendant.TextTransparency) * 0.32499999999999996
                        descendant.TextStrokeTransparency = 1 - (1 - descendant.TextStrokeTransparency) * 0.32499999999999996
                    end
                end
            end)
            self.Instance.Visible = true
            self.Instance.Parent = Parent
        end)
    end

    function instance.Decorate(_) -- line: 181
    end

    function instance.Toggle(self) -- line: 184
        if self.Enabled then
            self:Disable()
        else
            self:Enable()
        end
    end

    function instance.Enable(self) -- line: 194
        self.Enabled = true
        self.Instance.Visible = true
    end

    function instance.Disable(self) -- line: 200
        self.Enabled = false
        self.Instance.Visible = false
    end

    function instance.Destroy(self) -- line: 207
        self.Player = nil
        self.Enabled = false
        self.Instance:Destroy()
        self = nil
    end

    return instance
end
