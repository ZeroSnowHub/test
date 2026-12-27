repeat task.wait() until game:IsLoaded()
local RS = game:GetService("ReplicatedStorage")
local PL = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LP = PL.LocalPlayer

local RATE = 350 -- gói/giây, bị kick thì hạ 150
local RANGE = 80 -- tầm quét mục tiêu

-- tìm remote đánh (Warp Reliable)
local Warp
pcall(function()
Warp = RS.Shared.Framework.Utility.Modules.Warp.Index.Event.Reliable
end)
if not Warp then
for _, d in ipairs(RS:GetDescendants()) do
if d:IsA("RemoteEvent") and d.Name == "Reliable" then Warp = d break end
end
end
if not Warp then print("[ZAKA] khong tim thay Warp Reliable") return end

local pktTag = buffer.fromstring("\004")
local pktBtn = buffer.fromstring("\254\001\000\006\003LMB")

-- HUD
local sg = Instance.new("ScreenGui")
sg.Name = "ZakaKill"
sg.ResetOnSpawn = false
if gethui then pcall(function() sg.Parent = gethui() end) end
if not sg.Parent then sg.Parent = LP:WaitForChild("PlayerGui") end
local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(0, 210, 0, 46)
lbl.Position = UDim2.new(0, 10, 0, 10)
lbl.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
lbl.BackgroundTransparency = 0.25
lbl.TextColor3 = Color3.fromRGB(255, 80, 80)
lbl.Font = Enum.Font.GothamBold
lbl.TextSize = 14
lbl.Text = "[OFF] bam K"
lbl.Parent = sg

local on = false
local sent = 0
local target = nil

local function getTarget()
if not LP.Character then return nil end
local myHrp = LP.Character:FindFirstChild("HumanoidRootPart")
if not myHrp then return nil end
local best, bd = nil, RANGE
for _, p in ipairs(PL:GetPlayers()) do
if p ~= LP and p.Character then
local hrp = p.Character:FindFirstChild("HumanoidRootPart")
local hum = p.Character:FindFirstChildOfClass("Humanoid")
if hrp and hum and hum.Health > 0 then
local d = (hrp.Position - myHrp.Position).Magnitude
if d < bd then best, bd = p, d end
end
end
end
return best
end

UIS.InputBegan:Connect(function(i, gp)
if gp then return end
if i.KeyCode == Enum.KeyCode.K then
on = not on
lbl.Text = (on and "[ON] " or "[OFF] ") .. "bam K"
lbl.TextColor3 = on and Color3.fromRGB(80, 255, 120) or Color3.fromRGB(255, 80, 80)
end
end)

task.spawn(function()
while true do
local dt = 1 / RATE
if on then
target = getTarget()
if target then
local myHrp = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
local tHrp = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
if myHrp and tHrp then
myHrp.CFrame = tHrp.CFrame * CFrame.new(0, 0, -3) -- dán hitbox sát mục tiêu
end
pcall(function() Warp:FireServer(pktTag, pktBtn, nil) end)
sent = sent + 1
lbl.Text = string.format("[ON] %s | %d pkt/s", target.Name, sent)
end
end
task.wait(dt)
end
end)

task.spawn(function()
while true do
task.wait(1)
if on then sent = 0 end
end
end)
