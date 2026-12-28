-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Titles = require(ReplicatedStorage.SharedData.Titles)
local font = Font.fromName("Balthazar")
local font_1 = Font.fromName("SpecialElite")
local color = Color3.fromRGB(14, 15, 14)
local color_1 = Color3.fromRGB(230, 225, 199)
local color_2 = Color3.fromRGB(29, 29, 23)
local font_2 = Font.new(Font.fromEnum(Enum.Font.GrenzeGotisch).Family, Enum.FontWeight.Bold)

local function new(s1: string, t1: {[any]: any}, Parent: userdata?) -- line: 28
    local instance = Instance.new(s1)

    if instance:IsA("GuiObject") then
        instance.BorderSizePixel = 0
    end

    for key, val in t1 do
        instance[key] = val
    end

    instance.Parent = Parent

    return instance
end

local function corner(u1: userdata, n1: number) -- line: 40
    -- upvalues: new (copy)

    new("UICorner", { CornerRadius = UDim.new(n1, 0) }, u1)
end

local function sequence(t2: {[any]: any}) -- line: 44
    if #t2 == 1 then
        return ColorSequence.new(t2[1])
    end

    local list = {}

    for key, val in t2 do
        table.insert(list, ColorSequenceKeypoint.new((key - 1) / (#t2 - 1), val))
    end

    return ColorSequence.new(list)
end

local function label(
    Name: string,
    n2: number,
    n3: number,
    n4: number,
    n5: number,
    u2: userdata,
    t3: {[any]: any}?
) -- line: 55
    -- upvalues: font_1 (copy), new (copy)

    local lookup = new(
        "TextLabel",
        {
            Name = Name,
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(n2, n3),
            Size = UDim2.fromScale(n4, n5),
            FontFace = font_1,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 3,
            Text = ""
        },
        u2
    )

    for key, val in t3 or {} do
        lookup[key] = val
    end

    return lookup
end

return function(u3: userdata, arg1, arg2, t4: {[any]: any}) -- line: 67
    -- upvalues: sequence (copy), label (copy), font_2 (copy), font (copy), Titles (copy), color_1 (copy), color_2 (copy), color (copy), corner (copy), new (copy)

    u3:ClearAllChildren()
    u3.BackgroundColor3 = Color3.new(1, 1, 1)
    u3.BackgroundTransparency = 0
    u3.BorderSizePixel = 0
    u3.ClipsDescendants = true
    corner(u3, 0.07)
    new("UIGradient", { Rotation = 20, Color = sequence(arg2.Bg) }, u3)
    local alternative = arg2.Engraved or arg2.Glow or arg2.Guild
    new(
        "UIStroke",
        {
            Thickness = if arg2.Engraved or arg2.Glow then 3 elseif arg2.Guild then 2 else 1,
            Color = arg2.Glow or arg2.Accent,
            Transparency = if alternative then 0.1 else 0.6,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        },
        u3
    )

    local function surface(
        Name: string,
        Image: string,
        ImageTransparency: number,
        t5: {[any]: any}?
    ) -- line: 81
        -- upvalues: u3 (copy), new (copy)

        local lookup = new(
            "ImageLabel",
            {
                Name = Name,
                Image = Image,
                BackgroundTransparency = 1,
                ImageTransparency = ImageTransparency,
                ScaleType = Enum.ScaleType.Crop,
                Size = UDim2.fromScale(1, 1),
                ZIndex = 1
            },
            u3
        )

        for key, val in t5 or {} do
            lookup[key] = val
        end
    end

    if arg2.Paper then
        surface(
            "Paper",
            "rbxassetid://4061980967",
            0.35,
            { ImageColor3 = Color3.fromHex("#efe2c2") }
        )
    end

    if arg2.Sigil then
        surface(
            "Sigil",
            "rbxassetid://127817290",
            0.82,
            { ImageColor3 = arg2.Accent, ScaleType = Enum.ScaleType.Fit }
        )
    end

    if arg2.Foil then
        surface("Foil", "rbxassetid://79544042380039", 0.85)
    end

    if arg2.Guild then
        surface(
            "Leather",
            "rbxassetid://4465149708",
            0,
            { ImageColor3 = Color3.fromHex("#8a6a54") }
        )
        local v1 = new(
            "Frame",
            {
                Name = "Stitch",
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0.012, 0.035),
                Size = UDim2.fromScale(0.976, 0.93),
                ZIndex = 1
            },
            u3
        )
        corner(v1, 0.06)
        new(
            "UIStroke",
            { Color = Color3.fromHex("#e8d2a5"), Transparency = 0.55, Thickness = 1 },
            v1
        )
        new(
            "ImageLabel",
            {
                Name = "Rope",
                Image = "rbxassetid://30604724",
                BackgroundTransparency = 1,
                ScaleType = Enum.ScaleType.Tile,
                TileSize = UDim2.fromOffset(20, 20),
                Position = UDim2.fromScale(0.02, 0.15),
                Size = UDim2.fromScale(0.96, 0.025),
                ZIndex = 2
            },
            u3
        )
    end

    do
        local v2 = new(
            "Frame",
            {
                Name = "Band",
                BackgroundColor3 = Color3.new(1, 1, 1),
                Size = UDim2.fromScale(1, 0.15),
                ZIndex = 2
            },
            u3
        )
        new("UIGradient", { Color = sequence(arg2.Band) }, v2)
        label(
            "Wordmark",
            0.03,
            0.01,
            0.4,
            0.13,
            u3,
            {
                Text = if arg2.Guild then "The Guild" else "BLAIR INC.",
                FontFace = arg2.Guild and font_2 or font,
                TextColor3 = arg2.BandInk
            }
        )
        label(
            "Code",
            0.5,
            0.02,
            0.47,
            0.11,
            u3,
            {
                Text = arg1.Code,
                FontFace = font,
                TextColor3 = arg2.BandInk,
                TextXAlignment = Enum.TextXAlignment.Right
            }
        )
    end
    local v3 = new(
        "Frame",
        {
            Name = "Portrait",
            BackgroundColor3 = arg2.Frame,
            Position = UDim2.fromScale(0.03, 0.2),
            Size = UDim2.fromScale(0.19, 0.55),
            ZIndex = 2
        },
        u3
    )
    corner(v3, 0.06)
    corner(
        new(
            "ImageLabel",
            {
                Name = "PlayerThumbnail",
                BackgroundColor3 = arg2.Photo,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.9, 0.92),
                ScaleType = Enum.ScaleType.Crop,
                Image = t4.Thumbnail,
                ZIndex = 3
            },
            v3
        ),
        0.05
    )

    if arg2.Guild then
        new(
            "ImageLabel",
            {
                Name = "Seal",
                Image = if t4.GuildCrown then "rbxassetid://86924709851281" else "rbxassetid://135786677832887",
                BackgroundTransparency = 1,
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                Rotation = -8,
                Position = UDim2.fromScale(0.14, 0.56),
                Size = UDim2.fromScale(0.25, 0.25),
                ZIndex = 4
            },
            u3
        )
    end

    label(
        "UsernameLabel",
        0.245,
        0.19,
        0.335,
        0.18,
        u3,
        { Text = t4.DisplayName, FontFace = font, TextColor3 = arg2.Ink }
    )
    local conditional = t4.TitleKey and t4.TitleKey ~= "Default" and Titles[t4.TitleKey]

    if conditional and conditional.Name then
        local TextColor3 = conditional.TagColor or color_1
        local v4 = new(
            "Frame",
            {
                Name = "TitlePill",
                BackgroundColor3 = TextColor3:GetContrastingColor(color_2, color_1),
                Position = UDim2.fromScale(0.245, 0.39),
                Size = UDim2.fromScale(0.335, 0.13),
                ZIndex = 2
            },
            u3
        )
        corner(v4, 0.15)
        label(
            "Title",
            0.04,
            0.05,
            0.92,
            0.9,
            v4,
            {
                Text = string.upper(t4.TitleText or conditional.Name),
                FontFace = font,
                TextColor3 = TextColor3,
                TextXAlignment = Enum.TextXAlignment.Center
            }
        )
    end

    if t4.KitName ~= "" then
        local v5 = new(
            "Frame",
            {
                Name = "KitChip",
                BackgroundColor3 = color_2,
                Position = UDim2.fromScale(0.245, 0.535),
                Size = UDim2.fromScale(0.335, 0.12),
                ZIndex = 2
            },
            u3
        )
        corner(v5, 0.15)
        label(
            "KitLabel",
            0.04,
            0.03,
            0.92,
            0.94,
            v5,
            { Text = t4.KitName, TextColor3 = t4.KitColor }
        )
    end

    label(
        "RankLabel",
        0.245,
        0.66,
        0.335,
        0.09,
        u3,
        { Text = `LV {t4.Level}  {arg1.Name}`, TextColor3 = arg2.Sub }
    )
    do
        local v6 = new(
            "Frame",
            {
                Name = "SanityPlate",
                BackgroundColor3 = color,
                Position = UDim2.fromScale(0.6, 0.2),
                Size = UDim2.fromScale(0.37, 0.55),
                ZIndex = 2
            },
            u3
        )
        corner(v6, 0.1)
        new(
            "UIStroke",
            { Color = arg2.Accent, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border },
            v6
        )
        label(
            "Caption",
            0.05,
            0.04,
            0.9,
            0.17,
            v6,
            { Text = "SANITY", TextColor3 = color_1, TextXAlignment = Enum.TextXAlignment.Center }
        )
        label(
            "SanityPercentLabel",
            0.04,
            0.2,
            0.92,
            0.78,
            v6,
            {
                FontFace = Font.fromName("Inconsolata", Enum.FontWeight.Heavy),
                TextColor3 = color_1,
                TextXAlignment = Enum.TextXAlignment.Center
            }
        )
    end
    local v7 = new(
        "Frame",
        {
            Name = "SanityBar",
            BackgroundColor3 = color,
            Position = UDim2.fromScale(0.03, 0.8),
            Size = UDim2.fromScale(0.94, 0.15),
            ZIndex = 2
        },
        u3
    )
    corner(v7, 0.3)
    corner(new("Frame", { Name = "BarFill", Size = UDim2.fromScale(1, 1), ZIndex = 3 }, v7), 0.3)
end
