-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local LocalPlayer = game.Players.LocalPlayer
local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut)
local tweenInfo_1 = TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut)
local tbl = {}

local function isPlayerNear(part) -- line: 11
    -- upvalues: LocalPlayer (copy)

    if not LocalPlayer.Character or not LocalPlayer.Character.PrimaryPart then
        return false
    end

    return (LocalPlayer.Character.PrimaryPart.Position - part.Position).Magnitude <= 8
end

local function handleGenerator(instance) -- line: 17
    -- upvalues: tbl (copy)

    local Door = instance:FindFirstChild("Door")
    local Open = instance:FindFirstChild("Open")

    if Door and Door:IsA("MeshPart") then
        local GenDoorClosedCFrame = Door:GetAttribute("GenDoorClosedCFrame")

        if typeof(GenDoorClosedCFrame) ~= "CFrame" then
            GenDoorClosedCFrame = Door.CFrame
            Door:SetAttribute("GenDoorClosedCFrame", GenDoorClosedCFrame)
        end

        Door.CFrame = GenDoorClosedCFrame
        local Position = Door.PivotOffset.Position

        local function getRotatedCFrame(arg1) -- line: 32
            -- upvalues: GenDoorClosedCFrame (ref), Position (copy)

            return GenDoorClosedCFrame * CFrame.new(Position) * CFrame.Angles(0, math.rad(arg1), 0) * CFrame.new(
                -Position
            )
        end

        local doorOpenCFrame = GenDoorClosedCFrame * CFrame.new(Position) * CFrame.Angles(
            0,
            -2.6179938779914944,
            0
        ) * CFrame.new(-Position)
        tbl[Door] = {
            isOpen = false,
            originalCFrame = GenDoorClosedCFrame,
            doorOpenCFrame = doorOpenCFrame,
            openSound = Open
        }
    end
end

local function updateDoors() -- line: 47
    -- upvalues: tbl (copy), LocalPlayer (copy), TweenService (copy), tweenInfo (copy), tweenInfo_1 (copy), isPlayerNear (copy)

    for key, val in pairs(tbl) do
        local Parent = key.Parent

        if Parent and Parent:IsA("BasePart") and isPlayerNear(Parent) then
            if not val.isOpen then
                val.isOpen = true
                TweenService:Create(key, tweenInfo, { CFrame = val.doorOpenCFrame }):Play()

                if val.openSound then
                    val.openSound:Play()
                end
            end
        elseif val.isOpen then
            val.isOpen = false
            TweenService:Create(key, tweenInfo_1, { CFrame = val.originalCFrame }):Play()
        end
    end
end

local function onGeneratorTagged(instance) -- line: 71
    -- upvalues: handleGenerator (copy)

    if instance:IsA("BasePart") then
        handleGenerator(instance)
    end
end

CollectionService:GetInstanceAddedSignal("SelectedGenerator"):Connect(onGeneratorTagged)

for _, tagged in CollectionService:GetTagged("SelectedGenerator") do
    onGeneratorTagged(tagged)
end

RunService.Heartbeat:Connect(updateDoors)
