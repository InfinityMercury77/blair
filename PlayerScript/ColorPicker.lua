-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- Original SourceAssetId: https://assetdelivery.roblox.com/v1/asset/?id=129330374348223

-- ! Source from the asset above; the game may have edited it since.

--[=[
--[[
🎨 Color Picker Module by Brambes230605
📅 December 17th, 2024

📚 More info and documentation: https://devforum.roblox.com/t/2772473

-- || Constructor || --
ColorPickerModule.new(): colorPicker
	Constructor to create a new ColorPicker object.

--|| Events ||--
ColorPicker.Opened
	Fires when the color picker is opened.

ColorPicker.Closed
	Fires when the color picker is closed.
	Parameters:
		- canceled (boolean): returns true if the colorpicker was closed using the cancel button or the :Cancel() method.

ColorPicker.Changed
	Fires when the color selection changes.
	Parameters:
		- updatedColor (Color3): The color it was changed to.

--|| Methods ||--
ColorPicker:Start()
	Opens the color picker.
	
ColorPicker:Cancel()
	Closes the color picker.
	
ColorPicker:SetColor(color: Color3)
	Sets the color of the color picker.
	
ColorPicker:GetColor(): Color3
	Returns the current color of the color picker
	
ColorPicker:Destroy()
	Destroys the color picker.
]]

export type ColorPicker = {
	currentColor: Color3,
	active: boolean,
	Opened: RBXScriptSignal,
	Closed: RBXScriptSignal,
	Changed: RBXScriptSignal,
	SetColor: (self: ColorPicker, color: Color3) -> (),
	GetColor: (self: ColorPicker) -> Color3,
	Start: (self: ColorPicker) -> (),
	Cancel: (self: ColorPicker) -> (),
	Destroy: (self: ColorPicker) -> (),
}

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ColorPicker"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

function updateColor(self, arg1: Color3 | number, arg2: number?, arg3: number?)
	
	if typeof(arg1) == "Color3" then
		self.hue, self.sat, self.val = arg1:ToHSV()
		self.currentColor = arg1
	elseif arg1 and arg2 and arg3 then
		self.hue = arg1 :: number
		self.sat = arg2 --or 0
		self.val = arg3 --or 0
		self.currentColor = Color3.fromHSV(self.hue, self.sat, self.val)
	end
	
	self.previewColor.BackgroundColor3 = self.currentColor
	
	local function updateTextBoxNumber(textBox: TextBox, value: number | string, multiplier: number?)
		local text: string
		if typeof(value) == "number" and multiplier then
			text = tostring(math.round(value * multiplier))
		else
			text = value :: string
		end
		textBox.Text = text
		textBox.PlaceholderText = text
	end

	updateTextBoxNumber(self.textBoxNumber.Hue, self.hue, 359)
	updateTextBoxNumber(self.textBoxNumber.Saturation, self.sat, 255)
	updateTextBoxNumber(self.textBoxNumber.Value, self.val, 255)

	updateTextBoxNumber(self.textBoxNumber.Red, self.currentColor.R, 255)
	updateTextBoxNumber(self.textBoxNumber.Green, self.currentColor.G, 255)
	updateTextBoxNumber(self.textBoxNumber.Blue, self.currentColor.B, 255)
	
	local hex = self.currentColor:ToHex()
	updateTextBoxNumber(self.textBoxNumber.HTML, hex)
	
	self.valUiGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)),
		ColorSequenceKeypoint.new(1, Color3.fromHSV(self.hue, self.sat, 1))
	})
	self.valueCursor.Position = UDim2.fromScale(0, 1 - self.val)
	self.colorCursor.Position = UDim2.fromScale(1 - self.hue, 1 - self.sat)
	
	self._Changed:Fire(self.currentColor)
end

local function cancelEyeDropper(self)
	self.isUsingEyeDropper = false

	self.eyeDropbutton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	self.eyeDropbutton.Text = "Eye drop"
	self.okButton.AutoButtonColor = true
	self.okButton.TextTransparency = 0
	self.cancelButton.AutoButtonColor = true
	self.cancelButton.TextTransparency = 0
end

local function cancelColorPicker(self)
	
	cancelEyeDropper(self)
	
	self.frame.Visible = false
	self.active = false
	
	self.currentColor = self.startColor
	updateColor(self, self.startColor)
	self._Changed:Fire(self.startColor)
	self._Closed:Fire(true)
	self.startColor = nil
