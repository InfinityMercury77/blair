-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
t1.Categories = {
    { Name = "General", Accent = "#C9B98A" },
    { Name = "Gameplay", Accent = "#E0A43A" },
    { Name = "Interface", Accent = "#5BB5B0" },
    { Name = "Audio", Accent = "#B07FD6" },
    { Name = "Camera", Accent = "#D6795B" },
    { Name = "Controls", Accent = "#5B8FD6" },
    { Name = "Accessibility", Accent = "#6FAE5A" },
    { Name = "Lobby", Accent = "#D34FB0" },
    { Name = "Gamepasses", Accent = "#E6B436" }
}
t1.List = {
    {
        ID = "menu_music",
        Title = "Menu Music",
        Category = "General",
        Type = "Option",
        Default = "Default",
        Options = { "Default", "Legacy", "Custom" },
        LobbyOnly = true
    },
    {
        ID = "menu_custom_music",
        Title = "Custom Music ID",
        Category = "General",
        Type = "Input",
        Default = "0",
        MaxLength = 20,
        LobbyOnly = true,
        VisibleWhen = { ID = "menu_music", Value = "Custom" }
    },
    {
        ID = "ButtonHoverSound",
        Title = "Button Hover Sound",
        Category = "General",
        Type = "Option",
        Default = "Default",
        Options = { "Default", "Keyboard", "Typewriter" },
        LobbyOnly = true,
        Description = "Sound played when hovering over or clicking menu buttons."
    },
    {
        ID = "GuiScale",
        Title = "Menu Scale",
        Category = "General",
        Type = "Option",
        Default = "Normal",
        Options = { "Small", "Normal", "Large" },
        LobbyOnly = true,
        Description = "Size of the lobby menus. Takes effect after you rejoin."
    },
    {
        ID = "TextSpiritBox",
        Title = "Prompt-based Spirit Box",
        Category = "Gameplay",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Ask the Spirit Box questions with on-screen buttons instead of voice or chat."
    },
    {
        ID = "TextSpiritBoard",
        Title = "Prompt-based Spirit Board",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Use the Spirit Board with on-screen buttons instead of voice or chat."
    },
    {
        ID = "TemperatureUnit",
        Title = "Temperature Unit",
        Category = "Gameplay",
        Type = "Option",
        Default = "Celsius",
        Options = { "Celsius", "Fahrenheit", "Kelvin" },
        InMatch = true,
        Aliases = { C = "Celsius", F = "Fahrenheit", K = "Kelvin" }
    },
    {
        ID = "ShowRoomName",
        Title = "Show Room Name",
        Category = "Gameplay",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Shows the name of each room as you walk into it."
    },
    {
        ID = "ShowPickupSelection",
        Title = "Pickup Outline",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Outlines a tool in white when you look at it."
    },
    {
        ID = "ShowTarotResults",
        Title = "Tarot Card Results",
        Category = "Gameplay",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Shows the radio line that names the card drawn and what it did."
    },
    {
        ID = "HolidayTarotArt",
        Title = "Holiday Tarot Art",
        Category = "Gameplay",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Seasonal tarot card art for holidays and events."
    },
    {
        ID = "ShowLayeredClothing",
        Title = "Show Layered Clothing",
        Category = "Gameplay",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Your own layered clothing (3D shirts, jackets, pants) in a match. Other players always show theirs."
    },
    {
        ID = "OwnIdleAnimation",
        Title = "Own Idle Animation",
        Category = "Gameplay",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Your avatar's own idle animation. Off uses the standard idle; your other cosmetics stay."
    },
    {
        ID = "OwnWalkAnimation",
        Title = "Own Walk Animation",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Your avatar's own walk animation, from its animation pack. Off uses the standard walk."
    },
    {
        ID = "OwnRunAnimation",
        Title = "Own Run Animation",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Your avatar's own run animation, from its animation pack. Off uses the standard run."
    },
    {
        ID = "OwnJumpAnimation",
        Title = "Own Jump Animation",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Your avatar's own jump animation, from its animation pack. Off uses the standard jump."
    },
    {
        ID = "OwnFallAnimation",
        Title = "Own Fall Animation",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Your avatar's own falling animation, from its animation pack. Off uses the standard fall."
    },
    {
        ID = "OwnClimbAnimation",
        Title = "Own Climb Animation",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Your avatar's own climbing animation, from its animation pack. Off uses the standard climb."
    },
    {
        ID = "OwnSwimAnimation",
        Title = "Own Swim Animation",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Your avatar's own swimming animations, from its animation pack. Off uses the standard swim."
    },
    {
        ID = "TeammatePings",
        Title = "Teammate Pings",
        Category = "Gameplay",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Shows the pings your teammates place. Your own always show."
    },
    {
        ID = "StreamerMode",
        Title = "Streamer Mode",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Hides @usernames in a match and shows display names only."
    },
    {
        ID = "SkipCutscenes",
        Title = "Skip Intro Cutscenes",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        LobbyOnly = true
    },
    {
        ID = "KeybindHints",
        Title = "Keybind Hints",
        Category = "Interface",
        Type = "Option",
        Default = "On",
        Options = { "On", "Holding Item", "Off" },
        InMatch = true,
        Description = "The key list in the corner of the screen. Holding Item shows it only while you hold equipment."
    },
    {
        ID = "ToolbarMode",
        Title = "Toolbar",
        Category = "Interface",
        Type = "Option",
        Default = "Always",
        Options = { "Always", "Auto-hide", "Hidden" },
        InMatch = true,
        Description = "Auto-hide hides the toolbar after a few seconds and brings it back when you switch or pick up items. Touch screens always show it."
    },
    {
        ID = "ObjectivePopups",
        Title = "Objective Popups",
        Category = "Interface",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "The note that slides in when an objective is completed. Objectives still count and show in the journal."
    },
    {
        ID = "PhotoPreview",
        Title = "Photo Preview",
        Category = "Interface",
        Type = "Option",
        Default = "Valid Photos",
        Options = { "Valid Photos", "Always", "Never" },
        InMatch = true,
        Description = "The polaroid that pops up after you take a photo. Valid Photos shows it only when the photo caught something."
    },
    {
        ID = "QuestPopups",
        Title = "Quest Progress Popups",
        Category = "Interface",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "The daily quest tracker that slides in when a quest progresses. It still shows with the journal open."
    },
    {
        ID = "NotificationShake",
        Title = "Notification Shake",
        Category = "Interface",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Urgent notifications shake the text and screen. Off keeps the message and colour without the shake."
    },
    {
        ID = "HudScale",
        Title = "HUD Scale",
        Category = "Interface",
        Type = "Option",
        Default = "Normal",
        Options = { "Small", "Normal", "Large" },
        InMatch = true,
        Description = "Size of the match HUD: toolbar, hints, objectives and notifications."
    },
    {
        ID = "Crosshair",
        Title = "Crosshair",
        Category = "Interface",
        Type = "Option",
        Default = "Off",
        Options = { "Off", "Dot", "Cross" },
        InMatch = true,
        Description = "A small marker in the centre of the screen."
    },
    {
        ID = "ClockFormat",
        Title = "Clock",
        Category = "Interface",
        Type = "Option",
        Default = "24-hour",
        Options = { "24-hour", "12-hour" },
        InMatch = true,
        Description = "How the journal shows the time: 14:05 or 2:05 PM."
    },
    {
        ID = "VolumeMaster",
        Title = "Master Volume",
        Category = "Audio",
        Type = "Slider",
        Default = 1,
        Min = 0,
        Max = 1,
        Step = 0.05,
        InMatch = true,
        Description = "Every sound in a match. Voice chat is not affected."
    },
    {
        ID = "VolumeEffects",
        Title = "Effects",
        Category = "Audio",
        Type = "Slider",
        Default = 1,
        Min = 0,
        Max = 1,
        Step = 0.05,
        InMatch = true,
        Description = "Equipment, doors, the ghost and footsteps."
    },
    {
        ID = "VolumeOwnFootsteps",
        Title = "Your Footsteps",
        Category = "Audio",
        Type = "Slider",
        Default = 0.5,
        Min = 0,
        Max = 1,
        Step = 0.05,
        InMatch = true,
        Description = "Your own footsteps, as you hear them. Other players hear them as usual."
    },
    {
        ID = "VolumeAmbience",
        Title = "Ambience & Weather",
        Category = "Audio",
        Type = "Slider",
        Default = 1,
        Min = 0,
        Max = 1,
        Step = 0.05,
        InMatch = true
    },
    {
        ID = "VolumeMusic",
        Title = "Music",
        Category = "Audio",
        Type = "Slider",
        Default = 1,
        Min = 0,
        Max = 1,
        Step = 0.05,
        InMatch = true,
        Description = "Reward screen and event music."
    },
    {
        ID = "VolumeRadio",
        Title = "Radio",
        Category = "Audio",
        Type = "Slider",
        Default = 1,
        Min = 0,
        Max = 1,
        Step = 0.05,
        InMatch = true,
        Description = "Radio static and beeps."
    },
    {
        ID = "VolumeGuildMusic",
        Title = "Guild Music",
        Category = "Audio",
        Type = "Slider",
        Default = 1,
        Min = 0,
        Max = 1,
        Step = 0.05,
        LobbyOnly = true,
        Description = "The music in Gus's Guild hall and while a bounty is booked."
    },
    {
        ID = "FieldOfView",
        Title = "Field of View",
        Category = "Camera",
        Type = "Slider",
        Default = 85,
        Min = 70,
        Max = 95,
        Step = 1,
        InMatch = true,
        Description = "Zoomed views (cameras, hiding) keep their own field of view."
    },
    {
        ID = "SprintFOV",
        Title = "Sprint Zoom",
        Category = "Camera",
        Type = "Option",
        Default = "Full",
        Options = { "Full", "Reduced", "Off" },
        InMatch = true,
        Description = "How much the view widens while you sprint."
    },
    {
        ID = "HeadBob",
        Title = "Head Bobbing",
        Category = "Camera",
        Type = "Option",
        Default = "Full",
        Options = { "Full", "Reduced", "Off" },
        InMatch = true,
        Description = "Camera movement while walking and running."
    },
    {
        ID = "ShowCharacter",
        Title = "Show Character",
        Category = "Camera",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "See your own body when you look down in first person."
    },
    {
        ID = "DepthOfField",
        Title = "Depth of Field",
        Category = "Camera",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Blurs what is far away or out of focus."
    },
    {
        ID = "ToggleSprint",
        Title = "Toggle Sprint",
        Category = "Controls",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Tap sprint to start and tap again to stop, instead of holding it."
    },
    {
        ID = "JoystickSprint",
        Title = "Joystick Sprint",
        Category = "Controls",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Touch screens: push the joystick all the way forward to run, in place of the sprint button."
    },
    {
        ID = "AutoOpenDoors",
        Title = "Auto-open Doors",
        Category = "Controls",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Touch screens: walk into a closed door to open it. Locked, exit and portal doors still need a tap."
    },
    {
        ID = "PingKey",
        Title = "Ping Key (Keyboard)",
        Category = "Controls",
        Type = "Option",
        Default = "C",
        Options = { "C", "X", "H", "K", "M", "Off" },
        InMatch = true,
        Description = "The key that pings the spot at your crosshair, for playing on a trackpad or without a mouse. Middle mouse always pings too."
    },
    {
        ID = "PingButton",
        Title = "Ping Button (Console)",
        Category = "Controls",
        Type = "Option",
        Default = "DPad Down",
        Options = { "DPad Down", "LB", "RB", "Off" },
        InMatch = true,
        Description = "The controller button that pings the spot at your crosshair. LB and RB also cycle your items."
    },
    {
        ID = "ToggleRecord",
        Title = "Toggle Record",
        Category = "Controls",
        Type = "Toggle",
        Default = false,
        DefaultForTouchOrGamepad = true,
        InMatch = true,
        Description = "Tap Record on the Parabolic Microphone to start and tap again to stop, instead of holding it. On by default on console and mobile."
    },
    {
        ID = "MobileIncenseButton",
        Title = "Incense Button (Mobile)",
        Category = "Controls",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Light the incense with a button in the mobile controls."
    },
    {
        ID = "EpilepsyMode",
        Title = "Epilepsy Mode",
        Category = "Accessibility",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "Turns off visuals that may trigger seizures, such as bright flashing."
    },
    {
        ID = "CameraTilt",
        Title = "Camera Tilt",
        Category = "Accessibility",
        Type = "Option",
        Default = "Full",
        Options = { "Full", "Reduced", "Off" },
        InMatch = true,
        Description = "How much the camera tilts as you turn and strafe. Reduced halves it; Off helps with motion sickness."
    },
    {
        ID = "CameraShake",
        Title = "Camera Shake",
        Category = "Accessibility",
        Type = "Option",
        Default = "Full",
        Options = { "Full", "Reduced", "Off" },
        InMatch = true,
        Description = "Shake from door slams, hunts and other events."
    },
    {
        ID = "ScreenRain",
        Title = "Rain on Screen",
        Category = "Accessibility",
        Type = "Toggle",
        Default = true,
        InMatch = true,
        Description = "Raindrops on the camera in wet weather."
    },
    {
        ID = "NightVisionGlitch",
        Title = "Night Vision Glitch",
        Category = "Accessibility",
        Type = "Option",
        Default = "Full",
        Options = { "Full", "Reduced" },
        InMatch = true,
        Description = "The flicker and static when night vision glitches."
    },
    {
        ID = "LobbyAutoAdd",
        Title = "Auto-add All Items",
        Category = "Lobby",
        Type = "Toggle",
        Default = false,
        LobbyOnly = true,
        Description = "Creating or returning to a lobby as host adds every item to the van."
    },
    {
        ID = "LobbyRetainContract",
        Title = "Keep Contract",
        Category = "Lobby",
        Type = "Toggle",
        Default = false,
        LobbyOnly = true,
        Description = "Returning from a match keeps the map, difficulty and challenges."
    },
    {
        ID = "BlockFriendAutoJoin",
        Title = "Approve Friends Before They Join",
        Category = "Lobby",
        Type = "Toggle",
        Default = false,
        LobbyOnly = true,
        Description = "Friends must be accepted before they join your lobby, and are not placed into it when they arrive."
    },
    {
        ID = "AutoEquipOwnedGamepasses",
        Title = "Auto-equip Owned Gamepasses",
        Category = "Gameplay",
        Type = "Toggle",
        Default = false,
        InMatch = true,
        Description = "When you spawn in the van, the Head Camera and Pocket Crucifix (if owned) equip without the van prompts. A change mid-match applies from your next spawn."
    }
}

