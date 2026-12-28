-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Original SourceAssetId: https://assetdelivery.roblox.com/v1/asset/?id=2843872705

-- ! Source from the asset above; the game may have edited it since.

--[==[
--[=[

	--Copyright boatbomber 2022--

	--Given under a MPL 2.0 License--
		Explanation of license: https://tldrlegal.com/license/mozilla-public-license-2.0-(mpl-2)

	--FEATURES--

	Creates droplets of "water" on the screen, with a distortion effect, giving great immersion
	for games that have rainy environments.

	Droplets will not spawn if the player is indoors or under cover of some sort.
	Droplets will not spawn if the camera is pointed down, as that is avoiding "getting rain in the eyes".

	--HOW TO USE--
	In a LocalScript, require this module and call :Enable(). You can optionally pass a settings table in Enable,
	or you can pass a settings table in a separate call to :Configure().
	You can also call :Disable() to make it stop spawning droplets.

	--WARNING-- --WARNING-- --WARNING-- --WARNING-- --WARNING-- --WARNING-- --WARNING-- --WARNING--

	THIS PRODUCT RELIES ON GLASS MATERIAL, THUS SHARING ALL THE LIMITATIONS OF GLASS.

	Non-opaque objects are currently not visible through glass.
	This includes, but is not limited to, transparent parts, decals on transparent
	parts, particles, and world-space gui objects.
	Additionally, it only looks right for users with graphic settings of at least 8.
	Hence, I've set it to only spawn droplets if the user has the graphics set high enough.

	--WARNING-- --WARNING-- --WARNING-- --WARNING-- --WARNING-- --WARNING-- --WARNING-- --WARNING--
--]=]

-- Feel free to modify these settings

local Settings = {
	-- How many droplets spawn per second
	Rate = 5,

	-- How large the droplets roughly are (in studs)
	Size = 0.08,

	-- What color the droplets are tinted (leave as nil for a default realistic light blue)
	Tint = Color3.fromRGB(226, 244, 255),

	-- How long it takes for a droplet to fade
	Fade = 1.5,

	-- Update frequency
	UpdateFreq = 1 / 45,
}

-------------------------------------------------------------------------------------------------------
-- Modifications beyond this point may alter/break functionality if you don't know what you're doing --
-------------------------------------------------------------------------------------------------------

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Modules
local ObjectPool = require(script.ObjectPool)

-- Constants
local UP_VEC = Vector3.new(0, 1, 0)
local UNIT_VEC = Vector3.new(1, 1, 1)
local EMPTY_VEC = Vector3.new(0, 0, 0)

--Player related
local Camera = workspace.CurrentCamera
local Player = Players.LocalPlayer
local GameSettings = UserSettings().GameSettings
local GlassGraphics = GameSettings.SavedQualityLevel.Value >= 8
GameSettings:GetPropertyChangedSignal("SavedQualityLevel"):Connect(function()
	GlassGraphics = GameSettings.SavedQualityLevel.Value >= 8 or GameSettings.SavedQualityLevel.Value == 0
end)

--Settings defaulted
Settings.Rate = Settings.Rate or 5
Settings.Size = Settings.Size or 1.5
Settings.Tint = Settings.Tint or Color3.fromRGB(226, 244, 255)
Settings.Fade = Settings.Fade or 1.5
Settings.UpdateFreq = Settings.UpdateFreq or (1 / 45)

--Raycasting
local ignoreList, ignoreLength = {}, 0

local function addToIgnore(obj: Instance?)
	if obj then
		local index = ignoreLength + 1
		ignoreLength += 1
		ignoreList[index] = obj

		local connection
		connection = obj.AncestryChanged:Connect(function()
			if obj:IsDescendantOf(game) then
				return
			end
			connection:Disconnect()

			-- Perform a fast unordered table removal
			ignoreList[index] = ignoreList[ignoreLength]
			ignoreList[ignoreLength] = nil
			ignoreLength -= 1
		end)
	end
end

addToIgnore(Player.Character)
Player.CharacterAdded:Connect(addToIgnore)

--Droplet holder
local ScreenDroplets = Instance.new("Folder")
ScreenDroplets.Name = "ScreenDroplets"
ScreenDroplets.Parent = Camera
addToIgnore(ScreenDroplets)

local Animations = {}
local Offsets = {}
local CameraCF = Camera.CFrame

-- Keep objects in front of camera
local dropletCount = (Settings.Rate * Settings.Fade) * 3
RunService:BindToRenderStep("ScreenRainUpdate", Enum.RenderPriority.Camera.Value + 1, function()
	CameraCF = Camera.CFrame

	local droplets = table.create(dropletCount)
	local dropletCF = table.create(dropletCount)

	local i = 0
	for droplet, offset in pairs(Offsets) do
		i += 1
		dropletCF[i] = CameraCF * offset
		droplets[i] = droplet
	end
	dropletCount = i

	workspace:BulkMoveTo(droplets, dropletCF, Enum.BulkMoveMode.FireCFrameChanged)
end)

local DropletPool = nil
do
	-- Droplet prefab
	local DropletPrefab = Instance.new("Part")
	DropletPrefab.Name = "Droplet"
	DropletPrefab.Material = Enum.Material.Glass
	DropletPrefab.CastShadow = false
	DropletPrefab.CanCollide = false
	DropletPrefab.CanQuery = false
	DropletPrefab.CanTouch = false
	DropletPrefab.Anchored = true
	DropletPrefab.Transparency = 0.5
	DropletPrefab.Color = Settings.Tint
	DropletPrefab.Size = UNIT_VEC

	local MeshPrefab = Instance.new("SpecialMesh")
	MeshPrefab.Name = "Mesh"
	MeshPrefab.MeshType = Enum.MeshType.Sphere
	MeshPrefab.Parent = DropletPrefab

	DropletPool = ObjectPool.new(DropletPrefab, (Settings.Rate * Settings.Fade) * 3)
end

local function Cleanup(obj: Instance)
	Animations[obj] = nil
	Offsets[obj] = nil
	DropletPool:Return(obj)
end

--Returns whether the given position is under cover
local function UnderObject(pos, len)
	len = len or 120

	local hit, position = workspace:FindPartOnRayWithIgnoreList(Ray.new(pos, UP_VEC * len), ignoreList)
	if hit then
		return hit.Transparency ~= 1 and true or UnderObject(position + UP_VEC, len - (pos - position).Magnitude)
	else
		return false
	end
end

--Creates a random droplet on screen
local function CreateDroplet()
	local Scale = Settings.Size + (math.random((Settings.Size / 3) * -10, (Settings.Size / 3) * 10) / 10)

	local DropletMain = DropletPool:Get()
	DropletMain.Mesh.Scale = Vector3.new(Scale, Scale, Scale)
	DropletMain.Mesh.Offset = EMPTY_VEC
	DropletMain.Color = Settings.Tint
	DropletMain.Transparency = 0.7

	local DropletOffset = CFrame.new(math.random(-120, 120) / 100, math.random(-100, 100) / 100, -1)
	Offsets[DropletMain] = DropletOffset

	Animations[DropletMain] = {
		startClock = os.clock(),
		scale = Scale,
		stretch = (math.random(5, 10) / 10) * Scale,
		mesh = DropletMain.Mesh,
	}

	DropletMain.Parent = ScreenDroplets

	--Create droplet extrusions
	for _ = 1, math.random(4) do
		local ExtrusionScale = (Scale / 1.5) + (math.random((Scale / 3) * -100, (Scale / 3) * 100) / 100)

		local Extrusion = DropletPool:Get()
		Extrusion.Mesh.Scale = Vector3.new(ExtrusionScale, ExtrusionScale, ExtrusionScale)
		Extrusion.Mesh.Offset = EMPTY_VEC
		Extrusion.Color = Settings.Tint
		Extrusion.Transparency = 0.7

		local e2 = ExtrusionScale * 60
		local ExtrusionOffset = DropletOffset * CFrame.new(math.random(-e2, e2) / 100, math.random(-e2, e2) / 100, 0)
		Offsets[Extrusion] = ExtrusionOffset

		Animations[Extrusion] = {
			startClock = os.clock(),
			scale = ExtrusionScale,
			stretch = (math.random(5, 10) / 10) * ExtrusionScale,
			mesh = Extrusion.Mesh,
		}

		Extrusion.Parent = ScreenDroplets
	end
end

local ScreenRain = {
	Enabled = false,
	_activeUpdater = false,
}

function ScreenRain:Enable(settings)
	self.Enabled = true
	self:Configure(settings)

	if self._activeUpdater then
		return
	end
	self._activeUpdater = true

	-- Droplet spawn/animation loop
	local accumulatedChance = 0
	task.defer(function()
		print("spawned updater")
		local lastCheck = os.clock()

		while task.wait(Settings.UpdateFreq) do
			if (not self.Enabled) and (not next(Animations)) then
				self._activeUpdater = false
				print("closed updater")
				break
			end

			debug.profilebegin("ScreenRainUpdate")
			local now = os.clock()

			debug.profilebegin("Animations")
			for Droplet, Data in pairs(Animations) do
				local startClock = Data.startClock

				local elapsed = now - startClock
				if elapsed >= Settings.Fade then
					Cleanup(Droplet)
					continue
				end

				local mesh, scale, stretch = Data.mesh, Data.scale, Data.stretch
				local alpha = (elapsed / Settings.Fade)
				local quint = alpha * alpha * alpha * alpha
				local y = scale + (stretch * quint)

				Droplet.Transparency = 0.7 + (0.3 * (alpha*alpha))
				mesh.Scale = Vector3.new(scale, y, scale)
				mesh.Offset = Vector3.new(0, y / -2, 0)
			end
			debug.profileend()

			debug.profilebegin("Droplet Creation")
			if self.Enabled and GlassGraphics and CameraCF.LookVector.Y > -0.4 and not UnderObject(CameraCF.Position) then
				accumulatedChance += (now - lastCheck) * Settings.Rate

				for _ = 1, math.floor(accumulatedChance) do
					CreateDroplet()
				end

				accumulatedChance %= 1
			else
				accumulatedChance %= 1
			end
			debug.profileend()

			lastCheck = now
			debug.profileend()
		end
	end)
end

function ScreenRain:Disable()
	self.Enabled = false
end

function ScreenRain:Configure(settings)
	if type(settings) == "table" then
		for k, v in pairs(settings) do
			print(k, v)
			Settings[k] = v
		end
	end
end

return ScreenRain

]==]