end

local function startEyeDrop(self)
	self.isUsingEyeDropper = true
	
	local startColor = self.currentColor
	
	self.eyeDropbutton.BackgroundColor3 = Color3.new(1, 0.25, 0.25)
	self.eyeDropbutton.Text = "Cancel"
	self.okButton.AutoButtonColor = false
	self.okButton.TextTransparency = .5
	self.cancelButton.AutoButtonColor = false
	self.cancelButton.TextTransparency = .5
	
	local color

	while self.isUsingEyeDropper do
		
		local mousePos = UserInputService:GetMouseLocation()
		local guiElements = playerGui:GetGuiObjectsAtPosition(mousePos.X, mousePos.Y - GuiService.TopbarInset.Height)
		
		local validGuiElement
		
		if guiElements[1] then
			for _, guiElement in guiElements do
				if guiElement.BackgroundTransparency ~= 1 then
					validGuiElement = guiElement
					break
				end
			end
		end
		
		if validGuiElement then
			color = validGuiElement.BackgroundColor3
			updateColor(self, color)
		else
			local ray = workspace.CurrentCamera:ScreenPointToRay(mousePos.X, mousePos.Y - GuiService.TopbarInset.Height)
			local result = workspace:Raycast(ray.Origin, ray.Direction * 500)
			if result then
				color = result.Instance.Color
				updateColor(self, color)
			else
				-- out of range or aiming at the sky
				color = Color3.new(0, 0, 0)
				updateColor(self, color)
			end
		end
		
		if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and guiElements[1] ~= self.eyeDropbutton then
			local input = UserInputService.InputEnded:Wait()
			while input.UserInputType ~= Enum.UserInputType.MouseButton1 do
				input = UserInputService.InputEnded:Wait()
			end
			cancelEyeDropper(self)
		end
		task.wait()
	end
end

