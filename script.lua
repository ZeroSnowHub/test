-- KILL TEST MOBILE: teleport + spam M1
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Event = RS.Shared.Framework.Utility.Modules.Warp.Index.Event.Reliable
local A = buffer.fromstring("\004")
local B = buffer.fromstring("\254\001\000\006\003LMB")

local LP = Players.LocalPlayer
local RATE = 0.12 -- giay giua 2 phat (tang/giam de tinh chinh)
local RADIUS = 300 -- ban kinh tim muc tieu
local FACING = true -- quay mat vao muc tieu
local ON = false
local n = 0

-- ===== HUD =====
local sg = Instance.new("ScreenGui")
sg.Name = "KillHUD_999"
sg.ResetOnSpawn = false
local okParent = pcall(function()
sg.Parent = (gethui and gethui()) or game:GetService("CoreGui")
end)
if not okParent or not sg.Parent then
sg.Parent = LP:WaitForChild("PlayerGui")
end

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 190, 0, 62)
btn.Position = UDim2.new(0, 16, 0.32, 0)
btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
btn.BackgroundTransparency = 0.3
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.TextSize = 15
btn.Font = Enum.Font.GothamBold
btn.Text = "KILL: OFF"
btn.Parent = sg

-- ===== Tim muc tieu gan nhat =====
local function findNearest()
local myChar = LP.Character
local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
if not myRoot then return nil end
local mp = myRoot.Position
local best, bd = nil, RADIUS

local function check(m)
if m == myChar then return end
local h = m:FindFirstChildOfClass("Humanoid")
local r = m:FindFirstChild("HumanoidRootPart")
if h and r and h.Health > 0 then
local d = (r.Position - mp).Magnitude
if d < bd then bd = d; best = r end
end
end
local function scan(cont, depth)
for _, c in ipairs(cont:GetChildren()) do
if c:IsA("Model") and c:FindFirstChildOfClass("Humanoid") then
check(c)
elseif depth > 0 and (c:IsA("Folder") or c:IsA("Model")) then
scan(c, depth - 1)
end
end
end
scan(workspace, 2)
return best, bd
end

-- ===== Nut bat/tat =====
btn.MouseButton1Click:Connect(function()
ON = not ON
btn.Text = ON and "KILL: ON" or "KILL: OFF"
btn.BackgroundColor3 = ON and Color3.fromRGB(180, 30, 30) or Color3.fromRGB(20, 20, 20)
end)

-- ===== Vong lap chinh =====
local acc = 0
RunService.Heartbeat:Connect(function(dt)
if not ON then return end
acc = acc + dt
if acc < RATE then return end
acc = 0

local r, d = findNearest()
local root = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
if not r or not root then return end

if FACING then
root.CFrame = CFrame.lookAt(r.Position + Vector3.new(0, 0, 3), r.Position)
else
if d and d > 5 then
root.CFrame = r.CFrame * CFrame.new(0, 0, 3)
end
end

Event:FireServer(A, B, nil)
n = n + 1
btn.Text = string.format("KILL: ON #%d %.0fs", n, d or 0)
end)

print("KILL HUD san sang - bam nut de bat")
