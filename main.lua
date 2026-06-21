--[[
	WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk!
]]

local Fluent = loadstring(game:HttpGet("https://github.com/StyearX/Fluent-Modded/releases/download/Fluent/FluentPro"))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")

local function CreateButton(ButtonName, Name, Size1, Size2, ScriptLogic, CircleMode)
        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = ButtonName
        screenGui.Parent = LocalPlayer.PlayerGui
        screenGui.ResetOnSpawn = false
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

        local frame = Instance.new("Frame")
        frame.Name = ButtonName
        frame.Size = UDim2.new(Size1, 0, Size2, 0)
        frame.Position = UDim2.new(0.5 - Size1 / 2, 0, 0.5 - Size2 / 2, 0)
        frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        frame.BackgroundTransparency = 0.5
        frame.Parent = screenGui

        local frameCorner = Instance.new("UICorner")
        frameCorner.CornerRadius = UDim.new(0, 4)
        frameCorner.Parent = frame

        local stroke = Instance.new("UIStroke")
        stroke.Thickness = 3
        stroke.Transparency = 0.8
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Parent = frame

        local innerFrame = Instance.new("Frame")
        innerFrame.Size = UDim2.new(1, 6, 1, 6)
        innerFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        innerFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        innerFrame.BackgroundTransparency = 1
        innerFrame.Parent = frame

        local innerFrameCorner = Instance.new("UICorner")
        innerFrameCorner.CornerRadius = UDim.new(0, 4)
        innerFrameCorner.Parent = innerFrame

        local innerStroke = Instance.new("UIStroke")
        innerStroke.Thickness = 2
        innerStroke.Transparency = 0.6
        innerStroke.Color = Color3.fromRGB(0, 0, 0)
        innerStroke.Parent = innerFrame

        local button = Instance.new("TextButton")
        button.Size = UDim2.new(0.8, 0, 0.8, 0)
        button.Position = UDim2.new(0.5, 0, 0.5, 0)
        button.AnchorPoint = Vector2.new(0.5, 0.5)
        button.BackgroundTransparency = 1
        button.Text = Name
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.TextTransparency = 0.7
        button.TextScaled = true
        button.Font = Enum.Font.GothamBold
        button.Parent = frame

        local toggle = Instance.new("TextButton")
        toggle.Size = UDim2.new(0, 28, 0, 28)
        toggle.Position = UDim2.new(1, 6, 0.5, -14)
        toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        toggle.Text = "○"
        toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        toggle.Visible = false
        toggle.Parent = frame
        Instance.new("UICorner", toggle).CornerRadius = UDim.new(1, 0)

        local originalSize = UDim2.new(Size1, 0, Size2, 0)
        local holding, holdStart, hideAt = false, 0, 0

        frame:SetAttribute("IsCircle", false)
        local isCircle = CircleMode ~= nil and CircleMode or frame:GetAttribute("IsCircle")

        local function applyShape(circle)
                frame:SetAttribute("IsCircle", circle)
                if circle then
                        local s = math.min(frame.AbsoluteSize.X, frame.AbsoluteSize.Y)
                        frame.Size = UDim2.new(0, s, 0, s)
                        button.TextWrapped = true
                        button.TextScaled = true
                        button.TextSize = math.floor(s * 0.45)
                        frameCorner.CornerRadius = UDim.new(1, 0)
                        innerFrameCorner.CornerRadius = UDim.new(1, 0)
                        toggle.Text = "▢"
                else
                        frame.Size = originalSize
                        button.TextWrapped = false
                        button.TextScaled = true
                        button.TextSize = 14
                        frameCorner.CornerRadius = UDim.new(0, 4)
                        innerFrameCorner.CornerRadius = UDim.new(0, 4)
                        toggle.Text = "○"
                end
        end

        applyShape(isCircle)

        task.spawn(function()
                while task.wait(0.25) do
                        if not frame.Parent then break end
                        if toggle.Visible and tick() - hideAt >= 10 then toggle.Visible = false end
                end
        end)

        button.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        holding = true
                        holdStart = tick()
                end
        end)

        button.InputEnded:Connect(function(i)
                if holding and (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
                        holding = false
                        if tick() - holdStart >= 0.6 then
                                toggle.Visible = true
                                hideAt = tick()
                        end
                end
        end)

        toggle.MouseButton1Click:Connect(function()
                hideAt = tick()
                applyShape(not frame:GetAttribute("IsCircle"))
        end)

        if ScriptLogic then
                button.Activated:Connect(function()
                        ScriptLogic(button)
                end)
        end

        local function MakeDraggable(topbar, obj)
                local dragging = false
                local dragInput = nil
                local dragStart = nil
                local startPos = nil
                local holdTime = 2
                local holdToken = 0
                local holding2 = false

                topbar.InputBegan:Connect(function(input)
                        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                                dragging = true
                                dragStart = input.Position
                                startPos = obj.Position
                                holding2 = true
                                holdToken = holdToken + 1
                                local token = holdToken
                                task.delay(holdTime, function()
                                        if holding2 and token == holdToken then
                                                obj:SetAttribute("Locked", not obj:GetAttribute("Locked"))
                                                holding2 = false
                                        end
                                end)
                                input.Changed:Connect(function()
                                        if input.UserInputState == Enum.UserInputState.End then
                                                dragging = false
                                                holding2 = false
                                        end
                                end)
                        end
                end)

                topbar.InputChanged:Connect(function(input)
                        if not dragStart then return end
                        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                                dragInput = input
                        end
                end)

                UserInputService.InputChanged:Connect(function(input)
                        if input == dragInput and dragging and not obj:GetAttribute("Locked") then
                                local delta = input.Position - dragStart
                                obj.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
                        end
                end)
        end

        MakeDraggable(button, frame)

        return frame, button, applyShape
end

local floatingGui = nil
local floatingBtn = nil

Fluent:RegisterCustomTheme("NeonBlue", {
        Accent = Color3.fromRGB(0, 180, 255),
        AcrylicMain = Color3.fromRGB(10, 14, 28),
        AcrylicBorder = Color3.fromRGB(0, 100, 180),
        AcrylicGradient = ColorSequence.new(Color3.fromRGB(10, 14, 28), Color3.fromRGB(5, 8, 20)),
        AcrylicNoise = 0.75,
        TitleBarLine = Color3.fromRGB(0, 100, 180),
        Tab = Color3.fromRGB(15, 22, 48),
        Element = Color3.fromRGB(12, 18, 40),
        ElementBorder = Color3.fromRGB(0, 80, 160),
        InElementBorder = Color3.fromRGB(0, 120, 220),
        ElementTransparency = 0.82,
        ToggleSlider = Color3.fromRGB(20, 30, 70),
        ToggleToggled = Color3.fromRGB(0, 180, 255),
        SliderRail = Color3.fromRGB(20, 30, 70),
        DropdownFrame = Color3.fromRGB(10, 16, 36),
        DropdownHolder = Color3.fromRGB(6, 10, 24),
        DropdownBorder = Color3.fromRGB(0, 80, 160),
        DropdownOption = Color3.fromRGB(14, 22, 50),
        Keybind = Color3.fromRGB(14, 22, 50),
        Input = Color3.fromRGB(8, 14, 32),
        InputFocused = Color3.fromRGB(4, 8, 20),
        InputIndicator = Color3.fromRGB(0, 120, 220),
        Dialog = Color3.fromRGB(6, 10, 24),
        DialogHolder = Color3.fromRGB(4, 8, 20),
        DialogHolderLine = Color3.fromRGB(0, 70, 140),
        DialogButton = Color3.fromRGB(10, 16, 38),
        DialogButtonBorder = Color3.fromRGB(0, 80, 160),
        DialogBorder = Color3.fromRGB(0, 80, 160),
        DialogInput = Color3.fromRGB(8, 14, 32),
        DialogInputLine = Color3.fromRGB(0, 120, 220),
        Text = Color3.fromRGB(230, 245, 255),
        SubText = Color3.fromRGB(120, 170, 220),
        Hover = Color3.fromRGB(20, 36, 80),
        HoverChange = 0.05,
        ShineEnabled = true,
        StrokeShine = true,
        StrokeDark = Color3.fromRGB(0, 60, 130),
        Shine = {
                Speed = 0.5,
                RotationSpeed = 18,
                ColorSequence = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 80, 160)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 180, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 80, 160)),
                }),
        },
        ButtonGradient = {
                Background = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 30, 80)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 10, 40)),
                }),
                Stroke = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 120, 220)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 180, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 120, 220)),
                }),
        },
})

