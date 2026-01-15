local lp = game.Players.LocalPlayer
local camera = workspace.CurrentCamera
local runService = game:GetService("RunService")
local uis = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")

local function Cleanup()
    if _G.NumpuConnection then _G.NumpuConnection:Disconnect() _G.NumpuConnection = nil end
    local old = lp.PlayerGui:FindFirstChild("NumpuTurbo")
    if old then old:Destroy() end
    if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then 
        lp.Character.HumanoidRootPart.Anchored = false 
    end
    camera.CameraType = Enum.CameraType.Custom
end
Cleanup()

local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "NumpuTurbo"; screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame", screenGui)
mainFrame.Size = UDim2.new(0, 190, 0, 310) -- ขยายความสูงเพิ่มเป็น 310
mainFrame.Position = UDim2.new(0.5, -95, 0.5, -155)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15); mainFrame.Visible = true; mainFrame.Active = true
Instance.new("UICorner", mainFrame)
local mainStroke = Instance.new("UIStroke", mainFrame)
mainStroke.Thickness = 2.5; mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mainStroke.Color = Color3.fromHSV(tick() % 5 / 5, 0.8, 1)

local content = Instance.new("Frame", mainFrame)
content.Size = UDim2.new(1, -16, 1, -40); content.Position = UDim2.new(0, 8, 0, 35); content.BackgroundTransparency = 1
local listLayout = Instance.new("UIListLayout", content); listLayout.Padding = UDim.new(0, 5); listLayout.SortOrder = Enum.SortOrder.LayoutOrder

local function MakeBtn(text, color, order)
    local btn = Instance.new("TextButton", content); btn.Size = UDim2.new(1, 0, 0, 28); btn.Text = text; btn.BackgroundColor3 = color; btn.TextColor3 = Color3.new(1,1,1); btn.Font = Enum.Font.GothamBold; btn.TextSize = 9; btn.LayoutOrder = order; Instance.new("UICorner", btn)
    return btn
end

local active, isCinematic, moveSpeed, currentFOV, sensitivity = false, false, 1.0, 70, 0.4
local targetRotX, targetRotY, rotX, rotY, targetMoveVec, zoomDir, targetUpDir = 0,0,0,0,Vector3.new(),0,0

local fCam = MakeBtn("FREE CAM: OFF", Color3.fromRGB(160, 45, 45), 1)
local cineBtn = MakeBtn("🎬 CINEMATIC: OFF", Color3.fromRGB(50, 50, 50), 2)
local tpBtn = MakeBtn("TELEPORT TO CAM", Color3.fromRGB(100, 85, 30), 3)

fCam.MouseButton1Click:Connect(function()
    active = not active
    fCam.Text = active and "FREE CAM: ON" or "FREE CAM: OFF"
    fCam.BackgroundColor3 = active and Color3.fromRGB(45, 160, 45) or Color3.fromRGB(160, 45, 45)
    camera.CameraType = active and Enum.CameraType.Scriptable or Enum.CameraType.Custom
    if lp.Character then lp.Character.HumanoidRootPart.Anchored = active end
end)

cineBtn.MouseButton1Click:Connect(function()
    isCinematic = not isCinematic
    cineBtn.Text = isCinematic and "🎬 CINEMATIC: ON" or "🎬 CINEMATIC: OFF"
    cineBtn.BackgroundColor3 = isCinematic and Color3.fromRGB(80, 80, 200) or Color3.fromRGB(50, 50, 50)
end)

local function DualBtn(label, inc, dec, hold, order)
    local f = Instance.new("Frame", content); f.Size = UDim2.new(1, 0, 0, 26); f.BackgroundTransparency = 1; f.LayoutOrder = order
    local l = Instance.new("TextButton", f); l.Size = UDim2.new(0.48, 0, 1, 0); l.Text = label.."+"; l.BackgroundColor3 = Color3.fromRGB(35, 35, 35); l.TextColor3 = Color3.new(1,1,1); l.Font = Enum.Font.GothamBold; l.TextSize = 8; Instance.new("UICorner", l)
    local r = Instance.new("TextButton", f); r.Size = UDim2.new(0.48, 0, 1, 0); r.Position = UDim2.new(0.52, 0, 0, 0); r.Text = label.."-"; r.BackgroundColor3 = Color3.fromRGB(35, 35, 35); r.TextColor3 = Color3.new(1,1,1); r.Font = Enum.Font.GothamBold; r.TextSize = 8; Instance.new("UICorner", r)
    if hold then
        l.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Touch") or i.UserInputType.Name:find("Mouse") then inc(true) end end); l.InputEnded:Connect(function() inc(false) end)
        r.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Touch") or i.UserInputType.Name:find("Mouse") then dec(true) end end); r.InputEnded:Connect(function() dec(false) end)
    else
        l.MouseButton1Click:Connect(function() inc() end); r.MouseButton1Click:Connect(function() dec() end)
    end
end

DualBtn("SPEED ", function() moveSpeed = moveSpeed+0.5 end, function() moveSpeed = math.max(0.1, moveSpeed-0.5) end, false, 4)
DualBtn("SEN   ", function() sensitivity = sensitivity+0.1 end, function() sensitivity = math.max(0.1, sensitivity-0.1) end, false, 6)
DualBtn("FLY ", function(h) targetUpDir = h and 1 or 0 end, function(h) targetUpDir = h and -1 or 0 end, true, 8)
DualBtn("FOV ", function(h) zoomDir = h and -1 or 0 end, function(h) zoomDir = h and 1 or 0 end, true, 9)

_G.NumpuConnection = runService.RenderStepped:Connect(function(dt)
    if not active then return end
    if zoomDir ~= 0 then currentFOV = math.clamp(currentFOV + (zoomDir * 0.8), 5, 120) end
    camera.FieldOfView = camera.FieldOfView + (currentFOV - camera.FieldOfView) * 0.2
    local s = isCinematic and 0.05 or 0.2
    rotX = rotX + (targetRotX - rotX) * s; rotY = rotY + (targetRotY - rotY) * s
    camera.CFrame = CFrame.new(camera.CFrame.Position) * CFrame.Angles(0, math.rad(-rotX), 0) * CFrame.Angles(math.rad(-rotY), 0, 0)
    local m = (camera.CFrame.LookVector * -targetMoveVec.Z + camera.CFrame.RightVector * targetMoveVec.X + Vector3.new(0, targetUpDir, 0))
    camera.CFrame = camera.CFrame + m * (moveSpeed * dt * 50)
    mainStroke.Color = Color3.fromHSV(tick() % 5 / 5, 0.8, 1)
end)

local moveTouch, rotTouch, touchStart = nil, nil, Vector2.new()
uis.InputBegan:Connect(function(i,p) if p or not active then return end if i.UserInputType == Enum.UserInputType.Touch then if i.Position.X < camera.ViewportSize.X/2 then moveTouch = i; touchStart = Vector2.new(i.Position.X, i.Position.Y) else rotTouch = i end end end)
uis.InputChanged:Connect(function(i) if not active then return end if i == moveTouch then local d = Vector2.new(i.Position.X, i.Position.Y) - touchStart; targetMoveVec = Vector3.new(d.X/80, 0, d.Y/80) elseif i == rotTouch then targetRotX = targetRotX + i.Delta.X * sensitivity; targetRotY = targetRotY + i.Delta.Y * sensitivity end end)
uis.InputEnded:Connect(function(i) if i == moveTouch then moveTouch = nil; targetMoveVec = Vector3.new() elseif i == rotTouch then rotTouch = nil end end)
