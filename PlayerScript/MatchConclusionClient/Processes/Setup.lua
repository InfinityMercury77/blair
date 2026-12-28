-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local MatchConclusionClient = script:FindFirstAncestor("MatchConclusionClient")
local GetSurfaceGui = require(MatchConclusionClient.Utility.GetSurfaceGui)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local CameraTween = require(ReplicatedStorage.ReplicatedModules.CameraTween)
local PlayerGui = Players.LocalPlayer.PlayerGui
local CurrentCamera = workspace.CurrentCamera
local EndStage = MatchConclusionClient.EndStage

local function PlaceEndStageInFrontOfCamera(u1: CFrame) -- line: 18
    -- upvalues: EndStage (copy)

    EndStage.CFrame = u1 * CFrame.new(0, 0, -20)
end

local function ResolveGhostRoom(part) -- line: 22
    if typeof(part) ~= "table" then
        return nil, nil
    end

    local Size = part.Size

    if typeof(Size) == "table" and #Size >= 3 then
        Size = Vector3.new(Size[1], Size[2], Size[3])
    elseif typeof(Size) ~= "Vector3" then
        Size = Vector3.new(20, 10, 20)
    end

    if typeof(part.CFrame) == "CFrame" then
        return part.CFrame, Size
    end

    local Components = part.Components

    if typeof(Components) == "table" and #Components >= 12 then
        return CFrame.new(table.unpack(Components)), Size
    end

    if typeof(part.Position) == "Vector3" then
        return CFrame.new(part.Position), Size
    end

    return nil, nil
end

local function SetupVanDoorCamera() -- line: 50
    -- upvalues: EndStage (copy), CurrentCamera (copy)

    local Map = workspace:FindFirstChild("Map")

    if not Map then
        return
    end

    local function GetVanPosition() -- line: 54
        -- upvalues: Map (copy)

        local Van = Map:FindFirstChild("Van")

        if not Van then
            return Vector3.new(0, 0, 0)
        end

        return Van:GetPivot().Position
    end

    local function GetFrontDoors() -- line: 60
        -- upvalues: Map (copy)

        local Doors = Map:FindFirstChild("Doors")

        if not Doors then
            return nil
        end

        local list = {}

        for _, child in Doors:GetChildren() do
            if child:FindFirstChild("FrontDoor") then
                table.insert(list, child)
            end
        end

        table.sort(list, function(character: userdata, character_1: userdata) -- line: 70
            -- upvalues: Map (copy)

            local Position = character:GetPivot().Position
            local Van = Map:FindFirstChild("Van")
            local Magnitude = (Position - (if Van then Van:GetPivot().Position else Vector3.new(0, 0, 0))).Magnitude
            local Position = character_1:GetPivot().Position
            local Van = Map:FindFirstChild("Van")

            return Magnitude > (Position - (if Van then Van:GetPivot().Position else Vector3.new(0, 0, 0))).Magnitude
        end)

        return list
    end

    local function GetStageCFrame() -- line: 79
        -- upvalues: GetFrontDoors (copy), Map (copy)

        local lookup = GetFrontDoors()

        if not lookup then
            return CFrame.new()
        end

        local Van = Map:FindFirstChild("Van")
        local choice = if Van then Van:GetPivot().Position else Vector3.new(0, 0, 0)
        local Position = lookup[1]:GetPivot().Position

        return CFrame.lookAt(choice, (Vector3.new(Position.X, choice.Y, Position.Z)))
    end

    local cFrame = GetStageCFrame()
    EndStage.CFrame = cFrame
    CurrentCamera.CameraType = Enum.CameraType.Scriptable
    CurrentCamera.CameraSubject = nil
    CurrentCamera.CFrame = cFrame * CFrame.new(0, 0, 20)
end

local function SetupGhostRoomCamera(arg1) -- line: 99
    -- upvalues: ResolveGhostRoom (copy), SetupVanDoorCamera (copy), CameraTween (copy), CurrentCamera (copy), PlaceEndStageInFrontOfCamera (copy)

    local cFrame, Size = ResolveGhostRoom(arg1)

    if not cFrame then
        SetupVanDoorCamera()
    else
        CameraTween.startGhostRoomOrbit(
            { CFrame = cFrame, Size = Size },
            {
                camera = CurrentCamera,
                degreesPerSecond = 8,
                onUpdate = PlaceEndStageInFrontOfCamera
            }
        )
    end
end

return function(t1: {[any]: any}) -- line: 116
    -- upvalues: EndStage (copy), GetSurfaceGui (copy), PlayerGui (copy), UserInputService (copy), SetupGhostRoomCamera (copy), SetupVanDoorCamera (copy), Players (copy)

    local Map = workspace:FindFirstChild("Map")

    if not Map then
        return
    end

    EndStage.Parent = workspace
    GetSurfaceGui.Adornee = EndStage
    GetSurfaceGui.Parent = PlayerGui
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    UserInputService:GetPropertyChangedSignal("MouseBehavior"):Connect(function() -- line: 127
        -- upvalues: UserInputService (copy)

        if UserInputService.MouseBehavior == Enum.MouseBehavior.Default then
            return
        end

        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end)
    _G.ViewingEndStage = true
    local conditional = t1 and t1.GhostRoom

    if conditional then
        SetupGhostRoomCamera(conditional)
    else
        SetupVanDoorCamera()
    end

    for _, val in {
        "KeybindHints",
        "MobileUI",
        "SpiritBoardText",
        "ToolBarGui",
        "VideoCamera",
        "VideoCameraPlacement",
        "TemperatureDisplay",
        "Stamina",
        "PlayerEffects"
    } do
        local firstChild = PlayerGui:FindFirstChild(val)

        if firstChild then
            firstChild.Enabled = false
        end
    end

    if Map:FindFirstChild("Van") then
        Map.Van:Destroy()
    end

    local Items = Map:FindFirstChild("Items")

    if Items then
        for _, child in Items:GetChildren() do
            if child:GetAttribute("VanItem") then
                child:Destroy()
            end
        end
    end

    for _, player in Players:GetPlayers() do
        local Character = player.Character

        if Character and Character.PrimaryPart then
            Character.PrimaryPart.Anchored = true
            Character:PivotTo(workspace.TempSpawn.SpawnPart.CFrame * CFrame.new(0, -50, 0))
        end
    end
end