Fluent:RegisterCustomTheme("EmeraldDark", {
        Accent = Color3.fromRGB(0, 220, 120),
        AcrylicMain = Color3.fromRGB(8, 20, 14),
        AcrylicBorder = Color3.fromRGB(0, 140, 70),
        AcrylicGradient = ColorSequence.new(Color3.fromRGB(8, 20, 14), Color3.fromRGB(4, 12, 8)),
        AcrylicNoise = 0.7,
        TitleBarLine = Color3.fromRGB(0, 140, 70),
        Tab = Color3.fromRGB(10, 28, 18),
        Element = Color3.fromRGB(8, 22, 14),
        ElementBorder = Color3.fromRGB(0, 110, 55),
        InElementBorder = Color3.fromRGB(0, 180, 90),
        ElementTransparency = 0.84,
        ToggleSlider = Color3.fromRGB(14, 40, 24),
        ToggleToggled = Color3.fromRGB(0, 220, 120),
        SliderRail = Color3.fromRGB(14, 40, 24),
        DropdownFrame = Color3.fromRGB(6, 18, 12),
        DropdownHolder = Color3.fromRGB(4, 12, 8),
        DropdownBorder = Color3.fromRGB(0, 110, 55),
        DropdownOption = Color3.fromRGB(10, 28, 18),
        Keybind = Color3.fromRGB(10, 28, 18),
        Input = Color3.fromRGB(6, 18, 12),
        InputFocused = Color3.fromRGB(3, 10, 7),
        InputIndicator = Color3.fromRGB(0, 170, 85),
        Dialog = Color3.fromRGB(4, 14, 9),
        DialogHolder = Color3.fromRGB(3, 10, 6),
        DialogHolderLine = Color3.fromRGB(0, 90, 45),
        DialogButton = Color3.fromRGB(8, 20, 13),
        DialogButtonBorder = Color3.fromRGB(0, 110, 55),
        DialogBorder = Color3.fromRGB(0, 110, 55),
        DialogInput = Color3.fromRGB(6, 18, 12),
        DialogInputLine = Color3.fromRGB(0, 170, 85),
        Text = Color3.fromRGB(220, 255, 235),
        SubText = Color3.fromRGB(120, 200, 155),
        Hover = Color3.fromRGB(14, 42, 26),
        HoverChange = 0.05,
        ShineEnabled = true,
        StrokeShine = false,
        StrokeDark = Color3.fromRGB(0, 80, 40),
        ButtonGradient = {
                Background = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 50, 25)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 20, 10)),
                }),
                Stroke = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 150, 75)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 220, 120)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 150, 75)),
                }),
        },
})

