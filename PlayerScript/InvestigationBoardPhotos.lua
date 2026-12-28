-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local PhotoCameraService = require(ReplicatedStorage:WaitForChild("PhotoCameraService"))
local count = 0
ReplicatedStorage = {}
local v1
local v2
local v3
local v4 = false
local v5 = false
local list = {}
local fn
local fn_1

local function waitForNamed(instance: userdata, s1: string, n1: number) -- line: 23
    local firstChild = instance:FindFirstChild(s1)

    if firstChild then
        return firstChild
    end

    return instance:WaitForChild(s1, n1)
end

local function waitForNamedAny(instance: userdata, t1: {[any]: any}, n2: number) -- line: 31
    local sum = os.clock() + n2

    while sum > os.clock() do
        for _, val in t1 do
            local firstChild = instance:FindFirstChild(val)

            if firstChild then
                return firstChild
            end
        end

        task.wait(0.1)
    end

    return nil
end

local function waitForRenderPhotoContent() -- line: 45
    -- upvalues: v3 (ref), v4 (ref), PlayerGui (copy), waitForNamedAny (copy), waitForNamed (copy)

    if v3 then
        return v3
    end

    if v4 then
        while v4 and not v3 do
            task.wait()
        end

        return v3
    end

    v4 = true
    local instance = PlayerGui:FindFirstChild("Journal") or PlayerGui:WaitForChild("Journal", 60)
    local instance_1 = if instance then instance:FindFirstChild("RenderPhotoContent", true) else nil

    if (not instance_1 or not instance_1:IsA("ModuleScript")) and instance then
        local v6 = waitForNamed(instance, "Background", 30)
        local conditional = v6 and waitForNamed(v6, "MainContent", 15)
        local conditional_1 = conditional and waitForNamed(conditional, "Main", 15)
        local conditional = conditional_1 and waitForNamed(conditional_1, "Others", 15)
        local conditional_1 = conditional and waitForNamed(conditional, "Contents", 15)
        local conditional = conditional_1 and waitForNamed(conditional_1, "Frames", 15)
        local conditional_1 = conditional and waitForNamedAny(
            conditional,
            { "Footage", "Media" },
            15
        )
        local conditional = conditional_1 and waitForNamed(conditional_1, "PhotoFramesHandler", 15)
        local instance = conditional and waitForNamed(conditional, "RenderPhotoContent", 15)

        if instance and instance:IsA("ModuleScript") then
            instance_1 = instance
        end
    end

    if (not instance_1 or not instance_1:IsA("ModuleScript")) and instance then
        local sum = os.clock() + 30
        local DescendantAddedConnection = instance.DescendantAdded:Connect(
            function(descendant: Instance) -- line: 78
                -- upvalues: instance_1 (ref)

                if descendant.Name == "RenderPhotoContent" and descendant:IsA("ModuleScript") then
                    instance_1 = descendant
                end
            end
        )

        while sum > os.clock() and (not instance_1 or not instance_1:IsA("ModuleScript")) do
            local RenderPhotoContent = instance:FindFirstChild("RenderPhotoContent", true)

            if RenderPhotoContent and RenderPhotoContent:IsA("ModuleScript") then
                instance_1 = RenderPhotoContent
                break
            end

            task.wait(0.1)
        end

        DescendantAddedConnection:Disconnect()
    end

    if instance_1 and instance_1:IsA("ModuleScript") then
        local Success, Result = pcall(require, instance_1)

        if Success and typeof(Result) == "function" then
            v3 = Result
        end
    end

    v4 = false

    return v3
end

local function getVan() -- line: 108
    local Map = workspace:FindFirstChild("Map")

    return Map and Map:FindFirstChild("Van") or workspace:FindFirstChild("Van")
end

local function getWhiteboard() -- line: 113
    -- upvalues: getVan (copy)

    local instance = getVan()
    local instance_1 = instance and instance:FindFirstChild("CoreElements")
    local instance = instance_1 and instance_1:FindFirstChild("Whiteboard")

    if instance and instance:IsA("BasePart") then
        return instance
    end

    return nil
end

local function findWorldBoard(instance: userdata) -- line: 123
    local InvestigationBoard = instance:FindFirstChild("InvestigationBoard", true)

    if InvestigationBoard and InvestigationBoard:IsA("SurfaceGui") then
        return InvestigationBoard
    end

    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("SurfaceGui") and descendant:FindFirstChild("PhotoAlbum", true) then
            return descendant
        end
    end

    return instance:FindFirstChildWhichIsA("SurfaceGui")
