-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

function getDate() -- line: 1
    return os.date("*t")
end

function isDecember() -- line: 5
    return getDate().month == 12
end

function isWinter() -- line: 10
    local date = getDate()

    return date.month == 12 or date.month == 1 or date.month == 2
end

function isSummer() -- line: 15
    local date = getDate()

    return date.month == 6 or date.month == 7 or date.month == 8
end

function isBlairtober() -- line: 20
    local date = getDate()

    return date.month == 10 or date.month == 11 and date.day <= 2
end

local Enabled = (if game.GameId == 2796598948 then 0 else DateTime.fromUniversalTime(
    2026,
    12,
    21,
    18,
    0,
    0
).UnixTimestamp) <= os.time()
local __index = {
    ["(Legacy) Roadhouse"] = {
        Description = "A suburban house with an acclaimed sinister uninvited guest. Find out if this is fact or hoax.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://11532036099",
        Enabled = false,
        LegacyMap = true,
        VIPAccess = true,
        RoomCount = 13,
        MapSize = "Small"
    },
    ["(Legacy) Finjito's"] = {
        Description = "What was once a 5 star restaurant turned foreclosed property with claims of strange behavior.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://11532038049",
        Enabled = false,
        LegacyMap = true,
        VIPAccess = true,
        RoomCount = 7,
        MapSize = "Small"
    },
    ["(Legacy) Farmhouse"] = {
        Description = "An old farm house built in the late 1800's is more recently in the news for it's coming and going of residents.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://138842079314591",
        Enabled = false,
        LegacyMap = true,
        VIPAccess = true,
        MinLevel = 5,
        RoomCount = 13,
        MapSize = "Small"
    },
    ["(Legacy) Stillhouse"] = {
        Description = "Even after a gruesome crime was committed here years back, the hallways that seem empty are always active.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://11532031671",
        Enabled = false,
        LegacyMap = true,
        VIPAccess = true,
        RoomCount = 16,
        MapSize = "Small"
    },
    ["(Legacy) Winter House"] = {
        Description = "A nice little cottage up in the woods far from any civilization, owners have left because of supposed paranormal activity.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://11712818551",
        Enabled = false,
        LegacyMap = true,
        VIPAccess = true,
        RoomCount = 11,
        MapSize = "Small"
    },
    ["(Legacy) Abandoned House"] = {
        Description = "A building now condemned, has been abandoned for years, still holds its' previous residents from centuries ago.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://79459640143872",
        Enabled = false,
        LegacyMap = true,
        VIPAccess = not Enabled,
        Model = "Abandoned House",
        MinLevel = 1,
        RoomCount = 18,
        MapSize = "Medium"
    },
    ["(Legacy) School"] = {
        Description = "This school has not been used for decades, all that roams the halls now are the spirits seeking for revenge.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://109144848488640",
        Enabled = not Enabled,
        LegacyMap = true,
        VIPAccess = not Enabled,
        Model = "School",
        MinLevel = 15,
        RoomCount = 24,
        MapSize = "Large"
    },
    ["The Backrooms"] = {
        Description = "You stepped through the wrong door. Now there are only yellow rooms, and none of them lead back.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://139695825605315",
        Enabled = false,
        VIPAccess = true,
        LegacyMap = true,
        Featured = true,
        RoomCount = 1,
        MapSize = "Large"
    },
    Roadhouse = {
        Description = "Every town has one house the kids dare each other to knock on. This is that house, and someone inside still answers.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://83488116505186",
        Enabled = true,
        RoomCount = 13,
        MapSize = "Small",
        AlwaysAvailable = true
    },
    Orphanage = {
        Description = "An old church orphanage was mysteriously found abandoned 5 years ago and now lays empty... or so we thought.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://90887543006886",
        Enabled = true,
        MinLevel = 15,
        RoomCount = 25,
        MapSize = "Large",
        AlwaysAvailable = true
    },
    Stillhouse = {
        Description = "A crime scene the town would rather forget. The thing that walks its hallways would rather you didn't come.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://137839438851534",
        Enabled = true,
        RoomCount = 19,
        MapSize = "Small",
        AlwaysAvailable = true
    },
    ["Juniper Street"] = {
        Description = "The family on Juniper Street left in a hurry and never sold. The house has kept itself busy since.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://138352265227072",
        Enabled = true,
        RoomCount = 10,
        MapSize = "Small",
        AlwaysAvailable = true
    },
    ["Frostwood Cabin"] = {
        Description = "Frostwood rents by the week. Nobody has made it past the third night.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://113542105756530",
        Enabled = if isWinter() then true else false,
        VIPAccess = true,
        SeasonalVIP = true,
        RoomCount = 11,
        MapSize = "Small",
        Featured = false
    },
    Campsite = {
        Description = "Still open for business! The owners would like you to know the last group's disappearance was unrelated.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://138986299901585",
        Enabled = true,
        MinLevel = 5,
        RoomCount = 23,
        MapSize = "Large",
        AlwaysAvailable = true
    },
    ["Camp Sapple"] = {
        Description = "An RV park of tents and trailers around one bathroom block. The last guests' campfires are still warm.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://96602796479652",
        Enabled = true,
        MinLevel = 0,
        RoomCount = 10,
        MapSize = "Small",
        AlwaysAvailable = true
    },
    ["St. Mont's Chapel"] = {
        Description = "The congregation of St. Mont's gathered for one last ritual. Whatever they called answered, and it never left.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://16670854130",
        Enabled = true,
        MinLevel = 5,
        RoomCount = 20,
        MapSize = "Medium",
        AlwaysAvailable = true
    },
    ["Area 51"] = {
        Description = "The government left in a hurry and took the records with them. They left one subject behind.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://104317749602566",
        Enabled = true,
        Testing = true,
        MinLevel = 15,
        RoomCount = 15,
        MapSize = "Large",
        AlwaysAvailable = true
    },
    ["The Aldridge Hotel"] = {
        Description = "Once the finest hotel in the city, the Aldridge was evacuated in a single night. Its most loyal guest never checked out.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://90591058465961",
        Enabled = true,
        MinLevel = 20,
        RoomCount = 41,
        MapSize = "Large",
        AlwaysAvailable = true
    },
    School = {
        Description = "This school has not been used for decades, all that roams the halls now are the spirits seeking for revenge.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://109144848488640",
        Enabled = Enabled,
        MinLevel = 15,
        RoomCount = 24,
        MapSize = "Large"
    },
    ["Abandoned House"] = {
        Description = "A building now condemned, has been abandoned for years, still holds its' previous residents from centuries ago.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://79459640143872",
        Enabled = Enabled,
        MinLevel = 1,
        RoomCount = 18,
        MapSize = "Medium"
    },
    ["Mulberry Lane"] = {
        Description = "Built in the early 1900s, the house on Mulberry Lane has a dark past. Every owner since has vanished.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://18989731433",
        Enabled = true,
        MinLevel = 1,
        RoomCount = 16,
        MapSize = "Small",
        AlwaysAvailable = true
    },
    ["Cape Bluebird"] = {
        Description = "A sunny getaway by the water, with an ocean view from every window. Ask the neighbours why it's always available.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://127595485101689",
        Enabled = if isSummer() then true else false,
        VIPAccess = true,
        SeasonalVIP = true,
        Featured = true,
        MinLevel = 1,
        RoomCount = 23,
        MapSize = "Small"
    },
    ["Dunwich Sanatorium"] = {
        Description = "The biggest contract on the books. Ninety-six rooms of peeling paint and rusted beds, and somewhere in them, the ghost.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://116015122426164",
        Enabled = true,
        Featured = false,
        MinLevel = 30,
        RoomCount = 96,
        MapSize = "Large",
        AlwaysAvailable = true
    },
    TemplateMap = {
        Description = "The LABS, where we COOK",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://16941439109",
        Enabled = true,
        Testing = true
    },
    ["The Wheatley House"] = {
        Description = "Nobody talks about the Wheatleys in town. The house will tell you itself if you stay long enough.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://129765083973932",
        Enabled = true,
        MinLevel = 5,
        RoomCount = 22,
        MapSize = "Medium",
        AlwaysAvailable = true
    },
    ["(Halloween) Juniper Street"] = {
        Description = "Juniper Street, dressed for Blairtober. Open from October 1 through November 2, 2026.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://116075203657114",
        Enabled = if isBlairtober() then true else false,
        Featured = true,
        RoomCount = 10,
        MapSize = "Small"
    },
    Random = {
        Description = "Feeling brave? Leave it to chance and find out where you're headed when the round starts.",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://13812111509",
        Enabled = true
    },
    ["[DEV] Happy Home"] = {
        Description = ":steamhappy:",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://5684990297",
        Enabled = true,
        Testing = true,
        DEV_MAP = true
    },
    ["[DEV] 25,000 Stairs"] = {
        Description = "oh boy i wonder what's at the top",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://91933101107528",
        Enabled = true,
        Testing = true,
        DEV_MAP = true
    },
    ["[DEV] Area 51"] = {
        Description = "survival the killer area 51",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://77482032673134",
        Enabled = true,
        Testing = true,
        DEV_MAP = true
    },
    ["[DEV] Doors Hotel"] = {
        Description = "Jeff welcomes you to the DOORS Hotel",
        AllowedDifficulties = { "Easy", "Medium", "Hard", "Nightmare", "Insanity" },
        Thumbnail = "rbxassetid://10799441537",
        Enabled = true,
        Testing = true,
        DEV_MAP = true
    }
}

for _, val in __index do
    val.CatalogEnabled = val.Enabled == true
end

for _, val in __index do
    if game.PlaceId ~= 7194374509 then
        break
    end

    val.Enabled = true
end

local t1 = {}

function t1.IsCatalogEnabled(self) -- line: 405
    return if self.CatalogEnabled ~= nil then self.CatalogEnabled == true else self.Enabled == true
end

function t1.IsDevMap(arg1) -- line: 412
    -- upvalues: __index (copy)

    local choice = if type(arg1) == "string" then __index[arg1] else arg1

    return type(choice) == "table" and choice.DEV_MAP == true
end

function t1.IsVIPCategoryMap(self) -- line: 421
    -- upvalues: t1 (copy)

    if self.VIPAccess ~= true then
        return false
    end

    if self.LegacyMap == true or self.VIPExclusive == true then
        return true
    end

    return not t1.IsCatalogEnabled(self)
end

setmetatable(t1, {
    __index = __index,
    __iter = function() --[[ __iter ]] -- line: 433
        -- upvalues: __index (copy)

        return next, __index, nil
    end
})

return t1
