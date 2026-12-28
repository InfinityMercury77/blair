-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Original SourceAssetId: https://assetdelivery.roblox.com/v1/asset/?id=2843872705

-- ! Source from the asset above; the game may have edited it since.

--[==[
--[=[
	Simple object pool to avoid constantly creating new objects
--]=]

local DISTANT_CF = CFrame.new(0, 0, 1_000_000)

local ObjectPool = {}

function ObjectPool.new(Object: Instance, InitialAmount: number?)
	local Pool = {
		Object = Object:Clone(),
		Available = {},
	}

	for i = 1, InitialAmount or 1 do
		Pool.Available[i] = Pool.Object:Clone()
	end

	function Pool:Get()
		local i = #Pool.Available
		local obj = Pool.Available[i]
		if obj then
			table.remove(Pool.Available, i)
			return obj
		else
			return Pool.Object:Clone()
		end
	end

	function Pool:Return(obj: BasePart)
		obj.CFrame = DISTANT_CF
		table.insert(Pool.Available, obj)
	end

	return Pool
end

return ObjectPool

]==]

-- Decompiled with Krypton

local __index = {}
__index.__index = __index

function __index.new(self: userdata, n1: number) -- line: 4
    -- upvalues: __index (copy)

    local t1 = setmetatable({}, __index)
    t1._template = self
    t1._available = table.create(n1)

    for _ = 1, n1 do
        local v1 = self:Clone()
        v1.Parent = nil
        table.insert(t1._available, v1)
    end

    return t1
end

function __index.Get(self) -- line: 18
    return table.remove(self._available) or self._template:Clone()
end

function __index.Return(self: {[any]: any}, u1: userdata) -- line: 26
    u1.Parent = nil
    table.insert(self._available, u1)
end

return __index