end

local function waitForWorldBoard() -- line: 138
    -- upvalues: findWorldBoard (copy), getWhiteboard (copy)

    local sum = os.clock() + 60

    while sum > os.clock() do
        local v7 = getWhiteboard()

        if v7 then
            local v8 = findWorldBoard(v7)

            if v8 then
                return v7, v8
            end
        end

        task.wait(0.2)
    end

    return nil, nil
end

local function stripScripts(instance: userdata) -- line: 153
    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") then
            descendant:Destroy()
        end
    end
end

local function hideChrome(instance: userdata) -- line: 161
    local function hide(instance: userdata) -- line: 162
        if instance:IsA("ViewportFrame") then
            return
        end

        if instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox") then
            instance.TextTransparency = 1
            instance.BackgroundTransparency = 1
            instance.TextStrokeTransparency = 1
        elseif instance:IsA("ImageLabel") or instance:IsA("ImageButton") then
            instance.ImageTransparency = 1
            instance.BackgroundTransparency = 1
        elseif instance:IsA("GuiObject") then
            instance.BackgroundTransparency = 1
            instance.BorderSizePixel = 0
        end
    end

    hide(instance)

    for _, descendant in instance:GetDescendants() do
        hide(descendant)
    end
end

local function keepPhotoAlbumOnly(instance: userdata) -- line: 185
    local Frame = instance:FindFirstChild("Frame")
    local instance = Frame and Frame:FindFirstChild("Left")

    if instance then
        instance:Destroy()
    end

    local instance = Frame and Frame:FindFirstChild("Right")

    if not instance then
        return
    end

    for _, child in instance:GetChildren() do
        if child.Name ~= "PhotoAlbum" then
            child:Destroy()
        end
    end
end

local function copySurfaceGui(instance: userdata, Adornee: userdata) -- line: 204
    -- upvalues: stripScripts (copy), keepPhotoAlbumOnly (copy), hideChrome (copy), PlayerGui (copy)

    local v9 = instance:Clone()
    stripScripts(v9)
    v9.Name = "InvestigationBoardPhotos"
    v9.Adornee = Adornee
    v9.Enabled = true
    v9.Active = false
    v9.ResetOnSpawn = false
    v9.ZOffset = instance.ZOffset + 1
    keepPhotoAlbumOnly(v9)
    hideChrome(v9)
    v9.Parent = PlayerGui

    return v9
end

local function ensureOverlay() -- line: 219
    -- upvalues: v1 (ref), v5 (ref), PlayerGui (copy), waitForWorldBoard (copy), v2 (ref), stripScripts (copy), keepPhotoAlbumOnly (copy), hideChrome (copy), fn (ref), fn_1 (ref), copySurfaceGui (copy)

    if v1 and v1.Parent then
        return v1
    end

    if v5 then
        while v5 and (not v1 or not v1.Parent) do
            task.wait()
        end

        return v1
    end

    v5 = true
    local InvestigationBoardPhotos = PlayerGui:FindFirstChild("InvestigationBoardPhotos")

    if InvestigationBoardPhotos and InvestigationBoardPhotos:IsA("SurfaceGui") then
        v1 = InvestigationBoardPhotos
        v5 = false

        return v1
    end

    local v10, v11 = waitForWorldBoard()

    if v10 and v11 then
        v2 = v11

        if v11:IsDescendantOf(PlayerGui) then
            v1 = v11
        else
            v1 = copySurfaceGui(v11, v10)
            local v12 = fn(v11)
            local conditional = v1 and fn(v1)

            if v12 and conditional then
                local lookup = fn_1(v12)

                for key, val in (fn_1(conditional)) do
                    local v13 = lookup[key]
                    val:SetAttribute("SlotIndex", v13 and v13:GetAttribute("SlotIndex") or key)
                    val:SetAttribute("BoardFilled", false)
                    val:SetAttribute("PhotoId", nil)
                    val:SetAttribute("PhotoSubject", nil)
                end
            end
        end
    end

    v5 = false

    return v1
end

