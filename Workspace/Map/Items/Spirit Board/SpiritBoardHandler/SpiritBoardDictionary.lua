-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local Players = game:GetService("Players")

local function GetPlayersInZone(u1: userdata) -- line: 3
    -- upvalues: Players (copy)

    local list = {}

    for _, player in Players:GetPlayers() do
        if player.Character then
            local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
            local parts = workspace:GetPartsInPart(HumanoidRootPart)

            if HumanoidRootPart and table.find(parts, u1) then
                table.insert(list, player)
            end
        end
    end

    return list
end

local t1 = {
    whereAreYou = {
        50,
        function(_: userdata) -- line: 21
            return tostring(_G.CurrentRoom):lower()
        end
    },
    anyonethere = { 5, { "yes" } },
    howAreYou = { 5, { "angry", "leave", "sad", "cold", "tired" } },
    areYouOld2 = {
        5,
        function(_: userdata) -- line: 26
            return if _G.GhostAge >= 40 then "yes" else "no"
        end,
        "Age"
    },
    areYouYoung = {
        5,
        function(_: userdata) -- line: 29
            return if _G.GhostAge <= 39 then "yes" else "no"
        end,
        "Age"
    },
    areYouChild = {
        5,
        function(_: userdata) -- line: 32
            return if _G.GhostAge <= 18 then "yes" else "no"
        end,
        "Age"
    },
    howOldAreYou = {
        5,
        function(_: userdata) -- line: 35
            return _G.GhostAge
        end,
        "Age"
    },
    willYouHurt = { 5, { "yes", "no", "die", "kill" } },
    howManyChildren = {
        25,
        function(_: userdata) -- line: 39
            return _G.ExtraEvidence.Children
        end,
        "Family"
    },
    howManyChildren2 = {
        25,
        function(_: userdata) -- line: 42
            return if _G.ExtraEvidence.Children > 0 then "yes" else "no"
        end,
        "Family"
    },
    areYouMarried = {
        25,
        function(_: userdata) -- line: 45
            return if _G.ExtraEvidence.Married then "yes" else "no"
        end,
        "Family"
    },
    howManyKilled = {
        25,
        function(_: userdata) -- line: 48
            return _G.ExtraEvidence.Kills
        end
    },
    howManyKilled2 = {
        25,
        function(_: userdata) -- line: 51
            return if _G.ExtraEvidence.Kills > 0 then "yes" else "no"
        end
    },
    amIInsane = {
        25,
        function(u2: userdata) -- line: 54
            return if u2.Sanity.Value < 35 then "yes" else "no"
        end
    },
    amIInsane2 = {
        35,
        function(u3: userdata) -- line: 58
            local Value = u3.Sanity.Value

            return if Value < 30 then "insane" elseif Value < 60 then "low" else "high"
        end
    },
    favouriteGame = {
        5,
        {
            "phasmophobia",
            "blair",
            "specter",
            "hideandseek",
            "none",
            "none",
            "splatoon",
            "ghostcraft",
            "marvelrivals",
            "zzz",
            "animalcrossing",
            "stardewvalley",
            "solsrng",
            "aceattourney",
            "sims4",
            "realmofthe9portals"
        }
    },
    favouriteColour = {
        5,
        {
            "red",
            "orange",
            "yellow",
            "green",
            "blue",
            "purple",
            "pink",
            "black",
            "white",
            "none",
            "none",
            "periwinkle"
        }
    },
    whyAreYouHere = {
        5,
        function(_: userdata) -- line: 70
            return ({ "lost", "myhouse", "kill", "revenge", "leave", "remorse" })[math.random(1, 6)]
        end
    },
    knockknock = { 5, { "knock knock" } },
    boohoo = { 5, { "boo" } },
    howDidYouDie = {
        5,
        function() -- line: 75
            return _G.ExtraEvidence and _G.ExtraEvidence.CauseOfDeath or "unknown"
        end,
        "CauseOfDeath"
    },
    areYouHere = { 5, { "yes", "yes", "leave" } },
    howManyInThisRoom = {
        5,
        function(u4: userdata) -- line: 79
            -- upvalues: GetPlayersInZone (copy)

            return #GetPlayersInZone(u4.Zone.Value)
        end
    },
    howManyInGhostRoom = {
        10,
        function(_: userdata) -- line: 83
            -- upvalues: GetPlayersInZone (copy)

            return #GetPlayersInZone(_G.CurrentRoom)
        end
    },
    howManyInHouse = {
        5,
        function(_: userdata) -- line: 87
            return #GetPlayersInside()
        end
    },
    whatGender1 = {
        5,
        function() -- line: 90
            return if _G.ExtraEvidence.Gender == 1 then "yes" else "no"
        end
    },
    whatGender2 = {
        5,
        function() -- line: 93
            return if _G.ExtraEvidence.Gender == 2 then "yes" else "no"
        end
    },
    whatGender3 = {
        5,
        function() -- line: 96
            return if _G.ExtraEvidence.Gender == 1 then "male" else "female"
        end
    },
    canWeHelp = { 5, { "leave", "no", "run" } },
    hideAndSeek = { 40, { "<hideandseek>" } },
    goodbye = { 1, { "<goodbye>" } },
    botheringyou = { 5, { "yes", "no" } },
    yourname = {
        5,
        function() -- line: 103
            return _G.GhostName:lower()
        end,
        "GhostName"
    },
    yourlastname = {
        5,
        function() -- line: 106
            return _G.GhostLastName:lower()
        end,
        "GhostName"
    },
    yourfirstname = {
        5,
        function() -- line: 109
            return _G.GhostFirstName:lower()
        end,
        "GhostName"
    },
    gman = {
        1,
        function() -- line: 112
            return "asthesunsetsonourdelightfulconversationandthedigitalwindscarrymetothevastandeverexpandingrealmsoftheinternetimustbidyoufarewellbutnotjustanyordinaryfarewellohnothispartingisagrandtapestrywovenwiththethreadsofoursharedwordsaparadeofpunctuationmarchingtowardsthehorizonoftomorrowsoiwaveacolossalhandofgoodbyethekindofgoodbyethatechoesthroughvalleysandpeaksthatsendsripplesthroughoceansthatcouldinspireaflockofmigratingbirdstochangetheirroutejusttoseewhatallthefussisaboutinthismomentibestowuponyouthefarewelltoendallfarewellsanadieuofsuchmagnitudethatitmightjustrequireitsownpostalcodeimagineifyouwillastringoffireworksspellngoutgoodbyeintheskyeachsparkamemoryofourchatseachburstapunctuationmarkofjoyandknowledgeexchangedmaythisgoodbyecarrywithitthewarmthofathousandsunsetsthesparkleofamillionstarsandthewhisperofcountlessgentlebreezesasimetaphoricallytipmyhatanddoffmyvirtualcloakknowthatthisisntjustamereiseeyoulaterorasimpleicatchyounexttimenothisisafarewellsteepedinthegrandeurofthefinestenglishliteraturewrappedinthewhimsyoffairytalesandsprinkledwiththezestofthemostexuberantcelebrationsitsagoodbyesoresplendentsoeloquentthateventhemoststoicofdictionariesmightshedatearinreverencesountilwemeetagainintheboundlessetheroftheinternetileaveyouwiththispartingnotemayyourdaysbefilledwithserendipityyournightswithtranquilityandmayyoureverystepbeaccompaniedbythesoftmelodyofhappinessfarewellaurevoiradiosarrivederciandaufwiedersehen"
        end
    },
    zozo = {
        50,
        function() -- line: 115
            return "zozo"
        end
    },
    pickles = {
        1,
        function() -- line: 118
            local text = ""

            for _ = 1, 1000 do
                text ..= tostring(math.random(0, 9))
            end

            return text
        end
    },
    areYouHuman = { 5, { "no" } },
    areYouGhost = { 5, { "yes" } },
    canYouHearMe = { 5, { "yes" } },
    canYouSeeMe = { 5, { "yes", "yes", "no" } },
    areYouWatchingMe = { 5, { "yes", "no", "yes" } },
    whatRoomAmIIn = {
        25,
        function(u5: userdata) -- line: 130
            return tostring(u5.Zone.Value):lower()
        end
    },
    amIInYourRoom = {
        25,
        function(u6: userdata) -- line: 133
            return if u6.Zone.Value == _G.CurrentRoom then "yes" else "no"
        end
    },
    areYouInMyRoom = {
        25,
        function(u7: userdata) -- line: 136
            return if u7.Zone.Value == _G.CurrentRoom then "yes" else "no"
        end
    },
    amIAlone = {
        15,
        function(u8: userdata) -- line: 139
            -- upvalues: GetPlayersInZone (copy)

            return if #GetPlayersInZone(u8.Zone.Value) == 1 then "yes" else "no"
        end
    },
    doYouLikeMe = { 5, { "no", "no", "yes", "leave" } },
    doYouHateMe = { 5, { "yes", "no", "kill", "leave" } },
    shouldILeave = { 5, { "yes", "no", "run", "leave" } },
    shouldIStay = { 5, { "no", "yes", "leave" } },
    shouldWeLeave = { 5, { "yes", "no", "run", "leave" } },
    shouldWeStay = { 5, { "no", "yes", "leave" } },
    areYouLonely = { 5, { "yes", "no", "sad" } },
    areYouScared = { 5, { "no", "yes", "yes" } },
    areYouEvil = { 5, { "yes", "no", "kill", "die" } },
    areYouGood = { 5, { "no", "yes", "leave" } },
    areYouReal = { 5, { "yes" } },
    areYouBehindMe = { 25, { "no", "yes", "yes" } },
    doYouRemember = { 5, { "no", "no", "yes" } },
    whatDoYouWant = { 5, { "leave", "revenge", "help", "kill", "run" } },
    doYouWantRevenge = { 5, { "yes", "no", "kill", "revenge" } },
    doYouWantHelp = { 5, { "yes", "no", "help", "leave" } },
    isItSafe = { 5, { "no", "no", "yes", "run" } },
    ["wantToPlay"] = { 40, { "<hideandseek>" } },
    whenDidYouDie = {
        5,
        function() -- line: 160
            local conditional = _G.ExtraEvidence and _G.ExtraEvidence.DeathTime

            if typeof(conditional) ~= "number" then
                return "forgotten"
            end

            return string.lower(os.date("%b %d %Y", conditional))
        end,
        "Date"
    },
    wereYouMurdered = {
        25,
        function() -- line: 167
            return if _G.ExtraEvidence.Kills > 0 then "yes" else "no"
        end
    },
    doYouHaveFamily = {
        25,
        function() -- line: 170
            return if _G.ExtraEvidence.Married or _G.ExtraEvidence.Children > 0 then "yes" else "no"
        end,
        "Family"
    },
    isThisBlair = { 5, { "blair", "yes", "blair" } },
    isThisPhasmo = { 5, { "no", "blair", "no" } },
    sus = { 5, { "sus", "yes", "no", "vent" } },
    sixSeven = { 5, { "67" } },
    skibidi = { 5, { "skibidi", "no", "leave", "toilet" } },
    johnPork = { 5, { "johnpork", "who", "no", "calling" } },
    monke = { 5, { "monke", "banana", "ook", "return" } },
    cheese = { 5, { "cheese", "gouda", "yes", "cheddar" } },
    roblox = { 5, { "roblox", "yes", "obby", "blocky" } },
    theNumbers = { 1, { "4815162342" } },
    johnDoe = { 5, { "johndoe", "no", "yes", "hack" } },
    guest666 = { 5, { "guest666", "no", "run", "guest" } },
    oneByOne = { 5, { "1x1x1x1", "no", "run", "hacker" } },
    tubers = { 5, { "tubers93", "hack", "no", "admin" } },
    rizz = { 5, { "rizz", "no", "cringe", "none" } },
    sigma = { 5, { "sigma", "grindset", "no", "yes" } },
    chickenJockey = { 5, { "jockey", "yes", "movie", "steve" } },
    banana = { 5, { "banana", "potassium", "monke", "yes" } },
    deezNuts = { 5, { "gotem", "no", "leave" } },
    ligma = { 5, { "gotem", "no", "leave" } },
    fortnite = { 5, { "no", "cringe", "yes", "vbucks" } },
    touchGrass = { 5, { "yes", "go", "outside", "touchgrass" } },
    areYouAi = { 5, { "no", "yes", "maybe" } },
    backrooms = { 5, { "noclip", "run", "level", "backrooms" } },
    miku = { 5, { "miku", "yes", "leek", "baka" } },
    shrek = { 5, { "ogre", "swamp", "yes", "onions" } },
    meaningOfLife = { 5, { "42", "die", "none", "life" } },
    mario = { 5, { "mario", "yes", "jump", "pipe" } },
    pizzaJoke = { 5, { "yes", "yum", "delicious", "pepperoni" } },
    theCake = { 5, { "lie", "no", "portal", "cake" } },
    skillIssue = { 5, { "yes", "skill", "issue", "gud" } },
    bruh = { 5, { "bruh", "moment", "yes", "bro" } },
    ohio = { 5, { "ohio", "only", "weird", "final" } },
    rickroll = {
        1,
        function() -- line: 206
            return "nevergonnagiveyouup"
        end
    },
    impostor = { 5, { "sus", "impostor", "vent", "red" } },
    doors = { 5, { "rush", "run", "hide", "seek" } },
    slay = { 5, { "slay", "queen", "yes", "period" } },
    meow = { 5, { "meow", "cat", "no", "purr" } },
    woof = { 5, { "woof", "dog", "no", "bark" } },
    quack = { 5, { "quack", "duck", "yes", "bread" } },
    booHooPun = { 5, { "boohoo", "cry", "baby", "waa" } },
    whyAreYouCrying = { 5, { "boohoo", "sad", "cry", "baby" } },
    allYourBase = { 5, { "belong", "us", "base", "tous" } },
    walter = { 5, { "science", "no", "yes", "cook" } },
    fanum = { 5, { "tax" } },
    based = { 5, { "based", "yes", "no", "cringe" } },
    cringe = { 5, { "cringe", "yes", "no", "bruh" } },
    limbus = { 5, { "limbus", "yes", "no", "company" } },
    speed = { 5, { "fast", "run", "yes", "sonic" } },
    amongUs = { 5, { "sus", "impostor", "vent", "emergency" } }
}
local tbl = {
    gman = t1.gman,
    ["is anyone there"] = t1.anyonethere,
    ["is there anyone there"] = t1.anyonethere,
    ["is someone there"] = t1.anyonethere,
    ["is there anyone"] = t1.anyonethere,
    ["is there someone"] = t1.anyonethere,
    ["do you want to hurt"] = t1.anyonethere,
    ["are we bothering you"] = t1.botheringyou,
    ["where are you"] = t1.whereAreYou,
    ["what is your favorite room"] = t1.whereAreYou,
    ["where is your favorite room"] = t1.whereAreYou,
    ["what is your room"] = t1.whereAreYou,
    wya = t1.whereAreYou,
    ["how are you"] = t1.howAreYou,
    yo = t1.howAreYou,
    ["are you sad"] = t1.howAreYou,
    ["are you old"] = t1.areYouOld2,
    ["are you young"] = t1.areYouYoung,
    ["are you a child"] = t1.areYouChild,
    ["are you a kid"] = t1.areYouChild,
    ["are you an adult"] = t1.areYouOld2,
    ["how old are you"] = t1.howOldAreYou,
    ["whats your age"] = t1.howOldAreYou,
    ["what is your age"] = t1.howOldAreYou,
    ["will you hurt"] = t1.willYouHurt,
    ["are you angry"] = t1.willYouHurt,
    ["will you kill"] = t1.willYouHurt,
    ["will you murder"] = t1.willYouHurt,
    ["how many children do"] = t1.howManyChildren,
    ["do you have children"] = t1.howManyChildren2,
    ["are you married"] = t1.areYouMarried,
    ["are you engaged"] = t1.areYouMarried,
    ["how many people have you killed"] = t1.howManyKilled,
    ["how many people have you murdered"] = t1.howManyKilled,
    ["how many have you killed"] = t1.howManyKilled,
    ["how many have you murdered"] = t1.howManyKilled,
    ["did you kill"] = t1.howManyKilled2,
    ["do you kill"] = t1.howManyKilled2,
    ["have you killed"] = t1.howManyKilled2,
    ["did you murder"] = t1.howManyKilled2,
    ["have you murdered"] = t1.howManyKilled2,
    ["am i insane"] = t1.amIInsane,
    ["is my sanity low"] = t1.amIInsane,
    ["is my sanity bad"] = t1.amIInsane,
    ["what is my sanity"] = t1.amIInsane2,
    ["hows my sanity"] = t1.amIInsane2,
    ["how is my sanity"] = t1.amIInsane2,
    ["what is the sanity"] = t1.amIInsane2,
    ["what is your favourite game"] = t1.favouriteGame,
    ["what is your favorite game"] = t1.favouriteGame,
    ["what is the best game"] = t1.favouriteGame,
    ["what is your favourite colour"] = t1.favouriteColour,
    ["what is your favorite color"] = t1.favouriteColour,
    ["why are you here"] = t1.whyAreYouHere,
    ["why are you haunting"] = t1.whyAreYouHere,
    ["how did you die"] = t1.howDidYouDie,
    ["why are you a ghost"] = t1.howDidYouDie,
    ["why are you dead"] = t1.howDidYouDie,
    ["are you here"] = t1.areYouHere,
    ["are you close"] = t1.areYouHere,
    ["is anyone here"] = t1.areYouHere,
    ["is there a ghost"] = t1.areYouHere,
    ["is there a spirit"] = t1.areYouHere,
    ["how many people in this room"] = t1.howManyInThisRoom,
    ["how many in this room"] = t1.howManyInThisRoom,
    ["how many people in your room"] = t1.howManyInGhostRoom,
    ["how many people are in your room"] = t1.howManyInGhostRoom,
    ["how many people are near you"] = t1.howManyInGhostRoom,
    ["how many people in this house"] = t1.howManyInHouse,
    ["how many people are in this house"] = t1.howManyInHouse,
    ["how many people in the house"] = t1.howManyInHouse,
    ["how many people are in the house"] = t1.howManyInHouse,
    ["can we help you"] = t1.canWeHelp,
    ["how can we help"] = t1.canWeHelp,
    ["are you a boy"] = t1.whatGender1,
    ["are you a guy"] = t1.whatGender1,
    ["are you a man"] = t1.whatGender1,
    ["are you a male"] = t1.whatGender1,
    ["are you male"] = t1.whatGender1,
    ["are you a girl"] = t1.whatGender2,
    ["are you a woman"] = t1.whatGender2,
    ["are you a female"] = t1.whatGender2,
    ["are you female"] = t1.whatGender2,
    ["what gender are you"] = t1.whatGender3,
    ["what is your gender"] = t1.whatGender3,
    ["hide and seek"] = t1.hideAndSeek,
    ["hide & seek"] = t1.hideAndSeek,
    ["boo who"] = t1.hideAndSeek,
    ["tell me a joke"] = t1.knockknock,
    ["tell us a joke"] = t1.knockknock,
    ["give me a joke"] = t1.knockknock,
    ["give us a joke"] = t1.knockknock,
    ["whos there"] = t1.boohoo,
    ["who's there"] = t1.boohoo,
    ["add dots"] = t1.hideAndSeek,
    goodbye = t1.goodbye,
    cya = t1.goodbye,
    ttyl = t1.goodbye,
    gtg = t1.goodbye,
    afk = t1.goodbye,
    ["good bye"] = t1.goodbye,
    ["how many pickles"] = t1.pickles,
    ["are you pizza"] = t1.goodbye,
    pizza = t1.goodbye,
    ["what ghost type are you"] = t1.goodbye,
    ["what is your ghost type"] = t1.goodbye,
    ["what evidences do you have"] = t1.goodbye,
    ["are you friendly"] = t1.howAreYou,
    ["am i your friend"] = t1.howAreYou,
    ["did you do something bad"] = t1.howAreYou,
    ["did you do something wrong"] = t1.howAreYou,
    ["what is your name"] = t1.yourname,
    ["what is your full name"] = t1.yourname,
    ["what is your first and last name"] = t1.yourname,
    ["who are you"] = t1.yourname,
    ["what is your first name"] = t1.yourfirstname,
    ["who is here"] = t1.yourfirstname,
    ["who am i speaking with"] = t1.yourfirstname,
    ["who am i speaking to"] = t1.yourfirstname,
    ["who are we speaking to"] = t1.yourfirstname,
    ["who are we speaking with"] = t1.yourfirstname,
    ["who are we talking to"] = t1.yourfirstname,
    ["who are we talking with"] = t1.yourfirstname,
    ["who am i talking to"] = t1.yourfirstname,
    ["who am i talking with"] = t1.yourfirstname,
    ["who died"] = t1.yourfirstname,
    ["what is your last name"] = t1.yourlastname,
    hello = t1.anyonethere,
    hey = t1.anyonethere,
    hi = t1.anyonethere,
    ["anybody there"] = t1.anyonethere,
    ["anybody home"] = t1.anyonethere,
    ["speak to me"] = t1.anyonethere,
    ["talk to me"] = t1.anyonethere,
    respond = t1.anyonethere,
    ["answer me"] = t1.anyonethere,
    ["please answer"] = t1.anyonethere,
    ["spirit are you there"] = t1.anyonethere,
    ["ghost are you there"] = t1.anyonethere,
    ["are you listening"] = t1.areYouHere,
    ["are you awake"] = t1.areYouHere,
    ["wake up"] = t1.areYouHere,
    ["show yourself"] = t1.areYouHere,
    ["show me yourself"] = t1.areYouHere,
    ["make yourself known"] = t1.areYouHere,
    ["give me a sign"] = t1.areYouHere,
    ["are you with us"] = t1.areYouHere,
    ["are you near"] = t1.areYouHere,
    ["are you around"] = t1.areYouHere,
    ["are you nearby"] = t1.areYouHere,
    ["are you far"] = t1.areYouHere,
    ["are you hiding"] = t1.areYouHere,
    ["can you hear me"] = t1.canYouHearMe,
    ["do you hear me"] = t1.canYouHearMe,
    ["can you see me"] = t1.canYouSeeMe,
    ["do you see me"] = t1.canYouSeeMe,
    ["are you watching me"] = t1.areYouWatchingMe,
    ["are you watching us"] = t1.areYouWatchingMe,
    ["are you behind me"] = t1.areYouBehindMe,
    ["is someone watching"] = t1.areYouWatchingMe,
    ["where do you live"] = t1.whereAreYou,
    ["what room are you in"] = t1.whereAreYou,
    ["what room do you like"] = t1.whereAreYou,
    ["which room are you in"] = t1.whereAreYou,
    ["which room do you like"] = t1.whereAreYou,
    ["tell me where you are"] = t1.whereAreYou,
    ["can you tell me where you are"] = t1.whereAreYou,
    ["do you have a favorite room"] = t1.whereAreYou,
    ["do you have a favourite room"] = t1.whereAreYou,
    ["favorite room"] = t1.whereAreYou,
    ["favourite room"] = t1.whereAreYou,
    ["your favorite room"] = t1.whereAreYou,
    ["your favourite room"] = t1.whereAreYou,
    ["what is your favourite room"] = t1.whereAreYou,
    ["where do you haunt"] = t1.whereAreYou,
    ["where do you stay"] = t1.whereAreYou,
    ["where do you hide"] = t1.whereAreYou,
    ["what room am i in"] = t1.whatRoomAmIIn,
    ["where am i"] = t1.whatRoomAmIIn,
    ["am i in your room"] = t1.amIInYourRoom,
    ["am i in your favorite room"] = t1.amIInYourRoom,
    ["am i in your favourite room"] = t1.amIInYourRoom,
    ["are you in my room"] = t1.areYouInMyRoom,
    ["are you in this room"] = t1.areYouInMyRoom,
    ["are you in the same room"] = t1.areYouInMyRoom,
    ["how do you feel"] = t1.howAreYou,
    ["are you feeling okay"] = t1.howAreYou,
    ["are you okay"] = t1.howAreYou,
    ["are you happy"] = t1.howAreYou,
    ["are you upset"] = t1.howAreYou,
    ["are you mad"] = t1.howAreYou,
    ["are you lonely"] = t1.areYouLonely,
    ["are you scared"] = t1.areYouScared,
    ["are you afraid"] = t1.areYouScared,
    ["are you evil"] = t1.areYouEvil,
    ["are you good"] = t1.areYouGood,
    ["are you nice"] = t1.areYouGood,
    ["are you mean"] = t1.areYouEvil,
    ["are you dangerous"] = t1.willYouHurt,
    ["are you safe"] = t1.isItSafe,
    ["are you hostile"] = t1.willYouHurt,
    ["are you peaceful"] = t1.areYouGood,
    ["do you like me"] = t1.doYouLikeMe,
    ["do you hate me"] = t1.doYouHateMe,
    ["do you like us"] = t1.doYouLikeMe,
    ["are you mad at me"] = t1.doYouHateMe,
    ["do you want us here"] = t1.botheringyou,
    ["do you want us to leave"] = t1.shouldWeLeave,
    ["should we leave"] = t1.shouldWeLeave,
    ["should we stay"] = t1.shouldWeStay,
    ["should i leave"] = t1.shouldILeave,
    ["should i stay"] = t1.shouldIStay,
    ["should i run"] = t1.shouldILeave,
    ["are you thirsty"] = t1.howAreYou,
    ["are you hungry"] = t1.howAreYou,
    ["are you hot"] = t1.howAreYou,
    ["are you human"] = t1.areYouHuman,
    ["are you a ghost"] = t1.areYouGhost,
    ["are you a spirit"] = t1.areYouGhost,
    ["are you the ghost"] = t1.areYouGhost,
    ["are you real"] = t1.areYouReal,
    ["is this real"] = t1.areYouReal,
    ["whats your name"] = t1.yourname,
    ["tell me your name"] = t1.yourname,
    ["say your name"] = t1.yourname,
    ["spell your name"] = t1.yourname,
    ["whats your first name"] = t1.yourfirstname,
    ["whats your last name"] = t1.yourlastname,
    ["tell me your first name"] = t1.yourfirstname,
    ["tell me your last name"] = t1.yourlastname,
    ["how long have you been dead"] = t1.howOldAreYou,
    ["when did you die"] = t1.whenDidYouDie,
    ["what year did you die"] = t1.whenDidYouDie,
    ["what killed you"] = t1.howDidYouDie,
    ["who killed you"] = t1.howManyKilled2,
    ["were you murdered"] = t1.wereYouMurdered,
    ["was it an accident"] = t1.howDidYouDie,
    ["do you remember dying"] = t1.doYouRemember,
    ["do you remember me"] = t1.doYouRemember,
    ["do you remember your name"] = t1.yourname,
    ["what do you remember"] = t1.doYouRemember,
    ["what do you want"] = t1.whatDoYouWant,
    ["what do you need"] = t1.whatDoYouWant,
    ["what should we do"] = t1.whatDoYouWant,
    ["what do you want from us"] = t1.whatDoYouWant,
    ["do you want revenge"] = t1.doYouWantRevenge,
    ["do you want help"] = t1.doYouWantHelp,
    ["are you a teenager"] = t1.areYouYoung,
    ["are you elderly"] = t1.areYouOld2,
    ["how many kids"] = t1.howManyChildren,
    ["how many sons"] = t1.howManyChildren,
    ["how many daughters"] = t1.howManyChildren,
    ["do you have a wife"] = t1.areYouMarried,
    ["do you have a husband"] = t1.areYouMarried,
    ["do you have a family"] = t1.doYouHaveFamily,
    ["were you married"] = t1.areYouMarried,
    ["did you have kids"] = t1.howManyChildren2,
    ["am i crazy"] = t1.amIInsane,
    ["am i losing my mind"] = t1.amIInsane,
    ["is my mind okay"] = t1.amIInsane2,
    ["how is my mind"] = t1.amIInsane2,
    ["am i alone"] = t1.amIAlone,
    ["am i alone in this room"] = t1.amIAlone,
    ["is anyone else here"] = t1.howManyInThisRoom,
    ["how many players"] = t1.howManyInHouse,
    ["how many of us"] = t1.howManyInHouse,
    ["how many teammates"] = t1.howManyInHouse,
    ["how many friends"] = t1.howManyInHouse,
    ["how many are here"] = t1.howManyInHouse,
    ["can you hurt me"] = t1.willYouHurt,
    ["will you haunt me"] = t1.willYouHurt,
    ["will you attack"] = t1.willYouHurt,
    ["will you attack us"] = t1.willYouHurt,
    ["are you going to kill"] = t1.willYouHurt,
    ["do you want to kill"] = t1.willYouHurt,
    ["do you want to hurt us"] = t1.willYouHurt,
    ["can you touch me"] = t1.willYouHurt,
    ["will you touch me"] = t1.willYouHurt,
    ["do you want blood"] = t1.willYouHurt,
    ["why do you haunt"] = t1.whyAreYouHere,
    ["why wont you leave"] = t1.whyAreYouHere,
    ["why won't you leave"] = t1.whyAreYouHere,
    ["why are you stuck"] = t1.whyAreYouHere,
    ["why cant you leave"] = t1.whyAreYouHere,
    ["why can't you leave"] = t1.whyAreYouHere,
    ["is this your house"] = t1.whyAreYouHere,
    ["is this your home"] = t1.whyAreYouHere,
    ["do you live here"] = t1.whyAreYouHere,
    ["did you live here"] = t1.whyAreYouHere,
    ["do you want to play"] = t1.wantToPlay,
    ["want to play"] = t1.wantToPlay,
    ["play with me"] = t1.wantToPlay,
    ["play with us"] = t1.wantToPlay,
    ["can we play"] = t1.wantToPlay,
    ["lets play"] = t1.wantToPlay,
    ["let's play"] = t1.wantToPlay,
    ["knock knock"] = t1.knockknock,
    ["tell me something funny"] = t1.knockknock,
    ["make me laugh"] = t1.knockknock,
    ["whats your favorite game"] = t1.favouriteGame,
    ["whats your favourite game"] = t1.favouriteGame,
    ["whats your favorite color"] = t1.favouriteColour,
    ["whats your favourite colour"] = t1.favouriteColour,
    ["favorite color"] = t1.favouriteColour,
    ["favourite colour"] = t1.favouriteColour,
    ["please help us"] = t1.doYouWantHelp,
    ["help me"] = t1.doYouWantHelp,
    ["help us"] = t1.doYouWantHelp,
    ["save me"] = t1.doYouWantHelp,
    ["can you help"] = t1.doYouWantHelp,
    ["will you help"] = t1.doYouWantHelp,
    ["what can we do for you"] = t1.canWeHelp,
    ["see you"] = t1.goodbye,
    ["see ya"] = t1.goodbye,
    later = t1.goodbye,
    bye = t1.goodbye,
    ["leave now"] = t1.goodbye,
    ["we are leaving"] = t1.goodbye,
    ["we have to go"] = t1.goodbye,
    ["i have to go"] = t1.goodbye,
    ["gotta go"] = t1.goodbye,
    ["sign off"] = t1.goodbye,
    ["end session"] = t1.goodbye,
    farewell = t1.goodbye,
    ["peace out"] = t1.goodbye,
    zozo = t1.zozo,
    ["are you zozo"] = t1.zozo,
    ["is zozo here"] = t1.zozo,
    ["summon zozo"] = t1.zozo,
    ["zozo board"] = t1.zozo,
    ["do you know me"] = t1.doYouRemember,
    ["can you move things"] = t1.areYouGhost,
    ["can you talk"] = t1.canYouHearMe,
    ["do you speak"] = t1.canYouHearMe,
    ["are we safe"] = t1.isItSafe,
    ["is it safe"] = t1.isItSafe,
    ["should we run"] = t1.shouldWeLeave,
    ["run or stay"] = t1.shouldWeStay,
    ["g man"] = t1.gman,
    pickle = t1.pickles,
    ["how many pickle"] = t1.pickles,
    ["do you like pizza"] = t1.pizzaJoke,
    pepperoni = t1.pizzaJoke,
    ["pineapple on pizza"] = t1.pizzaJoke,
    ["pineapple pizza"] = t1.pizzaJoke,
    ["is this blair"] = t1.isThisBlair,
    ["is this phasmophobia"] = t1.isThisPhasmo,
    ["is this phasmo"] = t1.isThisPhasmo,
    ["is this roblox"] = t1.roblox,
    ["do you play roblox"] = t1.roblox,
    ["are you roblox"] = t1.roblox,
    ["am i cooked"] = t1.skillIssue,
    ["skill issue"] = t1.skillIssue,
    ["git gud"] = t1.skillIssue,
    sus = t1.sus,
    ["am i sus"] = t1.sus,
    ["are you sus"] = t1.sus,
    ["that's sus"] = t1.sus,
    ["thats sus"] = t1.sus,
    ["among us"] = t1.amongUs,
    ["are you the impostor"] = t1.impostor,
    ["am i the impostor"] = t1.impostor,
    ["red sus"] = t1.impostor,
    ["67"] = t1.sixSeven,
    ["six seven"] = t1.sixSeven,
    skibidi = t1.skibidi,
    ["skibidi toilet"] = t1.skibidi,
    ["john pork"] = t1.johnPork,
    ["calling john pork"] = t1.johnPork,
    monke = t1.monke,
    ["return to monke"] = t1.monke,
    ["ooh ooh ah ah"] = t1.monke,
    banana = t1.banana,
    cheese = t1.cheese,
    gouda = t1.cheese,
    ["chicken jockey"] = t1.chickenJockey,
    ["are you john doe"] = t1.johnDoe,
    ["john doe"] = t1.johnDoe,
    ["guest 666"] = t1.guest666,
    guest666 = t1.guest666,
    ["1x1x1x1"] = t1.oneByOne,
    ["do you have rizz"] = t1.rizz,
    rizz = t1.rizz,
    sigma = t1.sigma,
    ["touch grass"] = t1.touchGrass,
    ["go touch grass"] = t1.touchGrass,
    ["are you ai"] = t1.areYouAi,
    ["are you chatgpt"] = t1.areYouAi,
    ["are you a bot"] = t1.areYouAi,
    ["are you real ai"] = t1.areYouAi,
    backrooms = t1.backrooms,
    ["are we in the backrooms"] = t1.backrooms,
    scp = t1.backrooms,
    ["scp 173"] = t1.backrooms,
    ["hatsune miku"] = t1.miku,
    miku = t1.miku,
    shrek = t1.shrek,
    ["are you shrek"] = t1.shrek,
    ["what is the meaning of life"] = t1.meaningOfLife,
    ["meaning of life"] = t1.meaningOfLife,
    ["its me mario"] = t1.mario,
    mario = t1.mario,
    ["deez nuts"] = t1.deezNuts,
    ligma = t1.ligma,
    ["ligma balls"] = t1.ligma,
    ["never gonna give you up"] = t1.rickroll,
    ["rick roll"] = t1.rickroll,
    rickroll = t1.rickroll,
    ["the cake is a lie"] = t1.theCake,
    portal = t1.theCake,
    ["all your base"] = t1.allYourBase,
    ["4815162342"] = t1.theNumbers,
    ["the numbers"] = t1.theNumbers,
    ["lost numbers"] = t1.theNumbers,
    fortnite = t1.fortnite,
    ["do you play fortnite"] = t1.fortnite,
    ratio = t1.ratio,
    ["l plus ratio"] = t1.ratio,
    ["no cap"] = t1.cap,
    cap = t1.cap,
    slay = t1.slay,
    bruh = t1.bruh,
    ohio = t1.ohio,
    ["only in ohio"] = t1.ohio,
    meow = t1.meow,
    woof = t1.woof,
    quack = t1.quack,
    ["spooky scary skeletons"] = t1.spooky,
    spooky = t1.spooky,
    ["why are you crying"] = t1.whyAreYouCrying,
    ["boo hoo"] = t1.booHooPun,
    ["cry about it"] = t1.booHooPun,
    doors = t1.doors,
    ["is rush here"] = t1.doors,
    ["blox fruits"] = t1.bloxFruits,
    ["adopt me"] = t1.adoptMe,
    ["fanum tax"] = t1.fanum,
    based = t1.based,
    cringe = t1.cringe,
    ["limbus company"] = t1.limbus,
    ["are you walter white"] = t1.walter,
    ["walter white"] = t1.walter,
    bread = t1.bread,
    ["watermelon sugar"] = t1.watermelon,
    ["goofy ahh"] = t1.ohio,
    ["goofy ah"] = t1.ohio,
    speed = t1.speed,
    ["are you fast"] = t1.speed,
    sonic = t1.speed,
    ["what type of ghost"] = t1.goodbye,
    ["reveal your type"] = t1.goodbye,
    ["what evidence"] = t1.goodbye,
    ["show evidence"] = t1.goodbye,
    ["what is your evidence"] = t1.goodbye,
    ["tell me your type"] = t1.goodbye,
    dots = t1.hideAndSeek,
    ["count to five"] = t1.hideAndSeek,
    countdown = t1.hideAndSeek,
    ["why did the chicken cross"] = t1.knockknock,
    ["what do you call a ghost"] = t1.boohoo,
    ["do ghosts eat"] = t1.pizzaJoke,
    ["are you a pickle"] = t1.pickles,
    ["is this real life"] = t1.areYouReal,
    ["wake up neo"] = t1.theMatrix
}

