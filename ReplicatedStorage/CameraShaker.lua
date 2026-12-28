-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Original SourceAssetId: https://assetdelivery.roblox.com/v1/asset/?id=1461025953

-- ! Source from the asset above; the game may have edited it since.

--[=[
-- Camera Shaker
-- Stephen Leitnick
-- February 26, 2018

--[[
	
	CameraShaker.CameraShakeInstance
	
	cameraShaker = CameraShaker.new(renderPriority, callbackFunction)
	
	CameraShaker:Start()
	CameraShaker:Stop()
	CameraShaker:StopSustained([fadeOutTime])
	CameraShaker:Shake(shakeInstance)
	CameraShaker:ShakeSustain(shakeInstance)
	CameraShaker:ShakeOnce(magnitude, roughness [, fadeInTime, fadeOutTime, posInfluence, rotInfluence])
	CameraShaker:StartShake(magnitude, roughness [, fadeInTime, posInfluence, rotInfluence])
	
	
	
	EXAMPLE:
	
		local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCFrame)
			camera.CFrame = playerCFrame * shakeCFrame
		end)
		
		camShake:Start()
		
		-- Explosion shake:
		camShake:Shake(CameraShaker.Presets.Explosion)
		
		wait(1)
		
		-- Custom shake:
		camShake:ShakeOnce(3, 1, 0.2, 1.5)

		-- Sustained shake:
		camShake:ShakeSustain(CameraShaker.Presets.Earthquake)

		-- Stop all sustained shakes:
		camShake:StopSustained(1) -- Argument is the fadeout time (defaults to the same as fadein time if not supplied)

		-- Stop only one sustained shake:
		shakeInstance = camShake:ShakeSustain(CameraShaker.Presets.Earthquake)
		wait(2)
		shakeInstance:StartFadeOut(1) -- Argument is the fadeout time
	
	
	NOTE:
	
		This was based entirely on the EZ Camera Shake asset for Unity3D. I was given written
		permission by the developer, Road Turtle Games, to port this to Roblox.
		
		Original asset link: https://assetstore.unity.com/packages/tools/camera/ez-camera-shake-33148

		GitHub repository: https://github.com/Sleitnick/RbxCameraShaker
	
	
--]]



local CameraShaker = {}
CameraShaker.__index = CameraShaker

local profileBegin = debug.profilebegin
local profileEnd = debug.profileend
local profileTag = "CameraShakerUpdate"

local V3 = Vector3.new
local CF = CFrame.new
local ANG = CFrame.Angles
local RAD = math.rad
local v3Zero = V3()

local CameraShakeInstance = require(script.CameraShakeInstance)
local CameraShakeState = CameraShakeInstance.CameraShakeState

local defaultPosInfluence = V3(0.15, 0.15, 0.15)
local defaultRotInfluence = V3(1, 1, 1)


CameraShaker.CameraShakeInstance = CameraShakeInstance
CameraShaker.Presets = require(script.CameraShakePresets)


function CameraShaker.new(renderPriority, callback)
	
	assert(type(renderPriority) == "number", "RenderPriority must be a number (e.g.: Enum.RenderPriority.Camera.Value)")
	assert(type(callback) == "function", "Callback must be a function")
	
	local self = setmetatable({
		_running = false;
		_renderName = "CameraShaker";
		_renderPriority = renderPriority;
		_posAddShake = v3Zero;
		_rotAddShake = v3Zero;
		_camShakeInstances = {};
		_removeInstances = {};
		_callback = callback;
	}, CameraShaker)
	
	return self
	
end


function CameraShaker:Start()
	if (self._running) then return end
	self._running = true
	local callback = self._callback
	game:GetService("RunService"):BindToRenderStep(self._renderName, self._renderPriority, function(dt)
		profileBegin(profileTag)
		local cf = self:Update(dt)
		profileEnd()
		callback(cf)
	end)
end


function CameraShaker:Stop()
	if (not self._running) then return end
	game:GetService("RunService"):UnbindFromRenderStep(self._renderName)
	self._running = false
end


function CameraShaker:StopSustained(duration)
	for _,c in pairs(self._camShakeInstances) do
		if (c.fadeOutDuration == 0) then
			c:StartFadeOut(duration or c.fadeInDuration)
		end
	end