fn = function(instance: userdata) -- line: 265
    local Frame = instance:FindFirstChild("Frame")
    local instance_1 = Frame and Frame:FindFirstChild("Right")
    local instance_2 = instance_1 and instance_1:FindFirstChild("PhotoAlbum")

    if instance_2 and instance_2:IsA("GuiObject") then
        return instance_2
    end

    return instance:FindFirstChild("PhotoAlbum", true)
end

fn_1 = function(instance: userdata) -- line: 275
    local list = {}

    for _, child in instance:GetChildren() do
        if child.Name == "PhotoFrameTemplate" and child:IsA("GuiObject") then
            table.insert(list, child)
        end
    end

    table.sort(list, function(arg1, arg2) -- line: 283
        local SlotIndex = arg1:GetAttribute("SlotIndex")
        local SlotIndex_1 = arg2:GetAttribute("SlotIndex")

        if
            typeof(SlotIndex) == "number"
            and typeof(SlotIndex_1) == "number"
            and SlotIndex ~= SlotIndex_1
        then
            return SlotIndex < SlotIndex_1
        end

        return if arg1.LayoutOrder ~= arg2.LayoutOrder then arg1.LayoutOrder < arg2.LayoutOrder
            elseif arg1.AbsolutePosition.Y ~= arg2.AbsolutePosition.Y then arg1.AbsolutePosition.Y < arg2.AbsolutePosition.Y
            else arg1.AbsolutePosition.X < arg2.AbsolutePosition.X
    end)

    return list
end

local function getTemplateBySlot(u1: userdata, n3: number) -- line: 301
    -- upvalues: fn (ref), fn_1 (ref)

    local v14 = fn(u1)

    if not v14 then
        return nil
    end

    for _, val in fn_1(v14) do
        if val:GetAttribute("SlotIndex") == n3 then
            return val
        end
    end

    return fn_1(v14)[n3]
end

local function findWorldSlot(n4: number) -- line: 316
    -- upvalues: v2 (ref), findWorldBoard (copy), fn (ref), fn_1 (ref), getWhiteboard (copy)

    local v15 = v2

    if not v15 then
        local v16 = getWhiteboard()
        v15 = v16 and findWorldBoard(v16)
        v2 = v15
    end

    if not v15 then
        return nil, nil
    end

    local v17 = fn(v15)

    if not v17 then
        return nil, nil
    end

    for _, val in fn_1(v17) do
        if val:GetAttribute("PhotoId") == n4 then
            return val:GetAttribute("SlotIndex"), val
        end
    end

    return nil, nil
end

local function waitForWorldSlot(n5: number) -- line: 340
    -- upvalues: findWorldSlot (copy)

    local sum = os.clock() + 8

    while sum > os.clock() do
        local v18, v19 = findWorldSlot(n5)

        if v18 then
            return v18, v19
        end

        task.wait(0.05)
    end

    return findWorldSlot(n5)
end

local function createPhotoViewport(instance: userdata) -- line: 352
    do
        local PhotoViewport = instance:FindFirstChild("PhotoViewport")

        if PhotoViewport and PhotoViewport:IsA("ViewportFrame") then
            if not PhotoViewport:FindFirstChild("ViewportContent") then
                local ViewportContent_Folder = Instance.new("Folder")
                ViewportContent_Folder.Name = "ViewportContent"
                ViewportContent_Folder.Parent = PhotoViewport
            end

            PhotoViewport.ImageTransparency = 0
            PhotoViewport.Visible = true

            return PhotoViewport
        end
    end
    local PhotoViewport_ViewportFrame = Instance.new("ViewportFrame")
    PhotoViewport_ViewportFrame.Name = "PhotoViewport"
    PhotoViewport_ViewportFrame.BackgroundColor3 = Color3.fromRGB(42, 40, 38)
    PhotoViewport_ViewportFrame.BackgroundTransparency = 0
    PhotoViewport_ViewportFrame.BorderSizePixel = 0
    PhotoViewport_ViewportFrame.Size = UDim2.fromScale(1, 1)
    PhotoViewport_ViewportFrame.Position = UDim2.fromScale(0, 0)
    PhotoViewport_ViewportFrame.LightColor = Color3.fromRGB(255, 255, 255)
    PhotoViewport_ViewportFrame.Ambient = Color3.fromRGB(186, 186, 186)
    PhotoViewport_ViewportFrame.ImageTransparency = 0
    PhotoViewport_ViewportFrame.ZIndex = instance.ZIndex + 1
    PhotoViewport_ViewportFrame.Visible = true
    local ViewportContent_Folder = Instance.new("Folder")
    ViewportContent_Folder.Name = "ViewportContent"
    ViewportContent_Folder.Parent = PhotoViewport_ViewportFrame
    PhotoViewport_ViewportFrame.Parent = instance

    return PhotoViewport_ViewportFrame