local function connectEvents(self)
	
	local function Update()
		local absoluteColorPos: Vector2 = self.colorButton.AbsolutePosition
		local absoluteColorSize: Vector2 = self.colorButton.AbsoluteSize
		self.min_x = absoluteColorPos.X
		self.max_x = absoluteColorPos.X + absoluteColorSize.X
		self.min_y = absoluteColorPos.Y + GuiService.TopbarInset.Height
		self.max_y = absoluteColorPos.Y + absoluteColorSize.Y + GuiService.TopbarInset.Height
	end

	self.colorButton:GetPropertyChangedSignal("AbsolutePosition"):Connect(Update)
	self.colorButton:GetPropertyChangedSignal("AbsoluteSize"):Connect(Update)
	GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(Update)

	self.colorButton.MouseButton1Down:Connect(function()

		while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and self.active do
			
			local mousePos = UserInputService:GetMouseLocation()

			local percent_x = 1 - math.clamp((mousePos.X - self.min_x) / (self.max_x - self.min_x), 0, 1)
			local percent_y = 1 - math.clamp((mousePos.Y - self.min_y) / (self.max_y - self.min_y), 0, 1)
			
			self.hue = percent_x
			self.sat = percent_y
			
			updateColor(self, self.hue, self.sat, self.val)
			task.wait()
		end
	end)
	
	local function dragValue()
		while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and self.active do
			
			local mousePos = UserInputService:GetMouseLocation()
			
			local percent = 1 - math.clamp((mousePos.Y - self.min_y) / (self.max_y - self.min_y), 0, 1)
			self.val = percent
			
			updateColor(self, self.hue, self.sat, self.val)
			task.wait()
		end
	end

	self.valueButton.MouseButton1Down:Connect(dragValue)
	self.valueCursor.TextButton.MouseButton1Down:Connect(dragValue)
	
	self.eyeDropbutton.Activated:Connect(function()
		if self.isUsingEyeDropper then
			cancelEyeDropper(self)
		else
			startEyeDrop(self)
		end
	end)

	self.okButton.Activated:Connect(function()
		if self.isUsingEyeDropper then return end
		self.frame.Visible = false
		self.active = false
		self._Closed:Fire(false)
	end)
	
	self.cancelButton.Activated:Connect(function()
		if self.isUsingEyeDropper then return end
		cancelColorPicker(self)
	end)
	
	local function ProcessText(enterPressed: boolean, number: string): number?
		local newNumber = tonumber(number)
		if not newNumber then
			updateColor(self, self.currentColor)
			return nil
		end
		return newNumber
	end
	
	self.textBoxNumber.Red.FocusLost:Connect(function(enterPressed: boolean)
		local r = ProcessText(enterPressed, self.textBoxNumber.Red.Text)
		if not r then return end
		r = math.clamp(r, 0, 255) / 255
		local g, b = self.currentColor.G, self.currentColor.B
		updateColor(self, Color3.new(r, g, b))
	end)
	
	self.textBoxNumber.Green.FocusLost:Connect(function(enterPressed: boolean)
		local g = ProcessText(enterPressed, self.textBoxNumber.Green.Text)
		if not g then return end
		g = math.clamp(g, 0, 255) / 255
		local r, b = self.currentColor.R, self.currentColor.B
		updateColor(self, Color3.new(r, g, b))
	end)
	
	self.textBoxNumber.Blue.FocusLost:Connect(function(enterPressed: boolean)
		local b = ProcessText(enterPressed, self.textBoxNumber.Blue.Text)
		if not b then return end
		b = math.clamp(b, 0, 255) / 255
		local r, g = self.currentColor.R, self.currentColor.G
		updateColor(self, Color3.new(r, g, b))
	end)
	
	self.textBoxNumber.Hue.FocusLost:Connect(function(enterPressed: boolean)
		local hue = ProcessText(enterPressed, self.textBoxNumber.Hue.Text)
		if not hue then return end
		self.hue = math.clamp(hue, 0, 359) / 359
		updateColor(self, self.hue, self.sat, self.val)
	end)
	
	self.textBoxNumber.Saturation.FocusLost:Connect(function(enterPressed: boolean)
		local sat = ProcessText(enterPressed, self.textBoxNumber.Saturation.Text)
		if not sat then return end
		self.sat = math.clamp(sat, 0, 255) / 255
		updateColor(self, self.hue, self.sat, self.val)
	end)
	
	self.textBoxNumber.Value.FocusLost:Connect(function(enterPressed: boolean)
		local val = ProcessText(enterPressed, self.textBoxNumber.Value.Text)
		if not val then return end
		self.val = math.clamp(val, 0, 255) / 255
		updateColor(self, self.hue, self.sat, self.val)
	end)
	
	self.textBoxNumber.HTML.FocusLost:Connect(function()
		local success, result = pcall(function()
			return Color3.fromHex(self.textBoxNumber.HTML.Text)
		end)
		if success then
			updateColor(self, result)
		else
			updateColor(self, self.currentColor)
		end
	end)
end

local ColorPicker = {}
ColorPicker.__index = ColorPicker

function ColorPicker.new(): ColorPicker
	local self = setmetatable({}, ColorPicker)
	
	self.startColor = nil
	self.currentColor = Color3.new(1, 1, 1)
	self.active = false
	self.isUsingEyeDropper = false
	
	self._Opened = Instance.new("BindableEvent")
	self._Closed = Instance.new("BindableEvent")
	self._Changed = Instance.new("BindableEvent")
	
	self.Opened = self._Opened.Event
	self.Closed = self._Closed.Event
	self.Changed = self._Changed.Event
	
	self.hue, self.sat, self.val = self.currentColor:ToHSV()
	
	self.frame = script.Main:Clone()
	self.frame.Name = tostring(#screenGui:GetChildren()+1)
	self.frame.Parent = screenGui
	self.sliders = self.frame.Sliders
	self.numeric = self.frame.Numeric
	
	self.previewColor = self.numeric.Preview
	self.eyeDropbutton = self.numeric.EyeDrop
	self.okButton = self.numeric.Ok
	self.cancelButton = self.numeric.Cancel
	self.textBoxNumber = self.numeric.TextBox
	self.colorButton = self.sliders.Color.Button
	self.colorCursor = self.sliders.Color.White.Cursor
	self.valueButton = self.sliders.Value.Button
	self.valueCursor = self.sliders.Value.Cursor
	self.valUiGradient = self.sliders.Value.UIGradient
	
	updateColor(self, self.currentColor)
	
	connectEvents(self)
	
	return self
end

function ColorPicker:SetColor(color: Color3)
	if not color then
		error("Argument 1 missing or nil", 2)
	elseif color and typeof(color) ~= "Color3" then
		error("Color3 expected got " .. typeof(color), 2)
	elseif color then
		self.hue, self.sat, self.val = color:ToHSV()
		updateColor(self, self.hue, self.sat, self.val)
	end
end

function ColorPicker:GetColor()
	return self.currentColor
end

function ColorPicker:Start()
	if self.active then return end
	self.startColor = self.currentColor
	self.frame.Visible = true
	self.active = true
	self._Opened:Fire()
end

function ColorPicker:Cancel()
	if not self.active then return end
	cancelColorPicker(self)
end

function ColorPicker:Destroy()
	self.active = false
	self._Changed:Destroy()
	self._Opened:Destroy()
	self._Closed:Destroy()
	self.frame:Destroy()
	setmetatable(self, nil)
end

return ColorPicker

]=]

