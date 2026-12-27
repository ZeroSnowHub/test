local plr = game:GetService("Players").LocalPlayer
local warp = game.ReplicatedStorage.Shared.Framework.Utility.Modules.Warp.Index.Event.Reliable
local b1 = buffer.fromstring("\004")
local b2 = buffer.fromstring("\254\001\000\006\003LMB")

local function findTarget()
local char = plr.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
if not root then return nil end
local best, bd = nil, 1e9
for _, v in ipairs(workspace:GetDescendants()) do
if v:IsA("Model") then
local hum = v:FindFirstChildOfClass("Humanoid")
local hrp = v:FindFirstChild("HumanoidRootPart")
if hum and hrp and v ~= char and hum.Health > 0 then
local d = (hrp.Position - root.Position).Magnitude
if d < bd then bd, best = d, v end
end
end
end
return best
end

local target = findTarget()
if not target then warn("khong tim thay dummy") return end
local hum = target:FindFirstChildOfClass("Humanoid")
local troot = target:FindFirstChild("HumanoidRootPart")
print("TARGET:", target.Name, hum.Health)

local function stick()
local root = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
if root and troot then
local p = troot.Position - troot.CFrame.LookVector * 3
root.CFrame = CFrame.new(p, Vector3.new(troot.Position.X, p.Y, troot.Position.Z))
end
end

local function test(rate, dur)
stick() task.wait(0.2)
local h0 = hum.Health
local t0 = os.clock()
while os.clock() - t0 < dur do
stick()
warp:FireServer(b1, b2, nil)
task.wait(rate)
end
task.wait(0.4)
local done = h0 - hum.Health
print(string.format("RATE %.2f -> %.1f HP / %.0fs = %.1f HP/s", rate, done, dur, done/dur))
end

for _, r in ipairs({0.5, 0.3, 0.2, 0.15, 0.1, 0.05}) do
test(r, 2)
if hum.Health <= 0 then print("dummy chet roi, doi con khac chay lai") break end
end
