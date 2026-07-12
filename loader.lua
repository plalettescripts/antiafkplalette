-- Universal Anti AFK + Auto Reconnect v2.0 | plalettescripts | KEYLESS
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
local VirtualInputManager = game:GetService("VirtualInputManager")

local Config = { AntiAFK = true, AutoReconnect = true }
local lastAction = tick()
local gameId = game.GameId
local placeId = game.PlaceId

-- GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "AntiAFK_plalette"
GUI.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 175, 0, 85)
Main.Position = UDim2.new(0.01, 0, 0.02, 0)
Main.BackgroundColor3 = Color3.fromRGB(18, 20, 28)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Visible = true
Main.Parent = GUI
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

local Border = Instance.new("Frame")
Border.Size = UDim2.new(1, 3, 1, 3)
Border.Position = UDim2.new(0, -1.5, 0, -1.5)
Border.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
Border.BorderSizePixel = 0
Border.Parent = Main
Instance.new("UICorner", Border).CornerRadius = UDim.new(0, 9)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 22)
Title.BackgroundColor3 = Color3.fromRGB(24, 26, 34)
Title.TextColor3 = Color3.fromRGB(100, 220, 255)
Title.Text = "🛡️ Anti AFK + Reconnect"
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 11
Title.Parent = Main

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 18, 0, 16)
CloseBtn.Position = UDim2.new(1, -21, 0, 3)
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Text = "X"
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 10
CloseBtn.Parent = Main
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 4)
CloseBtn.MouseButton1Click:Connect(function()
    Config.AntiAFK = false
    Config.AutoReconnect = false
    GUI:Destroy()
end)

-- Toggle Anti AFK
local Tog1Frame = Instance.new("Frame")
Tog1Frame.Size = UDim2.new(1, -8, 0, 24)
Tog1Frame.Position = UDim2.new(0, 4, 0, 26)
Tog1Frame.BackgroundColor3 = Color3.fromRGB(28, 30, 40)
Tog1Frame.Parent = Main
Instance.new("UICorner", Tog1Frame).CornerRadius = UDim.new(0, 4)

local Tog1Label = Instance.new("TextLabel")
Tog1Label.Size = UDim2.new(0.55, 0, 1, 0)
Tog1Label.Position = UDim2.new(0.04, 0, 0, 0)
Tog1Label.BackgroundTransparency = 1
Tog1Label.TextColor3 = Color3.fromRGB(220, 240, 255)
Tog1Label.Text = "Anti AFK: ON"
Tog1Label.Font = Enum.Font.SourceSansSemibold
Tog1Label.TextSize = 10
Tog1Label.TextXAlignment = Enum.TextXAlignment.Left
Tog1Label.Parent = Tog1Frame

local Tog1Btn = Instance.new("TextButton")
Tog1Btn.Size = UDim2.new(0, 24, 0, 14)
Tog1Btn.Position = UDim2.new(0.88, -24, 0, 5)
Tog1Btn.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
Tog1Btn.Text = ""
Tog1Btn.Parent = Tog1Frame
Instance.new("UICorner", Tog1Btn).CornerRadius = UDim.new(0, 7)

local afkOn = true
Tog1Btn.MouseButton1Click:Connect(function()
    afkOn = not afkOn
    Config.AntiAFK = afkOn
    Tog1Label.Text = "Anti AFK: " .. (afkOn and "ON" or "OFF")
    Tog1Btn.BackgroundColor3 = afkOn and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(50, 55, 68)
end)

-- Toggle Auto Reconnect
local Tog2Frame = Instance.new("Frame")
Tog2Frame.Size = UDim2.new(1, -8, 0, 24)
Tog2Frame.Position = UDim2.new(0, 4, 0, 53)
Tog2Frame.BackgroundColor3 = Color3.fromRGB(28, 30, 40)
Tog2Frame.Parent = Main
Instance.new("UICorner", Tog2Frame).CornerRadius = UDim.new(0, 4)

