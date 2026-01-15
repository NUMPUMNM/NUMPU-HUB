local lp = game.Players.LocalPlayer
local camera = workspace.CurrentCamera
local runService = game:GetService("RunService")
local uis = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")

-- [[ 1. SYSTEM CLEANUP ]]
local function Cleanup()
    if _G.NumpuConnection then _G.NumpuConnection:Disconnect() _G.NumpuConnection = nil end
    if _G.RainbowConnection then _G.RainbowConnection:Disconnect() _G.RainbowConnection = nil end
    local old = lp.PlayerGui:FindFirstChild("NumpuTurbo")
    if old then old:Destroy() end
    if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then 
        lp.Character.HumanoidRootPart.Anchored = false 
    end
    camera.CameraType = Enum.CameraType.Custom
    camera.FieldOfView = 70 
end
Cleanup()

local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "NumpuTurbo"; screenGui.ResetOnSpawn = false

-- [[ 2. NOTIFICATION SYSTEM ]]
local notifyContainer = Instance.new("Frame", screenGui)
notifyContainer.Size = UDim2.new(0, 250, 1, 0); notifyContainer.Position = UDim2.new(1, -260, 0, 10); notifyContainer.BackgroundTransparency = 1

local function Notify(title, text, color)
    local nFrame = Instance.new("Frame", notifyContainer)
    nFrame.Size = UDim2.new(1, 0, 0, 42); nFrame.BackgroundTransparency = 1; nFrame.Position = UDim2.new(1.5, 0, 0, 0)
    local nStroke = Instance.new("UIStroke", nFrame); nStroke.Color = color or Color3.new(1,1,1); nStroke.Thickness = 1.2; nStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    Instance.new("UICorner", nFrame)
    local nTitle = Instance.new("TextLabel", nFrame); nTitle.Size = UDim2.new(1, -10, 0, 18); nTitle.Position = UDim2.new(0, 10, 0, 3); nTitle.Text = title; nTitle.TextColor3 = color; nTitle.Font = Enum.Font.GothamBold; nTitle.TextSize = 11; nTitle.TextXAlignment = "Left"; nTitle.BackgroundTransparency = 1
    local nText = Instance.new("TextLabel", nFrame); nText.Size = UDim2.new(1, -10, 0, 18); nText.Position = UDim2.new(0, 10, 0, 20); nText.Text = text; nText.TextColor3 = Color3.new(1,1,1); nText.Font = Enum.Font.Gotham; nText.TextSize = 10; nText.TextXAlignment = "Left"; nText.BackgroundTransparency = 1
    tweenService:Create(nFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back), {Position = UDim2.new(0, 0, 0, 0)}):Play()
    task.delay(2.2, function()
        local out = tweenService:Create(nTitle, TweenInfo.new(0.5), {TextTransparency = 1})
        tweenService:Create(nText, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
        tweenService:Create(nStroke, TweenInfo.new(0.5), {Transparency = 1}):Play()
        out:Play()
        out.Completed:Connect(function() nFrame:Destroy() end)
    end)
    for _, child in pairs(notifyContainer:GetChildren()) do if child:IsA("Frame") and child ~= nFrame then tweenService:Create(child, TweenInfo.new(0.3), {Position = child.Position + UDim2.new(0, 0, 0, 48)}):Play() end end
end

-- [[ 3. MAIN UI DESIGN ]]
local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 190, 0, 265); mainFrame.Position = UDim2.new(0.5, -95, 0.5, -132)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15); mainFrame.Visible = false; mainFrame.Active = true; mainFrame.ClipsDescendants = true
Instance.new("UICorner", mainFrame); local mainStroke = Instance.new("UIStroke", mainFrame); mainStroke.Thickness = 2.5; mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local miniBtn = Instance.new("TextButton", screenGui)
miniBtn.Size = UDim2.new(0, 100, 0, 30); miniBtn.Position = mainFrame.Position; miniBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
miniBtn.Text = "NUMPU HUB"; miniBtn.TextColor3 = Color3.new(1,1,1); miniBtn.Font = Enum.Font.GothamBold; miniBtn.TextSize = 9; miniBtn.Visible = false; miniBtn.Active = true
Instance.new("UICorner", miniBtn); local miniStroke = Instance.new("UIStroke", miniBtn); miniStroke.Thickness = 2