-- Decompiled with Krypton

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local ColorPicker_ScreenGui = Instance.new("ScreenGui")
ColorPicker_ScreenGui.Name = "ColorPicker"
ColorPicker_ScreenGui.ResetOnSpawn = false
ColorPicker_ScreenGui.Parent = PlayerGui
ColorPicker_ScreenGui.DisplayOrder = 2

function updateColor(arg1, arg2, sat: number?, val: number?) -- line: 68
    if typeof(arg2) == "Color3" then
        arg1.hue, arg1.sat, arg1.val = arg2:ToHSV()
        arg1.currentColor = arg2
    elseif arg2 and sat and val then
        arg1.hue = arg2
        arg1.sat = sat
        arg1.val = val
        arg1.currentColor = Color3.fromHSV(arg1.hue, arg1.sat, arg1.val)
    end

    arg1.previewColor.BackgroundColor3 = arg1.currentColor

    local function updateTextBoxNumber(u1: userdata, arg3, n1: number?) -- line: 82
        local choice = if typeof(arg3) == "number" and n1 then tostring((math.round(arg3 * n1))) else arg3
        u1.Text = choice
        u1.PlaceholderText = choice
    end

    local Hue = arg1.textBoxNumber.Hue
    local Hue_1 = arg1.hue
    local v1 = if typeof(Hue_1) == "number" then tostring((math.round(Hue_1 * 359))) else Hue_1
    Hue.Text = v1
    Hue.PlaceholderText = v1
    Hue = arg1.textBoxNumber.Saturation
    Hue_1 = arg1.sat
    v1 = nil
    v1 = if typeof(Hue_1) == "number" then tostring((math.round(Hue_1 * 255))) else Hue_1
    Hue.Text = v1
    Hue.PlaceholderText = v1
    Hue = arg1.textBoxNumber.Value
    Hue_1 = arg1.val
    v1 = nil
    v1 = if typeof(Hue_1) == "number" then tostring((math.round(Hue_1 * 255))) else Hue_1
    Hue.Text = v1
    Hue.PlaceholderText = v1
    Hue = arg1.textBoxNumber.Red
    Hue_1 = arg1.currentColor.R
    v1 = nil
    v1 = if typeof(Hue_1) == "number" then tostring((math.round(Hue_1 * 255))) else Hue_1
    Hue.Text = v1
    Hue.PlaceholderText = v1
    Hue = arg1.textBoxNumber.Green
    Hue_1 = arg1.currentColor.G
    v1 = nil
    v1 = if typeof(Hue_1) == "number" then tostring((math.round(Hue_1 * 255))) else Hue_1
    Hue.Text = v1
    Hue.PlaceholderText = v1
    Hue = arg1.textBoxNumber.Blue
    Hue_1 = arg1.currentColor.B
    v1 = nil
    v1 = if typeof(Hue_1) == "number" then tostring((math.round(Hue_1 * 255))) else Hue_1
    Hue.Text = v1
    Hue.PlaceholderText = v1
    Hue = arg1.currentColor:ToHex()
    Hue_1 = arg1.textBoxNumber.HTML
    v1 = nil

    if typeof(Hue) ~= "number" then
    end

    Hue_1.Text = Hue
    Hue_1.PlaceholderText = Hue
    arg1.valUiGradient.Color = ColorSequence.new(
        {
            ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromHSV(arg1.hue, arg1.sat, 1))
        }
    )
    arg1.valueCursor.Position = UDim2.fromScale(0, 1 - arg1.val)
    arg1.colorCursor.Position = UDim2.fromScale(1 - arg1.hue, 1 - arg1.sat)
    arg1._Changed:Fire(arg1.currentColor)