-- Decompiled with Krypton

local dictionary = {
    Rate = 5,
    Size = 0.08,
    Tint = Color3.fromRGB(226, 244, 255),
    Fade = 1.5,
    UpdateFreq = 0.022222222222222223
}
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ObjectPool = require(script.ObjectPool)
local CurrentCamera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local GameSettings = UserSettings().GameSettings
local v1 = GameSettings.SavedQualityLevel.Value >= 8
GameSettings:GetPropertyChangedSignal("SavedQualityLevel"):Connect(function() -- line: 74
    -- upvalues: v1 (ref), GameSettings (copy)

    v1 = GameSettings.SavedQualityLevel.Value >= 8 or GameSettings.SavedQualityLevel.Value == 0
end)
dictionary.Rate = dictionary.Rate or 5
dictionary.Size = dictionary.Size or 1.5
dictionary.Tint = dictionary.Tint or Color3.fromRGB(226, 244, 255)
dictionary.Fade = dictionary.Fade or 1.5
dictionary.UpdateFreq = dictionary.UpdateFreq or 0.022222222222222223
local lookup = {}
local count = 0

local function addToIgnore(u1: userdata?) -- line: 88
    -- upvalues: count (ref), lookup (copy)

    if u1 then
        local sum = count + 1
        count += 1
        lookup[sum] = u1
        local AncestryChangedConnection
        AncestryChangedConnection = u1.AncestryChanged:Connect(function() -- line: 95
            -- upvalues: u1 (copy), AncestryChangedConnection (ref), lookup (copy), sum (copy), count (ref)

            if u1:IsDescendantOf(game) then
                return
            end

            AncestryChangedConnection:Disconnect()
            lookup[sum] = lookup[count]
            lookup[count] = nil
            count -= 1
        end)
    end
