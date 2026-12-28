-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Card = require(script.Parent.Card)
local Crew = require(script.Parent.Crew)
local Drive = require(script.Parent.Drive)
local track = {}

local function ease(n1: number) -- line: 28
    return 0.5 - math.cos(3.141592653589793 * math.clamp(n1, 0, 1)) * 0.5
end

local function houseFraming(instance: userdata, character: userdata?) -- line: 34
    local CameraPoints = instance:FindFirstChild("CameraPoints")
    local part = CameraPoints and CameraPoints:FindFirstChild("1")

    if part and part:IsA("BasePart") then
        local LookAt = part:FindFirstChild("LookAt")
        local choice = if LookAt and LookAt:IsA("BasePart") then CFrame.lookAt(
            part.Position,
            LookAt.Position
        ) else part.CFrame

        return choice, choice * CFrame.new(0, -0.6, -5)
    end

    local choice = if character then character:GetPivot() else CFrame.new()
    local cframe = CFrame.lookAt(
        (choice * CFrame.new(60, 6, 28)).Position,
        (choice * CFrame.new(20, 0, 0)).Position
    )

    return cframe, cframe * CFrame.new(0, 0, -6)
end

local function headlights(character: userdata?) -- line: 48
    -- upvalues: TweenService (copy)

    if not character then
        return function() -- line: 50
        end
    end

    local pivot = character:GetPivot()
    local list = {}

    for _, val in { -6.6, 6.6 } do
        local Part = Instance.new("Part")
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        local Position = (pivot * CFrame.new(34.8, -2.5, val)).Position
        Part.CFrame = CFrame.lookAt(Position, (pivot * CFrame.new(80, -6, val - 30)).Position)
        local SpotLight = Instance.new("SpotLight")
        SpotLight.Face = Enum.NormalId.Front
        SpotLight.Color = Color3.fromRGB(255, 236, 206)
        SpotLight.Brightness = 0
        SpotLight.Range = 70
        SpotLight.Angle = 46
        SpotLight.Shadows = true
        SpotLight.Parent = Part
        Part.Parent = workspace
        table.insert(list, Part)
        TweenService:Create(
            SpotLight,
            TweenInfo.new(0.9, Enum.EasingStyle.Sine),
            { Brightness = 4 }
        ):Play()
        TweenService:Create(
            Part,
            TweenInfo.new(3.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
            { CFrame = CFrame.lookAt(Position, (pivot * CFrame.new(80, -6, val + 6)).Position) }
        ):Play()
    end

    return function() -- line: 79
        -- upvalues: list (copy), TweenService (copy)

        for _, val in list do
            local SpotLight = val:FindFirstChildOfClass("SpotLight")

            if SpotLight then
                TweenService:Create(
                    SpotLight,
                    TweenInfo.new(1.2, Enum.EasingStyle.Sine),
                    { Brightness = 0 }
                ):Play()
            end

            task.delay(1.3, function() -- line: 85
                -- upvalues: val (copy)

                val:Destroy()
            end)
        end
    end
end

local function hold(n2: number, callback: (...any) -> ...any) -- line: 94
    -- upvalues: RunService (copy)

    local CurrentCamera = workspace.CurrentCamera
    local clockTime = os.clock()
    local v1 = false
    RunService:BindToRenderStep(
        "VanIntroArrivalShot",
        Enum.RenderPriority.Last.Value + 10,
        function() -- line: 99
            -- upvalues: clockTime (copy), n2 (copy), callback (copy), CurrentCamera (copy), v1 (ref)

            local quotient = (os.clock() - clockTime) / n2
            local cFrame, FieldOfView = callback((math.clamp(quotient, 0, 1)))
            CurrentCamera.CameraType = Enum.CameraType.Scriptable
            CurrentCamera.CFrame = cFrame

            if FieldOfView then
                CurrentCamera.FieldOfView = FieldOfView
            end

            if quotient >= 1 then
                v1 = true
            end
        end
    )

    while not v1 do
        task.wait()
    end

    RunService:UnbindFromRenderStep("VanIntroArrivalShot")
end

local function fadeHead(instance: userdata, n3: number) -- line: 117
    for _, descendant in instance:GetDescendants() do
        if
            descendant:IsA("BasePart")
            and (descendant.Name == "Head" or descendant:FindFirstAncestorOfClass("Accessory"))
        then
            descendant.LocalTransparencyModifier = n3
        end

        if descendant:IsA("Decal") and descendant.Parent and descendant.Parent.Name == "Head" then
            descendant.LocalTransparencyModifier = n3
        end
    end
end

local LocalPlayer = Players.LocalPlayer

function track.Play(self: {[any]: any}) -- line: 130
    -- upvalues: Card (copy), houseFraming (copy), headlights (copy), hold (copy), Drive (copy), Crew (copy), ReplicatedStorage (copy), TweenService (copy), LocalPlayer (copy), fadeHead (copy), ease (copy)

    local Map = workspace:WaitForChild("Map", 15)

    if not Map then
        return
    end

    local Van = Map:FindFirstChild("Van")

    if not Van or not Van:IsA("Model") then
        Van = nil
    end

    local alternative = Map:GetAttribute("RealName") or self.introVan:GetAttribute("ExpMap") or Map.Name
    local ExpDifficulty = self.introVan:GetAttribute("ExpDifficulty")
    self.stopDrive()
    Card.HideCard(self.card)
    local v2, v3 = houseFraming(Map, Van)
    local fn = headlights(Van)
    task.delay(0.5, function() -- line: 145
        -- upvalues: Card (copy), self (copy), alternative (copy), ExpDifficulty (copy)

        Card.Title(
            self.card,
            tostring(alternative),
            if typeof(ExpDifficulty) == "string" then `{ExpDifficulty} contract` else "",
            2.4000000000000004
        )
    end)
    hold(3.6, function(arg1) -- line: 148
        -- upvalues: v2 (copy), v3 (copy), ease (copy)

        return v2:Lerp(v3, (ease(arg1))), 58
    end)
    local pivot = self.introVan:GetPivot()
    local alternative = Drive.Framing("cab_wide") or CFrame.lookAt(
        Vector3.new(12, 4.5, 0.5),
        Vector3.new(-12, -1, 0)
    )
    Crew.Lurch(self.crew, 1)
    do
        local HighwayAmbience1 = ReplicatedStorage.SFX.Van.InteriorAmbience:FindFirstChild(
            "HighwayAmbience1"
        )

        if HighwayAmbience1 and HighwayAmbience1:IsA("Sound") then
            TweenService:Create(
                HighwayAmbience1,
                TweenInfo.new(1.6, Enum.EasingStyle.Sine),
                { Volume = 0 }
            ):Play()
        end
    end
    local clockTime = os.clock()
    hold(2.6, function(arg2) -- line: 161
        -- upvalues: clockTime (copy), Crew (copy), self (copy), pivot (copy), alternative (copy)

        local difference = os.clock() - clockTime
        Crew.Step(self.crew, difference, 0)
        local product = math.exp(-3 * difference) * math.sin(
            (math.min(difference * 6, 1.5707963267948966))
        ) * 0.35

        return
            pivot * CFrame.new(0, -product * 0.4, 0) * alternative * CFrame.new(0, 0, -arg2 * 0.6) * CFrame.Angles(
                -math.rad(product * 6),
                0,
                0
            ),
            70
    end)
    local player = LocalPlayer
    player = player.Character
    local sum = os.clock() + 4

    while (not player or not player:FindFirstChild("Head") or not player:FindFirstChild(
        "HumanoidRootPart"
    )) and sum > os.clock() do
        task.wait()
        player = LocalPlayer.Character
    end

    local product = (if Van then Van:GetPivot() else pivot) * alternative
    local part = player and player:FindFirstChild("Head")
    local part_1 = player and player:FindFirstChild("HumanoidRootPart")

    if part and part_1 and player then
        local LookVector = part_1.CFrame.LookVector
        local cframe = CFrame.lookAt(
            part.Position + Vector3.new(0, 0.15, 0),
            part.Position + Vector3.new(0, 0.15, 0) + Vector3.new(LookVector.X, 0, LookVector.Z)
        )
        Card.HideBars(self.card, 2.16)
        hold(2.4, function(arg3) -- line: 183
            -- upvalues: fadeHead (copy), player (ref), product (copy), cframe (copy), ease (copy)

            local difference = ease(arg3)

            if arg3 > 0.6 then
                fadeHead(player, (math.clamp((arg3 - 0.6) / 0.3, 0, 1)))
            end

            return product:Lerp(cframe, difference), 70
        end)
        task.delay(1, function() -- line: 191
            -- upvalues: fadeHead (copy), player (ref)

            fadeHead(player, 0)
        end)
    else
        Card.HideBars(self.card, 0.8)
        hold(1, function() -- line: 196
            -- upvalues: product (copy)

            return product, 70
        end)
    end

    fn()
end

return track
