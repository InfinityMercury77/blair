-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local UserInputService = game:GetService("UserInputService")
local t1 = {}

local function UpdateMouseBehavior() -- line: 6
    -- upvalues: UserInputService (copy), t1 (ref)

    UserInputService.MouseBehavior = #t1 > 0 and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
end

local t2 = {}

function t2.GetInfluence(_) -- line: 15
    -- upvalues: t1 (ref)

    return table.clone(t1)
end

function t2.ClearInfluence(_) -- line: 21
    -- upvalues: t1 (ref), UserInputService (copy), UpdateMouseBehavior (copy)

    t1 = {}
    UpdateMouseBehavior()
end

function t2.AddInfluence(_: {[any]: any}, s1: string) -- line: 28
    -- upvalues: t1 (ref), UserInputService (copy), UpdateMouseBehavior (copy)

    if table.find(t1, s1) then
        return
    end

    table.insert(t1, s1)
    UpdateMouseBehavior()
end

function t2.RemoveInfluence(_: {[any]: any}, s2: string) -- line: 37
    -- upvalues: t1 (ref), UserInputService (copy), UpdateMouseBehavior (copy)

    local index = table.find(t1, s2)

    if not index then
        return
    end

    table.remove(t1, index)
    UpdateMouseBehavior()
end

function t2.SetInfluence(_: {[any]: any}, s3: string, b1: boolean?) -- line: 47
    -- upvalues: t2 (copy)

    if b1 then
        t2:AddInfluence(s3)
    else
        t2:RemoveInfluence(s3)
    end
end

function t2.HasInfluence(_: {[any]: any}, s4: string) -- line: 57
    -- upvalues: t1 (ref)

    return table.find(t1, s4) ~= nil
end

function t2.IsFree(_) -- line: 64
    -- upvalues: t1 (ref)

    return #t1 > 0
end

return t2
