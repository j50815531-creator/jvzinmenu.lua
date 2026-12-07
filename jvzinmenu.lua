
-- JV MENU | Murder Mystery 2
-- Interface visual para Roblox

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "JV_MENU"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Name = "MainFrame"
main.Size = UDim2.fromOffset(280, 340)
main.Position = UDim2.new(0.5, -140, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(0, 150, 220)
title.Text = "JV MENU | MM2"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.Parent = main

local function createButton(text, y, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 38)
    button.Position = UDim2.new(0, 10, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = text
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = main

    local radius = Instance.new("UICorner")
    radius.CornerRadius = UDim.new(0, 6)
    radius.Parent = button

    button.MouseButton1Click:Connect(callback)

    return button
end

local esp = false
local speed = false

createButton("ESP: OFF", 60, function()
    esp = not esp
    print("ESP:", esp)
end)

createButton("Velocidade: OFF", 105, function()
    speed = not speed
    print("Velocidade:", speed)
end)

createButton("Fechar menu", 150, function()
    main.Visible = false
end)

createButton("Abrir menu", 195, function()
    main.Visible = true
end)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 40)
status.Position = UDim2.new(0, 10, 0, 250)
status.BackgroundTransparency = 1
status.Text = "JV MENU carregado!"
status.TextColor3 = Color3.fromRGB(0, 200, 255)
status.TextSize = 14
status.Font = Enum.Font.GothamBold
status.Parent = main

print("JV MENU carregado com sucesso!")
