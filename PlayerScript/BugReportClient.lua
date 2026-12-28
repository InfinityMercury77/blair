-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local CollectionService = game:GetService("CollectionService")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local LocalizationService = game:GetService("LocalizationService")
local LogService = game:GetService("LogService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FreeMouse = require(ReplicatedStorage:WaitForChild("Client"):WaitForChild("FreeMouse"))
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")
local Workspace = game:GetService("Workspace")
local BugReportProtocol = require(
    ReplicatedStorage:WaitForChild("ReplicatedModules"):WaitForChild("BugReportProtocol")
)
local LocalPlayer = Players.LocalPlayer
local CLIENTCAPS = BugReportProtocol.CLIENT_CAPS
local ReasonCopy = BugReportProtocol.ReasonCopy
local StatusCopy = BugReportProtocol.StatusCopy
local matches = table.find({ 7200194263, 6348640020 }, game.PlaceId) ~= nil
local array = {
    Enum.KeyCode.LeftShift,
    Enum.KeyCode.RightShift,
    Enum.KeyCode.LeftControl,
    Enum.KeyCode.RightControl,
    Enum.KeyCode.LeftAlt,
    Enum.KeyCode.RightAlt,
    Enum.KeyCode.LeftMeta,
    Enum.KeyCode.RightMeta,
    Enum.KeyCode.LeftSuper,
    Enum.KeyCode.RightSuper
}
local v1 = false
local v2
local v3 = false
local DEFAULTKIND = BugReportProtocol.DEFAULT_KIND
local v4
local v5
local v6
local choice
local dictionary
local v7 = false
local count = 0
local v8 = false
local v9
local v10

local function trim(text: string) -- line: 106
    return string.match(text, "^%s*(.-)%s*$") or ""
end

local function round(n1: number, n2: number?) -- line: 110
    local power = 10 ^ (n2 or 0)

    return math.round(n1 * power) / power
end

local function cut(text, n3: number) -- line: 115
    -- upvalues: BugReportProtocol (copy)

    if type(text) ~= "string" then
        return nil
    end

    if utf8.len(text) ~= nil then
        return BugReportProtocol.TruncateChars(text, n3)
    end

    return (string.sub(text, 1, n3))
end

local function setStatus(Text: string) -- line: 125
    -- upvalues: v2 (ref)

    local v11 = v2

    if v11 then
        v11.status.Text = Text
    end
end

local function playerGui() -- line: 132
    -- upvalues: LocalPlayer (copy)

    do
        local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if PlayerGui then
            return PlayerGui
        end
    end
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 10)

    if PlayerGui and PlayerGui:IsA("PlayerGui") then
        return PlayerGui
    end

    return nil
end

local function findChild(instance: userdata, s1: string, s2: string) -- line: 141
    local instance_1 = instance:FindFirstChild(s1)

    if instance_1 and instance_1:IsA(s2) then
        return instance_1
    end

    return nil
end

local function tryRequire(instance: userdata?) -- line: 151
    if not instance or not instance:IsA("ModuleScript") then
        return nil
    end

    local Success, Result = pcall(require, instance)

    return if Success then Result else nil
end

