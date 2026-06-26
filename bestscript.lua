-- Firas Hub 2026
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Sound system (Omae Wa Mou Shindeiru)
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://9114227092" -- Clean/Famous Meme Sound ID
sound.Volume = 2
sound.Parent = workspace
sound:Play()

-- Welcome GUI
local welcomeGui = Instance.new("ScreenGui")
welcomeGui.Name = "WelcomeGui"
welcomeGui.ResetOnSpawn = false
welcomeGui.Parent = playerGui

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(1, 0, 1, 0)
textLabel.Position = UDim2.new(0, 0, 0, 0)
textLabel.BackgroundTransparency = 1
textLabel.Font = Enum.Font.GothamBlack -- Thick Bold Font
textLabel.TextSize = 65
textLabel.TextColor3 = Color3.fromRGB(255, 0, 0) 
textLabel.TextStrokeTransparency = 0.3
textLabel.TextStrokeColor3 = Color3.fromRGB(80, 0, 0)
textLabel.TextAlignmentX = Enum.TextXAlignment.Center
textLabel.TextAlignmentY = Enum.TextYAlignment.Center
textLabel.Parent = welcomeGui

-- Glowing Effect
task.spawn(function()
    while welcomeGui.Parent do
        TweenService:Create(textLabel, TweenInfo.new(0.4), {TextColor3 = Color3.fromRGB(255, 60, 0)}):Play()
        task.wait(0.4)
        TweenService:Create(textLabel, TweenInfo.new(0.4), {TextColor3 = Color3.fromRGB(180, 0, 0)}):Play()
        task.wait(0.4)
    end
end)

textLabel.Text = "منور ي بطل 🔥"
task.wait(5)
textLabel.Text = ""

task.wait(1) 

textLabel.Text = "المطور فراس 🔥"
task.wait(5)
welcomeGui:Destroy() 

---------------------------------------------------------
-- Sleek & Semi-Transparent Menu
---------------------------------------------------------

local mainGui = Instance.new("ScreenGui")
mainGui.Name = "FirasAdminGui"
mainGui.ResetOnSpawn = false
mainGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 360)
frame.Position = UDim2.new(0.1, 0, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.BackgroundTransparency = 0.25 -- Smooth glass-like transparency
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true 
frame.Parent = mainGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 16)
uiCorner.Parent = frame

-- Elegant Neon Top Bar
local topBorder = Instance.new("Frame")
topBorder.Size = UDim2.new(1, 0, 0, 4)
topBorder.BackgroundColor3 = Color3.fromRGB(255, 0, 50)
topBorder.BorderSizePixel = 0
topBorder.Parent = frame

-- Titles
local title1 = Instance.new("TextLabel")
title1.Size = UDim2.new(1, 0, 0, 30)
title1.Position = UDim2.new(0, 0, 0, 12)
title1.BackgroundTransparency = 1
title1.Font = Enum.Font.GothamBold
title1.TextSize = 18
title1.TextColor3 = Color3.fromRGB(255, 255, 255)
title1.Text = "تبي تغش ي حلو؟ 🔥"
title1.Parent = frame

local title2 = Instance.new("TextLabel")
title2.Size = UDim2.new(1, 0, 0, 20)
title2.Position = UDim2.new(0, 0, 0, 38)
title2.BackgroundTransparency = 1
title2.Font = Enum.Font.GothamSemibold
title2.TextSize = 13
title2.TextColor3 = Color3.fromRGB(200, 200, 200)
title2.Text = "تفضل الاوامر 🔥🔥"
title2.Parent = frame

local function createButton(text, position, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 240, 0, 42)
    btn.Position = position
    btn.BackgroundColor3 = color
    btn.BackgroundTransparency = 0.15
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.Parent = frame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = btn
    
    return btn
end

local darkRed = Color3.fromRGB(130, 0, 15)
local brightRed = Color3.fromRGB(255, 0, 50)