end

local function renderQueuedPhoto(n6: number?, u2: CFrame, t2: {[any]: any}, s2: string) -- line: 386
    -- upvalues: count (ref), ReplicatedStorage (copy), ensureOverlay (copy), waitForRenderPhotoContent (copy), waitForWorldSlot (copy), getTemplateBySlot (copy), createPhotoViewport (copy)

    if
        count >= 10
        or typeof(s2) ~= "string"
        or s2 == ""
        or typeof(n6) == "number" and ReplicatedStorage[n6]
    then
        return
    end

    local v20 = ensureOverlay()

    if not v20 then
        warn(
            "[InvestigationBoard] Photo overlay could not find the investigation board SurfaceGui."
        )

        return
    end

    local fn = waitForRenderPhotoContent()

    if not fn then
        warn("[InvestigationBoard] RenderPhotoContent was not ready when a photo needed it.")

        return
    end

    if typeof(n6) ~= "number" or ReplicatedStorage[n6] then
        return
    end

    local v21, _ = waitForWorldSlot(n6)

    if not v21 then
        warn(`[InvestigationBoard] No board slot assigned for photo {n6} ({s2}).`)

        return
    end

    local instance = getTemplateBySlot(v20, v21)

    if not instance then
        return
    end

    if
        instance:GetAttribute("PhotoId") == n6
        and instance:FindFirstChild("PhotoViewport", true)
    then
        ReplicatedStorage[n6] = true

        return
    end

    ReplicatedStorage[n6] = true
    count += 1
    instance:SetAttribute("PhotoId", n6)
    instance:SetAttribute("PhotoSubject", s2)
    instance:SetAttribute("BoardFilled", true)
    local Image = instance:FindFirstChild("Image")

    if not Image or not Image:IsA("GuiObject") then
        return
    end

    Image.Visible = true
    fn(n6, u2, t2, s2, (createPhotoViewport(Image)))
end

local v22 = false

local function flushPendingPhotos() -- line: 449
    -- upvalues: v22 (ref), list (copy), renderQueuedPhoto (copy), flushPendingPhotos (copy)

    if v22 then
        return
    end

    v22 = true

    while #list > 0 do
        local removedValue = table.remove(list, 1)
        renderQueuedPhoto(
            removedValue.photoId,
            removedValue.photoAngle,
            removedValue.photoContent,
            removedValue.photoSubject
        )
    end

    v22 = false

    if #list > 0 then
        flushPendingPhotos()
    end
end

local function addPhoto(
    photoId: number?,
    photoAngle: CFrame,
    photoContent: {[any]: any},
    photoSubject: string
) -- line: 464
    -- upvalues: list (copy), flushPendingPhotos (copy)

    if typeof(photoSubject) ~= "string" or photoSubject == "" then
        return
    end

    table.insert(
        list,
        {
            photoId = photoId,
            photoAngle = photoAngle,
            photoContent = photoContent,
            photoSubject = photoSubject
        }
    )
    task.spawn(flushPendingPhotos)
end

PhotoCameraService.OnPhotoTaken():Connect(function(_, arg3, arg4, arg5, arg6) -- line: 478
    -- upvalues: addPhoto (copy)

    addPhoto(arg3, arg4, arg5, arg6)
end)
PhotoCameraService.ProvideNewPhoto.OnClientEvent:Connect(
    function(_, arg7, arg8, arg9, arg10) -- line: 482
        -- upvalues: addPhoto (copy)

        addPhoto(arg7, arg8, arg9, arg10)
    end
)
PhotoCameraService.ProvideLatePhotos.OnClientEvent:Connect(function(arguments) -- line: 486
    -- upvalues: addPhoto (copy)

    if typeof(arguments) ~= "table" then
        return
    end

    for key, val in arguments do
        if typeof(val) == "table" then
            addPhoto(key, val.PhotoAngle, val.PhotoContent, val.PhotoSubject)
        end
    end
end)