_G.RainbowConnection = runService.RenderStepped:Connect(function()
    local color = Color3.fromHSV(tick() % 5 / 5, 0.8, 1)
    mainStroke.Color = color; miniStroke.Color = color
end)

-- [[ 4. HEADER ]]
local header = Instance.new("Frame", mainFrame); header.Size = UDim2.new(1, 0, 0, 30); header.BackgroundTransparency = 1
local titleLabel = Instance.new("TextLabel", header); titleLabel.Size = UDim2.new(1, -60, 1, 0); titleLabel.Position = UDim2.new(0, 12, 0, 0); titleLabel.Text = "NUMPU HUB"; titleLabel.TextColor3 = Color3.new(1,1,1); titleLabel.Font = Enum.Font.GothamBold; titleLabel.TextSize = 11; titleLabel.TextXAlignment = "Left"; titleLabel.BackgroundTransparency = 1
local closeBtn = Instance.new("TextButton", header); closeBtn.Size = UDim2.new(0, 25, 0, 25); closeBtn.Position = UDim2.new(1, -28, 0, 2); closeBtn.Text = "X"; closeBtn.TextColor3 = Color3.fromRGB(255, 60, 60); closeBtn.BackgroundTransparency = 1; closeBtn.TextSize = 14; closeBtn.Font = Enum.Font.GothamBold
local shrinkBtn = Instance.new("TextButton", header); shrinkBtn.Size = UDim2.new(0, 25, 0, 25); shrinkBtn.Position = UDim2.new(1, -55, 0, 2); shrinkBtn.Text = "—"; shrinkBtn.TextColor3 = Color3.new(1,1,1); shrinkBtn.BackgroundTransparency = 1; shrinkBtn.TextSize = 14

local content = Instance.new("Frame", mainFrame); content.Size = UDim2.new(1, -16, 1, -40); content.Position = UDim2.new(0, 8, 0, 35); content.BackgroundTransparency = 1
local listLayout = Instance.new("UIListLayout", content); listLayout.Padding = UDim.new(0, 5); listLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function MakeBtn(text, color, order)
    local btn = Instance.new("TextButton", content); btn.Size = UDim2.new(1, 0, 0, 28); btn.Text = text; btn.BackgroundColor3 = color; btn.TextColor3 = Color3.new(1,1,1); btn.Font = Enum.Font.GothamBold; btn.TextSize = 9; btn.LayoutOrder = order; Instance.new("UICorner", btn)
    return btn
end

local active, isCinematic, moveSpeed, currentFOV, sensitivity = false, false, 1.0, 70, 0.4
local targetRotX, targetRotY, rotX, rotY, moveVec, targetMoveVec, zoomDir, targetUpDir, upDir = 0,0,0,0,Vector3.new(),Vector3.new(),0,0,0
local moveTouch, rotTouch, touchStart = nil, nil, Vector2.new()

local fCam = MakeBtn("FREE CAM: OFF", Color3.fromRGB(160, 45, 45), 1)
local cineBtn = MakeBtn("🎬 CINEMATIC: OFF", Color3.fromRGB(50, 50, 50), 2)
local tpBtn = MakeBtn("TELEPORT TO CAM", Color3.fromRGB(100, 85, 30), 3)

fCam.MouseButton1Click:Connect(function()
    active = not active
    fCam.Text = active and "FREE CAM: ON" or "FREE CAM: OFF"
    fCam.BackgroundColor3 = active and Color3.fromRGB(45, 160, 45) or Color3.fromRGB(160, 45, 45)
    camera.CameraType = active and Enum.CameraType.Scriptable or Enum.CameraType.Custom
    if not active then camera.FieldOfView = 70; currentFOV = 70 end
    if lp.Character then lp.Character.HumanoidRootPart.Anchored = active end
    Notify("Freecam", active and "Enabled" or "Disabled", active and Color3.new(0,1,0) or Color3.new(1,0,0))
end)

