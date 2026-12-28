-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local __index = {}
__index.__index = __index

function __index.new() -- line: 12
    -- upvalues: __index (copy)

    local t1 = setmetatable({}, __index)
    t1.cameras = require(script:WaitForChild("CameraModule"))
    t1.controls = require(script:WaitForChild("ControlModule"))

    return t1
end

function __index.GetCameras(self) -- line: 19
    return self.cameras
end

function __index.GetControls(self) -- line: 23
    return self.controls
end

function __index.GetClickToMoveController(self) -- line: 27
    return self.controls:GetClickToMoveController()
end

return __index.new()