end

local function cancelEyeDropper(arg4) -- line: 114
    arg4.isUsingEyeDropper = false
    arg4.eyeDropbutton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    arg4.eyeDropbutton.Text = "Eye drop"
    arg4.okButton.AutoButtonColor = true
    arg4.okButton.TextTransparency = 0
    arg4.cancelButton.AutoButtonColor = true
    arg4.cancelButton.TextTransparency = 0
end

local function cancelColorPicker(arg5) -- line: 125
    -- upvalues: cancelEyeDropper (copy)

    cancelEyeDropper(arg5)
    arg5.frame.Visible = false
    arg5.active = false
    arg5.currentColor = arg5.startColor
    updateColor(arg5, arg5.startColor)
    arg5._Changed:Fire(arg5.startColor)
    arg5._Closed:Fire(true)
    arg5.startColor = nil
end

local function startEyeDrop(arg6) -- line: 139
    -- upvalues: UserInputService (copy), PlayerGui (copy), GuiService (copy), cancelEyeDropper (copy)

    arg6.isUsingEyeDropper = true
    local _ = arg6.currentColor
    arg6.eyeDropbutton.BackgroundColor3 = Color3.new(1, 0.25, 0.25)
    arg6.eyeDropbutton.Text = "Cancel"
    arg6.okButton.AutoButtonColor = false
    arg6.okButton.TextTransparency = 0.5
    arg6.cancelButton.AutoButtonColor = false
    arg6.cancelButton.TextTransparency = 0.5

    while arg6.isUsingEyeDropper do
        local mouseLocation = UserInputService:GetMouseLocation()
        local guiObjects = PlayerGui:GetGuiObjectsAtPosition(
            mouseLocation.X,
            mouseLocation.Y - GuiService.TopbarInset.Height
        )
        local v2

        if guiObjects[1] then
            for _, val in guiObjects do
                if val.BackgroundTransparency ~= 1 then
                    v2 = val
                    break
                end
            end
        end

        if v2 then
            local BackgroundColor3 = v2.BackgroundColor3
            updateColor(arg6, BackgroundColor3)
        else
            local ray = workspace.CurrentCamera:ScreenPointToRay(
                mouseLocation.X,
                mouseLocation.Y - GuiService.TopbarInset.Height
            )
            local raycastResult = workspace:Raycast(ray.Origin, ray.Direction * 500)

            if raycastResult then
                local Color = raycastResult.Instance.Color
                updateColor(arg6, Color)
            else
                local color = Color3.new(0, 0, 0)
                updateColor(arg6, color)
            end
        end

        if
            UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
            and guiObjects[1] ~= arg6.eyeDropbutton
        then
            local v3 = UserInputService.InputEnded:Wait()

            while v3.UserInputType ~= Enum.UserInputType.MouseButton1 do
                v3 = UserInputService.InputEnded:Wait()
            end

            cancelEyeDropper(arg6)
        end

        task.wait()
    end
end

