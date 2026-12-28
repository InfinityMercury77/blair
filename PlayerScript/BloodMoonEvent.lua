-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local LocalPlayer = game:GetService("Players").LocalPlayer
ReplicatedStorage.Remotes:WaitForChild("BloodMoonEvent").OnClientEvent:Connect(function() -- line: 7
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy), TweenService (copy)

    local BloodMoonEvent = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("BloodMoonEvent")
    local ImageLabel = BloodMoonEvent:WaitForChild("ImageLabel")
    local SoundEffect = BloodMoonEvent:WaitForChild("SoundEffect")

    repeat
        task.wait()
    until ReplicatedStorage.ReplicatedValues.LoadingFinished.Value

    task.wait(6)
    ImageLabel.Visible = true
    ImageLabel.ImageTransparency = 1
    TweenService:Create(
        ImageLabel,
        TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        { ImageTransparency = 0, Rotation = 0 }
    ):Play()
    SoundEffect:Play()
    local Position = ImageLabel.Position
    local Size = ImageLabel.Size

    for _ = 1, 20 do
        task.wait(math.random(10, 100) / 300)
        ImageLabel.Position = Position + UDim2.fromOffset(
            math.random(-20, 20),
            math.random(-10, 10)
        )
        ImageLabel.Size = Size + UDim2.fromOffset(math.random(-2, 2), math.random(-2, 2))
        task.wait(math.random(2, 20) / 300)
        ImageLabel.Position = Position
        ImageLabel.Size = Size
    end

    local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
    local tweenInfo_1 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
    TweenService:Create(ImageLabel, tweenInfo, { ImageTransparency = 0 })
    local track = TweenService:Create(ImageLabel, tweenInfo_1, { ImageTransparency = 1 })
    task.wait(4)
    track:Play()
    track.Completed:Wait()
    ImageLabel.Visible = false
end)
