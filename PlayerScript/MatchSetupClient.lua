-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FreeMouse = require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("FreeMouse"))
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local TestServerChoose = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("TestServerChoose")
ReplicatedStorage = {
    Panel = Color3.fromHex("#15150f"),
    Card = Color3.fromHex("#1b1a15"),
    Raised = Color3.fromHex("#23221c"),
    Plate = Color3.fromHex("#0e0e0b"),
    Line = Color3.fromHex("#3b392f"),
    Bone = Color3.fromHex("#e6e1c7"),
    BoneDim = Color3.fromHex("#b5af97"),
    OnBoneDim = Color3.fromHex("#4d4a3d"),
    TabIdle = Color3.fromHex("#2e2d28"),
    Warn = Color3.fromHex("#e0a458")
}
local font = Font.fromName("Balthazar", Enum.FontWeight.Bold)
local font_1 = Font.fromName("SourceSansPro", Enum.FontWeight.Bold)
local font_2 = Font.fromName("SourceSansPro", Enum.FontWeight.Regular)

local function new(s1: string, t1: {[any]: any}) -- line: 42
    local lookup = Instance.new(s1)
    local Parent = t1.Parent
    t1.Parent = nil

    for key, val in t1 do
        lookup[key] = val
    end

    lookup.Parent = Parent

    return lookup
end

local function corner(Parent: userdata, n1: number) -- line: 53
    -- upvalues: new (copy)

    new("UICorner", { CornerRadius = UDim.new(0, n1), Parent = Parent })
end

local function label(t2: {[any]: any}) -- line: 57
    -- upvalues: font_2 (copy), ReplicatedStorage (copy), new (copy)

    t2.BackgroundTransparency = 1
    t2.FontFace = t2.FontFace or font_2
    t2.TextColor3 = t2.TextColor3 or ReplicatedStorage.Bone
    t2.TextXAlignment = t2.TextXAlignment or Enum.TextXAlignment.Left

    return (new("TextLabel", t2))
end

local function visibleBounds(instance: userdata) -- line: 66
    local v1 = Vector3.new(math.huge, math.huge, math.huge)
    local v2 = -v1

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("BasePart") and not (descendant.Transparency >= 0.99) then
            local quotient = descendant.Size / 2
            v1 = v1:Min(descendant.Position - quotient)
            v2 = v2:Max(descendant.Position + quotient)
        end
    end

    if v1.X == math.huge then
        local boundingCFrame, boundingSize = instance:GetBoundingBox()

        return boundingCFrame.Position, boundingSize, false
    end

    return (v1 + v2) / 2, v2 - v1, true
end

local function modelViewport(Parent: userdata, instance: userdata, Position: UDim2, Size: UDim2) -- line: 83
    -- upvalues: ReplicatedStorage (copy), visibleBounds (copy), font_2 (copy), label (copy), corner (copy), new (copy)

    local Parent_1 = new(
        "ViewportFrame",
        {
            Name = "Preview",
            Position = Position,
            Size = Size,
            BackgroundColor3 = ReplicatedStorage.Plate,
            Ambient = Color3.fromRGB(140, 136, 128),
            LightColor = Color3.fromRGB(255, 244, 222),
            LightDirection = Vector3.new(-0.6, -1, -0.8),
            Parent = Parent
        }
    )
    corner(Parent_1, 4)
    local Parent = new("WorldModel", { Parent = Parent_1 })
    local Success, Result = pcall(instance.Clone, instance)

    if not Success or not Result then
        return Parent_1
    end

    Result.Parent = Parent
    local part = new("Camera", { FieldOfView = 30, Parent = Parent_1 })
    Parent_1.CurrentCamera = part
    local addend, v3, v4 = visibleBounds(Result)

    if not v4 then
        label(
            {
                Name = "Invisible",
                Size = UDim2.fromScale(1, 1),
                Text = "No visible parts",
                TextSize = 14,
                TextColor3 = ReplicatedStorage.BoneDim,
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = Parent_1
            }
        )
    end

    local part_1 = Result:FindFirstChild("HumanoidRootPart") or Result.PrimaryPart
    local choice = if part_1 then part_1.CFrame.LookVector else Vector3.new(0, 0, -1)
    local vec3 = Vector3.new(choice.X, 0, choice.Z)

    if vec3.Magnitude > 0.001 then
        vec3 = vec3.Unit
    else
        vec3 = Vector3.new(0, 0, -1)
    end

    local sum = math.max(v3.Y, math.max(v3.X, v3.Z) * 0.6) / 2 / math.tan(
        (math.rad(part.FieldOfView / 2))
    ) * 1.1 + math.max(v3.X, v3.Z) / 2
    part.CFrame = CFrame.lookAt(addend + vec3 * sum, addend)

    return Parent_1
end

local function setFromList(t3: {[any]: any}?) -- line: 126
    local lookup = {}

    for _, val in t3 or {} do
        lookup[val] = true
    end

    return lookup
end

local function listFromSet(t4: {[any]: any}) -- line: 134
    local list = {}

    for key, val in t4 do
        if val then
            table.insert(list, key)
        end
    end

    table.sort(list)

    return list
end

local function countSet(t5: {[any]: any}) -- line: 145
    local count = 0

    for _, val in t5 do
        if val then
            count += 1
        end
    end

    return count
end