local Window = Fluent:CreateWindow({
        Title            = "Ratka DLC",
        SubTitle         = "v1.4.0 · Demo | I will update this UI library slowly until it can be better than other UI libs.",
        TabWidth         = 130,
        Size             = UDim2.fromOffset(460, 430),
        Acrylic          = true,
        Theme            = "Midnight",
        MinimizeKey      = Enum.KeyCode.LeftControl,
        Search           = true,
        TabLogo          = "rbxassetid://75683776827684",
        UserInfoTop      = true,
        UserInfoTitle    = "Welcome",
        UserInfoSubtitle = "yourname",
        UserInfoColor    = Color3.fromRGB(0, 180, 255),
})

Fluent:SetErrorHandler(function(msg, fullErr)
        pcall(function() Fluent:Notify({ Title = "Error", Content = tostring(msg), Type = "Error", Duration = 5 }) end)
end)

local TabElements = Window:AddTab({ Title = "Elements", Icon = "solar/layers-bold" })

local secToggles = TabElements:AddSection("Toggle")
secToggles:AddToggle("ShowcaseToggle1", {
        Title = "Speed Boost",
        Icon = "solar/running-bold",
        Default = false,
        Description = "Enables walk speed multiplier when ON.",
        Callback = function(v)
                local chr = LocalPlayer.Character
                if chr and chr:FindFirstChild("Humanoid") then chr.Humanoid.WalkSpeed = v and 60 or 16 end
                Fluent:Notify({ Title = "Speed Boost", Content = v and "Enabled" or "Disabled", Type = v and "Success" or "Info", Duration = 2 })
        end,
})
secToggles:AddToggle("ShowcaseToggle2", {
        Title = "High Jump",
        Icon = "solar/arrow-up-bold",
        Default = false,
        Description = "Increases jump power when ON.",
        Callback = function(v)
                local chr = LocalPlayer.Character
                if chr and chr:FindFirstChild("Humanoid") then chr.Humanoid.JumpPower = v and 120 or 50 end
                Fluent:Notify({ Title = "High Jump", Content = v and "Enabled" or "Disabled", Type = v and "Success" or "Info", Duration = 2 })
        end,
})
secToggles:AddDivider()

