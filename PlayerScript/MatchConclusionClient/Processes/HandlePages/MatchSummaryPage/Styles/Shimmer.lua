-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Linear)

return function(u1: userdata, _: {[any]: any}) -- line: 7
    -- upvalues: TweenService (copy), tweenInfo (copy)

    local function RunShimmer(Parent: userdata) -- line: 9
        -- upvalues: TweenService (copy), tweenInfo (copy)

        local function GetBrightestColor() -- line: 11
            -- upvalues: Parent (copy)

            local UIStroke = Parent:FindFirstChildOfClass("UIStroke")
            local alternative = UIStroke and UIStroke.Color or Color3.fromRGB(0, 0, 0)
            local TextColor3 = Parent.TextColor3

            if select(3, alternative:ToHSV()) > select(3, TextColor3:ToHSV()) then
                return alternative
            end

            if select(3, alternative:ToHSV()) < select(3, TextColor3:ToHSV()) then
                return TextColor3
            end

            return TextColor3
        end

        local UIGradient = Instance.new("UIGradient")
        UIGradient.Color = ColorSequence.new(
            {
                ColorSequenceKeypoint.new(0, (GetBrightestColor())),
                ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(0.65, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(1, (GetBrightestColor()))
            }
        )
        UIGradient.Offset = Vector2.new(-1, 0)
        UIGradient.Rotation = 35
        UIGradient.Parent = Parent

        while Parent do
            local track = TweenService:Create(UIGradient, tweenInfo, { Offset = Vector2.new(1, 0) })
            track:Play()
            track.Completed:Wait()
            UIGradient.Offset = Vector2.new(-1, 0)
            task.wait(2)
        end
    end

    for _, descendant in u1.Parent:GetDescendants() do
        if descendant:IsA("TextLabel") then
            task.spawn(RunShimmer, descendant)
        end
    end
end