end

local Character = LocalPlayer.Character

if Character then
    local sum = count + 1
    count += 1
    lookup[sum] = Character
    local AncestryChangedConnection
    AncestryChangedConnection = Character.AncestryChanged:Connect(function() -- line: 95
        -- upvalues: Character (copy), AncestryChangedConnection (ref), lookup (copy), sum (copy), count (ref)

        if Character:IsDescendantOf(game) then
            return
        end

        AncestryChangedConnection:Disconnect()
        lookup[sum] = lookup[count]
        lookup[count] = nil
        count -= 1
    end)
end

LocalPlayer.CharacterAdded:Connect(addToIgnore)
local ScreenDroplets_Folder = Instance.new("Folder")
ScreenDroplets_Folder.Name = "ScreenDroplets"
ScreenDroplets_Folder.Parent = CurrentCamera

if ScreenDroplets_Folder then
    local sum = count + 1
    count += 1
    lookup[sum] = ScreenDroplets_Folder
    local AncestryChangedConnection
    AncestryChangedConnection = ScreenDroplets_Folder.AncestryChanged:Connect(function() -- line: 95
        -- upvalues: ScreenDroplets_Folder (copy), AncestryChangedConnection (ref), lookup (copy), sum (copy), count (ref)

        if ScreenDroplets_Folder:IsDescendantOf(game) then
            return
        end

        AncestryChangedConnection:Disconnect()
        lookup[sum] = lookup[count]
        lookup[count] = nil
        count -= 1
    end)