for _, val in {
    "DoubleStamina",
    "NightVision",
    "HeadCamera",
    "SanityTracker",
    "ExtraItem",
    "VideoCameraApp",
    "PocketCrucifix"
} do
    local v1 = val:gsub("(%l)(%u)", "%1 %2")
    table.insert(
        t1.List,
        {
            ID = `DisableGamepass_{val}`,
            Title = `Disable {v1}`,
            Category = "Gamepasses",
            Type = "Toggle",
            Default = false,
            LobbyOnly = true
        }
    )
end

t1.ById = {}

for _, val in t1.List do
    t1.ById[val.ID] = val
end

function t1.IsInMatch(self: {[any]: any}) -- line: 387
    return self.InMatch == true and self.LobbyOnly ~= true
end

function t1.ResolveDefault(self: {[any]: any}, b1: boolean?) -- line: 392
    return if self.DefaultForTouchOrGamepad ~= nil and b1 then self.DefaultForTouchOrGamepad else self.Default
end

function t1.Validate(arg1, arg2) -- line: 401
    -- upvalues: t1 (copy)

    if typeof(arg1) ~= "string" then
        return nil
    end

    local v2 = t1.ById[arg1]

    if not v2 then
        return nil
    end

    if v2.Type == "Toggle" then
        return if typeof(arg2) == "boolean" then arg2 else nil
    end

    if v2.Type == "Option" then
        if typeof(arg2) == "string" and table.find(v2.Options, arg2) then
            return arg2
        end

        return nil
    end

    if v2.Type == "Input" then
        if typeof(arg2) ~= "string" or #arg2 > (v2.MaxLength or 64) then
            return nil
        end

        return arg2
    end

    if v2.Type == "Slider" then
        if typeof(arg2) ~= "number" or arg2 ~= arg2 then
            return nil
        end

        local alternative = v2.Min or 0
        local alternative_1 = v2.Max or 1
        local Step = v2.Step
        local clampedValue = math.clamp(arg2, alternative, alternative_1)

        if Step and Step > 0 then
            clampedValue = math.clamp(
                alternative + math.floor((clampedValue - alternative) / Step + 0.5) * Step,
                alternative,
                alternative_1
            )
        end

        return clampedValue
    end

    return nil
end

function t1.Normalize(s1: string, arg3, b2: boolean?) -- line: 438
    -- upvalues: t1 (copy)

    local v3 = t1.ById[s1]

    if not v3 then
        return arg3
    end

    if v3.Aliases and typeof(arg3) == "string" and v3.Aliases[arg3] then
        arg3 = v3.Aliases[arg3]
    end

    local v4 = t1.Validate(s1, arg3)

    if v4 == nil then
        return t1.ResolveDefault(v3, b2)
    end

    return v4
end

return t1
