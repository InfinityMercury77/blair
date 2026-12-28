-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Phone = require(script.Parent.Phone)
local t1 = {}

local function inXtraMission() -- line: 18
    -- upvalues: ReplicatedStorage (copy)

    local ReplicatedValues = ReplicatedStorage:FindFirstChild("ReplicatedValues")
    local conditional = ReplicatedValues and ReplicatedValues:FindFirstChild("XtraMissionKey")

    return conditional ~= nil and conditional.Value ~= ""
end

local function panel(arg1, Parent: userdata, text: string, Text: string) -- line: 24
    -- upvalues: Phone (copy)

    local UI = arg1.UI

    if arg1.Compact then
        arg1.Text(
            {
                Parent = Parent,
                Size = UDim2.new(1, 0, 0, 50),
                Text = Text,
                TextSize = Phone.Text.Body,
                TextYAlignment = Enum.TextYAlignment.Top
            }
        )

        return Parent
    end

    local Parent_1 = UI.box(
        {
            Parent = Parent,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.45),
            Size = UDim2.fromOffset(460, 220)
        }
    )
    arg1.Text(
        {
            Parent = Parent_1,
            Size = UDim2.fromOffset(460, 34),
            Text = string.upper(text),
            Font = arg1.T.HeadFont,
            TextSize = 26
        }
    )
    arg1.Text(
        {
            Parent = Parent_1,
            Position = UDim2.fromOffset(0, 46),
            Size = UDim2.fromOffset(460, 70),
            Text = Text,
            TextSize = 16,
            TextTransparency = UI.Ink.Dim,
            TextYAlignment = Enum.TextYAlignment.Top
        }
    )

    return Parent_1
end

local function panelButton(arg2, Parent: userdata, s1: string, n1: number) -- line: 56
    -- upvalues: Phone (copy)

    if arg2.Compact then
        return Phone.Button(
            arg2,
            s1,
            true,
            {
                Parent = Parent,
                Position = UDim2.fromOffset(0, 60),
                Size = UDim2.new(1, 0, 0, 52),
                TextSize = Phone.Text.Name
            }
        )
    end

    return arg2.FilledButton(
        s1,
        { Parent = Parent, Position = UDim2.fromOffset(0, 130), Size = UDim2.fromOffset(n1, 36) }
    )
end

function t1.Render(u1: userdata, arg3, s2: string) -- line: 63
    -- upvalues: panel (copy), panelButton (copy), ReplicatedStorage (copy), MarketplaceService (copy), inXtraMission (copy)

    if s2 == "cameras" then
        local Tablet = arg3.Player:FindFirstChild("Tablet")

        if Tablet and Tablet.Value then
            arg3.SetMeta("VIDEO CAMERA APP")
            panelButton(
                arg3,
                panel(
                    arg3,
                    u1,
                    "Cameras",
                    "Watch every video camera your team has placed, full screen."
                ),
                "Open camera viewer",
                200
            ).Activated:Connect(function() -- line: 70
                -- upvalues: arg3 (copy), ReplicatedStorage (copy)

                arg3.Tap()
                ReplicatedStorage.Bindables.ToggleVideoCamera:Fire(true)
            end)
        else
            arg3.SetMeta("LOCKED")
            panelButton(
                arg3,
                panel(
                    arg3,
                    u1,
                    "Video Camera App",
                    "Watch every video camera your team has placed, from anywhere in the house."
                ),
                "Purchase",
                170
            ).Activated:Connect(function() -- line: 79
                -- upvalues: arg3 (copy), ReplicatedStorage (copy), MarketplaceService (copy), inXtraMission (copy)

                arg3.Tap()

                if inXtraMission() then
                    ReplicatedStorage.Bindables.NotificationClient:Fire(
                        "Gamepasses are disabled in Xtra Missions."
                    )
                else
                    MarketplaceService:PromptGamePassPurchase(arg3.Player, 1011881926)
                end
            end)
        end
    else
        local dictionary = { sanity = "Sanity", media = "Media", settings = "Settings" }
        arg3.SetMeta("NEXT BUILD STEP")
        panel(
            arg3,
            u1,
            dictionary[s2] or s2,
            "This app is the next build step. Until then it is in the journal: press J."
        )
    end
end

return t1
