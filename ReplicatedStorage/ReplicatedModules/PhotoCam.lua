-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}

function t1.GetPrerenderedDescendants(_: {[any]: any}, u1: CFrame, _: userdata, player: userdata) -- line: 5
    local POVCamera_Camera = Instance.new("Camera")
    POVCamera_Camera.Name = "POVCamera"
    POVCamera_Camera.CFrame = u1
    POVCamera_Camera.Parent = workspace
    local list = {}
    local tbl = {}

    for _, descendant in pairs(workspace:GetDescendants()) do
        if descendant:IsA("Model") and descendant:FindFirstChildOfClass("Humanoid") then
            if not descendant:IsDescendantOf(player.Character) then
                table.insert(list, descendant)
                tbl[descendant] = true
            end
        elseif descendant:IsA("BasePart") and descendant ~= workspace.Terrain then
            local v1 = false

            for key, _ in pairs(tbl) do
                if descendant:IsDescendantOf(key) then
                    v1 = true
                    break
                end
            end

            if v1 == false then
                POVCamera_Camera:WorldToViewportPoint(descendant.Position)

                if not descendant:IsDescendantOf(player.Character) then
                    table.insert(list, descendant)
                end
            end
        end
    end

    POVCamera_Camera:Destroy()

    return list
end

return t1
