-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Original SourceAssetId: https://assetdelivery.roblox.com/v1/asset/?id=1461025953

-- ! Source from the asset above; the game may have edited it since.

--[=[
-- Camera Shake Instance
-- Stephen Leitnick
-- February 26, 2018

--[[
	
	cameraShakeInstance = CameraShakeInstance.new(magnitude, roughness, fadeInTime, fadeOutTime)
	
--]]



local CameraShakeInstance = {}
CameraShakeInstance.__index = CameraShakeInstance

local V3 = Vector3.new
local NOISE = math.noise


CameraShakeInstance.CameraShakeState = {
	FadingIn = 0;
	FadingOut = 1;
	Sustained = 2;
	Inactive = 3;
}


function CameraShakeInstance.new(magnitude, roughness, fadeInTime, fadeOutTime)
	
	if (fadeInTime == nil) then fadeInTime = 0 end
	if (fadeOutTime == nil) then fadeOutTime = 0 end
	
	assert(type(magnitude) == "number", "Magnitude must be a number")
	assert(type(roughness) == "number", "Roughness must be a number")
	assert(type(fadeInTime) == "number", "FadeInTime must be a number")
	assert(type(fadeOutTime) == "number", "FadeOutTime must be a number")
	
	local self = setmetatable({
		Magnitude = magnitude;
		Roughness = roughness;
		PositionInfluence = V3();
		RotationInfluence = V3();
		DeleteOnInactive = true;
		roughMod = 1;
		magnMod = 1;
		fadeOutDuration = fadeOutTime;
		fadeInDuration = fadeInTime;
		sustain = (fadeInTime > 0);
		currentFadeTime = (fadeInTime > 0 and 0 or 1);
		tick = Random.new():NextNumber(-100, 100);
		_camShakeInstance = true;
	}, CameraShakeInstance)
	
	return self
	
end


function CameraShakeInstance:UpdateShake(dt)
	
	local _tick = self.tick
	local currentFadeTime = self.currentFadeTime
	
	local offset = V3(
		NOISE(_tick, 0) * 0.5,
		NOISE(0, _tick) * 0.5,
		NOISE(_tick, _tick) * 0.5
	)
	
	if (self.fadeInDuration > 0 and self.sustain) then
		if (currentFadeTime < 1) then
			currentFadeTime = currentFadeTime + (dt / self.fadeInDuration)
		elseif (self.fadeOutDuration > 0) then
			self.sustain = false
		end
	end
	
	if (not self.sustain) then
		currentFadeTime = currentFadeTime - (dt / self.fadeOutDuration)
	end
	
	if (self.sustain) then
		self.tick = _tick + (dt * self.Roughness * self.roughMod)
	else
		self.tick = _tick + (dt * self.Roughness * self.roughMod * currentFadeTime)
	end
	
	self.currentFadeTime = currentFadeTime
	
	return offset * self.Magnitude * self.magnMod * currentFadeTime
	
end


function CameraShakeInstance:StartFadeOut(fadeOutTime)
	if (fadeOutTime == 0) then
		self.currentFadeTime = 0
	end
	self.fadeOutDuration = fadeOutTime
	self.fadeInDuration = 0
	self.sustain = false
end


function CameraShakeInstance:StartFadeIn(fadeInTime)
	if (fadeInTime == 0) then
		self.currentFadeTime = 1
	end
	self.fadeInDuration = fadeInTime or self.fadeInDuration
	self.fadeOutDuration = 0
	self.sustain = true
end


function CameraShakeInstance:GetScaleRoughness()
	return self.roughMod
end


function CameraShakeInstance:SetScaleRoughness(v)
	self.roughMod = v
end


function CameraShakeInstance:GetScaleMagnitude()
	return self.magnMod
end


function CameraShakeInstance:SetScaleMagnitude(v)
	self.magnMod = v
end


function CameraShakeInstance:GetNormalizedFadeTime()
	return self.currentFadeTime
end


function CameraShakeInstance:IsShaking()
	return (self.currentFadeTime > 0 or self.sustain)
end


function CameraShakeInstance:IsFadingOut()
	return ((not self.sustain) and self.currentFadeTime > 0)
end


function CameraShakeInstance:IsFadingIn()
	return (self.currentFadeTime < 1 and self.sustain and self.fadeInDuration > 0)
end


function CameraShakeInstance:GetState()
	if (self:IsFadingIn()) then
		return CameraShakeInstance.CameraShakeState.FadingIn
	elseif (self:IsFadingOut()) then
		return CameraShakeInstance.CameraShakeState.FadingOut
	elseif (self:IsShaking()) then
		return CameraShakeInstance.CameraShakeState.Sustained
	else
		return CameraShakeInstance.CameraShakeState.Inactive
	end
end


return CameraShakeInstance
]=]

