-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local PlacementHint = require(script.Parent.PlacementHint)
local color = Color3.fromRGB(70, 255, 110)
local color_1 = Color3.fromRGB(255, 70, 70)
local instance = {}
instance.__index = instance
local instance_1

local function matches(u1: userdata, t1: {[any]: any}?) -- line: 60
    if not t1 then
        return false
    end

    for _, val in t1 do
        if u1.KeyCode == val or u1.UserInputType == val then
            return true
        end
    end

    return false
end

local function isGamepad(arg1) -- line: 70
    return arg1.Name:find("Gamepad") ~= nil
end

local function adornment(s1: string, Parent: userdata, t2: {[any]: any}) -- line: 74
    local lookup = Instance.new(s1)
    lookup.Adornee = workspace.Terrain
    lookup.AlwaysOnTop = false
    lookup.ZIndex = 1

    for key, val in t2 do
        lookup[key] = val
    end

    lookup.Parent = Parent

    return lookup
end

function instance.new(self: {[any]: any}) -- line: 86
    -- upvalues: instance_1 (ref), instance (copy), Players (copy), PlacementHint (copy), UserInputService (copy), RunService (copy), adornment (copy), matches (copy), isGamepad (copy)

    if instance_1 then
        instance_1:Destroy()
    end

    local t3 = setmetatable({}, instance)
    instance_1 = t3
    t3._config = self
    t3._rotation = 0
    t3._rotateDir = 0
    t3._valid = nil
    t3._canPlace = false
    t3._connections = {}
    t3._lastFilterRefresh = 0
    t3._player = Players.LocalPlayer
    local PlacementPreview_Model = Instance.new("Model")
    PlacementPreview_Model.Name = "PlacementPreview"
    local alternative = self.PrimaryName or "Handle"
    do
        local Parts = self.Parts

        if not Parts then
            Parts = {}

            for _, child in self.Tool:GetChildren() do
                if child:IsA("BasePart") then
                    table.insert(Parts, child)
                end
            end
        end

        t3._parts = {}

        for _, val in Parts do
            local part = val:Clone()

            for _, child in part:GetChildren() do
                child:Destroy()
            end

            part.Anchored = true
            part.CanCollide = false
            part.CanQuery = false
            part.CanTouch = false
            part.CastShadow = false
            part.Material = Enum.Material.Neon
            part.Transparency = 0.82
            local v1 = part
            pcall(function() -- line: 129
                -- upvalues: v1 (copy)

                v1.TextureID = ""
            end)
            part.Parent = PlacementPreview_Model
            table.insert(t3._parts, part)

            if val.Name == alternative and not PlacementPreview_Model.PrimaryPart then
                part.PivotOffset = CFrame.identity
                PlacementPreview_Model.PrimaryPart = part
            end
        end

        if not PlacementPreview_Model.PrimaryPart and t3._parts[1] then
            PlacementPreview_Model.PrimaryPart = t3._parts[1]
        end
    end
    local Highlight = Instance.new("Highlight")
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    Highlight.FillTransparency = 0.8
    Highlight.OutlineTransparency = 0.1
    Highlight.Adornee = PlacementPreview_Model
    Highlight.Parent = PlacementPreview_Model
    t3._highlight = Highlight

    if self.RangeRadius and self.RangeRadius > 0 then
        local RangeRadius = self.RangeRadius
        t3._rangeEdge = adornment(
            "CylinderHandleAdornment",
            PlacementPreview_Model,
            {
                Radius = RangeRadius,
                InnerRadius = math.max(RangeRadius - 0.35, 0),
                Height = 0.04,
                Transparency = 0.3
            }
        )
        t3._rangeFill = adornment(
            "CylinderHandleAdornment",
            PlacementPreview_Model,
            { Radius = RangeRadius, InnerRadius = 0, Height = 0.02, Transparency = 0.93 }
        )
    end

    PlacementPreview_Model.Parent = workspace
    t3._model = PlacementPreview_Model

    if self.Hints then
        t3._hint = PlacementHint.new(self.Hints)
    end

    t3._params = RaycastParams.new()
    t3._params.FilterType = Enum.RaycastFilterType.Exclude
    t3._params.IgnoreWater = true

    if self.CollisionGroup then
        t3._params.CollisionGroup = self.CollisionGroup
    end

    t3:_refreshFilter()
    local PlayerGui = t3._player:FindFirstChildOfClass("PlayerGui")
    t3._cameraGui = PlayerGui and PlayerGui:FindFirstChild("VideoCamera")
    table.insert(
        t3._connections,
        UserInputService.InputBegan:Connect(
            function(input: InputObject, gameProcessedEvent: boolean) -- line: 180
                -- upvalues: self (copy), t3 (copy), matches (copy), isGamepad (copy)

                if gameProcessedEvent and not isGamepad(input.UserInputType) then
                    return
                end

                if matches(input, self.PlaceKeys) then
                    t3:TryPlace()
                elseif matches(input, self.RotateKeys) then
                    t3._rotateDir = 1
                end
            end
        )
    )
    table.insert(
        t3._connections,
        UserInputService.InputEnded:Connect(function(input: InputObject) -- line: 189
            -- upvalues: self (copy), t3 (copy), matches (copy)

            if matches(input, self.RotateKeys) then
                t3._rotateDir = 0
            end
        end)
    )
    table.insert(
        t3._connections,
        UserInputService.TouchTapInWorld:Connect(
            function(position: Vector2, processedByUI: boolean) -- line: 194
                -- upvalues: t3 (copy), self (copy)

                if processedByUI then
                    return
                end

                local CurrentCamera = workspace.CurrentCamera

                if not CurrentCamera then
                    return
                end

                t3._tapRay = CurrentCamera:ScreenPointToRay(position.X, position.Y)
                t3:_step(0)

                if self.TouchTapPlaces then
                    t3:TryPlace()
                end
            end
        )
    )
    RunService:BindToRenderStep(
        "PlacementPreview",
        Enum.RenderPriority.Camera.Value + 1,
        function(arg2) -- line: 205
            -- upvalues: t3 (copy)

            t3:_step(arg2)
        end
    )
    t3:_setValid(true)

    return t3