local function open(arg1) -- line: 153
    -- upvalues: ReplicatedStorage (copy), font (copy), font_2 (copy), LocalPlayer (copy), font_1 (copy), modelViewport (copy), PlayerGui (copy), UserInputService (copy), GuiService (copy), FreeMouse (copy), RunService (copy), listFromSet (copy), label (copy), corner (copy), new (copy), setFromList (copy), countSet (copy)

    local alternative = arg1.Current or {}
    local t6 = {}

    local function resetState() -- line: 159
        -- upvalues: t6 (copy), alternative (copy), setFromList (copy)

        t6.Map = alternative.Map
        t6.Difficulty = alternative.Difficulty
        t6.Challenges = setFromList(alternative.Challenges)
        t6.Gamerules = setFromList(alternative.Gamerules)
        t6.AllItems = alternative.AllItems == true
        t6.GamepassesOff = false
        t6.GhostType = nil
        t6.GhostModel = nil
        t6.GhostRoom = nil
        t6.Weather = nil
        t6.CursedMode = "Random"
        t6.Cursed = {}
    end

    resetState()
    local lookup = {}

    for _, val in arg1.Maps do
        lookup[val.Name] = val
    end

    local lookup_1 = {}

    for _, val in arg1.GhostTypes do
        lookup_1[val.Name] = val
    end

    local lookup_2 = {}

    for _, val in arg1.Challenges do
        lookup_2[val.Key] = val.Name
    end

    local list = {}

    local function refresh() -- line: 189
        -- upvalues: list (copy)

        for _, val in list do
            val()
        end
    end

    local instance = new(
        "ScreenGui",
        {
            Name = "MatchSetup",
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 110,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        }
    )
    new(
        "Frame",
        {
            Name = "Backdrop",
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 0.25,
            BorderSizePixel = 0,
            Parent = instance
        }
    )
    local Parent = new(
        "Frame",
        {
            Name = "Window",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 0.86),
            BackgroundColor3 = ReplicatedStorage.Panel,
            Parent = instance
        }
    )
    new("UISizeConstraint", { MaxSize = Vector2.new(1120, 720), Parent = Parent })
    corner(Parent, 12)
    new(
        "UIStroke",
        {
            Color = ReplicatedStorage.Line,
            Thickness = 1.5,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = Parent
        }
    )
    new(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, 12),
            PaddingRight = UDim.new(0, 16),
            PaddingBottom = UDim.new(0, 12),
            PaddingLeft = UDim.new(0, 16),
            Parent = Parent
        }
    )
    local v5 = new("UIScale", { Parent = Parent })
    local Parent_1 = new(
        "Frame",
        {
            Name = "Header",
            Size = UDim2.new(1, 0, 0, 46),
            BackgroundTransparency = 1,
            Parent = Parent
        }
    )
    label(
        {
            Name = "Title",
            Size = UDim2.new(0, 260, 1, -8),
            Text = "MATCH SETUP",
            FontFace = font,
            TextScaled = true,
            Parent = Parent_1
        }
    )
    do
        local Parent = new(
            "TextLabel",
            {
                Name = "Tag",
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 250, 0.5, -4),
                Size = UDim2.fromOffset(0, 22),
                AutomaticSize = Enum.AutomaticSize.X,
                BackgroundColor3 = ReplicatedStorage.Raised,
                Text = `QA  ·  TEST SERVER  ·  HOST {string.upper(
                    (tostring(arg1.Host or LocalPlayer.DisplayName))
                )}`,
                FontFace = font_1,
                TextSize = 14,
                TextColor3 = ReplicatedStorage.BoneDim,
                Parent = Parent_1
            }
        )
        corner(Parent, 4)
        new(
            "UIPadding",
            { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = Parent }
        )
    end
    local v6 = label(
        {
            Name = "Countdown",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 0, 0, 0),
            Size = UDim2.new(0, 260, 1, -6),
            TextXAlignment = Enum.TextXAlignment.Right,
            FontFace = font_1,
            TextSize = 16,
            TextColor3 = ReplicatedStorage.BoneDim,
            Text = "",
            Parent = Parent_1
        }
    )
    new(
        "Frame",
        {
            Name = "Rule",
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 2),
            BackgroundColor3 = ReplicatedStorage.Bone,
            BackgroundTransparency = 0.85,
            BorderSizePixel = 0,
            Parent = Parent_1
        }
    )
    local Parent_1 = new(
        "Frame",
        {
            Name = "Body",
            Position = UDim2.fromOffset(0, 56),
            Size = UDim2.new(1, 0, 1, -126),
            BackgroundTransparency = 1,
            Parent = Parent
        }
    )
    local Parent_2 = new(
        "Frame",
        {
            Name = "Tabs",
            Size = UDim2.new(0, 190, 1, 0),
            BackgroundTransparency = 1,
            Parent = Parent_1
        }
    )
    new(
        "UIListLayout",
        { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Parent_2 }
    )
    local Parent_3 = new(
        "Frame",
        {
            Name = "Pages",
            Position = UDim2.fromOffset(204, 0),
            Size = UDim2.new(1, -204, 1, 0),
            BackgroundColor3 = ReplicatedStorage.Card,
            Parent = Parent_1
        }
    )
    corner(Parent_3, 8)
    local Parent_1 = new(
        "Frame",
        {
            Name = "Footer",
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0, 58),
            BackgroundTransparency = 1,
            Parent = Parent
        }
    )
    local v7 = label(
        {
            Name = "Summary",
            Size = UDim2.new(1, -380, 1, 0),
            TextSize = 16,
            TextWrapped = true,
            TextColor3 = ReplicatedStorage.BoneDim,
            Text = "",
            Parent = Parent_1
        }
    )
    local Parent_4 = new(
        "TextButton",
        {
            Name = "Reset",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -196, 0.5, 0),
            Size = UDim2.fromOffset(168, 46),
            BackgroundColor3 = ReplicatedStorage.Raised,
            Text = "Reset to contract",
            FontFace = font_1,
            TextSize = 18,
            TextColor3 = ReplicatedStorage.Bone,
            Parent = Parent_1
        }
    )
    corner(Parent_4, 6)
    new(
        "UIStroke",
        {
            Color = ReplicatedStorage.Line,
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = Parent_4
        }
    )
    local SelectedObject = new(
        "TextButton",
        {
            Name = "Start",
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, 0, 0.5, 0),
            Size = UDim2.fromOffset(184, 46),
            BackgroundColor3 = ReplicatedStorage.Bone,
            Text = "Start match",
            FontFace = font_1,
            TextSize = 20,
            TextColor3 = ReplicatedStorage.Plate,
            Parent = Parent_1
        }
    )
    corner(SelectedObject, 6)

    local function page(Name: string) -- line: 349
        -- upvalues: ReplicatedStorage (copy), Parent_3 (copy), new (copy)

        local Parent = new(
            "ScrollingFrame",
            {
                Name = Name,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                CanvasSize = UDim2.new(),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ScrollBarThickness = 6,
                ScrollBarImageColor3 = ReplicatedStorage.Line,
                Visible = false,
                Parent = Parent_3
            }
        )
        new(
            "UIListLayout",
            { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Parent }
        )
        new(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 14),
                PaddingRight = UDim.new(0, 18),
                PaddingBottom = UDim.new(0, 18),
                PaddingLeft = UDim.new(0, 16),
                Parent = Parent
            }
        )

        return Parent
    end

    local count = 0

    local function nextOrder() -- line: 375
        -- upvalues: count (ref)

        count += 1

        return count
    end

    local function heading(Parent: userdata, Text: string, Text_1: string?) -- line: 380
        -- upvalues: count (ref), font_1 (copy), font_2 (copy), ReplicatedStorage (copy), label (copy), nextOrder (copy)

        label(
            {
                Name = "Heading",
                LayoutOrder = nextOrder(),
                Size = UDim2.new(1, 0, 0, 26),
                Text = Text,
                FontFace = font_1,
                TextSize = 20,
                Parent = Parent
            }
        )

        if Text_1 then
            label(
                {
                    Name = "Note",
                    LayoutOrder = nextOrder(),
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = Text_1,
                    TextSize = 15,
                    TextWrapped = true,
                    TextColor3 = ReplicatedStorage.BoneDim,
                    Parent = Parent
                }
            )
        end
    end

    local function optionGrid(
        Parent: userdata,
        t7: {[any]: any},
        n2: number,
        n3: number,
        callback: (...any) -> ...any,
        callback_1: (...any) -> ...any,
        callback_2: ((...any) -> ...any)?,
        callback_3: ((...any) -> ...any)?
    ) -- line: 406
        -- upvalues: count (ref), ReplicatedStorage (copy), modelViewport (copy), font_1 (copy), font_2 (copy), list (copy), label (copy), corner (copy), new (copy), refresh (copy), nextOrder (copy)

        local list_1 = {
            Name = "Grid",
            LayoutOrder = nextOrder(),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Parent = Parent
        }
        local Parent = new("Frame", list_1)
        list_1 = {
            CellSize = UDim2.new(1 / n2, -6, 0, n3),
            CellPadding = UDim2.fromOffset(6, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = Parent
        }
        new("UIGridLayout", list_1)
        list_1 = {}

        for key, val in t7 do
            local v8 = new(
                "TextButton",
                {
                    Name = val.Label,
                    LayoutOrder = key,
                    BackgroundColor3 = ReplicatedStorage.Raised,
                    AutoButtonColor = true,
                    Text = "",
                    Parent = Parent
                }
            )
            corner(v8, 6)
            local v9 = 10
            local v10 = 0
            local factor = n3

            if val.Image then
                local difference = n3 - 12
                local Parent = new(
                    "ImageLabel",
                    {
                        Name = "Icon",
                        Position = UDim2.fromOffset(6, 6),
                        Size = UDim2.fromOffset(difference, difference),
                        BackgroundColor3 = ReplicatedStorage.Plate,
                        Image = val.Image,
                        ScaleType = Enum.ScaleType.Fit,
                        Parent = v8
                    }
                )
                corner(Parent, 4)

                if val.Color then
                    new(
                        "UIStroke",
                        {
                            Color = val.Color,
                            Thickness = 2,
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            Parent = Parent
                        }
                    )
                end

                v9 = difference + 16
            elseif val.Model then
                v10 = n3 - 44
                factor = 44
                modelViewport(v8, val.Model, UDim2.fromOffset(4, 4), UDim2.new(1, -8, 0, v10 - 4))
            elseif val.Banner then
                v10 = n3 - 44
                factor = 44
                corner(
                    new(
                        "ImageLabel",
                        {
                            Name = "Banner",
                            Position = UDim2.fromOffset(4, 4),
                            Size = UDim2.new(1, -8, 0, v10 - 4),
                            BackgroundColor3 = ReplicatedStorage.Plate,
                            Image = val.Banner,
                            ScaleType = Enum.ScaleType.Crop,
                            Parent = v8
                        }
                    ),
                    4
                )
            end

            local Title = label(
                {
                    Name = "Label",
                    Position = UDim2.fromOffset(v9, v10),
                    Size = UDim2.new(1, -v9 - 10, 0, if val.Sub then factor * 0.58 else factor),
                    Text = val.Label,
                    FontFace = font_1,
                    TextSize = 17,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextYAlignment = if val.Sub then Enum.TextYAlignment.Bottom else Enum.TextYAlignment.Center,
                    Parent = v8
                }
            )
            local Sub = val.Sub and label(
                {
                    Name = "Sub",
                    Position = UDim2.fromOffset(v9, v10 + factor * 0.58),
                    Size = UDim2.new(1, -v9 - 10, 0, factor * 0.42 - 4),
                    Text = val.Sub,
                    TextSize = 13,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Parent = v8
                }
            )
            v8.Activated:Connect(function() -- line: 494
                -- upvalues: callback_1 (copy), val (copy), list (copy), refresh (copy)

                callback_1(val.Key)
                refresh()
            end)

            if callback_3 then
                v8.MouseEnter:Connect(function() -- line: 499
                    -- upvalues: callback_3 (copy), val (copy)

                    callback_3(val.Key)
                end)
                v8.SelectionGained:Connect(function() -- line: 500
                    -- upvalues: callback_3 (copy), val (copy)

                    callback_3(val.Key)
                end)
            end

            table.insert(list_1, { Button = v8, Title = Title, Sub = Sub, Option = val })
        end

        local function render() -- line: 505
            -- upvalues: list_1 (copy), callback (copy), callback_2 (copy), ReplicatedStorage (copy)

            for _, val in list_1 do
                local v11 = callback(val.Option.Key)
                val.Button.Visible = callback_2 == nil or callback_2(val.Option)
                val.Button.BackgroundColor3 = if v11 then ReplicatedStorage.Bone else ReplicatedStorage.Raised
                val.Title.TextColor3 = if v11 then ReplicatedStorage.Plate else ReplicatedStorage.Bone

                if val.Sub then
                    val.Sub.TextColor3 = if v11 then ReplicatedStorage.OnBoneDim else ReplicatedStorage.BoneDim
                end
            end
        end

        return Parent, render
    end

    local function checkRow(
        Parent: userdata,
        s2: string,
        Text: string?,
        callback: (...any) -> ...any,
        callback_1: (...any) -> ...any
    ) -- line: 521
        -- upvalues: count (ref), ReplicatedStorage (copy), font_1 (copy), font_2 (copy), list (copy), label (copy), corner (copy), new (copy), refresh (copy), nextOrder (copy)

        local Parent_1 = new(
            "TextButton",
            {
                Name = s2,
                LayoutOrder = nextOrder(),
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = ReplicatedStorage.Raised,
                AutoButtonColor = true,
                Text = "",
                Parent = Parent
            }
        )
        corner(Parent_1, 6)
        new(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 8),
                PaddingBottom = UDim.new(0, 8),
                PaddingLeft = UDim.new(0, 12),
                PaddingRight = UDim.new(0, 12),
                Parent = Parent_1
            }
        )
        local Parent = new(
            "Frame",
            {
                Name = "Box",
                Size = UDim2.fromOffset(22, 22),
                BackgroundColor3 = ReplicatedStorage.Plate,
                Parent = Parent_1
            }
        )
        corner(Parent, 4)
        local v12 = new(
            "UIStroke",
            {
                Color = ReplicatedStorage.Line,
                Thickness = 1.5,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Parent = Parent
            }
        )
        local v13 = label(
            {
                Name = "Mark",
                Size = UDim2.fromScale(1, 1),
                Text = "X",
                FontFace = font_1,
                TextSize = 16,
                TextColor3 = ReplicatedStorage.Plate,
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = Parent
            }
        )
        local Parent_2 = new(
            "Frame",
            {
                Name = "Text",
                Position = UDim2.fromOffset(36, 0),
                Size = UDim2.new(1, -36, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Parent = Parent_1
            }
        )
        new(
            "UIListLayout",
            { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = Parent_2 }
        )
        label(
            {
                Name = "Name",
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 22),
                Text = s2,
                FontFace = font_1,
                TextSize = 17,
                Parent = Parent_2
            }
        )
        local choice = if Text then label(
            {
                Name = "Description",
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = Text,
                TextSize = 14,
                TextWrapped = true,
                TextColor3 = ReplicatedStorage.BoneDim,
                Parent = Parent_2
            }
        ) else nil
        Parent_1.Activated:Connect(function() -- line: 582
            -- upvalues: callback_1 (copy), list (copy), refresh (copy)

            callback_1()
            refresh()
        end)
        table.insert(list, function() -- line: 586
            -- upvalues: callback (copy), Parent (copy), ReplicatedStorage (copy), v12 (copy), v13 (copy)

            local Visible = callback()
            Parent.BackgroundColor3 = if Visible then ReplicatedStorage.Bone else ReplicatedStorage.Plate
            v12.Color = if Visible then ReplicatedStorage.Bone else ReplicatedStorage.Line
            v13.Visible = Visible
        end)

        return Parent_1, choice
    end

    local lookup_3 = {}
    local v14

    local function selectTab(s3: string) -- line: 599
        -- upvalues: v14 (ref), lookup_3 (copy), ReplicatedStorage (copy)

        v14 = s3

        for key, val in lookup_3 do
            local Visible = key == s3
            val.Page.Visible = Visible
            val.Button.BackgroundColor3 = if Visible then ReplicatedStorage.Bone else ReplicatedStorage.TabIdle
            val.Title.TextColor3 = if Visible then ReplicatedStorage.Plate else ReplicatedStorage.Bone
            val.Detail.TextColor3 = if Visible then ReplicatedStorage.OnBoneDim else ReplicatedStorage.BoneDim
        end
    end

    local function tab(LayoutOrder: number, s4: string, callback: (...any) -> ...any) -- line: 610
        -- upvalues: page (copy), ReplicatedStorage (copy), Parent_2 (copy), font_1 (copy), font_2 (copy), selectTab (copy), lookup_3 (copy), list (copy), label (copy), corner (copy), new (copy)

        local Page = page(s4)
        local v15 = new(
            "TextButton",
            {
                Name = s4,
                LayoutOrder = LayoutOrder,
                Size = UDim2.new(1, 0, 0, 60),
                BackgroundColor3 = ReplicatedStorage.TabIdle,
                AutoButtonColor = true,
                Text = "",
                Parent = Parent_2
            }
        )
        corner(v15, 6)
        local Title = label(
            {
                Name = "Title",
                Position = UDim2.fromOffset(12, 6),
                Size = UDim2.new(1, -24, 0, 24),
                Text = s4,
                FontFace = font_1,
                TextSize = 19,
                Parent = v15
            }
        )
        local Detail = label(
            {
                Name = "Detail",
                Position = UDim2.fromOffset(12, 30),
                Size = UDim2.new(1, -24, 0, 22),
                Text = "",
                TextSize = 14,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = v15
            }
        )
        v15.Activated:Connect(function() -- line: 640
            -- upvalues: selectTab (copy), s4 (copy)

            selectTab(s4)
        end)
        lookup_3[s4] = { Button = v15, Page = Page, Title = Title, Detail = Detail }
        table.insert(list, function() -- line: 644
            -- upvalues: Detail (copy), callback (copy)

            Detail.Text = callback()
        end)

        return Page
    end

    local function ghostLabel() -- line: 650
        -- upvalues: t6 (copy)

        return t6.GhostType or "Random ghost"
    end

    local Parent_1 = tab(1, "Contract", function() -- line: 656
        -- upvalues: t6 (copy), countSet (copy)

        local v16 = countSet(t6.Challenges)

        return `{t6.Map or "?"} · {t6.Difficulty or "?"}` .. (if v16 > 0 then ` · {v16} ch.` else "")
    end)
    heading(
        Parent_1,
        "Map",
        "Every map the server holds, including Legacy, VIP, off-season, Testing and Dev maps."
    )
    local Parent_2 = new(
        "TextBox",
        {
            Name = "Search",
            LayoutOrder = nextOrder(),
            Size = UDim2.new(1, 0, 0, 36),
            BackgroundColor3 = ReplicatedStorage.Plate,
            ClearTextOnFocus = false,
            PlaceholderText = "Search maps",
            PlaceholderColor3 = ReplicatedStorage.BoneDim,
            Text = "",
            FontFace = font_2,
            TextSize = 17,
            TextColor3 = ReplicatedStorage.Bone,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Parent_1
        }
    )
    corner(Parent_2, 6)
    new(
        "UIStroke",
        {
            Color = ReplicatedStorage.Line,
            Thickness = 1,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Parent = Parent_2
        }
    )
    new(
        "UIPadding",
        { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = Parent_2 }
    )
    local list_1 = {}

    for _, val in arg1.Maps do
        table.insert(
            list_1,
            {
                Key = val.Name,
                Label = val.Name,
                Sub = (if val.Tag ~= "" then `{val.Tag} · ` else "") .. `{#val.Rooms} rooms` .. (if val.Name == alternative.Map then " · contract" else ""),
                Banner = val.Thumbnail or ""
            }
        )
    end

    local _, v17 = optionGrid(Parent_1, list_1, 3, 150, function(arg2) -- line: 692
        -- upvalues: t6 (copy)

        return t6.Map == arg2
    end, function(Map) -- line: 693
        -- upvalues: t6 (copy)

        if Map == t6.Map then
            return
        end

        t6.Map = Map
        t6.GhostRoom = nil
    end, function(arg3) -- line: 698
        -- upvalues: Parent_2 (copy)

        local lowerText = string.lower(Parent_2.Text)

        return lowerText == "" or string.find(string.lower(arg3.Label), lowerText, 1, true) ~= nil
    end)
    table.insert(list, v17)
    Parent_2:GetPropertyChangedSignal("Text"):Connect(v17)
    heading(
        Parent_1,
        "Difficulty",
        "Pandemonium and Jeff run as Nightmare with their own modifiers, as they do from the Lobby."
    )
    local list_1 = {}

    for _, val in arg1.Difficulties do
        table.insert(list_1, { Key = val, Label = val })
    end

    local _, v18 = optionGrid(Parent_1, list_1, 4, 40, function(arg4) -- line: 714
        -- upvalues: t6 (copy)

        return t6.Difficulty == arg4
    end, function(Difficulty) -- line: 715
        -- upvalues: t6 (copy)

        t6.Difficulty = Difficulty
    end)
    table.insert(list, v18)
    heading(
        Parent_1,
        "Challenges",
        "Map limits are ignored here, so a challenge can run on any map."
    )

    for _, val in arg1.Challenges do
        local Description = val.Description

        if val.Maps then
            Description ..= `  (Normally {table.concat(val.Maps, ", ")} only.)`
        end

        checkRow(Parent_1, val.Name, Description, function() -- line: 725
            -- upvalues: t6 (copy), val (copy)

            return t6.Challenges[val.Key] == true
        end, function() -- line: 726
            -- upvalues: t6 (copy), val (copy)

            t6.Challenges[val.Key] = not t6.Challenges[val.Key]
        end)
    end

    local Parent_1 = tab(2, "Ghost", function() -- line: 731
        -- upvalues: t6 (copy), ghostLabel (copy)

        return `{ghostLabel()} · {t6.GhostModel or "random model"}`
    end)
    label(
        {
            Name = "Heading",
            LayoutOrder = nextOrder(),
            Size = UDim2.new(1, 0, 0, 26),
            Text = "Ghost type",
            FontFace = font_1,
            TextSize = 20,
            Parent = Parent_1
        }
    )
    local v19 = label(
        {
            Name = "GhostDetail",
            LayoutOrder = nextOrder(),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            TextSize = 15,
            TextWrapped = true,
            TextColor3 = ReplicatedStorage.BoneDim,
            Text = "",
            Parent = Parent_1
        }
    )
    local v20

    local function renderGhostDetail() -- line: 748
        -- upvalues: v20 (ref), t6 (copy), lookup_1 (copy), v19 (copy)

        local alternative = v20 or t6.GhostType
        local conditional = alternative and lookup_1[alternative]

        if conditional then
            v19.Text = `{conditional.Name}: {table.concat(conditional.Evidences, ", ")}` .. (if conditional.Testing then "  (in testing)" else "")
        else
            v19.Text = "Random rolls as normal, except ghosts in testing can roll here. Point at a ghost to see its evidence."
        end
    end

    local array = { { Key = nil, Label = "Random", Sub = "Normal roll" } }
    local sequence = {}

    for _, val in arg1.GhostTypes do
        table.insert(
            if val.Testing then sequence else array,
            {
                Key = val.Name,
                Label = val.Name,
                Sub = if val.Testing then "In testing" else `{#val.Evidences} evidences`,
                Image = if type(val.Image) == "string" and val.Image ~= "" then val.Image else nil,
                Color = if typeof(val.Color) == "Color3" then val.Color else nil
            }
        )
    end

    local function ghostSection(Name: string, text: string, t8: {[any]: any}) -- line: 770
        -- upvalues: count (ref), font_1 (copy), ReplicatedStorage (copy), Parent_1 (copy), font_2 (copy), optionGrid (copy), t6 (copy), v20 (ref), lookup_1 (copy), v19 (copy), list (copy), label (copy), nextOrder (copy)

        label(
            {
                Name = Name,
                LayoutOrder = nextOrder(),
                Size = UDim2.new(1, 0, 0, 20),
                Text = string.upper(text),
                FontFace = font_1,
                TextSize = 14,
                TextColor3 = ReplicatedStorage.BoneDim,
                Parent = Parent_1
            }
        )
        local v21, v22 = optionGrid(Parent_1, t8, 4, 64, function(arg5) -- line: 782
            -- upvalues: t6 (copy)

            return t6.GhostType == arg5
        end, function(GhostType) -- line: 783
            -- upvalues: t6 (copy)

            t6.GhostType = GhostType
        end, nil, function(arg6) -- line: 785
            -- upvalues: v20 (ref), t6 (copy), lookup_1 (copy), v19 (copy)

            v20 = arg6
            local alternative = v20 or t6.GhostType
            local conditional = alternative and lookup_1[alternative]

            if conditional then
                v19.Text = `{conditional.Name}: {table.concat(conditional.Evidences, ", ")}` .. (if conditional.Testing then "  (in testing)" else "")
            else
                v19.Text = "Random rolls as normal, except ghosts in testing can roll here. Point at a ghost to see its evidence."
            end
        end)
        v21.MouseLeave:Connect(function() -- line: 789
            -- upvalues: v20 (ref), t6 (copy), lookup_1 (copy), v19 (copy)

            v20 = nil
            local alternative = v20 or t6.GhostType
            local conditional = alternative and lookup_1[alternative]

            if conditional then
                v19.Text = `{conditional.Name}: {table.concat(conditional.Evidences, ", ")}` .. (if conditional.Testing then "  (in testing)" else "")
            else
                v19.Text = "Random rolls as normal, except ghosts in testing can roll here. Point at a ghost to see its evidence."
            end
        end)
        table.insert(list, v22)
    end

    ghostSection("ReleasedGhosts", "Released", array)

    if #sequence > 0 then
        ghostSection("TestingGhosts", "In testing", sequence)
    end

    table.insert(list, renderGhostDetail)
    heading(
        Parent_1,
        "Ghost model",
        "The look and voice set (and gender, name and footprints with it). Banshee and Krasue keep a chosen model instead of switching to a female one."
    )
    local MatchSetupModels = PlayerGui:WaitForChild("MatchSetupModels", 8)
    local choice = if MatchSetupModels then 176 else 50
    local array = { { Key = nil, Label = "Random", Sub = "Normal roll" } }
    local sequence = {}

    for _, val in arg1.GhostModels do
        local instance = MatchSetupModels and MatchSetupModels:FindFirstChild(val.Name)
        table.insert(
            if val.Joke then sequence else array,
            {
                Key = val.Name,
                Label = val.Name,
                Sub = (if val.Joke then "Joke · " else "") .. (if val.Female then "Female" else "Male"),
                Model = if instance and instance:IsA("Model") then instance else nil
            }
        )
    end

    label(
        {
            Name = "DefaultModels",
            LayoutOrder = nextOrder(),
            Size = UDim2.new(1, 0, 0, 20),
            Text = "DEFAULT",
            FontFace = font_1,
            TextSize = 14,
            TextColor3 = ReplicatedStorage.BoneDim,
            Parent = Parent_1
        }
    )
    local _, v23 = optionGrid(Parent_1, array, 4, choice, function(arg7) -- line: 828
        -- upvalues: t6 (copy)

        return t6.GhostModel == arg7
    end, function(GhostModel) -- line: 829
        -- upvalues: t6 (copy)

        t6.GhostModel = GhostModel
    end)
    table.insert(list, v23)

    if #sequence > 0 then
        local Visible = false
        local lookup = {}

        for _, val in sequence do
            lookup[val.Key] = true
        end

        local Parent = new(
            "TextButton",
            {
                Name = "JokeModelsToggle",
                LayoutOrder = nextOrder(),
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundColor3 = ReplicatedStorage.Raised,
                AutoButtonColor = true,
                Text = "",
                Parent = Parent_1
            }
        )
        corner(Parent, 6)
        local v24 = label(
            {
                Name = "Label",
                Position = UDim2.fromOffset(12, 0),
                Size = UDim2.new(1, -24, 1, 0),
                FontFace = font_1,
                TextSize = 17,
                Text = "",
                Parent = Parent
            }
        )
        local v25, fn = optionGrid(Parent_1, sequence, 4, choice, function(arg8) -- line: 859
            -- upvalues: t6 (copy)

            return t6.GhostModel == arg8
        end, function(GhostModel) -- line: 860
            -- upvalues: t6 (copy)

            t6.GhostModel = GhostModel
        end)
        table.insert(list, function() -- line: 861
            -- upvalues: fn (copy), v25 (copy), Visible (ref), t6 (copy), lookup (copy), v24 (copy), sequence (copy)

            fn()
            v25.Visible = Visible
            local conditional = t6.GhostModel ~= nil and lookup[t6.GhostModel] == true
            v24.Text = (if Visible then "-  Hide joke models" else "+  Joke models") .. ` ({#sequence})` .. (if conditional and not Visible then `  ·  {t6.GhostModel} chosen` else "")
        end)
        Parent.Activated:Connect(function() -- line: 868
            -- upvalues: Visible (ref), list (copy), refresh (copy)

            Visible = not Visible
            refresh()
        end)
    end

    heading(
        Parent_1,
        "Ghost room",
        "Rooms of the map chosen on the Contract tab. Picking another map resets this to Random."
    )
    local instance_1 = new(
        "Frame",
        {
            Name = "Rooms",
            LayoutOrder = nextOrder(),
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            Parent = Parent_1
        }
    )
    new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Parent = instance_1 })
    local v26 = false
    local fn
    table.insert(list, function() -- line: 886
        -- upvalues: v26 (ref), t6 (copy), instance_1 (copy), lookup (copy), ReplicatedStorage (copy), font_2 (copy), optionGrid (copy), fn (ref), label (copy)

        if v26 ~= t6.Map then
            v26 = t6.Map

            for _, child in instance_1:GetChildren() do
                if not child:IsA("UIListLayout") then
                    child:Destroy()
                end
            end

            local conditional = t6.Map and lookup[t6.Map]
            local list = { { Key = nil, Label = "Random" } }

            for _, val in conditional and conditional.Rooms or {} do
                table.insert(list, { Key = val, Label = val })
            end

            if #list == 1 then
                label(
                    {
                        Name = "None",
                        Size = UDim2.new(1, 0, 0, 22),
                        Text = "No rooms found for this map; the ghost picks its own.",
                        TextSize = 15,
                        TextColor3 = ReplicatedStorage.Warn,
                        Parent = instance_1
                    }
                )
            end

            local _
            _, fn = optionGrid(instance_1, list, 4, 40, function(arg9) -- line: 910
                -- upvalues: t6 (copy)

                return t6.GhostRoom == arg9
            end, function(GhostRoom) -- line: 911
                -- upvalues: t6 (copy)

                t6.GhostRoom = GhostRoom
            end)
        end

        if fn then
            fn()
        end
    end)
    local v27 = tab(3, "Environment", function() -- line: 921
        -- upvalues: t6 (copy)

        return t6.Weather or "Random weather"
    end)
    heading(
        v27,
        "Weather",
        "A chosen weather replaces the roll, any challenge's weather and Studio's Default. Blood Moon applies its rules (instant hunts, more events, longer hunts) on any difficulty."
    )
    local list_1 = { { Key = nil, Label = "Random", Sub = "Normal roll" } }

    for _, val in arg1.Weathers do
        table.insert(list_1, { Key = val, Label = val })
    end

    local _, v28 = optionGrid(v27, list_1, 4, 44, function(arg10) -- line: 932
        -- upvalues: t6 (copy)

        return t6.Weather == arg10
    end, function(Weather) -- line: 933
        -- upvalues: t6 (copy)

        t6.Weather = Weather
    end)
    table.insert(list, v28)
    local lookup_1 = {}

    for _, val in arg1.CursedObjects or {} do
        lookup_1[val.Key] = val.Name
    end

    local function cursedLabel() -- line: 944
        -- upvalues: t6 (copy), lookup_1 (copy)

        if t6.CursedMode == "None" then
            return "None"
        end

        if t6.CursedMode == "Pick" then
            local list = {}

            for key, val in t6.Cursed do
                if val then
                    table.insert(list, lookup_1[key] or key)
                end
            end

            table.sort(list)

            return table.concat(list, ", ")
        end

        return "Normal roll"
    end

    local v29 = tab(4, "Cursed", cursedLabel)
    heading(
        v29,
        "Cursed objects",
        "Normal roll: one at random when the van opens (ZoZo favours the Spirit Board, and the Summoner kit can choose). Tick any to spawn exactly those when the van opens; the Summoner kit cannot change them."
    )
    local _, v30 = optionGrid(
        v29,
        { { Key = "Random", Label = "Normal roll" }, { Key = "None", Label = "None" } },
        4,
        40,
        function(arg11) -- line: 965
            -- upvalues: t6 (copy)

            return t6.CursedMode == arg11
        end,
        function(CursedMode) -- line: 966
            -- upvalues: t6 (copy)

            t6.CursedMode = CursedMode
            t6.Cursed = {}
        end
    )
    table.insert(list, v30)

    for _, val in arg1.CursedObjects or {} do
        local choice
        local _
        _, choice = checkRow(v29, val.Name, "", function() -- line: 973
            -- upvalues: t6 (copy), val (copy)

            return t6.CursedMode == "Pick" and t6.Cursed[val.Key] == true
        end, function() -- line: 974
            -- upvalues: t6 (copy), val (copy)

            t6.Cursed[val.Key] = not t6.Cursed[val.Key] or nil
            t6.CursedMode = if next(t6.Cursed) then "Pick" else "Random"
        end)
        local v31 = choice
        table.insert(list, function() -- line: 978
            -- upvalues: v31 (copy), t6 (copy), lookup (copy), val (copy), ReplicatedStorage (copy)

            if not v31 then
                return
            end

            local conditional = t6.Map and lookup[t6.Map]
            local alternative = conditional == nil or table.find(conditional.Cursed or {}, val.Key) ~= nil
            v31.Text = if alternative then "" else `{t6.Map} has no spawn point for it, so it will not appear.`
            v31.TextColor3 = ReplicatedStorage.Warn
            v31.Visible = not alternative
        end)
    end

    do
        local Parent = tab(5, "Rules", function() -- line: 990
            -- upvalues: t6 (copy), countSet (copy)

            local sum = countSet(t6.Gamerules) + (if t6.AllItems then 1 else 0) + (if t6.GamepassesOff then 1 else 0)

            if sum == 0 then
                return "Default"
            end

            return `{sum} on`
        end)
        label(
            {
                Name = "Heading",
                LayoutOrder = nextOrder(),
                Size = UDim2.new(1, 0, 0, 26),
                Text = "Equipment and gamepasses",
                FontFace = font_1,
                TextSize = 20,
                Parent = Parent
            }
        )
        checkRow(
            Parent,
            "Every item in the van",
            "The van holds all equipment instead of the team's loadout.",
            function() -- line: 997
                -- upvalues: t6 (copy)

                return t6.AllItems
            end,
            function() -- line: 998
                -- upvalues: t6 (copy)

                t6.AllItems = not t6.AllItems
            end
        )
        checkRow(
            Parent,
            "Gamepasses off",
            "Owned gamepasses count as not owned, gamepass items are not auto-equipped and Robux revives are off.",
            function() -- line: 1000
                -- upvalues: t6 (copy)

                return t6.GamepassesOff
            end,
            function() -- line: 1001
                -- upvalues: t6 (copy)

                t6.GamepassesOff = not t6.GamepassesOff
            end
        )
        label(
            {
                Name = "Heading",
                LayoutOrder = nextOrder(),
                Size = UDim2.new(1, 0, 0, 26),
                Text = "Gamerules",
                FontFace = font_1,
                TextSize = 20,
                Parent = Parent
            }
        )

        for _, val in arg1.Gamerules do
            checkRow(Parent, val.Name, val.Description, function() -- line: 1006
                -- upvalues: t6 (copy), val (copy)

                return t6.Gamerules[val.Key] == true
            end, function() -- line: 1007
                -- upvalues: t6 (copy), val (copy)

                t6.Gamerules[val.Key] = not t6.Gamerules[val.Key]
            end)
        end

        table.insert(list, function() -- line: 1012
            -- upvalues: t6 (copy), lookup_2 (copy), cursedLabel (copy), v7 (copy), ghostLabel (copy)

            local list = { t6.Map or "?", t6.Difficulty or "?" }
            local list_1 = {}

            for key, val in t6.Challenges do
                if val then
                    table.insert(list_1, lookup_2[key] or key)
                end
            end

            table.sort(list_1)
            table.insert(list, if #list_1 > 0 then table.concat(list_1, ", ") else "no challenges")
            table.insert(list, (ghostLabel()))
            table.insert(list, t6.GhostModel or "random model")
            table.insert(list, if t6.GhostRoom then `room: {t6.GhostRoom}` else "random room")
            table.insert(list, t6.Weather or "random weather")
            table.insert(list, `cursed: {cursedLabel()}`)
            v7.Text = table.concat(list, "  ·  ")
        end)
    end

    local function rescale() -- line: 1032
        -- upvalues: v5 (copy), Parent (copy)

        local alternative = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(
            1280,
            720
        )
        local clampedValue = math.clamp(
            math.min(alternative.X / 1280, alternative.Y / 720),
            0.7,
            1.4
        )
        v5.Scale = clampedValue
        Parent.Size = if alternative.X < 900 then UDim2.fromScale(
            0.97 / clampedValue,
            0.94 / clampedValue
        ) else UDim2.fromScale(0.8 / clampedValue, 0.86 / clampedValue)
    end

    local v32 = false
    SelectedObject.Activated:Connect(function() -- line: 1042
        -- upvalues: v32 (ref)

        v32 = true
    end)
    Parent_4.Activated:Connect(function() -- line: 1045
        -- upvalues: resetState (copy), list (copy), refresh (copy)

        resetState()
        refresh()
    end)
    selectTab("Contract")
    refresh()
    rescale()
    instance.Parent = PlayerGui

    if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
        GuiService.SelectedObject = SelectedObject
    end

    FreeMouse:AddInfluence("MatchSetup")
    local sum = os.clock() + math.max((tonumber(arg1.Timeout) or 300) - 5, 10)
    local RenderSteppedConnection = RunService.RenderStepped:Connect(function() -- line: 1061
        -- upvalues: UserInputService (copy)

        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
    end)
    local connection = workspace.CurrentCamera and workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(rescale)

    while not v32 do
        local maximum = math.max(0, (math.ceil(sum - os.clock())))
        v6.Text = string.format("Starts by itself in %d:%02d", maximum // 60, maximum % 60)

        if maximum <= 0 then
            break
        end

        task.wait(0.25)
    end

    RenderSteppedConnection:Disconnect()

    if connection then
        connection:Disconnect()
    end

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(instance) then
        GuiService.SelectedObject = nil
    end

    instance:Destroy()
    FreeMouse:RemoveInfluence("MatchSetup")

    return {
        Map = t6.Map,
        Difficulty = t6.Difficulty,
        Challenges = listFromSet(t6.Challenges),
        Gamerules = listFromSet(t6.Gamerules),
        AllItems = t6.AllItems,
        GamepassesOff = t6.GamepassesOff,
        GhostType = t6.GhostType,
        GhostModel = t6.GhostModel,
        GhostRoom = t6.GhostRoom,
        Weather = t6.Weather,
        CursedObjects = if t6.CursedMode == "Random" then nil
            elseif t6.CursedMode == "None" then {}
            else listFromSet(t6.Cursed)
    }
end

TestServerChoose.OnClientInvoke = function(arg12) -- line: 1103
    -- upvalues: open (copy)

    if type(arg12) ~= "table" then
        return nil
    end

    return (open(arg12))
end