local function captureLogs() -- line: 163
    -- upvalues: LogService (copy), CLIENTCAPS (copy), BugReportProtocol (copy), cut (copy)

    local Success, Result = pcall(function() -- line: 164
        -- upvalues: LogService (copy)

        return LogService:GetLogHistory()
    end)
    local list = {}

    if not Success or type(Result) ~= "table" then
        return list
    end

    for index = math.max(1, #Result - CLIENTCAPS.LOG_LINES + 1), #Result do
        local v12 = Result[index]
        local v13 = v12 and v12.messageType and BugReportProtocol.LOG_TYPES[v12.messageType.Name]

        if v13 and type(v12.message) == "string" and type(v12.timestamp) == "number" then
            table.insert(
                list,
                { t = v12.timestamp, type = v13, m = cut(v12.message, CLIENTCAPS.LOG_LINE_MAX) }
            )
        end
    end

    return list
end

local function relativePath(u1: userdata, u2: userdata) -- line: 181
    local list = {}
    local v14 = u1

    while v14 and v14 ~= u2 and #list < 12 do
        table.insert(list, 1, v14.Name)
        v14 = v14.Parent
    end

    return table.concat(list, ".")
end

local function poseRow(part: userdata, u3: userdata) -- line: 191
    -- upvalues: relativePath (copy), CLIENTCAPS (copy)

    local v15 = part.CFrame
    local LookVector = v15.LookVector
    local UpVector = v15.UpVector

    return {
        part = part,
        path = string.sub(relativePath(part, u3), 1, CLIENTCAPS.PATH_MAX),
        p = {
            math.round(v15.X * 1000) / 1000,
            math.round(v15.Y * 1000) / 1000,
            math.round(v15.Z * 1000) / 1000
        },
        l = {
            math.round(LookVector.X * 10000) / 10000,
            math.round(LookVector.Y * 10000) / 10000,
            math.round(LookVector.Z * 10000) / 10000
        },
        u = {
            math.round(UpVector.X * 10000) / 10000,
            math.round(UpVector.Y * 10000) / 10000,
            math.round(UpVector.Z * 10000) / 10000
        }
    }
end

local function lookModel(u4: userdata) -- line: 206
    -- upvalues: Workspace (copy), CollectionService (copy)

    local alternative
    local Parent = u4.Parent
    local count = 0

    while Parent and Parent ~= Workspace and count < 6 do
        if Parent:IsA("Model") and Parent.Parent ~= Workspace then
            if #CollectionService:GetTags(Parent) > 0 then
                return Parent
            end

            alternative = alternative or Parent
        end

        Parent = Parent.Parent
        count += 1
    end

    return alternative
end

local function captureLookAt(part: userdata) -- line: 223
    -- upvalues: LocalPlayer (copy), CLIENTCAPS (copy), Workspace (copy), lookModel (copy), poseRow (copy)

    local list = { part }

    if LocalPlayer.Character then
        table.insert(list, LocalPlayer.Character)
    end

    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.FilterDescendantsInstances = list
    local Position = part.CFrame.Position
    local product = part.CFrame.LookVector * CLIENTCAPS.LOOK_RANGE
    local part

    for _ = 1, 8 do
        local raycastResult = Workspace:Raycast(Position, product, raycastParams)

        if not raycastResult then
            break
        end

        if raycastResult.Instance.Transparency < 0.95 then
            part = raycastResult
            break
        end

        table.insert(list, raycastResult.Instance)
        raycastParams.FilterDescendantsInstances = list
    end

    if not part then
        return nil
    end

    local part_1 = part.Instance
    raycastParams = {
        hit = part_1,
        hitPath = string.sub(part_1:GetFullName(), 1, CLIENTCAPS.PATH_MAX),
        hitClass = part_1.ClassName,
        distance = math.round((part.Position - Position).Magnitude * 10) / 10,
        position = {
            math.round(part.Position.X * 100) / 100,
            math.round(part.Position.Y * 100) / 100,
            math.round(part.Position.Z * 100) / 100
        },
        transparency = math.round(part_1.Transparency * 100) / 100
    }
    local instance = lookModel(part_1)

    if not instance then
        return raycastParams
    end

    raycastParams.model = instance
    raycastParams.modelPath = string.sub(instance:GetFullName(), 1, CLIENTCAPS.PATH_MAX)
    raycastParams.modelClass = instance.ClassName
    local parts = { (poseRow(part_1, instance)) }
    local partsClient = 0

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("BasePart") then
            partsClient += 1

            if descendant ~= part_1 and #parts < CLIENTCAPS.LOOK_PARTS then
                table.insert(parts, (poseRow(descendant, instance)))
            end
        end
    end

    raycastParams.parts = parts
    raycastParams.partsClient = partsClient

    return raycastParams
end

local function captureOpenGuis() -- line: 280
    -- upvalues: LocalPlayer (copy), CLIENTCAPS (copy), BugReportProtocol (copy)

    local list = {}
    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return list
    end

    for _, child in PlayerGui:GetChildren() do
        if #list >= CLIENTCAPS.OPEN_GUIS then
            break
        end

        if
            child:IsA("ScreenGui")
            and child.Enabled
            and child.Name ~= BugReportProtocol.GUI_NAME
        then
            table.insert(list, (string.sub(child.Name, 1, CLIENTCAPS.GUI_NAME_MAX)))
        end
    end

    return list
end

local function heldTool() -- line: 297
    -- upvalues: LocalPlayer (copy)

    local Character = LocalPlayer.Character

    return Character and Character:FindFirstChildWhichIsA("Tool")
end

local function nameList(arg1) -- line: 302
    -- upvalues: CLIENTCAPS (copy), cut (copy)

    if type(arg1) ~= "table" then
        return nil
    end

    local list = {}

    for key, val in arg1 do
        if #list >= CLIENTCAPS.LIST_MAX then
            break
        end

        local choice = if type(val) == "string" then val
            elseif val == true and type(key) == "string" then key
            else nil

        if choice then
            table.insert(list, cut(choice, CLIENTCAPS.NAME_MAX))
        end
    end

    return if #list > 0 then list else nil
end

local function captureMatchClient() -- line: 322
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy), CLIENTCAPS (copy), BugReportProtocol (copy), nameList (copy), v9 (ref), cut (copy), heldTool (copy)

    local instance = heldTool()
    local Enabled

    if instance then
        local Light = instance:FindFirstChild("Light", true)
        local conditional = Light and (if Light:IsA("Light") then Light else Light:FindFirstChildWhichIsA(
            "Light"
        ))

        if conditional then
            Enabled = conditional.Enabled
        end
    end

    local Sanity = LocalPlayer:FindFirstChild("Sanity")
    local Disruption = ReplicatedStorage:FindFirstChild("Disruption")

    return {
        journalGuess = cut(_G.GuessedGhostType, CLIENTCAPS.NAME_MAX),
        journalEvidence = nameList(_G.ExpectedEvidences),
        heldTool = instance and cut(instance.Name, CLIENTCAPS.NAME_MAX),
        flashlightOn = Enabled,
        nightVision = if _G.NightVisionDisabled ~= nil then not _G.NightVisionDisabled else nil,
        viewingCameras = if _G.ViewingCameras ~= nil then _G.ViewingCameras == true else nil,
        introCutscene = if _G.IntroCutscene ~= nil then _G.IntroCutscene == true else nil,
        freeMouse = if v9 ~= nil then v9 == true else nil,
        sanity = if Sanity and Sanity:IsA("ValueBase") then math.round(Sanity.Value * 10) / 10 else nil,
        hunting = if Disruption and Disruption:IsA("BoolValue") then Disruption.Value else nil
    }