end

function instance._refreshFilter(self) -- line: 212
    local list = { self._config.Tool, self._model }
    local Character = self._player.Character

    if Character then
        table.insert(list, Character)
    end

    local Map = workspace:FindFirstChild("Map")

    if Map then
        for _, val in { "Zones", "Doors", "Items", "Orbs" } do
            if val ~= "Items" or not self._config.IncludeItems then
                local firstChild = Map:FindFirstChild(val)

                if firstChild then
                    table.insert(list, firstChild)
                end
            end
        end
    end

    if self._config.ExtraFilter then
        for _, val in self._config.ExtraFilter() do
            table.insert(list, val)
        end
    end

    for _, val in { "GhostNode", "SLS_GHOST" } do
        local firstChild = workspace:FindFirstChild(val)

        if firstChild then
            table.insert(list, firstChild)
        end
    end

    self._params.FilterDescendantsInstances = list
    self._lastFilterRefresh = os.clock()
end

function instance._aimRay(self) -- line: 238
    -- upvalues: UserInputService (copy), isGamepad (copy)

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    do
        local lastInputType = UserInputService:GetLastInputType()

        if lastInputType == Enum.UserInputType.Touch then
            if self._tapRay then
                return self._tapRay
            end
        elseif not isGamepad(lastInputType) then
            return self._player:GetMouse().UnitRay
        end
    end
    local ViewportSize = CurrentCamera.ViewportSize

    return CurrentCamera:ViewportPointToRay(ViewportSize.X / 2, ViewportSize.Y / 2)
end

