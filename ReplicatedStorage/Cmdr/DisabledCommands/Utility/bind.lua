-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Decompiled with Krypton

local UserInputService = game:GetService("UserInputService")

return {
    Name = "bind",
    Aliases = {},
    Description = "Binds a command string to a key or mouse input.",
    Group = "DefaultUtil",
    Args = {
        {
            Type = "userInput ! bindableResource @ player",
            Name = "Input",
            Description = "The key or input type you'd like to bind the command to."
        },
        {
            Type = "command",
            Name = "Command",
            Description = "The command you want to run on this input"
        },
        {
            Type = "string",
            Name = "Arguments",
            Description = "The arguments for the command",
            Default = ""
        }
    },
    ClientRun = function(self, arg1, arg2, arg3) --[[ ClientRun ]] -- line: 27
        -- upvalues: UserInputService (copy)

        local CMDRBinds = self:GetStore("CMDR_Binds")
        local joinedText = arg2 .. " " .. arg3

        if CMDRBinds[arg1] then
            CMDRBinds[arg1]:Disconnect()
        end

        local Name = self:GetArgument(1).Type.Name

        if Name == "userInput" then
            CMDRBinds[arg1] = UserInputService.InputBegan:Connect(
                function(input: InputObject, gameProcessedEvent: boolean) -- line: 39
                    -- upvalues: arg1 (copy), self (copy), joinedText (ref)

                    if gameProcessedEvent then
                        return
                    end

                    if input.UserInputType == arg1 or input.KeyCode == arg1 then
                        self:Reply(
                            self.Dispatcher:EvaluateAndRun(
                                self.Cmdr.Util.RunEmbeddedCommands(self.Dispatcher, joinedText)
                            )
                        )
                    end
                end
            )
        else
            if Name == "bindableResource" then
                return "Unimplemented..."
            end

            if Name == "player" then
                CMDRBinds[arg1] = arg1.Chatted:Connect(function(arg4) -- line: 51
                    -- upvalues: self (copy), joinedText (ref), arg1 (copy)

                    local v1 = self.Cmdr.Util.RunEmbeddedCommands(
                        self.Dispatcher,
                        self.Cmdr.Util.SubstituteArgs(joinedText, { arg4 })
                    )
                    self:Reply(
                        ("%s $ %s : %s"):format(arg1.Name, v1, self.Dispatcher:EvaluateAndRun(v1)),
                        Color3.fromRGB(244, 92, 66)
                    )
                end)
            end
        end

        return "Bound command to input."
    end
}
