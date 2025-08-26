-- Adrian Auto Egg Hatch UI (Fake) - Executable Version
-- just cosmetic UI, no real egg hatching

local player = game:GetService("Players").LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- remove old if exists
if playerGui:FindFirstChild("AdrianAutoEggHatch") then
    playerGui:FindFirstChild("AdrianAutoEggHatch"):Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "AdrianAutoEggHatch"
gui.Parent = playerGui
gui.ResetOnSpawn = false

-- Main Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 180)
frame.Position = UDim2.new(0.5, -150, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(25, 30, 40)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(35, 42, 56)
title.Text = "Adrian Auto Egg Hatch"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 12)

-- Input Box
local inputBox = Instance.new("TextBox")
inputBox.Size = UDim2.new(1, -20, 0, 30)
inputBox.Position = UDim2.new(0, 10, 0, 60)
inputBox.PlaceholderText = "Enter egg name..."
inputBox.Font = Enum.Font.Gotham
inputBox.TextSize = 12
inputBox.TextColor3 = Color3.new(1,1,1)
inputBox.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
inputBox.Parent = frame
Instance.new("UICorner", inputBox).CornerRadius = UDim.new(0, 8)

-- Start Button
local startBtn = Instance.new("TextButton")
startBtn.Size = UDim2.new(0.45, 0, 0, 30)
startBtn.Position = UDim2.new(0, 10, 0, 100)
startBtn.Text = "Start Auto Hatch"
startBtn.Font = Enum.Font.Gotham
startBtn.TextSize = 12
startBtn.TextColor3 = Color3.new(1,1,1)
startBtn.BackgroundColor3 = Color3.fromRGB(64, 158, 255)
startBtn.Parent = frame
Instance.new("UICorner", startBtn).CornerRadius = UDim.new(0, 6)

-- Clear Button
local clearBtn = Instance.new("TextButton")
clearBtn.Size = UDim2.new(0.45, 0, 0, 30)
clearBtn.Position = UDim2.new(0.5, 0, 0, 100)
clearBtn.Text = "Clear Input"
clearBtn.Font = Enum.Font.Gotham
clearBtn.TextSize = 12
clearBtn.TextColor3 = Color3.new(1,1,1)
clearBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 120)
clearBtn.Parent = frame
Instance.new("UICorner", clearBtn).CornerRadius = UDim.new(0, 6)

-- Status Label
local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.new(0, 10, 0, 140)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.TextColor3 = Color3.fromRGB(200,200,200)
status.Text = "Ready • Waiting for input"
status.BackgroundTransparency = 1
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = frame

-- Function
local function updateStatus(msg, color)
    status.Text = msg
    status.TextColor3 = color or Color3.fromRGB(200,200,200)
end

startBtn.MouseButton1Click:Connect(function()
    local egg = inputBox.Text
    if egg == "" then
        updateStatus("Error • No egg name!", Color3.fromRGB(255,50,50))
        return
    end
    
    updateStatus("Hatching '"..egg.."'...", Color3.fromRGB(255,200,50))
    startBtn.Text = "Hatching..."
    
    task.wait(2)
    updateStatus("✔ Hatched 3 '"..egg.."' eggs!", Color3.fromRGB(50,255,100))
    startBtn.Text = "Start Auto Hatch"
end)

clearBtn.MouseButton1Click:Connect(function()
    inputBox.Text = ""
    updateStatus("Input cleared", Color3.fromRGB(255,200,50))
end)