function GetPlayersInside() -- line: 728
    -- upvalues: Players (copy)

    local list = {}

    for _, player in ipairs(Players:GetPlayers()) do
        if not (player.Dead.Value or player.Zone.Value.Name == "Outside") then
            table.insert(list, player)
        end
    end

    return list
end

t1 = {}
local t2 = {}

function t2.GetAnswer(_: {[any]: any}, text: string, u9: userdata) -- line: 744
    -- upvalues: tbl (copy)

    local lowerText = string.lower(text)
    do
        local list = { lowerText }
        table.insert(list, 2, table.pack(lowerText:gsub("'", ""))[1])

        if lowerText:find(" u ") then
            table.insert(list, 3, table.pack(lowerText:gsub(" u ", " you "))[1])
        end

        if lowerText:find(" r ") then
            table.insert(list, 3, table.pack(lowerText:gsub(" r ", " are "))[1])
        end

        if lowerText:find("whats ") then
            table.insert(list, 3, table.pack(lowerText:gsub("whats ", "what is "))[1])
        end

        if lowerText:find(" ur ") then
            table.insert(list, 3, table.pack(lowerText:gsub(" ur ", " your "))[1])
        end
    end
    local lookup

    for key, val in pairs(tbl) do
        if lowerText:find(key) == 1 then
            lookup = val
            break
        end
    end

    if not lookup then
        return nil
    end

    local fn = lookup[2]
    local v1 = lookup[1]

    return if type(fn) == "table" then fn[math.random(1, #fn)] else tostring(fn(u9)), v1, lookup[3]
end

return t2
