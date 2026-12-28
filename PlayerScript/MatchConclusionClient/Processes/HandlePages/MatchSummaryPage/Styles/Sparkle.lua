-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Debris = game:GetService("Debris")
local TweenService = game:GetService("TweenService")
local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Linear)
local tweenInfo_1 = TweenInfo.new(2, Enum.EasingStyle.Elastic)

return function(u1: userdata, t1: {[any]: any}) -- line: 10
    -- upvalues: Debris (copy), TweenService (copy), tweenInfo (copy), tweenInfo_1 (copy)

    local function RunSparkle(Parent: userdata) -- line: 12
        -- upvalues: Debris (copy), t1 (copy), TweenService (copy), tweenInfo (copy), tweenInfo_1 (copy)

        local ImageLabel = Instance.new("ImageLabel")
        Debris:AddItem(ImageLabel, 8)
        ImageLabel.ZIndex = 10
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.ImageTransparency = 1
        ImageLabel.Size = UDim2.fromScale(1, 1)
        ImageLabel.ImageColor3 = t1.Color or Color3.fromRGB(255, 255, 255)
        ImageLabel.Image = `rbxassetid://{81834701835654}`
        Instance.new("UIAspectRatioConstraint", ImageLabel)
        local quotient = ImageLabel.AbsoluteSize.X / 2
        ImageLabel.Position = UDim2.fromOffset(
            math.random(0 + quotient, Parent.AbsoluteSize.X - quotient),
            math.random(0 + quotient, Parent.AbsoluteSize.Y - quotient)
        )
        task.spawn(function() -- line: 37
            -- upvalues: TweenService (copy), ImageLabel (copy), tweenInfo (copy), tweenInfo_1 (copy)

            TweenService:Create(ImageLabel, tweenInfo, { ImageTransparency = 0 }):Play()
            task.wait(4)
            local track = TweenService:Create(ImageLabel, tweenInfo_1, { ImageTransparency = 1 })
            track.Completed:Once(function() -- line: 48
                -- upvalues: ImageLabel (copy)

                ImageLabel:Destroy()
            end)
            track:Play()
        end)
        ImageLabel.Parent = Parent
        task.wait(math.random(1, 3) / 5)
    end

    for _, descendant in u1.Parent:GetDescendants() do
        if descendant:IsA("TextLabel") then
            task.spawn(RunSparkle, descendant)
        end
    end
end