local secSliders = TabElements:AddSection("Slider")
secSliders:AddSlider("ShowcaseSlider1", {
        Title = "Walk Speed",
        Icon = "solar/running-bold",
        Min = 1,
        Max = 200,
        Default = 16,
        Rounding = 0,
        Description = "Sets humanoid WalkSpeed in real time.",
        Callback = function(v)
                local chr = LocalPlayer.Character
                if chr and chr:FindFirstChild("Humanoid") then chr.Humanoid.WalkSpeed = v end
        end,
})
secSliders:AddSlider("ShowcaseSlider2", {
        Title = "Volume",
        Icon = "solar/volume-loud-bold",
        Min = 0,
        Max = 10,
        Default = 5,
        Rounding = 1,
        Description = "Decimal slider — Rounding=1 gives one decimal place.",
        Callback = function(v)
                Fluent:Notify({ Title = "Volume", Content = tostring(v / 10), Duration = 1 })
        end,
})
secSliders:AddDivider()

local secButtons = TabElements:AddSection("Button")
secButtons:AddButton({
        Title = "Reset Character",
        Icon = "solar/restart-bold",
        Description = "Destroys HumanoidRootPart to respawn the character.",
        Callback = function()
                if LocalPlayer.Character then
                        local hr = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if hr then hr:Destroy() end
                end
                Fluent:Notify({ Title = "Reset", Content = "Character reset.", Type = "Warning", Duration = 3 })
        end,
})
secButtons:AddButton({
        Title = "Fire Notify",
        Icon = "solar/bell-bold",
        Description = "Demonstrates a Success notification.",
        Callback = function()
                Fluent:Notify({ Title = "Hello!", Content = "Button was pressed.", Type = "Success", Duration = 3 })
        end,
})
secButtons:AddDivider()

local secInputs = TabElements:AddSection("Input")
secInputs:AddInput("ShowcaseInput1", {
        Title = "Display Name",
        Icon = "solar/user-bold",
        Placeholder = "Enter a name…",
        Default = "",
        Description = "Text is echoed back in a notify on submit.",
        Callback = function(v) Fluent:Notify({ Title = "Input", Content = "Value: " .. v, Duration = 2 }) end,
})
secInputs:AddDivider()

local secColor = TabElements:AddSection("Colorpicker")
secColor:AddColorpicker("ShowcaseColor1", {
        Title = "Accent Preview",
        Icon = "solar/palette-bold",
        Default = Color3.fromRGB(255, 80, 80),
        Transparency = 0,
        Description = "Pick any colour — value shown in notify.",
        Callback = function(c) Fluent:Notify({ Title = "Color", Content = tostring(c), Duration = 2 }) end,
})
secColor:AddDivider()

local secKeybinds = TabElements:AddSection("Keybind")
secKeybinds:AddKeybind("ShowcaseBind1", {
        Title = "Toggle UI",
        Icon = "solar/keyboard-bold",
        Default = "RightAlt",
        Mode = "Toggle",
        Description = "Toggle mode: fires true/false each press.",
        Callback = function(state)
                if state then Window:Show() else Window:Hide() end
                Fluent:Notify({ Title = "Keybind", Content = state and "UI Shown" or "UI Hidden", Type = "Info", Duration = 2 })
        end,
})
secKeybinds:AddKeybind("ShowcaseBind2", {
        Title = "Hold Action",
        Icon = "solar/hand-holding-bold",
        Default = "RightShift",
        Mode = "Hold",
        Description = "Hold mode: fires true while held, false on release.",
        Callback = function(held)
                Fluent:Notify({ Title = "Hold", Content = held and "Holding…" or "Released", Type = held and "Warning" or "Info", Duration = 1 })
        end,
})
secKeybinds:AddDivider()

local secDD = TabElements:AddSection("Dropdown")
secDD:AddDropdown("ShowcaseDD1", {
        Title = "Single Select",
        Icon = "solar/list-bold",
        Values = { "Apple", "Banana", "Cherry", "Date", "Elderberry", "Fig", "Grape" },
        Default = "Apple",
        Description = "Standard single-select with search.",
        Callback = function(v) Fluent:Notify({ Title = "Dropdown", Content = tostring(v), Duration = 2 }) end,
})
secDD:AddDropdown("ShowcaseDD2", {
        Title = "Multi Select",
        Icon = "solar/layers-bold",
        Multi = true,
        Values = { "Fighter", "Mage", "Rogue", "Ranger", "Paladin", "Druid", "Bard" },
        Default = { "Fighter", "Mage" },
        Description = "Multi-select — holds a table of select
