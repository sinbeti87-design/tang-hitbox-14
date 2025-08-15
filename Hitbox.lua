_G.HeadSize = 14
_G.Disabled = true

local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 95)
frame.Position = UDim2.new(0.5, -100, 0.5, -47.5)
frame.BackgroundColor3 = Color3.new(1, 1, 1)
frame.Parent = screenGui

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 20)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
titleBar.Parent = frame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 1, 0)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.Text = "Menu"
titleLabel.Parent = titleBar

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(1, 0, 0, 20)
toggleButton.Position = UDim2.new(0, 0, 0, 25)
toggleButton.Text = _G.Disabled and "Bật" or "Tắt"
toggleButton.Parent = frame

local sizeLabel = Instance.new("TextLabel")
sizeLabel.Size = UDim2.new(1, 0, 0, 20)
sizeLabel.Position = UDim2.new(0, 0, 0, 50)
sizeLabel.Text = "Kích thước đầu: " .. tostring(_G.HeadSize)
sizeLabel.Parent = frame

local hideButton = Instance.new("TextButton")
hideButton.Size = UDim2.new(1, 0, 0, 20)
hideButton.Position = UDim2.new(0, 0, 0, 75)
hideButton.Text = "Ẩn"
hideButton.Parent = frame

local showButton = Instance.new("TextButton")
showButton.Size = UDim2.new(0, 50, 0, 20)
showButton.Position = UDim2.new(0, 10, 0, 10)
showButton.Text = "Hiện"
showButton.Parent = screenGui
showButton.Visible = false

local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

toggleButton.MouseButton1Click:Connect(function()
    _G.Disabled = not _G.Disabled
    toggleButton.Text = _G.Disabled and "Bật" or "Tắt"
end)

hideButton.MouseButton1Click:Connect(function()
    frame.Visible = false
    showButton.Visible = true
end)

showButton.MouseButton1Click:Connect(function()
    frame.Visible = true
    showButton.Visible = false
end)

game:GetService('RunService').RenderStepped:connect(function()
    if _G.Disabled then
        for i,v in next, game:GetService('Players'):GetPlayers() do
            if v.Name ~= game:GetService('Players').LocalPlayer.Name then
                pcall(function()
                    v.Character.Head.Size = Vector3.new(_G.HeadSize,_G.HeadSize,_G.HeadSize)
                    v.Character.Head.Transparency = 1
                    v.Character.Head.BrickColor = BrickColor.new("Red")
                    v.Character.Head.Material = "Neon"
                    v.Character.Head.CanCollide = false
                    v.Character.Head.Massless = true
                end)
            end
        end
    end
end)
