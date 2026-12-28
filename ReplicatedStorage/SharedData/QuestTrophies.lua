-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local t1 = {}
t1.ResearchAssistantDays = 10
t1.EmployeeDays = 20

function t1.Earned(self: {[any]: any}, n1: number, n2: number) -- line: 15
    local list = {}

    if n1 >= self.ResearchAssistantDays then
        table.insert(list, "ResearchAssistant")
    end

    if n2 >= self.EmployeeDays then
        table.insert(list, "EmployeeOfTheMonth")
    end

    return list
end

return t1