cineBtn.MouseButton1Click:Connect(function()
    isCinematic = not isCinematic
    cineBtn.Text = isCinematic and "🎬 CINEMATIC: ON" or "🎬 CINEMATIC: OFF"
    cineBtn.BackgroundColor3 = isCinematic and Color3.fromRGB(80, 80, 200) or Color3.fromRGB(50, 50, 50)
    Notify("Cinematic", isCinematic and "Smooth On" or "Smooth Off", Color3.new(0.4,0.6,1))
end)

tpBtn.MouseButton1Click:Connect(function()
    if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
        lp.Character.HumanoidRootPart.Anchored = false
        lp.Character.HumanoidRootPart.CFrame = camera.CFrame
        task.wait(0.1) if active then lp.Character.HumanoidRootPart.Anchored = true end
        Notify("Teleport", "Success!", Color3.new(1,0.8,0))
    end
end)

local function CreateStatusLabel(order)
    local l = Instance.new("TextLabel", content); l.Size = UDim2.new(1,0,0,12); l.BackgroundTransparency = 1; l.TextColor3 = Color3.fromRGB(200,200,200); l.Font = Enum.Font.Gotham; l.TextSize = 8; l.LayoutOrder = order; return l
end

local speedLabel = CreateStatusLabel(5)
local senLabel = CreateStatusLabel(7)

local function UpdateStats()
    speedLabel.Text = "Current Speed: " .. string.format("%.1f", moveSpeed)
    senLabel.Text = "Sensitivity: " .. string.format("%.1f", sensitivity * 10)
end
UpdateStats()

local function DualBtn(label, inc, dec, hold, order)
    local f = Instance.new("Frame", content); f.Size = UDim2.new(1, 0, 0, 26); f.BackgroundTransparency = 1; f.LayoutOrder = order
    local l = Instance.new("TextButton", f); l.Size = UDim2.new(0.48, 0, 1, 0); l.Text = label.."+"; l.BackgroundColor3 = Color3.fromRGB(35, 35, 35); l.TextColor3 = Color3.new(1,1,1); l.Font = Enum.Font.GothamBold; l.TextSize = 8; Instance.new("UICorner", l)
    local r = Instance.new("TextButton", f); r.Size = UDim2.new(0.48, 0, 1, 0); r.Position = UDim2.new(0.52, 0, 0, 0); r.Text = label.."-"; r.BackgroundColor3 = Color3.fromRGB(35, 35, 35); r.TextColor3 = Color3.new(1,1,1); r.Font = Enum.Font.GothamBold; r.TextSize = 8; Instance.new("UICorner", r)
    if hold then
        l.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Touch") or i.UserInputType.Name:find("Mouse") then inc(true) end end); l.InputEnded:Connect(function() inc(false) end)
        r.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Touch") or i.UserInputType.Name:find("Mouse") then dec(true) end end); r.InputEnded:Connect(function() dec(false) end)
    else
        l.MouseButton1Click:Connect(function() inc() UpdateStats() end); r.MouseButton1Click:Connect(function() dec() UpdateStats() end)
    end
end

DualBtn("SPEED ", function() moveSpeed = moveSpeed+0.5 end, function() moveSpeed = math.max(0.1, moveSpeed-0.5) end, false, 4)
DualBtn("SEN   ", function() sensitivity = sensitivity+0.1 end, function() sensitivity = math.max(0.1, sensitivity-0.1) end, false, 6)
DualBtn("FLY ", function(h) targetUpDir = h and 1 or 0 end, function(h) targetUpDir = h and -1 or 0 end, true, 8)
DualBtn("FOV ", function(h) zoomDir = h and -1 or 0 end, function(h) zoomDir = h and 1 or 0 end, true, 9)

