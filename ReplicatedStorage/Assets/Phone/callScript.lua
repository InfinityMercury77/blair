-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local Phone = script.Parent.Phone
local tweenInfo = TweenInfo.new(4, Enum.EasingStyle.Linear)

function setCallerId(n1: number) -- line: 8
    -- upvalues: Players (copy), Phone (copy)

    local userName = Players:GetNameFromUserIdAsync(n1)
    Phone.PlayerName.Text = userName
    Phone.PlayerHeadshot.Image = Players:GetUserThumbnailAsync(
        n1,
        Enum.ThumbnailType.HeadShot,
        Enum.ThumbnailSize.Size100x100
    )
end

function up() -- line: 17
    -- upvalues: TweenService (copy), Phone (copy), tweenInfo (copy)

    TweenService:Create(Phone, tweenInfo, { Position = UDim2.new(0, 0, 0.5, 0) }):Play()
end

function down() -- line: 24
    -- upvalues: TweenService (copy), Phone (copy), tweenInfo (copy)

    local track = TweenService:Create(Phone, tweenInfo, { Position = UDim2.new(0, 0, 1, 0) })
    track:Play()
    track.Completed:Once(function() -- line: 27
        -- upvalues: Phone (copy)

        for _, child in Phone.Chat:GetChildren() do
            if child:IsA("Frame") then
                child:Destroy()
            end
        end

        Phone.Chat.Visible = false
    end)
end

function newMessage(Text: string) -- line: 39
    -- upvalues: Phone (copy)

    local v1 = script.messageTemplate:Clone()
    v1.Name = "Message"
    v1.Parent = Phone.Chat
    v1.MessageLabel.Text = Text
    v1.Visible = true
    Phone.Chat.CanvasPosition = Vector2.new(0, Phone.Chat.AbsoluteCanvasSize.Y)
    script.message:Play()
end

function start(n2: number) -- line: 52
    -- upvalues: Phone (copy)

    setCallerId(n2)
    up()
    script.ringtone:Play()
    script.ringtone.Ended:Wait()
    script.ringtone:Play()
    script.ringtone.Ended:Wait()
    Phone.Chat.Visible = true
end

script.Parent.Action.OnClientEvent:Connect(function(s1: string, s2: string) -- line: 66
    if s1 == "start" then
        start((tonumber(s2)))
    end

    if s1 == "message" then
        newMessage(s2)
    end

    if s1 == "end" then
        down()
    end
end)