local Tog2Label = Instance.new("TextLabel")
Tog2Label.Size = UDim2.new(0.62, 0, 1, 0)
Tog2Label.Position = UDim2.new(0.04, 0, 0, 0)
Tog2Label.BackgroundTransparency = 1
Tog2Label.TextColor3 = Color3.fromRGB(220, 240, 255)
Tog2Label.Text = "Reconnect: ON"
Tog2Label.Font = Enum.Font.SourceSansSemibold
Tog2Label.TextSize = 10
Tog2Label.TextXAlignment = Enum.TextXAlignment.Left
Tog2Label.Parent = Tog2Frame

local Tog2Btn = Instance.new("TextButton")
Tog2Btn.Size = UDim2.new(0, 24, 0, 14)
Tog2Btn.Position = UDim2.new(0.88, -24, 0, 5)
Tog2Btn.BackgroundColor3 = Color3.fromRGB(50, 200, 100)
Tog2Btn.Text = ""
Tog2Btn.Parent = Tog2Frame
Instance.new("UICorner", Tog2Btn).CornerRadius = UDim.new(0, 7)

local rcOn = true
Tog2Btn.MouseButton1Click:Connect(function()
    rcOn = not rcOn
    Config.AutoReconnect = rcOn
    Tog2Label.Text = "Reconnect: " .. (rcOn and "ON" or "OFF")
    Tog2Btn.BackgroundColor3 = rcOn and Color3.fromRGB(50, 200, 100) or Color3.fromRGB(50, 55, 68)
end)

-- Minimiert
local Mini = Instance.new("Frame")
Mini.Size = UDim2.new(0, 170, 0, 24)
Mini.Position = UDim2.new(0.01, 0, 0.02, 0)
Mini.BackgroundColor3 = Color3.fromRGB(18, 20, 28)
Mini.BorderSizePixel = 0
Mini.Visible = false
Mini.Active = true
Mini.Draggable = true
Mini.Parent = GUI
Instance.new("UICorner", Mini).CornerRadius = UDim.new(0, 6)

local MiniText = Instance.new("TextLabel")
MiniText.Size = UDim2.new(1, 0, 1, 0)
MiniText.BackgroundTransparency = 1
MiniText.TextColor3 = Color3.fromRGB(50, 200, 100)
MiniText.Text = "🛡️ AFK+RC | plalettescripts"
MiniText.Font = Enum.Font.SourceSansBold
MiniText.TextSize = 10
MiniText.Parent = Mini

-- CTRL Toggle
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.LeftControl or input.KeyCode == Enum.KeyCode.RightControl then
        Main.Visible = not Main.Visible
        Mini.Visible = not Mini.Visible
    end
end)

-- Anti AFK Loop
task.spawn(function()
    while true do
        if Config.AntiAFK then
            pcall(function()
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, nil)
                task.wait(0.05)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, nil)
                
                if LocalPlayer.Character then
                    local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                    if hum then
                        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if hrp and hrp.Velocity.Magnitude < 0.1 then
                            hum:Move(Vector3.new(0.01, 0, 0.01))
                        end
                    end
                end
                lastAction = tick()
            end)
        end
        task.wait(60)
    end
end)

-- Auto Reconnect Loop
task.spawn(function()
    while true do
        if Config.AutoReconnect then
            pcall(function()
                -- Prüfe ob noch verbunden
                local ping = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
                
                -- Wenn Ping extrem hoch oder disconnect
                if ping > 1000 or not LocalPlayer:IsConnected() then
                    -- Versuche Reconnect
                    task.wait(3)
                    TeleportService:Teleport(placeId, LocalPlayer)
                end
            end)
        end
        task.wait(10)
    end
end)

-- Notfall-Reconnect bei tatsächlichem Disconnect
LocalPlayer.OnTeleport:Connect(function(state)
    if state == Enum.TeleportState.Failed then
        task.wait(2)
        if Config.AutoReconnect then
            pcall(function()
                TeleportService:Teleport(placeId, LocalPlayer)
            end)
        end
    end
end)

print("🛡️ Anti AFK + Auto Reconnect v2.0 | plalettescripts | KEYLESS")
print("✅ Auto-Start | CTRL = Minimize | X = Schließen")
