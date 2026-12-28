-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Phone = require(script.Parent.Phone)
local t1 = {}
local list = {}

function t1.Detach() -- line: 19
    -- upvalues: list (copy)

    for _, val in list do
        val:Disconnect()
    end

    table.clear(list)
end

local function inXtraMission() -- line: 26
    -- upvalues: ReplicatedStorage (copy)

    local ReplicatedValues = ReplicatedStorage:FindFirstChild("ReplicatedValues")
    local conditional = ReplicatedValues and ReplicatedValues:FindFirstChild("XtraMissionKey")

    return conditional ~= nil and conditional.Value ~= ""
end

local function colorFor(arg1, n1: number) -- line: 32
    return if n1 > 50 then arg1.Found elseif n1 > 25 then arg1.Pending else arg1.Ruled
end

local function renderPhone(u1: userdata, arg2) -- line: 37
    -- upvalues: Phone (copy), Players (copy), list (copy)

    local T = arg2.T
    local UI = arg2.UI
    local Report = UI.Report
    local Parent = Phone.Scroll(arg2, u1, "Sanity")
    UI.list(Enum.FillDirection.Vertical, 6).Parent = Parent

    local function line(LayoutOrder: number, Text: string) -- line: 42
        -- upvalues: Phone (copy), arg2 (copy), Parent (copy), T (copy), UI (copy), Report (copy)

        local Parent_1 = Phone.Card(
            arg2,
            { Parent = Parent, LayoutOrder = LayoutOrder, Size = UDim2.new(1, 0, 0, 46) }
        )
        arg2.Text(
            {
                Parent = Parent_1,
                Position = UDim2.fromOffset(12, 0),
                Size = UDim2.new(0.36, -12, 1, 0),
                Text = Text,
                Font = T.HeadFont,
                TextSize = Phone.Text.Body,
                TextWrapped = false,
                TextTruncate = Enum.TextTruncate.AtEnd
            }
        )
        local Parent = UI.new(
            "Frame",
            {
                Parent = Parent_1,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0.36, 8, 0.5, 0),
                Size = UDim2.new(0.64, -84, 0, 12),
                BackgroundColor3 = T.Line,
                BorderSizePixel = 0
            },
            { UI.corner(6) }
        )
        local v1 = UI.new(
            "Frame",
            { Parent = Parent, Size = UDim2.fromScale(0, 1), BorderSizePixel = 0 },
            { UI.corner(6) }
        )
        local v2 = arg2.Text(
            {
                Parent = Parent_1,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -10, 0, 0),
                Size = UDim2.new(0, 62, 1, 0),
                Text = "",
                Font = T.HeadFont,
                TextSize = Phone.Text.Title,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextWrapped = false
            }
        )

        return function(n2: number?) -- line: 48
            -- upvalues: Report (copy), v1 (copy), v2 (copy)

            local choice = if not n2 then Report.Ruled
                elseif n2 > 50 then Report.Found
                elseif n2 > 25 then Report.Pending
                else Report.Ruled
            v1.Size = UDim2.fromScale((n2 or 0) / 100, 1)
            v1.BackgroundColor3 = choice
            v2.Text = if n2 then `{math.round(n2)}%` else "Dead"
            v2.TextColor3 = choice
        end
    end

    local fn = line(1, "Average")
    local lookup = {}

    for key, player in Players:GetPlayers() do
        lookup[player] = line(1 + key, if player == arg2.Player then "You" else player.DisplayName)
    end

    local function update() -- line: 62
        -- upvalues: lookup (copy), fn (copy)

        local total = 0
        local count = 0

        for key, val in lookup do
            local Sanity = key:FindFirstChild("Sanity")
            local Dead = key:FindFirstChild("Dead")

            if Dead and Dead.Value then
                val(nil)
                continue
            end

            local choice = if Sanity then math.clamp(Sanity.Value, 0, 100) else 0
            total += choice
            count += 1
            val(choice)
        end

        fn(if count > 0 then total / count else 0)
    end

    update()

    for key in lookup do
        for _, val in { "Sanity", "Dead" } do
            local instance = key:FindFirstChild(val)

            if instance and instance:IsA("ValueBase") then
                table.insert(list, instance.Changed:Connect(update))
            end
        end
    end
end