function instance._setValid(self: {[any]: any}, _valid: boolean) -- line: 253
    -- upvalues: color (copy), color_1 (copy)

    if self._valid == _valid then
        return
    end

    self._valid = _valid
    local choice = if _valid then color else color_1

    for _, val in self._parts do
        val.Color = choice
    end

    self._highlight.FillColor = choice
    self._highlight.OutlineColor = choice

    for _, val in { "_rangeEdge", "_rangeFill" } do
        local v2 = self[val]

        if v2 then
            v2.Color3 = choice
        end
    end

    if self._hint then
        self._hint:SetBlocked(if _valid then nil else "Too far")
    end
end

function instance._setVisible(self: {[any]: any}, _visible: boolean) -- line: 273
    if self._visible == _visible then
        return
    end

    self._visible = _visible
    self._model.Parent = if _visible then workspace else nil

    if self._hint then
        self._hint:SetVisible(_visible)
    end
end

function instance._step(self: {[any]: any}, n1: number) -- line: 282
    local Config = self._config

    if self._cameraGui and self._cameraGui.Enabled then
        self._canPlace = false
        self:_setVisible(false)

        return
    end

    local Character = self._player.Character
    local part = Character and Character.PrimaryPart
    local PrimaryPart = self._model.PrimaryPart

    if not part or not PrimaryPart then
        self._canPlace = false

        return
    end

    if os.clock() - self._lastFilterRefresh > 1 then
        self:_refreshFilter()
    end

    if self._rotateDir ~= 0 then
        self._rotation += self._rotateDir * (Config.RotateSpeed or 90) * n1
    end

    local v3 = self:_aimRay()
    local part_1 = v3 and workspace:Raycast(v3.Origin, v3.Direction * 100, self._params)

    if not part_1 then
        self._canPlace = false
        self:_setVisible(false)

        return
    end

    self:_setVisible(true)
    local choice = if Config.Snap then Config.Snap(part_1) else nil
    local _cframe = choice or Config.Orient(
        part_1,
        { Root = part.Position, PrimarySize = PrimaryPart.Size, Rotation = self._rotation }
    )
    self._model:PivotTo(_cframe)
    self._cframe = _cframe
    self._placingOn = part_1.Instance
    local choice_1 = if Config.DistanceFrom then Config.DistanceFrom() else part.Position
    local _canPlace = choice ~= nil or choice_1 ~= nil and (choice_1 - part_1.Position).Magnitude <= Config.MaxDistance
    self:_setValid(_canPlace)
    self._canPlace = _canPlace

    if self._rangeEdge then
        local Normal = part_1.Normal
        local cframe = CFrame.lookAt(part_1.Position + Normal * 0.05, part_1.Position + Normal)
        self._rangeEdge.CFrame = cframe
        self._rangeFill.CFrame = cframe
    end
end

function instance.TryPlace(self) -- line: 335
    local Tool = self._config.Tool

    if
        not self._canPlace
        or not self._cframe
        or not Tool.Parent
        or not Tool.Parent:IsA("Model")
    then
        return
    end

    self._canPlace = false
    self._config.OnPlace(self._cframe, self._placingOn)
end

function instance.Rotate(self: {[any]: any}, n2: number) -- line: 344
    self._rotation += n2
end

function instance.SetRotating(self: {[any]: any}, _rotateDir: number) -- line: 349
    self._rotateDir = _rotateDir
end

function instance.Destroy(self) -- line: 353
    -- upvalues: instance_1 (ref), RunService (copy)

    if self._destroyed then
        return
    end

    self._destroyed = true

    if instance_1 == self then
        RunService:UnbindFromRenderStep("PlacementPreview")
    end

    for _, val in self._connections do
        val:Disconnect()
    end

    table.clear(self._connections)

    if self._hint then
        self._hint:Destroy()
        self._hint = nil
    end

    if self._model then
        self._model:Destroy()
    end

    if instance_1 == self then
        instance_1 = nil
    end
end

return instance
