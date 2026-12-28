-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local tbl = {
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(17, 17, 17),
    BackgroundTransparency = 0.05,
    BorderColor3 = Color3.fromRGB(17, 17, 17),
    BorderSizePixel = 20,
    ClearTextOnFocus = false,
    MultiLine = true,
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0.5, 0, 0.4, 0),
    Font = Enum.Font.Code,
    TextColor3 = Color3.fromRGB(241, 241, 241),
    TextWrapped = true,
    TextSize = 18,
    TextXAlignment = "Left",
    TextYAlignment = "Top",
    AutoLocalize = false,
    PlaceholderText = "Right click to exit"
}
local fn

return {
    Name = "edit",
    Aliases = {},
    Description = "Edit text in a TextBox",
    Group = "DefaultUtil",
    Args = {
        {
            Type = "string",
            Name = "Input text",
            Description = "The text you wish to edit",
            Default = ""
        },
        {
            Type = "string",
            Name = "Delimiter",
            Description = "The character that separates each line",
            Default = ","
        }
    },
    ClientRun = function(self, arg1, arg2) --[[ ClientRun ]] -- line: 45
        -- upvalues: fn (ref), tbl (copy), Players (copy)

        fn = fn or self.Cmdr.Util.Mutex()
        local fn_1 = fn()
        self:Reply("Right-click on the text area to exit.", Color3.fromRGB(158, 158, 158))
        local CmdrEditBox_ScreenGui = Instance.new("ScreenGui")
        CmdrEditBox_ScreenGui.Name = "CmdrEditBox"
        CmdrEditBox_ScreenGui.ResetOnSpawn = false
        local TextBox = Instance.new("TextBox")

        for key, val in pairs(tbl) do
            TextBox[key] = val
        end

        TextBox.Text = arg1:gsub(arg2, "\n")
        TextBox.Parent = CmdrEditBox_ScreenGui
        CmdrEditBox_ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
        local thread = coroutine.running()
        TextBox.InputBegan:Connect(function(input: InputObject) -- line: 69
            -- upvalues: thread (copy), TextBox (copy), arg2 (copy), CmdrEditBox_ScreenGui (copy), fn_1 (copy)

            if input.UserInputType == Enum.UserInputType.MouseButton2 then
                coroutine.resume(thread, TextBox.Text:gsub("\n", arg2))
                CmdrEditBox_ScreenGui:Destroy()
                fn_1()
            end
        end)

        return coroutine.yield()
    end
}