local function connectEvents(arg7) -- line: 196
    -- upvalues: GuiService (copy), UserInputService (copy), startEyeDrop (copy), cancelColorPicker (copy), cancelEyeDropper (copy)

    local function Update() -- line: 198
        -- upvalues: arg7 (copy), GuiService (copy)

        local AbsolutePosition = arg7.colorButton.AbsolutePosition
        local AbsoluteSize = arg7.colorButton.AbsoluteSize
        arg7.min_x = AbsolutePosition.X
        arg7.max_x = AbsolutePosition.X + AbsoluteSize.X
        arg7.min_y = AbsolutePosition.Y + GuiService.TopbarInset.Height
        arg7.max_y = AbsolutePosition.Y + AbsoluteSize.Y + GuiService.TopbarInset.Height
    end

    arg7.colorButton:GetPropertyChangedSignal("AbsolutePosition"):Connect(Update)
    arg7.colorButton:GetPropertyChangedSignal("AbsoluteSize"):Connect(Update)
    GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(Update)
    arg7.colorButton.MouseButton1Down:Connect(function() -- line: 211
        -- upvalues: UserInputService (copy), arg7 (copy)

        while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and arg7.active do
            local mouseLocation = UserInputService:GetMouseLocation()
            local hue = 1 - math.clamp(
                (mouseLocation.X - arg7.min_x) / (arg7.max_x - arg7.min_x),
                0,
                1
            )
            local sat = 1 - math.clamp(
                (mouseLocation.Y - arg7.min_y) / (arg7.max_y - arg7.min_y),
                0,
                1
            )
            arg7.hue = hue
            arg7.sat = sat
            updateColor(arg7, arg7.hue, arg7.sat, arg7.val)
            task.wait()
        end
    end)

    local function dragValue() -- line: 228
        -- upvalues: UserInputService (copy), arg7 (copy)

        while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and arg7.active do
            arg7.val = 1 - math.clamp(
                (UserInputService:GetMouseLocation().Y - arg7.min_y) / (arg7.max_y - arg7.min_y),
                0,
                1
            )
            updateColor(arg7, arg7.hue, arg7.sat, arg7.val)
            task.wait()
        end
    end

    arg7.valueButton.MouseButton1Down:Connect(dragValue)
    arg7.valueCursor.TextButton.MouseButton1Down:Connect(dragValue)
    arg7.eyeDropbutton.Activated:Connect(function() -- line: 244
        -- upvalues: arg7 (copy), startEyeDrop (copy), cancelEyeDropper (copy)

        if arg7.isUsingEyeDropper then
            cancelEyeDropper(arg7)
        else
            startEyeDrop(arg7)
        end
    end)
    arg7.okButton.Activated:Connect(function() -- line: 252
        -- upvalues: arg7 (copy)

        if arg7.isUsingEyeDropper then
            return
        end

        arg7.frame.Visible = false
        arg7.active = false
        arg7._Closed:Fire(false)
    end)
    arg7.cancelButton.Activated:Connect(function() -- line: 259
        -- upvalues: arg7 (copy), cancelColorPicker (copy)

        if arg7.isUsingEyeDropper then
            return
        end

        cancelColorPicker(arg7)
    end)

    local function ProcessText(_: boolean, s1: string) -- line: 264
        -- upvalues: arg7 (copy)

        local num = tonumber(s1)

        if not num then
            updateColor(arg7, arg7.currentColor)

            return nil
        end

        return num
    end

    arg7.textBoxNumber.Red.FocusLost:Connect(function(_: boolean) -- line: 273
        -- upvalues: arg7 (copy)

        local num = tonumber(arg7.textBoxNumber.Red.Text)
        local v4

        if not num then
            updateColor(arg7, arg7.currentColor)
            v4 = nil
        else
            v4 = num
        end

        if not v4 then
            return
        end

        local quotient = math.clamp(v4, 0, 255) / 255
        local G = arg7.currentColor.G
        local B = arg7.currentColor.B
        updateColor(arg7, Color3.new(quotient, G, B))
    end)
    arg7.textBoxNumber.Green.FocusLost:Connect(function(_: boolean) -- line: 281
        -- upvalues: arg7 (copy)

        local num = tonumber(arg7.textBoxNumber.Green.Text)
        local v5

        if not num then
            updateColor(arg7, arg7.currentColor)
            v5 = nil
        else
            v5 = num
        end

        if not v5 then
            return
        end

        local quotient = math.clamp(v5, 0, 255) / 255
        local R = arg7.currentColor.R
        local B = arg7.currentColor.B
        updateColor(arg7, Color3.new(R, quotient, B))
    end)
    arg7.textBoxNumber.Blue.FocusLost:Connect(function(_: boolean) -- line: 289
        -- upvalues: arg7 (copy)

        local num = tonumber(arg7.textBoxNumber.Blue.Text)
        local v6

        if not num then
            updateColor(arg7, arg7.currentColor)
            v6 = nil
        else
            v6 = num
        end

        if not v6 then
            return
        end

        local quotient = math.clamp(v6, 0, 255) / 255
        local R = arg7.currentColor.R
        local G = arg7.currentColor.G
        updateColor(arg7, Color3.new(R, G, quotient))
    end)
    arg7.textBoxNumber.Hue.FocusLost:Connect(function(_: boolean) -- line: 297
        -- upvalues: arg7 (copy)

        local num = tonumber(arg7.textBoxNumber.Hue.Text)
        local v7

        if not num then
            updateColor(arg7, arg7.currentColor)
            v7 = nil
        else
            v7 = num
        end

        if not v7 then
            return
        end

        arg7.hue = math.clamp(v7, 0, 359) / 359
        updateColor(arg7, arg7.hue, arg7.sat, arg7.val)
    end)
    arg7.textBoxNumber.Saturation.FocusLost:Connect(function(_: boolean) -- line: 304
        -- upvalues: arg7 (copy)

        local num = tonumber(arg7.textBoxNumber.Saturation.Text)
        local v8

        if not num then
            updateColor(arg7, arg7.currentColor)
            v8 = nil
        else
            v8 = num
        end

        if not v8 then
            return
        end

        arg7.sat = math.clamp(v8, 0, 255) / 255
        updateColor(arg7, arg7.hue, arg7.sat, arg7.val)
    end)
    arg7.textBoxNumber.Value.FocusLost:Connect(function(_: boolean) -- line: 311
        -- upvalues: arg7 (copy)

        local num = tonumber(arg7.textBoxNumber.Value.Text)
        local v9

        if not num then
            updateColor(arg7, arg7.currentColor)
            v9 = nil
        else
            v9 = num
        end

        if not v9 then
            return
        end

        arg7.val = math.clamp(v9, 0, 255) / 255
        updateColor(arg7, arg7.hue, arg7.sat, arg7.val)
    end)
    arg7.textBoxNumber.HTML.FocusLost:Connect(function() -- line: 318
        -- upvalues: arg7 (copy)

        local Success, Result = pcall(function() -- line: 319
            -- upvalues: arg7 (copy)

            return Color3.fromHex(arg7.textBoxNumber.HTML.Text)
        end)

        if Success then
            updateColor(arg7, Result)
        else
            updateColor(arg7, arg7.currentColor)
        end
    end)
