-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local dictionary = {
    ["Boo-Boo Doll"] = "Boo-Boo Doll",
    ["Burning Crucifix"] = "Burning Crucifix",
    ["Cursed Object"] = "Cursed Object",
    ["Dead Body"] = "Dead Body",
    ["Dirty Water"] = "Dirty Water",
    Ghost = "Ghost",
    ["Disturbed Salt"] = "Disturbed Salt",
    ["UV Footprint"] = "UV Footprint",
    ["UV Fingerprint"] = "UV Fingerprint",
    ["UV Handprint"] = "UV Handprint",
    ["Written In Book"] = "Written In Book",
    ["Extinguished Candle"] = "Extinguished Candle",
    ["Crying Ghost"] = "Crying Ghost",
    Mist = "Mist",
    ["EMF 5"] = "EMF 5",
    ["EMF Reading"] = "EMF Reading",
    ["Smashed EMF Reader"] = "Smashed EMF Reader",
    ["Krasue Head"] = "Krasue Head",
    ["Rocking Chair"] = "Rocking Chair",
    ["Broken Glass"] = "Broken Glass",
    ["TV Static"] = "TV Static",
    ["Ghost Orb"] = "Ghost Orb",
    ["SLS Anomaly"] = "SLS Anomaly",
    ["Job Application"] = "Job Application"
}
setmetatable(dictionary, {
    __index = function(_: {[any]: any}, arg1) --[[ __index ]] -- line: 31
        if arg1 == "" then
            return
        end

        warn("'" .. tostring(arg1) .. "' is not a valid Photo Camera SubjectType!")
    end
})

return dictionary
