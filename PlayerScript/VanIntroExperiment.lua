-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

if not (game.PlaceId == 7200194263 or RunService:IsStudio()) then
    return
end

local LocalPlayer = Players.LocalPlayer
local sum = os.clock() + 15

while LocalPlayer:GetAttribute("VanIntroExperiment") ~= true and sum > os.clock() do
    task.wait(0.1)
end

if LocalPlayer:GetAttribute("VanIntroExperiment") ~= true then
    return
end

local ServerLoaded = ReplicatedStorage:WaitForChild("ReplicatedValues"):WaitForChild("ServerLoaded")

if ServerLoaded.Value then
    return
end

local Arrival = require(script.Arrival)
local Card = require(script.Card)
local Crew = require(script.Crew)
local Drive = require(script.Drive)
local Radio = require(script.Radio)
local Road = require(script.Road)
local IntroVan = workspace:WaitForChild("IntroVan", 30)

if not IntroVan or not IntroVan:IsA("Model") then
    return
end

local sum = os.clock() + 10

while rawget(_G, "IntroCutscene") ~= true and sum > os.clock() and not ServerLoaded.Value do
    task.wait()
end

local sum = os.clock() + 3

while IntroVan:GetAttribute("ExpSeat1") == nil and sum > os.clock() do
    task.wait(0.1)
end

task.wait(0.5)
local pivot = IntroVan:GetPivot()

local function vanLights(Parent: userdata) -- line: 77
    -- upvalues: pivot (copy)

    local function lamp(
        vec1: Vector3,
        vec2: Vector3,
        Color: Color3,
        Shadows: boolean,
        Brightness: number,
        Range: number
    ) -- line: 78
        -- upvalues: pivot (copy), Parent (copy)

        local Part = Instance.new("Part")
        Part.Anchored = true
        Part.CanCollide = false
        Part.CanQuery = false
        Part.CanTouch = false
        Part.Transparency = 1
        Part.Size = Vector3.new(0.2, 0.2, 0.2)
        Part.CFrame = pivot * CFrame.lookAt(vec1, vec2)
        local choice = if Shadows then Instance.new("SpotLight") else Instance.new("PointLight")
        choice.Color = Color
        choice.Brightness = Brightness
        choice.Range = Range

        if Shadows then
            choice.Face = Enum.NormalId.Front
            choice.Angle = if Brightness < 2 then 120 else 50
        end

        choice.Shadows = Shadows
        choice.Parent = Part
        Part.Parent = Parent
    end

    lamp(
        Vector3.new(-4, 40, -14),
        Vector3.new(4, -12, 0),
        Color3.fromRGB(124, 146, 206),
        true,
        1.1,
        60
    )

    for _, val in { -6.6, 6.6 } do
        lamp(
            Vector3.new(34.8, -2.5, val),
            Vector3.new(80, -8, val),
            Color3.fromRGB(255, 236, 206),
            true,
            4,
            60
        )
        lamp(
            Vector3.new(-18.6, -2, val),
            Vector3.new(-40, -2, val),
            Color3.fromRGB(255, 40, 30),
            false,
            1.2,
            7
        )
    end
end

local v1 = Road.Build(pivot)
vanLights(v1.model)
local crew = Crew.Start(IntroVan)
local card = Card.Build()
local v2 = Drive.Start(pivot, v1, crew)

local function contract() -- line: 114
    -- upvalues: IntroVan (copy)

    local ExpMap = IntroVan:GetAttribute("ExpMap")
    local ExpDifficulty = IntroVan:GetAttribute("ExpDifficulty")

    return {
        map = if typeof(ExpMap) == "string" then ExpMap else nil,
        difficulty = if typeof(ExpDifficulty) == "string" then ExpDifficulty else nil
    }
end

