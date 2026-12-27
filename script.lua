-- ===== SAKURA STAND · FAST KILL (MOBILE - không cần phím) =====
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local lp = Players.LocalPlayer

-- 1) Lấy remote Warp (tự dò nếu đường dẫn không khớp)
local remote = (function()
local ok, r = pcall(function()
return RS.Shared.Framework.Utility.Modules.Warp.Index.Event.Reliable
end)
if ok and r then return r end
for _, d in ipairs(RS:GetDescendants()) do
if d:IsA("RemoteEvent") and d.Name == "Reliable"
and d:GetFullName():lower():find("warp") then
return d
end
end
end)()

if not remote then
print("[KILL] không tìm thấy remote Warp")
return
end
print("[KILL] remote OK: " .. remote:GetFullName())

-- 2) Payload đánh chuột trái
local P1 = buffer.fromstring("\004")
local P2 = buffer.fromstring("\254\001\000\006\003LMB")

local RATE = 350 -- gói/giây (bị kick thì hạ 150)
local TELE = true -- tự kéo tới mục tiêu khi quá xa
local on = true -- tự bật luôn khi Execute

-- 3) Tạo UI
local okh, h = pcall(gethui)
local gui = Instance.new("ScreenGui")
gui.Name = "KillUI"
gui.ResetOnSpawn = false
gui.Parent = (okh and h) or lp:WaitForChild("PlayerGui")

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 130, 0, 48)
btn.Position = UDim2.new(0, 16, 0.30, 0)
btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.TextScaled = true
btn.Text = "[ON] KILL"
btn.Parent = gui

local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(0, 220, 0, 30)
lbl.Position = UDim2.new(0, 16, 0.30, 52)
lbl.BackgroundTransparency = 1
lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
lbl.TextScaled = true
lbl.Text = "0 pkt/s"
lbl.Parent = gui

-- 4) Tìm mục tiêu gần nhất
local function nearest()
local myroot = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
local best, bd
for _, p in ipairs(Players:GetPlayers()) do
if p ~= lp and p.Character then
local hu = p.Character:FindFirstChildOfClass("Humanoid")
local r = p.Character:FindFirstChild("HumanoidRootPart")
if hu and r and hu.Health > 0 then
local d = myroot and (myroot.Position - r.Position).Magnitude or 0
if not bd or d < bd then best, bd = p, d end
end
end
end
return best
end

btn.MouseButton1Click:Connect(function()
on = not on
end)

-- 5) Vòng bắn
local sent, target = 0, nil
task.spawn(function()
while true do
local dt = 0.05
if on then
target = nearest()
if TELE and target and lp.Character then
local myroot = lp.Character:FindFirstChild("HumanoidRootPart")
local tr = target.Character:FindFirstChild("HumanoidRootPart")
if myroot and tr and (myroot.Position - tr.Position).Magnitude > 14 then
pcall(function()
myroot.CFrame = tr.CFrame * CFrame.new(0, 0, 3)
end)
end
end
for _ = 1, math.floor(RATE * dt) do
pcall(function() remote:FireServer(P1, P2, nil) end)
sent = sent + 1
end
end
task.wait(dt)
end
end)

task.spawn(function()
while true do
task.wait(1)
lbl.Text = (target and target.Name or "-") .. " | " .. sent .. " pkt/s"
btn.Text = on and "[ON] KILL" or "[OFF] KILL"
btn.BackgroundColor3 = on and Color3.fromRGB(0, 150, 60) or Color3.fromRGB(45, 45, 45)
sent = 0
end
end)

print("[KILL] đang chạy - tự bật. Bấm nút [ON] để tắt/bật.")