end

local tbl = {}
local tbl_1 = {}
local part = CurrentCamera.CFrame
local v2 = dictionary.Rate * dictionary.Fade * 3
RunService:BindToRenderStep(
    "ScreenRainUpdate",
    Enum.RenderPriority.Camera.Value + 1,
    function() -- line: 124
        -- upvalues: part (ref), CurrentCamera (copy), v2 (ref), tbl_1 (copy)

        part = CurrentCamera.CFrame
        local array = table.create(v2)
        local array_1 = table.create(v2)
        local count = 0

        for key, val in pairs(tbl_1) do
            count += 1
            array_1[count] = part * val
            array[count] = key
        end

        v2 = count
        workspace:BulkMoveTo(array, array_1, Enum.BulkMoveMode.FireCFrameChanged)
    end
)
local Droplet_Part = Instance.new("Part")
Droplet_Part.Name = "Droplet"
Droplet_Part.Material = Enum.Material.Glass
Droplet_Part.CastShadow = false
Droplet_Part.CanCollide = false
Droplet_Part.CanQuery = false
Droplet_Part.CanTouch = false
Droplet_Part.Anchored = true
Droplet_Part.Transparency = 0.5
Droplet_Part.Color = dictionary.Tint
Droplet_Part.Size = Vector3.new(1, 1, 1)
local Mesh_SpecialMesh = Instance.new("SpecialMesh")
Mesh_SpecialMesh.Name = "Mesh"
Mesh_SpecialMesh.MeshType = Enum.MeshType.Sphere
Mesh_SpecialMesh.Parent = Droplet_Part
local v3 = ObjectPool.new(Droplet_Part, dictionary.Rate * dictionary.Fade * 3)

local function Cleanup(u2: userdata) -- line: 164
    -- upvalues: tbl (copy), tbl_1 (copy), v3 (ref)

    tbl[u2] = nil
    tbl_1[u2] = nil
    v3:Return(u2)
end

local function UnderObject(arg1, arg2) -- line: 171
    -- upvalues: lookup (copy), UnderObject (copy)

    arg2 = arg2 or 120
    local part, v4 = workspace:FindPartOnRayWithIgnoreList(
        Ray.new(arg1, Vector3.new(0, 1, 0) * arg2),
        lookup
    )

    if part then
        if part.Transparency ~= 1 then
            return true
        end

        return (UnderObject(v4 + Vector3.new(0, 1, 0), arg2 - (arg1 - v4).Magnitude))
    end

    return false
end