local speedBtn = createButton("Speed: 16", UDim2.new(0, 20, 0, 80), darkRed)
local flyBtn = createButton("Fly: OFF", UDim2.new(0, 20, 0, 140), darkRed)
local noclipBtn = createButton("Noclip: OFF", UDim2.new(0, 20, 0, 200), darkRed)
local infJumpBtn = createButton("Infinite Jump: OFF", UDim2.new(0, 20, 0, 260), darkRed)

---------------------------------------------------------
-- Optimized Features
---------------------------------------------------------

-- 1. Multilevel Speed (Up to 100)
local speeds = {16, 35, 70, 100}
local currentSpeedIndex = 1

speedBtn.MouseButton1Click:Connect(function()
    currentSpeedIndex = currentSpeedIndex + 1
    if currentSpeedIndex > #speeds then currentSpeedIndex = 1 end
    local targetSpeed = speeds[currentSpeedIndex]
    speedBtn.Text = "Speed: " .. targetSpeed
    
    if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
        player.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = targetSpeed
    end
end)

player.CharacterAdded:Connect(function(char)
    local humanoid = char:WaitForChild("Humanoid")
    task.wait(0.5)
    humanoid.WalkSpeed = speeds[currentSpeedIndex]
end)

-- 2. Completely Fixed Camera-Relative Fly System
local flying = false
local flySpeed = 60
local flightConnection

flyBtn.MouseButton1Click:Connect(function()
    flying = not flying
    local character = player.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    
    if not rootPart or not humanoid then return end
    
    if flying then
        flyBtn.Text = "Fly: ON"
        flyBtn.BackgroundColor3 = brightRed
        
        humanoid.PlatformStand = true
        
        local bv = Instance.new("BodyVelocity")
        bv.Name = "FlyVelocity"
        bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
        bv.velocity = Vector3.new(0, 0, 0)
        bv.Parent = rootPart
        
        local bg = Instance.new("BodyGyro")
        bg.Name = "FlyGyro"
        bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.cframe = rootPart.CFrame
        bg.Parent = rootPart
        
        flightConnection = RunService.RenderStepped:Connect(function()
            local camera = workspace.CurrentCamera
            if not player.Character or not rootPart or not bv or not bg then return end
            
            bg.cframe = camera.CFrame
            
            local direction = Vector3.new(0, 0, 0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then direction = direction + camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then direction = direction - camera.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then direction = direction - camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then direction = direction + camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then direction = direction + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then direction = direction - Vector3.new(0, 1, 0) end
            
            bv.velocity = direction.Unit * flySpeed
            if direction == Vector3.new(0,0,0) then
                bv.velocity = Vector3.new(0,0,0)
            end
        end)
    else
        flyBtn.Text = "Fly: OFF"
        flyBtn.BackgroundColor3 = darkRed
        
        if flightConnection then flightConnection:Disconnect() end
        if humanoid then humanoid.PlatformStand = false end
        if rootPart:FindFirstChild("FlyVelocity") then rootPart.FlyVelocity:Destroy() end
        if rootPart:FindFirstChild("FlyGyro") then rootPart.FlyGyro:Destroy() end
    end
end)

-- 3. Noclip
local noclip = false
noclipBtn.MouseButton1Click:Connect(function()
    noclip = not noclip
    if noclip then
        noclipBtn.Text = "Noclip: ON"
        noclipBtn.BackgroundColor3 = brightRed
    else
        noclipBtn.Text = "Noclip: OFF"
        noclipBtn.BackgroundColor3 = darkRed
    end
end)

RunService.Stepped:Connect(function()
    if noclip and player.Character then
        for _, part in pairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- 4. Infinite Jump
local infJump = false
infJumpBtn.MouseButton1Click:Connect(function()
    infJump = not infJump
    if infJump then
        infJumpBtn.Text = "Infinite Jump: ON"
        infJumpBtn.BackgroundColor3 = brightRed
    else
        infJumpBtn.Text = "Infinite Jump: OFF"
        infJumpBtn.BackgroundColor3 = darkRed
    end
end)

UserInputService.JumpRequest:Connect(function()
    if infJump and player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
        player.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)
