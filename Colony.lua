--// SETTINGS
local defaultSize = UDim2.new(0, 260, 0, 140)
local minimizedSize = UDim2.new(0, 60, 0, 60)

getgenv().dupe = false

--// SERVICES
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

--// GUI
local gui = Instance.new("ScreenGui")
gui.Name = "DupeGUI"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

local frame = Instance.new("Frame")
frame.Size = defaultSize
frame.Position = UDim2.new(0.4,0,0.4,0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.BorderSizePixel = 0
frame.Active = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,30)
title.BackgroundColor3 = Color3.fromRGB(20,20,20)
title.Text = "Money Dupe"
title.TextColor3 = Color3.new(1,1,1)
title.Parent = frame

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(0.8,0,0,40)
toggle.Position = UDim2.new(0.1,0,0.45,0)
toggle.Text = "OFF"
toggle.BackgroundColor3 = Color3.fromRGB(120,0,0)
toggle.TextColor3 = Color3.new(1,1,1)
toggle.Parent = frame

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0,30,0,30)
minimize.Position = UDim2.new(1,-30,0,0)
minimize.Text = "-"
minimize.BackgroundColor3 = Color3.fromRGB(50,50,50)
minimize.TextColor3 = Color3.new(1,1,1)
minimize.Parent = frame

local resizeHandle = Instance.new("Frame")
resizeHandle.Size = UDim2.new(0,16,0,16)
resizeHandle.Position = UDim2.new(1,-16,1,-16)
resizeHandle.BackgroundColor3 = Color3.fromRGB(80,80,80)
resizeHandle.Parent = frame

--// MINIMIZE BUTTON
local miniButton = Instance.new("TextButton")
miniButton.Size = minimizedSize
miniButton.Position = frame.Position
miniButton.Text = "Dupe"
miniButton.Visible = false
miniButton.BackgroundColor3 = Color3.fromRGB(40,40,40)
miniButton.TextColor3 = Color3.new(1,1,1)
miniButton.Parent = gui

local lastSize = defaultSize

--// TOGGLE FUNCTION
toggle.MouseButton1Click:Connect(function()
	getgenv().dupe = not getgenv().dupe
	
	if getgenv().dupe then
		toggle.Text = "ON"
		toggle.BackgroundColor3 = Color3.fromRGB(0,120,0)
	else
		toggle.Text = "OFF"
		toggle.BackgroundColor3 = Color3.fromRGB(120,0,0)
	end
end)

--// LOOP
task.spawn(function()
	while true do
		if getgenv().dupe then
			RS.Events.SkipDay:FireServer()
		end
		task.wait(0.0001)
	end
end)

--// DRAGGING
local dragging = false
local dragStart
local startPos

title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

--// RESIZE
local resizing = false
local resizeStart
local startSize

resizeHandle.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		resizing = true
		resizeStart = input.Position
		startSize = frame.Size
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		resizing = false
	end
end)

UIS.InputChanged:Connect(function(input)
	if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - resizeStart
		frame.Size = UDim2.new(
			startSize.X.Scale,
			startSize.X.Offset + delta.X,
			startSize.Y.Scale,
			startSize.Y.Offset + delta.Y
		)
		lastSize = frame.Size
	end
end)

--// MINIMIZE
minimize.MouseButton1Click:Connect(function()
	lastSize = frame.Size
	frame.Visible = false
	miniButton.Position = frame.Position
	miniButton.Visible = true
end)

miniButton.MouseButton1Click:Connect(function()
	frame.Visible = true
	frame.Size = lastSize
	frame.Position = miniButton.Position
	miniButton.Visible = false
end)