end

local instance = {}
instance.__index = instance

function instance.new() -- line: 333
    -- upvalues: instance (copy), ColorPicker_ScreenGui (copy), connectEvents (copy)

    local t1 = setmetatable({}, instance)
    t1.startColor = nil
    t1.currentColor = Color3.new(1, 1, 1)
    t1.active = false
    t1.isUsingEyeDropper = false
    t1._Opened = Instance.new("BindableEvent")
    t1._Closed = Instance.new("BindableEvent")
    t1._Changed = Instance.new("BindableEvent")
    t1.Opened = t1._Opened.Event
    t1.Closed = t1._Closed.Event
    t1.Changed = t1._Changed.Event
    t1.hue, t1.sat, t1.val = t1.currentColor:ToHSV()
    t1.frame = script.Main:Clone()
    t1.frame.Name = tostring(#ColorPicker_ScreenGui:GetChildren() + 1)
    t1.frame.Parent = ColorPicker_ScreenGui
    t1.sliders = t1.frame.Sliders
    t1.numeric = t1.frame.Numeric
    t1.previewColor = t1.numeric.Preview
    t1.eyeDropbutton = t1.numeric.EyeDrop
    t1.okButton = t1.numeric.Ok
    t1.cancelButton = t1.numeric.Cancel
    t1.textBoxNumber = t1.numeric.TextBox
    t1.colorButton = t1.sliders.Color.Button
    t1.colorCursor = t1.sliders.Color.White.Cursor
    t1.valueButton = t1.sliders.Value.Button
    t1.valueCursor = t1.sliders.Value.Cursor
    t1.valUiGradient = t1.sliders.Value.UIGradient
    updateColor(t1, t1.currentColor)
    connectEvents(t1)

    return t1
end

function instance.SetColor(self: {[any]: any}, u2: Color3) -- line: 375
    if not u2 then
        error("Argument 1 missing or nil", 2)
    elseif typeof(u2) ~= "Color3" then
        error("Color3 expected got " .. typeof(u2), 2)
    else
        self.hue, self.sat, self.val = u2:ToHSV()
        updateColor(self, self.hue, self.sat, self.val)
    end
end

function instance.GetColor(self) -- line: 386
    return self.currentColor
end

function instance.Start(self) -- line: 390
    if self.active then
        return
    end

    self.startColor = self.currentColor
    self.frame.Visible = true
    self.active = true
    self._Opened:Fire()
end

function instance.Cancel(self) -- line: 398
    -- upvalues: cancelColorPicker (copy)

    if not self.active then
        return
    end

    cancelColorPicker(self)
end

function instance.Destroy(self) -- line: 403
    self.active = false
    self._Changed:Destroy()
    self._Opened:Destroy()
    self._Closed:Destroy()
    self.frame:Destroy()
    setmetatable(self, nil)
end

return instance
