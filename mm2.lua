if game:GetService("CoreGui"):FindFirstChild("BuhbabftGui_MM2") then
    game:GetService("CoreGui"):FindFirstChild("BuhbabftGui_MM2"):Destroy()
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")

local Toggles = {
    AutoGun = false, ESP = false, AutoCoin = false,
    WalkSpeed = 16, JumpPower = 50
}

-- === ИНТЕРФЕЙС ===
local BuhGui = Instance.new("ScreenGui")
BuhGui.Name = "BuhbabftGui_MM2"
BuhGui.Parent = game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui")
BuhGui.ResetOnSpawn = false -- Защита от удаления после смерти

local MainFrame = Instance.new("Frame", BuhGui)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -225)
MainFrame.Size = UDim2.new(0, 350, 0, 450)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.Text = "  бухгуи | ПРО ВЕРСИЯ"
Title.TextColor3 = Color3.fromRGB(255, 50, 50)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 10)

local CloseBtn = Instance.new("TextButton", Title)
CloseBtn.Size = UDim2.new(0, 40, 1, 0)
CloseBtn.Position = UDim2.new(1, -40, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
CloseBtn.MouseButton1Click:Connect(function() BuhGui:Destroy() end)

local Content = Instance.new("ScrollingFrame", MainFrame)
Content.Position = UDim2.new(0, 10, 0, 50)
Content.Size = UDim2.new(1, -20, 1, -60)
Content.BackgroundTransparency = 1
Content.ScrollBarThickness = 4
local ListLayout = Instance.new("UIListLayout", Content)
ListLayout.Padding = UDim.new(0, 8)

-- Вспомогательные функции UI
local function CreateButton(name, color, callback)
    local Btn = Instance.new("TextButton", Content)
    Btn.Size = UDim2.new(1, -10, 0, 35)
    Btn.BackgroundColor3 = color
    Btn.Text = name
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 14
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)
    Btn.MouseButton1Click:Connect(callback)
end

local function CreateTextBox(name, defaultVal, callback)
    local Frame = Instance.new("Frame", Content)
    Frame.Size = UDim2.new(1, -10, 0, 40)
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)
    
    local Lbl = Instance.new("TextLabel", Frame)
    Lbl.Size = UDim2.new(0.6, 0, 1, 0)
    Lbl.Position = UDim2.new(0, 10, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = name
    Lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextSize = 14
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    local Box = Instance.new("TextBox", Frame)
    Box.Size = UDim2.new(0, 70, 0, 26)
    Box.Position = UDim2.new(1, -80, 0, 7)
    Box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Box.Text = tostring(defaultVal)
    Box.TextColor3 = Color3.fromRGB(255, 255, 255)
    Box.Font = Enum.Font.GothamBold
    Box.TextSize = 14
    Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 4)
    
    Box.FocusLost:Connect(function()
        local val = tonumber(Box.Text)
        if val then callback(val) else Box.Text = tostring(defaultVal) end
    end)
end

local function CreateToggle(name, callback)
    local active = false
    local Frame = Instance.new("Frame", Content)
    Frame.Size = UDim2.new(1, -10, 0, 40)
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)
    
    local Lbl = Instance.new("TextLabel", Frame)
    Lbl.Size = UDim2.new(0.7, 0, 1, 0)
    Lbl.Position = UDim2.new(0, 10, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = name
    Lbl.TextColor3 = Color3.fromRGB(200, 200, 200)
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextSize = 14
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    local Btn = Instance.new("TextButton", Frame)
    Btn.Size = UDim2.new(0, 60, 0, 26)
    Btn.Position = UDim2.new(1, -70, 0, 7)
    Btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    Btn.Text = "ВЫКЛ"
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 4)
    
    Btn.MouseButton1Click:Connect(function()
        active = not active
        Btn.Text = active and "ВКЛ" or "ВЫКЛ"
        Btn.BackgroundColor3 = active and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(60, 60, 60)
        callback(active)
    end)
end

-- === ЛОГИКА ФУНКЦИЙ ===