local function refreshCard() -- line: 123
    -- upvalues: contract (copy), Card (copy), card (copy), Players (copy)

    local list = contract()
    Card.SetContract(card, list.map, list.difficulty)
    list = {}

    for _, player in Players:GetPlayers() do
        table.insert(list, player.DisplayName)
    end

    Card.SetCrew(card, list)
end

Card.Show(card)
refreshCard()
local v3 = Radio.Start(card, contract)
local CurrentCamera = workspace.CurrentCamera
local v4 = true
RunService:BindToRenderStep("VanIntroDrive", Enum.RenderPriority.Last.Value, function() -- line: 139
    -- upvalues: v4 (ref), Drive (copy), v2 (copy), CurrentCamera (copy)

    if not v4 then
        return
    end

    local cFrame, FieldOfView = Drive.Step(v2)
    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    CurrentCamera.CFrame = cFrame
    CurrentCamera.FieldOfView = FieldOfView
end)
task.spawn(function() -- line: 149
    -- upvalues: v4 (ref), refreshCard (copy)

    while v4 do
        refreshCard()
        task.wait(0.5)
    end
end)

while not ServerLoaded.Value do
    ServerLoaded.Changed:Wait()
end

Card.SetStatus(card, "Pulling up")
Radio.Stop(v3, card)
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local list = {}
local v5 = true

local function hideHud() -- line: 168
    -- upvalues: PlayerGui (copy), card (copy), list (copy)

    for _, child in PlayerGui:GetChildren() do
        if
            child:IsA("ScreenGui")
            and child.Enabled
            and child ~= card.gui
            and child.Name ~= "LoadingScreen"
        then
            child.Enabled = false
            table.insert(list, child)
        end
    end
end

hideHud()
task.spawn(function() -- line: 177
    -- upvalues: v5 (ref), hideHud (copy)

    while v5 do
        hideHud()
        task.wait(0.2)
    end
end)
task.wait(0.6)
local Success, Result = pcall(
    Arrival.Play,
    {
        introVan = IntroVan,
        crew = crew,
        card = card,
        stopDrive = function() --[[ stopDrive ]] -- line: 189
            -- upvalues: v4 (ref), RunService (copy)

            v4 = false
            RunService:UnbindFromRenderStep("VanIntroDrive")
        end
    }
)

if not Success then
    warn("[VanIntroExperiment] arrival failed:", Result)
end

v4 = false
RunService:UnbindFromRenderStep("VanIntroDrive")
v5 = false

for _, val in list do
    if val.Parent then
        val.Enabled = true
    end
end

LocalPlayer:SetAttribute("sawMapCutscene", true)
LocalPlayer:SetAttribute("VanIntroArrivalDone", true)
local Character = LocalPlayer.Character
local part = Character and Character:FindFirstChild("Head")
local part_1 = Character and Character:FindFirstChild("HumanoidRootPart")

if part and part_1 then
    local sum = os.clock() + 1.2
    RunService:BindToRenderStep(
        "VanIntroHandover",
        Enum.RenderPriority.Last.Value + 10,
        function() -- line: 217
            -- upvalues: sum (copy), RunService (copy), part_1 (copy), part (copy), CurrentCamera (copy)

            if os.clock() > sum then
                RunService:UnbindFromRenderStep("VanIntroHandover")
            else
                local LookVector = part_1.CFrame.LookVector
                local sum = part.Position + Vector3.new(0, 0.15, 0)
                CurrentCamera.CFrame = CFrame.lookAt(
                    sum,
                    sum + Vector3.new(LookVector.X, 0, LookVector.Z)
                )
            end
        end
    )
end

task.delay(2, function() -- line: 228
    -- upvalues: Drive (copy), v2 (copy), Crew (copy), crew (copy), Road (copy), v1 (copy), Card (copy), card (copy)

    Drive.Stop(v2)
    Crew.Stop(crew)
    Road.Destroy(v1)
    Card.Destroy(card)
end)
print("[VanIntroExperiment] played for", LocalPlayer.Name)