end


function CameraShaker:Update(dt)
	
	local posAddShake = v3Zero
	local rotAddShake = v3Zero
	
	local instances = self._camShakeInstances
	
	-- Update all instances:
	for i = 1,#instances do
		
		local c = instances[i]
		local state = c:GetState()
		
		if (state == CameraShakeState.Inactive and c.DeleteOnInactive) then
			self._removeInstances[#self._removeInstances + 1] = i
		elseif (state ~= CameraShakeState.Inactive) then
			local shake = c:UpdateShake(dt)
			posAddShake = posAddShake + (shake * c.PositionInfluence)
			rotAddShake = rotAddShake + (shake * c.RotationInfluence)
		end
		
	end
	
	-- Remove dead instances:
	for i = #self._removeInstances,1,-1 do
		local instIndex = self._removeInstances[i]
		table.remove(instances, instIndex)
		self._removeInstances[i] = nil
	end
	
	return CF(posAddShake) *
			ANG(0, RAD(rotAddShake.Y), 0) *
			ANG(RAD(rotAddShake.X), 0, RAD(rotAddShake.Z))
	
end


function CameraShaker:Shake(shakeInstance)
	assert(type(shakeInstance) == "table" and shakeInstance._camShakeInstance, "ShakeInstance must be of type CameraShakeInstance")
	self._camShakeInstances[#self._camShakeInstances + 1] = shakeInstance
	return shakeInstance
end


function CameraShaker:ShakeSustain(shakeInstance)
	assert(type(shakeInstance) == "table" and shakeInstance._camShakeInstance, "ShakeInstance must be of type CameraShakeInstance")
	self._camShakeInstances[#self._camShakeInstances + 1] = shakeInstance
	shakeInstance:StartFadeIn(shakeInstance.fadeInDuration)
	return shakeInstance
end


function CameraShaker:ShakeOnce(magnitude, roughness, fadeInTime, fadeOutTime, posInfluence, rotInfluence)
	local shakeInstance = CameraShakeInstance.new(magnitude, roughness, fadeInTime, fadeOutTime)
	shakeInstance.PositionInfluence = (typeof(posInfluence) == "Vector3" and posInfluence or defaultPosInfluence)
	shakeInstance.RotationInfluence = (typeof(rotInfluence) == "Vector3" and rotInfluence or defaultRotInfluence)
	self._camShakeInstances[#self._camShakeInstances + 1] = shakeInstance
	return shakeInstance
end


function CameraShaker:StartShake(magnitude, roughness, fadeInTime, posInfluence, rotInfluence)
	local shakeInstance = CameraShakeInstance.new(magnitude, roughness, fadeInTime)
	shakeInstance.PositionInfluence = (typeof(posInfluence) == "Vector3" and posInfluence or defaultPosInfluence)
	shakeInstance.RotationInfluence = (typeof(rotInfluence) == "Vector3" and rotInfluence or defaultRotInfluence)
	shakeInstance:StartFadeIn(fadeInTime)
	self._camShakeInstances[#self._camShakeInstances + 1] = shakeInstance
	return shakeInstance
end


return CameraShaker
]=]

-- Decompiled with Krypton

local track = {}
track.__index = track
local debug_profilebegin = debug.profilebegin
local debug_profileend = debug.profileend
local New = Vector3.new
local New_1 = CFrame.new
local Angles = CFrame.Angles
local math_rad = math.rad
local v1 = New()
local CameraShakeInstance = require(script.CameraShakeInstance)
local CameraShakeState = CameraShakeInstance.CameraShakeState
track.CameraShakeInstance = CameraShakeInstance
track.Presets = require(script.CameraShakePresets)

function track.new(_renderPriority, _callback) -- line: 87
    -- upvalues: v1 (copy), track (copy)

    assert(
        type(_renderPriority) == "number",
        "RenderPriority must be a number (e.g.: Enum.RenderPriority.Camera.Value)"
    )
    assert(type(_callback) == "function", "Callback must be a function")

    return (setmetatable(
        {
            _running = false,
            _renderName = "CameraShaker",
            _renderPriority = _renderPriority,
            _posAddShake = v1,
            _rotAddShake = v1,
            _camShakeInstances = {},
            _removeInstances = {},
            _callback = _callback
        },
        track
    ))
end

function track.Start(self) -- line: 108
    -- upvalues: debug_profilebegin (copy), debug_profileend (copy)

    if self._running then
        return
    end

    self._running = true
    local Callback = self._callback
    game:GetService("RunService"):BindToRenderStep(
        self._renderName,
        self._renderPriority,
        function(arg1) -- line: 112
            -- upvalues: debug_profilebegin (copy), self (copy), debug_profileend (copy), Callback (copy)

            debug_profilebegin("CameraShakerUpdate")
            local v2 = self:Update(arg1)
            debug_profileend()
            Callback(v2)
        end
    )
end

function track.Stop(self) -- line: 121
    if not self._running then
        return
    end

    game:GetService("RunService"):UnbindFromRenderStep(self._renderName)
    self._running = false
end

function track.StopSustained(self, arg2) -- line: 128
    for _, val in pairs(self._camShakeInstances) do
        if val.fadeOutDuration == 0 then
            val:StartFadeOut(arg2 or val.fadeInDuration)
        end
    end
end

function track.Update(self, arg3) -- line: 137
    -- upvalues: v1 (copy), CameraShakeState (copy), New_1 (copy), Angles (copy), math_rad (copy)

    local total = v1
    local total_1 = v1
    local CamShakeInstances = self._camShakeInstances

    for index = 1, #CamShakeInstances do
        local v3 = CamShakeInstances[index]
        local state = v3:GetState()

        if state == CameraShakeState.Inactive and v3.DeleteOnInactive then
            self._removeInstances[#self._removeInstances + 1] = index
        elseif state ~= CameraShakeState.Inactive then
            local factor = v3:UpdateShake(arg3)
            total += factor * v3.PositionInfluence
            total_1 += factor * v3.RotationInfluence
        end
    end

    for index = #self._removeInstances, 1, -1 do
        local v4 = self._removeInstances[index]
        table.remove(CamShakeInstances, v4)
        self._removeInstances[index] = nil
    end

    return New_1(total) * Angles(0, math_rad(total_1.Y), 0) * Angles(
        math_rad(total_1.X),
        0,
        (math_rad(total_1.Z))
    )
end

function track.Shake(self, arg4) -- line: 174
    assert(
        type(arg4) == "table" and arg4._camShakeInstance,
        "ShakeInstance must be of type CameraShakeInstance"
    )
    self._camShakeInstances[#self._camShakeInstances + 1] = arg4

    return arg4
end

function track.ShakeSustain(self, arg5) -- line: 181
    assert(
        type(arg5) == "table" and arg5._camShakeInstance,
        "ShakeInstance must be of type CameraShakeInstance"
    )
    self._camShakeInstances[#self._camShakeInstances + 1] = arg5
    arg5:StartFadeIn(arg5.fadeInDuration)

    return arg5
end

function track.ShakeOnce(self, arg6, arg7, arg8, arg9, arg10, arg11) -- line: 189
    -- upvalues: CameraShakeInstance (copy)

    local v5 = CameraShakeInstance.new(arg6, arg7, arg8, arg9)
    v5.PositionInfluence = typeof(arg10) == "Vector3" and arg10 or Vector3.new(0.15, 0.15, 0.15)
    v5.RotationInfluence = typeof(arg11) == "Vector3" and arg11 or Vector3.new(1, 1, 1)
    self._camShakeInstances[#self._camShakeInstances + 1] = v5

    return v5
end

function track.StartShake(self, arg12, arg13, arg14, arg15, arg16) -- line: 198
    -- upvalues: CameraShakeInstance (copy)

    local v6 = CameraShakeInstance.new(arg12, arg13, arg14)
    v6.PositionInfluence = typeof(arg15) == "Vector3" and arg15 or Vector3.new(0.15, 0.15, 0.15)
    v6.RotationInfluence = typeof(arg16) == "Vector3" and arg16 or Vector3.new(1, 1, 1)
    v6:StartFadeIn(arg14)
    self._camShakeInstances[#self._camShakeInstances + 1] = v6

    return v6
end

return track