-- Восстановление скорости/прыжка после смерти
LocalPlayer.CharacterAdded:Connect(function(char)
    local hum = char:WaitForChild("Humanoid", 3)
    if hum then
        hum.WalkSpeed = Toggles.WalkSpeed
        hum.UseJumpPower = true
        hum.JumpPower = Toggles.JumpPower
    end
end)

CreateTextBox("Скорость бега", 16, function(val)
    Toggles.WalkSpeed = val
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = val
    end
end)

CreateTextBox("Сила прыжка", 50, function(val)
    Toggles.JumpPower = val
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.UseJumpPower = true
        LocalPlayer.Character.Humanoid.JumpPower = val
    end
end)

CreateToggle("ЕСП (Красный/Синий/Зеленый)", function(val)
    Toggles.ESP = val
    task.spawn(function()
        while Toggles.ESP do
            task.wait(0.5)
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local isMurder = p.Character:FindFirstChild("Knife") or (p.Backpack and p.Backpack:FindFirstChild("Knife"))
                    local isSheriff = p.Character:FindFirstChild("Gun") or p.Character:FindFirstChild("Revolver") or (p.Backpack and (p.Backpack:FindFirstChild("Gun") or p.Backpack:FindFirstChild("Revolver")))
                    
                    local hl = p.Character:FindFirstChild("BuhESP")
                    if not hl then
                        hl = Instance.new("Highlight", p.Character)
                        hl.Name = "BuhESP"
                    end
                    
                    if isMurder then
                        hl.FillColor = Color3.fromRGB(255, 0, 0) -- Мардер
                    elseif isSheriff then
                        hl.FillColor = Color3.fromRGB(0, 100, 255) -- Шериф
                    else
                        hl.FillColor = Color3.fromRGB(0, 255, 0) -- Невиновный
                    end
                    hl.Enabled = true
                end
            end
        end
        for _, p in pairs(Players:GetPlayers()) do
            if p.Character and p.Character:FindFirstChild("BuhESP") then
                p.Character.BuhESP:Destroy()
            end
        end
    end)
end)

CreateToggle("Автоподбор пистолета", function(val)
    Toggles.AutoGun = val
    task.spawn(function()
        while Toggles.AutoGun do
            task.wait(0.1)
            local drop = workspace:FindFirstChild("GunDrop")
            if drop and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = drop.CFrame
            end
        end
    end)
end)

CreateButton("🎯 Автошут (Убить Мардера)", Color3.fromRGB(200, 100, 0), function()
    local gun = LocalPlayer.Character:FindFirstChild("Gun") or LocalPlayer.Character:FindFirstChild("Revolver") or (LocalPlayer.Backpack:FindFirstChild("Gun") or LocalPlayer.Backpack:FindFirstChild("Revolver"))
    if not gun then return end
    
    -- Берем пушку в руки
    if gun.Parent == LocalPlayer.Backpack then
        LocalPlayer.Character.Humanoid:EquipTool(gun)
    end
    
    -- Ищем мардера
    local murder = nil
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and (p.Character:FindFirstChild("Knife") or (p.Backpack and p.Backpack:FindFirstChild("Knife"))) then
            murder = p.Character.HumanoidRootPart
            break
        end
    end
    
    if murder and LocalPlayer.Character then
        -- Телепорт к нему и выстрел
        LocalPlayer.Character.HumanoidRootPart.CFrame = murder.CFrame * CFrame.new(0, 0, 5)
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, murder.Position)
        task.wait(0.2)
        VirtualUser:ClickButton1(Vector2.new(0,0)) -- Имитация клика мышки для выстрела
    end
end)

CreateButton("🔪 УБИТЬ ВСЕХ (Если ты Мардер)", Color3.fromRGB(200, 0, 0), function()
    local knife = LocalPlayer.Character:FindFirstChild("Knife") or (LocalPlayer.Backpack and LocalPlayer.Backpack:FindFirstChild("Knife"))
    if not knife then return end
    
    if knife.Parent == LocalPlayer.Backpack then
        LocalPlayer.Character.Humanoid:EquipTool(knife)
    end
    
    task.spawn(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                task.wait(0.1)
                VirtualUser:ClickButton1(Vector2.new(0,0)) -- Удар ножом
                task.wait(0.2)
            end
        end
    end)
end)

Content.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y + 20)