end

local function captureLobbyClient() -- line: 350
    -- upvalues: LocalPlayer (copy), CLIENTCAPS (copy), BugReportProtocol (copy), cut (copy), tryRequire (copy)

    local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local instance = PlayerGui and PlayerGui:FindFirstChild("MenuClient")
    local instance_1 = instance and instance:FindFirstChild("MenuClientInitialize")

    if not instance_1 then
        return nil
    end

    local t1 = {}
    local Constructors = instance_1:FindFirstChild("Constructors")
    local v16 = tryRequire(Constructors and Constructors:FindFirstChild("SceneLoader"))

    if type(v16) == "table" then
        pcall(function() -- line: 361
            -- upvalues: v16 (copy), t1 (copy), CLIENTCAPS (copy), BugReportProtocol (copy)

            local currentScenes = v16:GetCurrentScenes()
            local conditional = currentScenes and currentScenes[1]
            local conditional_1 = conditional and conditional.Module
            local scene

            if typeof(conditional_1) == "Instance" then
                local Name = conditional_1.Name
                local NAMEMAX = CLIENTCAPS.NAME_MAX
                scene = if type(Name) ~= "string" then nil
                    elseif utf8.len(Name) ~= nil then BugReportProtocol.TruncateChars(Name, NAMEMAX)
                    else string.sub(Name, 1, NAMEMAX)
            else
                scene = nil
            end

            t1.scene = scene
        end)
        pcall(function() -- line: 367
            -- upvalues: v16 (copy), CLIENTCAPS (copy), cut (copy), t1 (copy)

            local history = v16:GetHistory()
            local list = {}

            if type(history) == "table" then
                for index = math.max(1, #history - CLIENTCAPS.LIST_MAX + 1), #history do
                    local v17 = history[index]
                    local choice = if typeof(v17) == "Instance" then v17.Name
                        elseif type(v17) == "table" and typeof(v17.Module) == "Instance" then v17.Module.Name
                        elseif type(v17) == "string" then v17
                        else nil

                    if choice then
                        table.insert(list, cut(choice, CLIENTCAPS.NAME_MAX))
                    end
                end
            end

            t1.sceneHistory = if #list > 0 then list else nil
        end)
    end

    local Scenes = instance_1:FindFirstChild("Scenes")
    local v18 = tryRequire(Scenes and Scenes:FindFirstChild("Lobby"))

    if type(v18) == "table" then
        t1.lobbyId = cut(v18.CurrentLobbyId, CLIENTCAPS.NAME_MAX)
        t1.map = cut(v18.CurrentMap, CLIENTCAPS.NAME_MAX)
        t1.difficulty = cut(v18.CurrentDifficulty, CLIENTCAPS.NAME_MAX)
        t1.starting = if type(v18.IsStarting) == "boolean" then v18.IsStarting else nil
    end

    return t1
end

local function captureInstant() -- line: 396
    -- upvalues: UserInputService (copy), VRService (copy), LocalizationService (copy), captureOpenGuis (copy), captureLogs (copy), Workspace (copy), LocalPlayer (copy), captureLookAt (copy), Stats (copy), matches (copy), captureMatchClient (copy), captureLobbyClient (copy)

    local Success, Result = pcall(function() -- line: 397
        -- upvalues: UserInputService (copy)

        return UserInputService.PreferredInput.Name
    end)
    local dictionary = {
        device = {
            preferredInput = if Success then Result else nil,
            touch = UserInputService.TouchEnabled,
            gamepad = UserInputService.GamepadEnabled,
            keyboard = UserInputService.KeyboardEnabled,
            vr = VRService.VREnabled
        },
        locale = LocalizationService.RobloxLocaleId,
        openGuis = captureOpenGuis(),
        logs = captureLogs()
    }
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera then
        local ViewportSize = CurrentCamera.ViewportSize
        local part = CurrentCamera.CFrame
        local LookVector = part.LookVector
        local part_1 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head")
        dictionary.viewport = {
            math.round(ViewportSize.X * 1) / 1,
            math.round(ViewportSize.Y * 1) / 1
        }
        dictionary.camera = {
            position = {
                math.round(part.Position.X * 10) / 10,
                math.round(part.Position.Y * 10) / 10,
                math.round(part.Position.Z * 10) / 10
            },
            lookVector = {
                math.round(LookVector.X * 1000) / 1000,
                math.round(LookVector.Y * 1000) / 1000,
                math.round(LookVector.Z * 1000) / 1000
            },
            type = CurrentCamera.CameraType.Name,
            fieldOfView = math.round(CurrentCamera.FieldOfView * 10) / 10,
            firstPerson = if part_1 and part_1:IsA("BasePart") then (part_1.Position - part.Position).Magnitude < 1.5 else nil
        }
        local Success, Result = pcall(captureLookAt, CurrentCamera)

        if Success then
            dictionary.lookAt = Result
        end
    end

    local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass(
        "Humanoid"
    )

    if humanoid then
        dictionary.character = {
            state = humanoid:GetState().Name,
            walkSpeed = math.round(humanoid.WalkSpeed * 10) / 10,
            health = math.round(humanoid.Health * 10) / 10
        }
    end

    local Success, Result = pcall(function() -- line: 439
        -- upvalues: LocalPlayer (copy)

        return LocalPlayer:GetNetworkPing()
    end)

    if Success and type(Result) == "number" then
        dictionary.pingMs = math.round(Result * 1000 * 1) / 1
    end

    local Success, Result = pcall(function() -- line: 445
        -- upvalues: Stats (copy)

        return Stats:GetTotalMemoryUsageMb()
    end)

    if Success and type(Result) == "number" then
        dictionary.memoryMb = math.round(Result * 1) / 1
    end

    local Success, Result = pcall(function() -- line: 451
        return UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
    end)

    if Success and type(Result) == "number" then
        dictionary.graphicsQuality = Result
    end

    if matches then
        local Success, Result = pcall(captureMatchClient)
        dictionary.match = if Success then Result else nil

        return dictionary
    end

    local Success, Result = pcall(captureLobbyClient)
    dictionary.lobby = if Success then Result else nil

    return dictionary
end

local function sampleFps() -- line: 467
    -- upvalues: RunService (copy), CLIENTCAPS (copy)

    local count = 0
    local clockTime = os.clock()
    do
        local RenderSteppedConnection = RunService.RenderStepped:Connect(function() -- line: 470
            -- upvalues: count (ref)

            count += 1
        end)
        task.wait(CLIENTCAPS.FPS_SAMPLE_SECONDS)
        RenderSteppedConnection:Disconnect()
    end
    local difference = os.clock() - clockTime

    if difference <= 0 then
        return nil
    end

    return math.round(count / difference * 10) / 10
end

local function renderSummary() -- line: 486
    -- upvalues: v2 (ref), choice (ref), matches (copy), dictionary (ref)

    local v19 = v2

    if not v19 then
        return
    end

    local list = {}
    local v20 = choice

    if v20 then
        local list_1 = { v20.role }

        if v20.universe then
            table.insert(list_1, v20.universe)
        end

        if v20.isStudio then
            table.insert(list_1, "Studio")
        end

        table.insert(
            list,
            "Server v" .. tostring(v20.placeVersion) .. " (" .. table.concat(list_1, ", ") .. ")"
        )

        if v20.where then
            table.insert(list, v20.where)
        end
    else
        table.insert(list, "Server state (taken when you send)")
    end

    table.insert(list, if matches then "match, ghost and crew state" else "lobby state")
    table.insert(list, "your position, device and camera")

    if dictionary and dictionary.lookAt then
        table.insert(list, "what you are looking at")
    end

    local choice = if v20 then v20.serverLogLines else 0
    local choice_1 = if dictionary and type(dictionary.logs) == "table" then #dictionary.logs else 0
    table.insert(
        list,
        tostring(choice) .. " server + " .. tostring(choice_1) .. " client console lines"
    )
    v19.summary.Text = "Attached: " .. table.concat(list, " | ")
end

local function startCapture() -- line: 523
    -- upvalues: v7 (ref), count (ref), StatusCopy (copy), v2 (ref), dictionary (ref), captureInstant (copy), renderSummary (copy), v3 (ref), v8 (ref), ReasonCopy (copy), v4 (ref), v6 (ref), choice (ref), BugReportProtocol (copy), sampleFps (copy), setStatus (copy)

    if v7 then
        return
    end

    v7 = true
    count += 1
    local v21 = count
    setStatus(StatusCopy.Capturing)
    dictionary = captureInstant()
    renderSummary()
    local total = 2
    local v22 = false

    local function finished() -- line: 537
        -- upvalues: total (ref), v21 (copy), count (ref), v7 (ref), renderSummary (copy), v3 (ref), v8 (ref), v22 (ref), ReasonCopy (copy), StatusCopy (copy), v2 (ref), setStatus (copy)

        total -= 1

        if total > 0 or v21 ~= count then
            return
        end

        v7 = false
        renderSummary()

        if v3 and not v8 then
            setStatus(if v22 then ReasonCopy.CaptureFailed else StatusCopy.Ready)
        end
    end

    task.spawn(function() -- line: 549
        -- upvalues: v4 (ref), v6 (ref), choice (ref), BugReportProtocol (copy), v22 (ref), total (ref), v21 (copy), count (ref), v7 (ref), renderSummary (copy), v3 (ref), v8 (ref), ReasonCopy (copy), StatusCopy (copy), v2 (ref), setStatus (copy)

        local callback = v4
        local v23 = false
        local Result

        if callback then
            v23, Result = pcall(callback)
        end

        if
            v23
            and type(Result) == "table"
            and Result.ok == true
            and type(Result.token) == "string"
        then
            v6 = Result.token
            choice = if type(Result.summary) == "table" then Result.summary else nil
        elseif
            not v23
            or type(Result) ~= "table"
            or Result.reason ~= BugReportProtocol.Reason.Throttled
            or v6 == nil
        then
            v6 = nil
            choice = nil
            v22 = true
        end

        total -= 1

        if not (total > 0) then
            if v21 ~= count then
                return
            end

            v7 = false
            renderSummary()

            if v3 and not v8 then
                setStatus(if v22 then ReasonCopy.CaptureFailed else StatusCopy.Ready)
            end
        end
    end)
    task.spawn(function() -- line: 568
        -- upvalues: dictionary (ref), sampleFps (copy), total (ref), v21 (copy), count (ref), v7 (ref), renderSummary (copy), v3 (ref), v8 (ref), v22 (ref), ReasonCopy (copy), StatusCopy (copy), v2 (ref), setStatus (copy)

        local v24 = dictionary

        if v24 then
            v24.fps = sampleFps()
        end

        total -= 1

        if not (total > 0) then
            if v21 ~= count then
                return
            end

            v7 = false
            renderSummary()

            if v3 and not v8 then
                setStatus(if v22 then ReasonCopy.CaptureFailed else StatusCopy.Ready)
            end
        end
    end)
end

local onOpened
local onClosed

local function setOpen(b1: boolean) -- line: 584
    -- upvalues: onOpened (ref), onClosed (ref), v10 (ref)

    if b1 then
        onOpened()
    else
        onClosed()
    end

    local v25 = v10

    if v25 then
        pcall(function() -- line: 593
            -- upvalues: b1 (copy), v25 (copy)

            if b1 and not v25.isSelected then
                v25:select()
            elseif not b1 and v25.isSelected then
                v25:deselect()
            end
        end)
    end
end

local function toggle() -- line: 603
    -- upvalues: v3 (ref), onOpened (ref), onClosed (ref), v10 (ref), setOpen (copy)

    setOpen(not v3)
end

local function close() -- line: 607
    -- upvalues: onClosed (ref), v10 (ref)

    onClosed()
    local v26 = v10

    if v26 then
        local v27 = false
        pcall(function() -- line: 593
            -- upvalues: v27 (copy), v26 (copy)

            if v27 and not v26.isSelected then
                v26:select()
            elseif not v27 and v26.isSelected then
                v26:deselect()
            end
        end)
    end
end

local function renderKinds() -- line: 611
    -- upvalues: v2 (ref), DEFAULTKIND (ref)

    local v28 = v2

    if not v28 then
        return
    end

    for key, val in v28.kindStrokes do
        val.Enabled = key == DEFAULTKIND
    end
end

function onOpened() -- line: 621
    -- upvalues: v3 (ref), v2 (ref), v9 (ref), FreeMouse (copy), DEFAULTKIND (ref), UserInputService (copy), GuiService (copy), startCapture (copy), renderKinds (copy)

    if v3 then
        return
    end

    local v29 = v2

    if not v29 then
        return
    end

    v3 = true
    v29.gui.Enabled = true
    v29.sendButton.Modal = true
    v9 = FreeMouse:IsFree()
    FreeMouse:AddInfluence("BugReport")
    renderKinds()

    if UserInputService.GamepadEnabled then
        GuiService.SelectedObject = v29.titleBox
    end

    startCapture()
end

function onClosed() -- line: 643
    -- upvalues: v3 (ref), v2 (ref), UserInputService (copy), GuiService (copy), FreeMouse (copy), v9 (ref)

    if not v3 then
        return
    end

    v3 = false
    local v30 = v2

    if v30 then
        local focusedTextBox = UserInputService:GetFocusedTextBox()

        if focusedTextBox and focusedTextBox:IsDescendantOf(v30.gui) then
            focusedTextBox:ReleaseFocus()
        end

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(v30.gui) then
            GuiService.SelectedObject = nil
        end

        v30.sendButton.Modal = false
        v30.gui.Enabled = false
    end

    FreeMouse:RemoveInfluence("BugReport")
    v9 = nil
end

local function clearFields() -- line: 668
    -- upvalues: v2 (ref), DEFAULTKIND (ref), BugReportProtocol (copy)

    local v31 = v2

    if not v31 then
        return
    end

    v31.titleBox.Text = ""
    v31.descriptionBox.Text = ""
    v31.stepsBox.Text = ""
    DEFAULTKIND = BugReportProtocol.DEFAULT_KIND
    local v32 = v2

    if not v32 then
        return
    end

    for key, val in v32.kindStrokes do
        val.Enabled = key == DEFAULTKIND
    end
end

local function send() -- line: 680
    -- upvalues: v2 (ref), v3 (ref), v8 (ref), ReasonCopy (copy), v5 (ref), StatusCopy (copy), BugReportProtocol (copy), DEFAULTKIND (ref), dictionary (ref), captureInstant (copy), v6 (ref), choice (ref), onClosed (ref), v10 (ref), clearFields (copy), close (copy), trim (copy), setStatus (copy)

    local v33 = v2

    if not v33 or not v3 or v8 then
        return
    end

    local alternative = trim(v33.titleBox.Text)
    local alternative_1 = trim(v33.descriptionBox.Text)
    local alternative_2 = trim(v33.stepsBox.Text)

    if alternative == "" then
        setStatus(ReasonCopy.TitleMissing)

        return
    end

    if alternative_1 == "" then
        setStatus(ReasonCopy.DescriptionMissing)

        return
    end

    local fn = v5

    if not fn then
        setStatus(ReasonCopy.Unknown)

        return
    end

    v8 = true
    setStatus(StatusCopy.Sending)
    local dictionary_1 = {
        title = BugReportProtocol.TruncateChars(alternative, BugReportProtocol.TITLE_MAX),
        description = BugReportProtocol.TruncateChars(
            alternative_1,
            BugReportProtocol.DESCRIPTION_MAX
        ),
        steps = if alternative_2 ~= "" then BugReportProtocol.TruncateChars(
            alternative_2,
            BugReportProtocol.STEPS_MAX
        ) else nil,
        kind = DEFAULTKIND
    }
    local alternative = dictionary or captureInstant()
    local v34 = v6
    task.spawn(function() -- line: 713
        -- upvalues: fn (copy), v34 (copy), dictionary_1 (copy), alternative (copy), v8 (ref), ReasonCopy (copy), v2 (ref), v6 (ref), choice (ref), dictionary (ref), DEFAULTKIND (ref), BugReportProtocol (copy), StatusCopy (copy), v3 (ref), onClosed (ref), v10 (ref), clearFields (copy), close (copy), setStatus (copy)

        local Success, Result = pcall(function() -- line: 714
            -- upvalues: fn (copy), v34 (copy), dictionary_1 (copy), alternative (copy)

            return fn(v34, dictionary_1, alternative)
        end)
        v8 = false

        if not Success or type(Result) ~= "table" then
            setStatus(ReasonCopy.Unknown)
        elseif Result.ok == true then
            v6 = nil
            choice = nil
            dictionary = nil
            clearFields()
            setStatus(StatusCopy.Sent)
            task.delay(1.2, function() -- line: 728
                -- upvalues: v3 (ref), v8 (ref), onClosed (ref), v10 (ref), close (copy)

                if v3 and not v8 then
                    close()
                end
            end)
        else
            setStatus(
                ReasonCopy[if type(Result.reason) == "string" then Result.reason else BugReportProtocol.Reason.Unknown] or ReasonCopy.Unknown
            )
        end
    end)
end

local function capText(u5: userdata, n4: number) -- line: 744
    -- upvalues: BugReportProtocol (copy)

    u5:GetPropertyChangedSignal("Text"):Connect(function() -- line: 745
        -- upvalues: u5 (copy), n4 (copy), BugReportProtocol (copy)

        local Text = u5.Text
        local characterCount = utf8.len(Text)

        if characterCount and characterCount > n4 then
            u5.Text = BugReportProtocol.TruncateChars(Text, n4)
        end
    end)
end

local function wireHover(u6: userdata) -- line: 756
    local IdleColor = u6:GetAttribute("IdleColor")
    local HoverColor = u6:GetAttribute("HoverColor")

    if typeof(IdleColor) ~= "Color3" or typeof(HoverColor) ~= "Color3" then
        return
    end

    u6.MouseEnter:Connect(function() -- line: 762
        -- upvalues: u6 (copy), HoverColor (copy)

        u6.BackgroundColor3 = HoverColor
    end)
    u6.MouseLeave:Connect(function() -- line: 765
        -- upvalues: u6 (copy), IdleColor (copy)

        u6.BackgroundColor3 = IdleColor
    end)
    u6.SelectionGained:Connect(function() -- line: 768
        -- upvalues: u6 (copy), HoverColor (copy)

        u6.BackgroundColor3 = HoverColor
    end)
    u6.SelectionLost:Connect(function() -- line: 771
        -- upvalues: u6 (copy), IdleColor (copy)

        u6.BackgroundColor3 = IdleColor
    end)
end

local function resolveView(gui: userdata) -- line: 776
    -- upvalues: BugReportProtocol (copy), findChild (copy)

    local v35 = findChild(gui, "Root", "Frame")
    local conditional = v35 and findChild(v35, "Panel", "Frame")
    local conditional_1 = conditional and findChild(conditional, "Body", "ScrollingFrame")
    local conditional_2 = conditional and findChild(conditional, "Header", "Frame")

    if not conditional_1 then
        warn("[BugReport] panel anatomy missing (Root.Panel.Body); run gen_bug_report_panel.lua")

        return nil
    end

    local v36 = findChild(conditional_1, "Kinds", "Frame")
    local v37 = findChild(conditional_1, "Actions", "Frame")
    local dictionary = {
        gui = gui,
        titleBox = findChild(conditional_1, "TitleBox", "TextBox"),
        descriptionBox = findChild(conditional_1, "DescriptionBox", "TextBox"),
        stepsBox = findChild(conditional_1, "StepsBox", "TextBox"),
        summary = findChild(conditional_1, "Summary", "TextLabel"),
        status = findChild(conditional_1, "Status", "TextLabel"),
        sendButton = v37 and findChild(v37, "SendButton", "GuiButton"),
        cancelButton = v37 and findChild(v37, "CancelButton", "GuiButton"),
        closeButton = conditional_2 and findChild(conditional_2, "CloseButton", "GuiButton"),
        kindButtons = {},
        kindStrokes = {}
    }

    if
        not dictionary.titleBox
        or not dictionary.descriptionBox
        or not dictionary.stepsBox
        or not dictionary.summary
        or not dictionary.status
        or not dictionary.sendButton
        or not dictionary.cancelButton
        or not v36
    then
        warn("[BugReport] panel anatomy incomplete; panel inert")

        return nil
    end

    for key, val in BugReportProtocol.KIND_BUTTONS do
        local v38 = findChild(v36, key, "GuiButton")
        local conditional = v38 and findChild(v38, "SelectedStroke", "UIStroke")

        if not v38 or not conditional then
            warn("[BugReport] kind button anatomy missing:", key)

            return nil
        end

        dictionary.kindButtons[val] = v38
        dictionary.kindStrokes[val] = conditional
    end

    return dictionary
end

local function wireGui(u7: userdata) -- line: 818
    -- upvalues: v2 (ref), resolveView (copy), wireHover (copy), DEFAULTKIND (ref), send (copy), close (copy), BugReportProtocol (copy), capText (copy)

    if v2 then
        return
    end

    do
        local v39 = resolveView(u7)

        if not v39 then
            return
        end

        v2 = v39
        u7.Enabled = false
        v39.summary.Text = ""
        v39.status.Text = ""

        for key, val in v39.kindButtons do
            wireHover(val)
            val.Activated:Connect(function() -- line: 833
                -- upvalues: DEFAULTKIND (ref), key (copy), v2 (ref)

                DEFAULTKIND = key
                local v40 = v2

                if not v40 then
                    return
                end

                for key, val in v40.kindStrokes do
                    val.Enabled = key == DEFAULTKIND
                end
            end)
        end

        wireHover(v39.sendButton)
        wireHover(v39.cancelButton)
        v39.sendButton.Activated:Connect(send)
        v39.cancelButton.Activated:Connect(close)

        if v39.closeButton then
            wireHover(v39.closeButton)
            v39.closeButton.Activated:Connect(close)
        end

        capText(v39.titleBox, BugReportProtocol.TITLE_MAX)
        capText(v39.descriptionBox, BugReportProtocol.DESCRIPTION_MAX)
        capText(v39.stepsBox, BugReportProtocol.STEPS_MAX)
    end
    local v41 = v2

    if not v41 then
        return
    end

    for key, val in v41.kindStrokes do
        val.Enabled = key == DEFAULTKIND
    end
end

local function onToggleKey(_: string, arg2, _: userdata) -- line: 857
    -- upvalues: v2 (ref), UserInputService (copy), array (copy), v3 (ref), onOpened (ref), onClosed (ref), v10 (ref), toggle (copy)

    if arg2 ~= Enum.UserInputState.Begin or not v2 or UserInputService:GetFocusedTextBox() then
        return Enum.ContextActionResult.Pass
    end

    for _, val in array do
        if UserInputService:IsKeyDown(val) then
            return Enum.ContextActionResult.Pass
        end
    end

    toggle()

    return Enum.ContextActionResult.Sink
end

local function createLobbyIcon() -- line: 874
    -- upvalues: ReplicatedStorage (copy), BugReportProtocol (copy), v3 (ref), onOpened (ref), onClosed (ref), v10 (ref), tryRequire (copy)

    local ReplicatedModules = ReplicatedStorage:FindFirstChild("ReplicatedModules")
    local v42 = tryRequire(ReplicatedModules and ReplicatedModules:FindFirstChild("Icon"))

    if not v42 then
        return
    end

    local v43 = v42.new()
    v43:setLabel("Bug")
    v43:setCaption(
        BugReportProtocol.BUTTON_CAPTION .. " (" .. BugReportProtocol.TOGGLE_KEY_LABEL .. ")"
    )
    v43:align("Left")
    v43:setOrder(0)
    v43.selected:Connect(function() -- line: 887
        -- upvalues: v3 (ref), onOpened (ref)

        if not v3 then
            onOpened()
        end
    end)
    v43.deselected:Connect(function() -- line: 892
        -- upvalues: v3 (ref), onClosed (ref)

        if v3 then
            onClosed()
        end
    end)
    v10 = v43
end

local function addGameTopbarButton(instance: userdata) -- line: 909
    -- upvalues: toggle (copy), tryRequire (copy)

    local TopbarHandler = instance:WaitForChild("TopbarHandler", 10)
    local fn = tryRequire(TopbarHandler and TopbarHandler:WaitForChild("CreateButton", 10))
    local Topbar = instance:WaitForChild("Topbar", 10)

    if type(fn) ~= "function" or not Topbar or Topbar:FindFirstChild("BugReport") then
        return
    end

    fn("BugReport", "bug", toggle)
    local BugReport = Topbar:FindFirstChild("BugReport")

    if BugReport and BugReport:IsA("GuiObject") then
        BugReport.LayoutOrder = 100
    end
end

local function createGameTopbarButton() -- line: 923
    -- upvalues: LocalPlayer (copy), addGameTopbarButton (copy), playerGui (copy)

    local instance = playerGui()

    if not instance then
        return
    end

    instance.ChildAdded:Connect(function(child: Instance) -- line: 928
        -- upvalues: addGameTopbarButton (copy)

        if child.Name == "Topbar" and child:IsA("ScreenGui") then
            task.spawn(addGameTopbarButton, child)
        end
    end)
    local Topbar = instance:FindFirstChild("Topbar")

    if Topbar and Topbar:IsA("ScreenGui") then
        task.spawn(addGameTopbarButton, Topbar)
    end
end

local function resolveGatewayCalls() -- line: 941
    -- upvalues: LocalPlayer (copy), BugReportProtocol (copy), v4 (ref), v5 (ref), playerGui (copy), tryRequire (copy)

    local instance = playerGui()
    local instance_1 = instance and instance:WaitForChild("MenuClient", 60)
    local instance = instance_1 and instance_1:WaitForChild("MenuClientInitialize", 60)
    local instance_1 = instance and instance:WaitForChild("Dependencies", 60)
    local v44 = tryRequire(instance_1 and instance_1:WaitForChild("ClientGateway", 60))

    if type(v44) ~= "table" then
        warn("[BugReport] ClientGateway not found; reporter cannot reach the server")

        return false
    end

    local GATEWAYCHANNELS = BugReportProtocol.GATEWAY_CHANNELS

    v4 = function(...) -- line: 952
        -- upvalues: v44 (copy), GATEWAYCHANNELS (copy)

        return v44:Invoke(GATEWAYCHANNELS.RequestBugCapture, ...)
    end

    v5 = function(...) -- line: 955
        -- upvalues: v44 (copy), GATEWAYCHANNELS (copy)

        return v44:Invoke(GATEWAYCHANNELS.SubmitBugReport, ...)
    end

    return true
end

local function resolveCalls() -- line: 961
    -- upvalues: matches (copy), resolveGatewayCalls (copy), ReplicatedStorage (copy), BugReportProtocol (copy), v4 (ref), v5 (ref)

    if not matches then
        resolveGatewayCalls()

        return
    end

    local instance = ReplicatedStorage:WaitForChild(BugReportProtocol.REMOTES_PARENT_NAME, 60)
    local instance_1 = instance and instance:WaitForChild(BugReportProtocol.REMOTES_FOLDER_NAME, 60)

    if not instance_1 then
        warn("[BugReport] remotes folder never appeared")

        return
    end

    local remoteFunction = instance_1:WaitForChild(BugReportProtocol.REMOTES.RequestBugCapture, 60)
    local remoteFunction_1 = instance_1:WaitForChild(BugReportProtocol.REMOTES.SubmitBugReport, 60)

    if remoteFunction and remoteFunction:IsA("RemoteFunction") then
        v4 = function(...) -- line: 975
            -- upvalues: remoteFunction (copy)

            return remoteFunction:InvokeServer(...)
        end
    end

    if remoteFunction_1 and remoteFunction_1:IsA("RemoteFunction") then
        v5 = function(...) -- line: 980
            -- upvalues: remoteFunction_1 (copy)

            return remoteFunction_1:InvokeServer(...)
        end
    end
end

local function watchForGui() -- line: 986
    -- upvalues: LocalPlayer (copy), BugReportProtocol (copy), wireGui (copy), playerGui (copy)

    local instance = playerGui()

    if not instance then
        return
    end

    local instance_1 = instance:FindFirstChild(BugReportProtocol.GUI_NAME) or instance:WaitForChild(
        BugReportProtocol.GUI_NAME,
        30
    )

    if instance_1 and instance_1:IsA("ScreenGui") then
        wireGui(instance_1)
    else
        warn(
            "[BugReport] PlayerGui." .. BugReportProtocol.GUI_NAME .. " never arrived; panel inert"
        )
    end
end

local function activate() -- line: 999
    -- upvalues: v1 (ref), resolveCalls (copy), watchForGui (copy), v2 (ref), ContextActionService (copy), onToggleKey (copy), BugReportProtocol (copy), matches (copy), createGameTopbarButton (copy), createLobbyIcon (copy)

    if v1 then
        return
    end

    v1 = true
    task.spawn(resolveCalls)
    watchForGui()

    if not v2 then
        return
    end

    ContextActionService:BindAction(
        "BugReportToggle",
        onToggleKey,
        false,
        BugReportProtocol.TOGGLE_KEY
    )
    local callback = if matches then createGameTopbarButton else createLobbyIcon
    local Success
    Success, callback = pcall(callback)

    if not Success then
        warn("[BugReport] topbar entry failed:", callback)
    end
end

local function checkEligible() -- line: 1016
    -- upvalues: LocalPlayer (copy), BugReportProtocol (copy), activate (copy)

    if LocalPlayer:GetAttribute(BugReportProtocol.ELIGIBLE_ATTRIBUTE) == true then
        task.spawn(activate)
    end
end

LocalPlayer:GetAttributeChangedSignal(BugReportProtocol.ELIGIBLE_ATTRIBUTE):Connect(checkEligible)
checkEligible()