local function MakeDraggable(f)
    local d, di, ds, sp; f.InputBegan:Connect(function(i) if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then d = true; ds = i.Position; sp = f.Position; i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then d = false end end) end end)
    f.InputChanged:Connect(function(i) if (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then di = i end end)
    uis.InputChanged:Connect(function(i) if i == di and d then local del = i.Position - ds; f.Position = UDim2.new(sp.X.Scale, sp.X.Offset + del.X, sp.Y.Scale, sp.Y.Offset + del.Y) end end)
end
MakeDraggable(mainFrame); MakeDraggable(miniBtn)

shrinkBtn.MouseButton1Click:Connect(function() mainFrame.Visible = false; miniBtn.Position = mainFrame.Position; miniBtn.Visible = true end)
miniBtn.MouseButton1Click:Connect(function() miniBtn.Visible = false; mainFrame.Position = miniBtn.Position; mainFrame.Visible = true end)
closeBtn.MouseButton1Click:Connect(Cleanup)

_G.NumpuConnection = runService.RenderStepped:Connect(function(dt)
    if not active then return end
    if zoomDir ~= 0 then currentFOV = math.clamp(currentFOV + (zoomDir * 0.8), 5, 120) end
    camera.FieldOfView = camera.FieldOfView + (currentFOV - camera.FieldOfView) * 0.2
    local s = isCinematic and 0.05 or 0.2
    rotX = rotX + (targetRotX - rotX) * s; rotY = rotY + (targetRotY - rotY) * s
    upDir = upDir + (targetUpDir - upDir) * s; moveVec = moveVec + (targetMoveVec - moveVec) * s
    camera.CFrame = CFrame.new(camera.CFrame.Position) * CFrame.Angles(0, math.rad(-rotX), 0) * CFrame.Angles(math.rad(-rotY), 0, 0)
    local m = (camera.CFrame.LookVector * -moveVec.Z + camera.CFrame.RightVector * moveVec.X + Vector3.new(0, upDir, 0))
    if m.Magnitude > 0 then camera.CFrame = camera.CFrame + m * (moveSpeed * dt * 50) end
end)

uis.InputBegan:Connect(function(i,p) if p or not active then return end if i.UserInputType == Enum.UserInputType.Touch then if i.Position.X < camera.ViewportSize.X/2 then moveTouch = i; touchStart = Vector2.new(i.Position.X, i.Position.Y) else rotTouch = i end end end)
uis.InputChanged:Connect(function(i) if not active then return end if i == moveTouch then local d = Vector2.new(i.Position.X, i.Position.Y) - touchStart; targetMoveVec = Vector3.new(d.X/80, 0, d.Y/80) elseif i == rotTouch then targetRotX = targetRotX + i.Delta.X * sensitivity; targetRotY = targetRotY + i.Delta.Y * sensitivity end end)
uis.InputEnded:Connect(function(i) if i == moveTouch then moveTouch = nil; targetMoveVec = Vector3.new() elseif i == rotTouch then rotTouch = nil end end)

local function StartIntro()
    local introGui = Instance.new("ScreenGui", lp.PlayerGui)
    local bg = Instance.new("Frame", introGui); bg.Size = UDim2.new(1, 0, 1, 0); bg.BackgroundColor3 = Color3.new(0,0,0); bg.BackgroundTransparency = 1
    local it = Instance.new("TextLabel", bg); it.Size = UDim2.new(1, 0, 0, 100); it.Position = UDim2.new(0,0,0.5,-50); it.BackgroundTransparency = 1; it.Text = "NUMPU HUB"; it.TextColor3 = Color3.new(1,1,1); it.TextSize = 50; it.Font = Enum.Font.GothamBold; it.TextTransparency = 1
    tweenService:Create(bg, TweenInfo.new(0.5), {BackgroundTransparency = 0.4}):Play(); tweenService:Create(it, TweenInfo.new(0.6, Enum.EasingStyle.Back), {TextTransparency = 0, TextSize = 60}):Play(); task.wait(1.5)
    tweenService:Create(bg, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play(); local out = tweenService:Create(it, TweenInfo.new(0.5), {TextTransparency = 1, TextSize = 40}); out:Play()
    out.Completed:Connect(function() 
        introGui:Destroy()
        mainFrame.Visible = true; mainFrame.Size = UDim2.new(0,0,0,0)
        tweenService:Create(mainFrame, TweenInfo.new(0.6, Enum.EasingStyle.Elastic), {Size = UDim2.new(0, 190, 0, 265)}):Play()
        Notify("NUMPU HUB", "Ready!", Color3.new(1,1,1))
    end)
end
task.spawn(StartIntro)