function t1.Render(self: userdata, arg3, _: string) -- line: 89
    -- upvalues: Phone (copy), ReplicatedStorage (copy), MarketplaceService (copy), renderPhone (copy), Players (copy), list (copy), inXtraMission (copy), colorFor (copy)

    local UI = arg3.UI
    local T = arg3.T
    local Report = UI.Report
    do
        local SanityTracker = arg3.Player:FindFirstChild("SanityTracker")

        if not SanityTracker or not SanityTracker.Value then
            arg3.SetMeta("LOCKED")
            local Compact = arg3.Compact

            if not Compact then
                arg3.Band(self, UDim2.fromOffset(0, 0), 560, "Sanity Tracker", "Gamepass")
            end

            arg3.Text(
                {
                    Parent = self,
                    Position = UDim2.fromOffset(0, if Compact then 0 else 44),
                    Size = if Compact then UDim2.new(1, 0, 0, 48) else UDim2.fromOffset(560, 48),
                    Text = "See your whole team's sanity from anywhere in the house.",
                    TextSize = if Compact then Phone.Text.Body else 17,
                    TextTransparency = if Compact then 0 else UI.Ink.Dim,
                    TextYAlignment = Enum.TextYAlignment.Top
                }
            )
            ;(if Compact then Phone.Button(
                arg3,
                "Purchase",
                true,
                {
                    Parent = self,
                    Position = UDim2.fromOffset(0, 60),
                    Size = UDim2.new(1, 0, 0, 52),
                    TextSize = Phone.Text.Name
                }
            ) else arg3.FilledButton(
                "Purchase",
                { Parent = self, Position = UDim2.fromOffset(0, 100) }
            )).Activated:Connect(function() -- line: 104
                -- upvalues: arg3 (copy), ReplicatedStorage (copy), MarketplaceService (copy), inXtraMission (copy)

                arg3.Tap()

                if inXtraMission() then
                    ReplicatedStorage.Bindables.NotificationClient:Fire(
                        "Gamepasses are disabled in Xtra Missions."
                    )
                else
                    MarketplaceService:PromptGamePassPurchase(arg3.Player, 1091591796)
                end
            end)

            return
        end

        if arg3.Compact then
            renderPhone(self, arg3)

            return
        end

        arg3.SetMeta("LIVE")
    end
    local players = Players:GetPlayers()
    local Offset = self.Size.X.Offset
    arg3.Band(
        self,
        UDim2.fromOffset(0, 0),
        Offset,
        "Team sanity",
        `{#players} investigator{if #players == 1 then "" else "s"}`
    )
    local Parent = arg3.Field(
        self,
        UDim2.fromOffset(0, 40),
        UDim2.fromOffset(Offset, 70),
        "Team average  ·  hunts start once it falls to the ghost's threshold",
        ""
    )
    local v3 = arg3.Text(
        {
            Parent = Parent,
            Position = UDim2.fromOffset(10, 22),
            Size = UDim2.fromOffset(120, 40),
            Text = "",
            Font = T.HeadFont,
            TextSize = 32
        }
    )
    local Parent_1 = UI.new(
        "Frame",
        {
            Parent = Parent,
            Position = UDim2.fromOffset(140, 38),
            Size = UDim2.new(1, -160, 0, 10),
            BackgroundColor3 = T.Ink,
            BackgroundTransparency = 0.88,
            BorderSizePixel = 0
        }
    )
    local v4 = UI.new(
        "Frame",
        { Parent = Parent_1, Size = UDim2.fromScale(0, 1), BorderSizePixel = 0 }
    )
    Parent_1 = {}

    for key, val in players do
        local sum = 124 + (key - 1) * 78
        local Parent = arg3.Field(
            self,
            UDim2.fromOffset(0, sum),
            UDim2.fromOffset(Offset, 70),
            "",
            ""
        )
        do
            local part = arg3.Face(val, 48, val == arg3.Player)
            part.Position = UDim2.fromOffset(10, 11)
            part.Parent = Parent
            arg3.Text(
                {
                    Parent = Parent,
                    Position = UDim2.fromOffset(72, 10),
                    Size = UDim2.fromOffset(300, 26),
                    Text = string.upper(if val == arg3.Player then "You" else val.DisplayName),
                    Font = T.HeadFont,
                    TextSize = 20,
                    TextWrapped = false
                }
            )
        end
        local Status = arg3.Label(
            "",
            {
                Parent = Parent,
                Position = UDim2.fromOffset(72, 40),
                Size = UDim2.fromOffset(300, 14)
            }
        )
        local Parent_2 = UI.new(
            "Frame",
            {
                Parent = Parent,
                Position = UDim2.fromOffset(380, 30),
                Size = UDim2.new(1, -520, 0, 10),
                BackgroundColor3 = T.Ink,
                BackgroundTransparency = 0.88,
                BorderSizePixel = 0
            }
        )
        Parent_1[val] = {
            Fill = UI.new(
                "Frame",
                { Parent = Parent_2, Size = UDim2.fromScale(0, 1), BorderSizePixel = 0 }
            ),
            Percent = arg3.Text(
                {
                    Parent = Parent,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -16, 0, 16),
                    Size = UDim2.fromOffset(110, 36),
                    Text = "",
                    Font = T.HeadFont,
                    TextSize = 28,
                    TextXAlignment = Enum.TextXAlignment.Right
                }
            ),
            Status = Status
        }
    end

    local function update() -- line: 144
        -- upvalues: Parent_1 (copy), Report (copy), v3 (copy), v4 (copy), colorFor (copy)

        local total = 0
        local count = 0

        for key, val in Parent_1 do
            local Sanity = key:FindFirstChild("Sanity")
            local Dead = key:FindFirstChild("Dead")
            local choice = if Sanity then math.clamp(Sanity.Value, 0, 100) else 0

            if Dead and Dead.Value then
                val.Fill.Size = UDim2.fromScale(0, 1)
                val.Percent.Text = "—"
                val.Status.Text = "DECEASED"
                val.Status.TextColor3 = Report.Ruled
                val.Status.TextTransparency = 0
            else
                total += choice
                count += 1
                local choice_1 = colorFor(Report, choice)
                val.Fill.Size = UDim2.fromScale(choice / 100, 1)
                val.Fill.BackgroundColor3 = choice_1
                val.Percent.Text = `{math.round(choice)}%`
                val.Status.Text = if choice <= 25 then "CRITICAL"
                    elseif choice <= 50 then "SHAKEN"
                    else "STEADY"
                val.Status.TextColor3 = choice_1
                val.Status.TextTransparency = 0
            end
        end

        local choice = if count > 0 then total / count else 0
        v3.Text = `{math.round(choice)}%`
        v4.Size = UDim2.fromScale(choice / 100, 1)
        v4.BackgroundColor3 = colorFor(Report, choice)
    end

    update()

    for key in Parent_1 do
        for _, val in { "Sanity", "Dead" } do
            local instance = key:FindFirstChild(val)

            if instance and instance:IsA("ValueBase") then
                table.insert(list, instance.Changed:Connect(update))
            end
        end
    end
end

return t1
