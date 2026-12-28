-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Chat = game:GetService("Chat")
local t1 = {}

function t1.SetupBubbleChat(_) -- line: 5
    -- upvalues: Chat (copy)

    local dictionary = {
        Font = Enum.Font.SpecialElite,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        TextSize = 22,
        TextColor3 = Color3.fromRGB(150, 150, 150)
    }

    local function UpdateChatSettings() -- line: 14
        -- upvalues: Chat (copy), dictionary (copy)

        Chat:SetBubbleChatSettings(dictionary)
    end

    local Success, Result = pcall(UpdateChatSettings)

    if Success ~= true then
        warn("[Bubble Chat Setup Error]: " .. Result)
    end
end

function t1.Initiate(self) -- line: 25
    self:SetupBubbleChat()
end

return t1