local function CreateDroplet() -- line: 183
    -- upvalues: dictionary (copy), v3 (ref), tbl_1 (copy), tbl (copy), ScreenDroplets_Folder (copy)

    local scale = dictionary.Size + math.random(dictionary.Size / 3 * -10, dictionary.Size / 3 * 10) / 10
    local part = v3:Get()
    part.Mesh.Scale = Vector3.new(scale, scale, scale)
    part.Mesh.Offset = Vector3.new(0, 0, 0)
    part.Color = dictionary.Tint
    part.Transparency = 0.7
    local cframe = CFrame.new(math.random(-120, 120) / 100, math.random(-100, 100) / 100, -1)
    tbl_1[part] = cframe
    tbl[part] = {
        startClock = os.clock(),
        scale = scale,
        stretch = math.random(5, 10) / 10 * scale,
        mesh = part.Mesh
    }
    part.Parent = ScreenDroplets_Folder

    for _ = 1, math.random(4) do
        local scale_1 = scale / 1.5 + math.random(scale / 3 * -100, scale / 3 * 100) / 100
        local part = v3:Get()
        part.Mesh.Scale = Vector3.new(scale_1, scale_1, scale_1)
        part.Mesh.Offset = Vector3.new(0, 0, 0)
        part.Color = dictionary.Tint
        part.Transparency = 0.7
        local product = scale_1 * 60
        tbl_1[part] = cframe * CFrame.new(
            math.random(-product, product) / 100,
            math.random(-product, product) / 100,
            0
        )
        tbl[part] = {
            startClock = os.clock(),
            scale = scale_1,
            stretch = math.random(5, 10) / 10 * scale_1,
            mesh = part.Mesh
        }
        part.Parent = ScreenDroplets_Folder
    end
end

local dictionary_1 = { Enabled = false, _activeUpdater = false }

function dictionary_1.Enable(self, arg3) -- line: 234
    -- upvalues: dictionary (copy), tbl (copy), tbl_1 (copy), v3 (ref), v1 (ref), part (ref), lookup (copy), UnderObject (copy), CreateDroplet (copy), Cleanup (copy)

    self.Enabled = true
    self:Configure(arg3)

    if self._activeUpdater then
        return
    end

    self._activeUpdater = true
    local total = 0
    task.defer(function() -- line: 245
        -- upvalues: dictionary (copy), self (copy), tbl (copy), tbl_1 (copy), v3 (ref), v1 (ref), part (ref), lookup (copy), UnderObject (copy), total (ref), CreateDroplet (copy), Cleanup (copy)

        print("spawned updater")
        local clockTime = os.clock()

        while task.wait(dictionary.UpdateFreq) do
            if not (self.Enabled or next(tbl)) then
                self._activeUpdater = false
                print("closed updater")

                return
            end

            debug.profilebegin("ScreenRainUpdate")
            local clockTime_1 = os.clock()
            debug.profilebegin("Animations")

            for key, val in pairs(tbl) do
                local difference = clockTime_1 - val.startClock

                if difference >= dictionary.Fade then
                    Cleanup(key)
                else
                    local Mesh = val.mesh
                    local Scale = val.scale
                    local Stretch = val.stretch
                    local quotient = difference / dictionary.Fade
                    local sum = Scale + Stretch * (quotient * quotient * quotient * quotient)
                    key.Transparency = 0.7 + 0.3 * (quotient * quotient)
                    Mesh.Scale = Vector3.new(Scale, sum, Scale)
                    Mesh.Offset = Vector3.new(0, sum / -2, 0)
                end
            end

            debug.profileend()
            debug.profilebegin("Droplet Creation")

            if self.Enabled and v1 and part.LookVector.Y > -0.4 then
                local Position = part.Position
                local v5 = 120
                local part, v6 = workspace:FindPartOnRayWithIgnoreList(
                    Ray.new(Position, Vector3.new(0, 1, 0) * v5),
                    lookup
                )

                if not (if part then part.Transparency ~= 1 or UnderObject(
                    v6 + Vector3.new(0, 1, 0),
                    v5 - (Position - v6).Magnitude
                ) else false) then
                    total += (clockTime_1 - clockTime) * dictionary.Rate

                    for _ = 1, math.floor(total) do
                        CreateDroplet()
                    end

                    total %= 1
                else
                    total %= 1
                end
            else
                total %= 1
            end

            debug.profileend()
            clockTime = clockTime_1
            debug.profileend()
        end
    end)
end

function dictionary_1.Disable(self) -- line: 300
    self.Enabled = false
end

function dictionary_1.Configure(_, tbl) -- line: 304
    -- upvalues: dictionary (copy)

    if type(tbl) == "table" then
        for key, val in pairs(tbl) do
            print(key, val)
            dictionary[key] = val
        end
    end
end

return dictionary_1
