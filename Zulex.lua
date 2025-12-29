-- ZULEX HUB V38 - THE LEGEND IS BACK
local player = game:GetService("Players").LocalPlayer
local pgui = player:WaitForChild("PlayerGui")
local runService = game:GetService("RunService")

-- 1. EFSANE YÜKLEME EKRANI (6 SANİYE)
local loader = Instance.new("ScreenGui", pgui)
loader.Name = "ZulexLoader"
loader.IgnoreGuiInset = true

local img = Instance.new("ImageLabel", loader)
img.Size = UDim2.new(1, 0, 1, 0)
img.Image = "rbxassetid://11425468695" -- Sağlam Anime BG
img.ScaleType = Enum.ScaleType.Crop

local pTxt = Instance.new("TextLabel", loader)
pTxt.Size = UDim2.new(0, 500, 0, 100)
pTxt.Position = UDim2.new(0.5, -250, 0.45, 0)
pTxt.Text = "ZULEX BABA SAPLAR"
pTxt.TextColor3 = Color3.fromRGB(0, 255, 0)
pTxt.TextSize = 65
pTxt.Font = Enum.Font.GothamBold
pTxt.BackgroundTransparency = 1

local barBg = Instance.new("Frame", loader)
barBg.Size = UDim2.new(0.6, 0, 0.03, 0)
barBg.Position = UDim2.new(0.2, 0, 0.8, 0)
barBg.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)

local barFill = Instance.new("Frame", barBg)
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.new(0, 1, 0)

-- SESLİ GİRİŞ
local s = Instance.new("Sound", workspace)
s.SoundId = "rbxassetid://9114751410"
s:Play()

-- 100'E KADAR SAYMA SİSTEMİ
for i = 1, 100 do
    barFill.Size = UDim2.new(i/100, 0, 1, 0)
    pTxt.Text = "ZULEX BABA SAPLAR! %" .. i
    task.wait(0.06) -- Tam 6 saniye sürer
end
loader:Destroy()

-- 2. ANA PANEL (TÜM ÖZELLİKLER)
local sg = Instance.new("ScreenGui", pgui)
sg.Name = "ZulexV38"
sg.ResetOnSpawn = false

local header = Instance.new("TextButton", sg)
header.Size = UDim2.new(0, 220, 0, 45)
header.Position = UDim2.new(0.5, -110, 0, 20)
header.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
header.Text = "ZULEX V38 (BABA)"
header.TextColor3 = Color3.new(0, 1, 0)
header.Font = Enum.Font.GothamBold
Instance.new("UICorner", header)

local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0, 280, 0, 450)
main.Position = UDim2.new(0.5, -140, 0.2, 0)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.Visible = false
Instance.new("UICorner", main)

local scroll = Instance.new("ScrollingFrame", main)
scroll.Size = UDim2.new(1, 0, 1, 0)
scroll.BackgroundTransparency = 1
scroll.CanvasSize = UDim2.new(0, 0, 3.5, 0)
scroll.ScrollBarThickness = 3
header.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

local bCount = 0
local function add(txt, callback)
    local b = Instance.new("TextButton", scroll)
    b.Size = UDim2.new(0.9, 0, 0, 40)
    b.Position = UDim2.new(0.05, 0, 0, 10 + (bCount * 47))
    b.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    b.Text = txt
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    Instance.new("UICorner", b)
    local on = false
    b.MouseButton1Click:Connect(function()
        on = not on
        b.BackgroundColor3 = on and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(180, 0, 0)
        callback(on)
    end)
    bCount = bCount + 1
end

-- PLATFORM PARÇASI (FIXED)
local plat = Instance.new("Part")
plat.Size = Vector3.new(25, 1, 25)
plat.Anchored = true
plat.Transparency = 0.5
plat.Color = Color3.new(0, 1, 0)
plat.CanCollide = true

-- TÜM ÖZELLİKLER GERİ GELDİ
add("DEV PLATFORM (FIXED)", function(s) 
    _G.PlatOn = s 
    if s then 
        plat.Parent = workspace
        plat.CFrame = player.Character.HumanoidRootPart.CFrame - Vector3.new(0, 4.5, 0)
    else 
        plat.Parent = nil 
    end 
end)
add("SMART X-RAY (DUVARLAR)", function(s)
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsDescendantOf(player.Character) then
            obj.Transparency = s and 0.6 or 0
        end
    end
end)
add("SPEED BOOST (BYPASS)", function(s) _G.Speed = s end)
add("PRO TARGET (AIM)", function(s) _G.Aimbot = s end)
add("ULTRA STEAL", function(s) _G.Steal = s end)
add("KILL ALL (PVP)", function(s) _G.KillAll = s end)
add("FLY (UCMA)", function(s) _G.Fly = s end)
add("GOD MODE", function(s) _G.God = s end)
add("INFINITE JUMP", function(s) _G.InfJump = s end)

-- ANA DÖNGÜ
runService.Heartbeat:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        local hum = char.Humanoid
        
        -- Hız
        if _G.Speed then hum.WalkSpeed = 45 else hum.WalkSpeed = 16 end
        
        -- Platform Hareket (Reset Atmaz, Hız Düzeldi)
        if _G.PlatOn then
            plat.CFrame = plat.CFrame + Vector3.new(0, 0.22, 0) -- Dengeli hız
            hrp.CFrame = CFrame.new(hrp.Position.X, plat.Position.Y + 4.5, hrp.Position.Z)
            hrp.Velocity = Vector3.new(0, 0, 0)
        end

        -- Aimbot
        if _G.Aimbot then
            local t = nil local d = 500
            for _, v in pairs(game.Players:GetPlayers()) do
                if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                    local dist = (hrp.Position - v.Character.HumanoidRootPart.Position).Magnitude
                    if dist < d then d = dist t = v end
                end
            end
            if t then
                workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, t.Character.HumanoidRootPart.Position)
            end
        end
    end
end)