-- Decompiled with Krypton

local __index = {}
__index.__index = __index
local New = Vector3.new
local math_noise = math.noise
__index.CameraShakeState = { FadingIn = 0, FadingOut = 1, Sustained = 2, Inactive = 3 }
local dictionary = { Full = 1, Reduced = 0.5, Off = 0 }

function __index.new(Magnitude, Roughness, fadeInDuration, fadeOutDuration) -- line: 30
    -- upvalues: New (copy), __index (copy)

    if fadeInDuration == nil then
        fadeInDuration = 0
    end

    if fadeOutDuration == nil then
        fadeOutDuration = 0
    end

    assert(type(Magnitude) == "number", "Magnitude must be a number")
    assert(type(Roughness) == "number", "Roughness must be a number")
    assert(type(fadeInDuration) == "number", "FadeInTime must be a number")
    assert(type(fadeOutDuration) == "number", "FadeOutTime must be a number")

    return (setmetatable(
        {
            Magnitude = Magnitude,
            Roughness = Roughness,
            PositionInfluence = New(),
            RotationInfluence = New(),
            DeleteOnInactive = true,
            roughMod = 1,
            magnMod = 1,
            fadeOutDuration = fadeOutDuration,
            fadeInDuration = fadeInDuration,
            sustain = fadeInDuration > 0,
            currentFadeTime = if fadeInDuration > 0 then 0 else 1,
            tick = Random.new():NextNumber(-100, 100),
            _camShakeInstance = true
        },
        __index
    ))
end

function __index.UpdateShake(self, arg1) -- line: 61
    -- upvalues: math_noise (copy), New (copy), dictionary (copy)

    local Tick = self.tick
    local CurrentFadeTime = self.currentFadeTime
    local factor = New(
        math_noise(Tick, 0) * 0.5,
        math_noise(0, Tick) * 0.5,
        math_noise(Tick, Tick) * 0.5
    )

    if self.fadeInDuration > 0 and self.sustain then
        if CurrentFadeTime < 1 then
            CurrentFadeTime += arg1 / self.fadeInDuration
        elseif self.fadeOutDuration > 0 then
            self.sustain = false
        end
    end

    if not self.sustain then
        CurrentFadeTime -= arg1 / self.fadeOutDuration
    end

    if self.sustain then
        self.tick = Tick + arg1 * self.Roughness * self.roughMod
    else
        self.tick = Tick + arg1 * self.Roughness * self.roughMod * CurrentFadeTime
    end

    self.currentFadeTime = CurrentFadeTime
    local Settings = _G.Settings
    local alternative = dictionary[Settings and Settings.CameraShake] or 1

    return factor * self.Magnitude * self.magnMod * CurrentFadeTime * alternative
end

function __index.StartFadeOut(self, fadeOutDuration) -- line: 101
    if fadeOutDuration == 0 then
        self.currentFadeTime = 0
    end

    self.fadeOutDuration = fadeOutDuration
    self.fadeInDuration = 0
    self.sustain = false
end

function __index.StartFadeIn(self, arg2) -- line: 111
    if arg2 == 0 then
        self.currentFadeTime = 1
    end

    self.fadeInDuration = arg2 or self.fadeInDuration
    self.fadeOutDuration = 0
    self.sustain = true
end

function __index.GetScaleRoughness(self) -- line: 121
    return self.roughMod
end

function __index.SetScaleRoughness(self, roughMod) -- line: 126
    self.roughMod = roughMod
end

function __index.GetScaleMagnitude(self) -- line: 131
    return self.magnMod
end

function __index.SetScaleMagnitude(self, magnMod) -- line: 136
    self.magnMod = magnMod
end

function __index.GetNormalizedFadeTime(self) -- line: 141
    return self.currentFadeTime
end

function __index.IsShaking(self) -- line: 146
    return self.currentFadeTime > 0 or self.sustain
end

function __index.IsFadingOut(self) -- line: 151
    return not self.sustain and self.currentFadeTime > 0
end

function __index.IsFadingIn(self) -- line: 156
    return self.currentFadeTime < 1 and self.sustain and self.fadeInDuration > 0
end

function __index.GetState(self) -- line: 161
    -- upvalues: __index (copy)

    if self:IsFadingIn() then
        return __index.CameraShakeState.FadingIn
    end

    if self:IsFadingOut() then
        return __index.CameraShakeState.FadingOut
    end

    if self:IsShaking() then
        return __index.CameraShakeState.Sustained
    end

    return __index.CameraShakeState.Inactive
end

return __index
