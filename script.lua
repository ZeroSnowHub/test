-- ZeroSnow | Calamity Script Hub (WindUI Edition)
-- Optimized for DeltaX (Mobile/PC) & Universal Luau Executors

local _env = (type(getgenv) == "function" and getgenv()) or _G
if _env.ZeroSnowUnload then
    pcall(_env.ZeroSnowUnload)
    _env.ZeroSnowUnload = nil
    task.wait(0.15)
end

--==================================================
-- SERVICES & SAFE REFS
--==================================================
local function safeService(name)
    local ok, svc = pcall(game.GetService, game, name)
    if not ok or not svc then return nil end
    if type(cloneref) == "function" then
        local cOk, ref = pcall(cloneref, svc)
        if cOk and ref then return ref end
    end
    return svc
end

local Players = safeService("Players")
local ReplicatedStorage = safeService("ReplicatedStorage")
local RunService = safeService("RunService")
local UserInputService = safeService("UserInputService")
local CollectionService = safeService("CollectionService")
local HttpService = safeService("HttpService")
local VirtualUser = safeService("VirtualUser")
local TeleportService = safeService("TeleportService")
local Workspace = safeService("Workspace")
local Lighting = safeService("Lighting")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 15)

--==================================================
-- ICON CONFIG (Lightweight Lucide / Optional Custom Asset)
--==================================================
-- Note: Local PC paths do not load inside mobile executors like DeltaX.
-- Using WindUI's built-in "snowflake" icon by default ensures 0-latency & full cross-platform compatibility.
-- If you upload the snowflake PNG to Roblox Creator Hub, replace with "rbxassetid://YOUR_ASSET_ID".
local MENU_TITLE = "ZeroSnow"
local MENU_ICON = "snowflake"
local MENU_VERSION = "v1.0.0"

--==================================================
-- LOAD WINDUI
--==================================================
local WindUI
do
    local ok, res = pcall(function()
        return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
    end)
    if ok and type(res) == "table" then
        WindUI = res
    else
        warn("[ZeroSnow] Failed to load WindUI:", res)
        return
    end
end

pcall(function()
    WindUI:AddTheme({
        Name = "ZeroSnow",
        Accent = Color3.fromHex("#7dd3fc"),
        Background = Color3.fromHex("#09121e"),
        Dialog = Color3.fromHex("#0f1c2e"),
        Outline = Color3.fromHex("#38bdf8"),
        Text = Color3.fromHex("#f0f9ff"),
        Placeholder = Color3.fromHex("#94a3b8"),
        Button = Color3.fromHex("#162942"),
        Icon = Color3.fromHex("#bae6fd"),
    })
    WindUI:SetTheme("ZeroSnow")
end)

--==================================================
-- GAME MODULES & REMOTES (SAFE REQUIRE)
--==================================================
local function safeReq(inst)
    if not inst then return nil end
    local ok, mod = pcall(require, inst)
    return ok and mod or nil
end

local TitanFolder = ReplicatedStorage:FindFirstChild("Titan")
local RemotesFolder = TitanFolder and TitanFolder:FindFirstChild("Remotes")
local PacketsFolder = ReplicatedStorage:FindFirstChild("Networking") and ReplicatedStorage.Networking:FindFirstChild("Packets")
local VisualsFolder = ReplicatedStorage:FindFirstChild("Utilities") and ReplicatedStorage.Utilities:FindFirstChild("Visuals")
local ReplicatorCombatFolder = VisualsFolder and VisualsFolder:FindFirstChild("Replicator") and VisualsFolder.Replicator:FindFirstChild("Combat")

local EntityPacket = PacketsFolder and safeReq(PacketsFolder:FindFirstChild("EntityPacket"))
local VisualPacket = PacketsFolder and safeReq(PacketsFolder:FindFirstChild("VisualPacket"))
local EntityReplicator = ReplicatedStorage:FindFirstChild("Entity")
    and ReplicatedStorage.Entity:FindFirstChild("Replicators")
    and safeReq(ReplicatedStorage.Entity.Replicators:FindFirstChild("EntityReplicator"))

local M1ArgsResolver = ReplicatedStorage:FindFirstChild("Entity")
    and ReplicatedStorage.Entity:FindFirstChild("Control")
    and ReplicatedStorage.Entity.Control:FindFirstChild("ClientInput")
    and safeReq(ReplicatedStorage.Entity.Control.ClientInput:FindFirstChild("M1"))

local WeaponStats = TitanFolder and safeReq(TitanFolder:FindFirstChild("WeaponStats"))
local GuardModule = TitanFolder and safeReq(TitanFolder:FindFirstChild("Guard"))
local Factions = TitanFolder and safeReq(TitanFolder:FindFirstChild("Factions"))
local SafeZone = TitanFolder and safeReq(TitanFolder:FindFirstChild("SafeZone"))
local MissionMarkers = VisualsFolder and safeReq(VisualsFolder:FindFirstChild("MissionMarkers"))

local CombatIndicatorMod = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Indicator")
local CombatFeintMod = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Feint")
local CombatSwingMod = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Swing")

local PhoneRemote = RemotesFolder and RemotesFolder:FindFirstChild("Phone")
local MissionActionRemote = RemotesFolder and RemotesFolder:FindFirstChild("MissionAction")
local StoryActRemote = RemotesFolder and RemotesFolder:FindFirstChild("StoryAct")
local CurseFeastRemote = RemotesFolder and RemotesFolder:FindFirstChild("CurseFeast")

--==================================================
-- BUILD HIT TIMING & ANIMATION CACHE
--==================================================
local PerfectWindow = (GuardModule and GuardModule.Knobs and GuardModule.Knobs.PerfectWindow) or 0.1
local HitGuess = (WeaponStats and WeaponStats.K and WeaponStats.K.HitGuess) or 0.33
local HitAtMap = {}

if WeaponStats and WeaponStats.K and type(WeaponStats.K.HitAt) == "table" then
    for id, delaySec in pairs(WeaponStats.K.HitAt) do
        HitAtMap[tostring(id)] = tonumber(delaySec) or HitGuess
    end
end

local WeaponAttackAnimIds = {}
do
    local anims = ReplicatedStorage:FindFirstChild("Animations")
    local weaponsAnims = anims and anims:FindFirstChild("Weapons")
    if weaponsAnims then
        for _, desc in ipairs(weaponsAnims:GetDescendants()) do
            if desc:IsA("Animation") then
                local parentName = desc.Parent and desc.Parent.Name or ""
                if parentName == "Swings"
                    or desc.Name == "Critical"
                    or desc.Name == "Aerial"
                    or desc.Name == "RunAttack"
                then
                    local numId = string.match(desc.AnimationId or "", "%d+")
                    if numId then
                        WeaponAttackAnimIds[numId] = HitAtMap[numId] or HitGuess
                    end
                end
            end
        end
    end
end

--==================================================
-- STATE & CLEANUP REGISTRY
--==================================================
local Running = true
local Connections = {}
local Threads = {}
local EnemyAnimConns = {}
local PendingParry = {}
local FeintStamp = {}
local LastParryAt = 0
local LastAttackAt = 0
local LastCritAt = 0
local LastSkillAt = 0
local LastChargeAt = 0
local LastSenseAt = 0
local LastClockInAt = 0
local LastCallAnswerAt = 0
local LastPromptAt = 0
local UnloadFn = nil

local Config = {
    -- Auto Parry
    AutoParry = false,
    AntiFeint = true,
    ParryCritMode = "Parry", -- "Parry" | "Perfect Dash" | "Ignore"
    ParryAlliesSkip = true,
    ParryRange = 24,
    ParryLeadMs = 30,
    ParryHoldMs = 135,
    ParryCooldown = 0.25,
    AutoDashAttack = false,

    -- Attack / Combat Assist
    FastAttack = false,
    FastAttackDelay = 0.06,
    AutoCritical = false,
    AutoSkillWeave = false,
    AutoAim = true,
    LongAttack = false,
    LongAttackMode = "Behind", -- "Behind" | "Above" | "Ranged Only"
    LongAttackRange = 65,
    MagnetDistance = 5.5,
    AutoExecute = false,
    AutoAbsorb = false,

    -- Auto Quest & Farm
    AutoQuest = false,
    QuestMode = "Both", -- "Both" | "Missions Only" | "Story Only"
    AutoClockIn = true,
    AutoAnswerCall = true,
    AutoAdvanceDialogue = true,
    AutoFarmHostiles = false,
    FarmRange = 260,
    FarmOffsetMode = "Behind", -- "Behind" | "Above"
    FarmDistance = 5.5,
    AutoCollectLoot = false,
    MoveMode = "Tween", -- "Tween" | "Instant CFrame"
    MoveSpeed = 140,

    -- Assist & Visuals
    AutoChargeCE = false,
    ChargeBelowPct = 40,
    AutoCursedSense = false,
    ESP_Hostiles = false,
    ESP_Players = false,
    ESP_LootAndMission = false,
    ESP_Shrines = false,

    -- Player & Perf
    WalkSpeedEnabled = false,
    WalkSpeedValue = 28,
    JumpPowerEnabled = false,
    JumpPowerValue = 65,
    InfiniteAirJump = false,
    Noclip = false,
    NoFallStun = false,
    AntiAFK = true,
    LowFXMode = false,
}

local function trackConn(conn)
    if conn then
        table.insert(Connections, conn)
    end
    return conn
end

local function trackThread(t)
    if t then
        table.insert(Threads, t)
    end
    return t
end

--==================================================
-- CORE GAME HELPERS (VERIFIED CALAMITY STRUCTURE)
--==================================================
local function getMyChar()
    local char = LocalPlayer.Character
    if not char or not char.Parent then return nil, nil, nil end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not (hrp and hrp:IsA("BasePart") and hum and hum.Health > 0) then
        return nil, nil, nil
    end
    return char, hrp, hum
end

local function isDeadModel(model, hum)
    if not model or not model.Parent then return true end
    if model:GetAttribute("Dead")
        or model:GetAttribute("Exorcised") == true
        or model:GetAttribute("Slain") == true
        or model:GetAttribute("Beheaded")
        or model:GetAttribute("KaisenState") == "dead"
    then
        return true
    end
    if hum then
        if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then
            return true
        end
    end
    return not model:FindFirstChild("HumanoidRootPart")
end

local function isCivilian(model)
    if not model then return false end
    if model:GetAttribute("Civilian") == true then return true end
    if model:GetAttribute("Faction") == "Civilian" then return true end
    if model:GetAttribute("KaisenFolk") == true and model:GetAttribute("KaisenAggression") == "Flee" then
        local aggro = tonumber(model:GetAttribute("KaisenAggro")) or 0
        if aggro ~= LocalPlayer.UserId and model:GetAttribute("KaisenState") ~= "fight" then
            return true
        end
    end
    return false
end

local function isAllied(myChar, targetChar)
    if targetChar == myChar then return true end
    if Factions and type(Factions.Allied) == "function" then
        local ok, allied = pcall(Factions.Allied, myChar, targetChar)
        if ok and allied then return true end
    end
    local summonOf = targetChar:GetAttribute("SummonOf")
    if type(summonOf) == "number" and summonOf == LocalPlayer.UserId then
        return true
    end
    return false
end

local function isHostileTarget(myChar, model, allowPlayers)
    if not model or model == myChar or not model.Parent then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    local root = model:FindFirstChild("HumanoidRootPart")
    if not (hum and root and root:IsA("BasePart")) then return false end
    if isDeadModel(model, hum) then return false end
    if isCivilian(model) then return false end
    if Config.ParryAlliesSkip and isAllied(myChar, model) then return false end

    local plr = Players:GetPlayerFromCharacter(model)
    if plr then
        return allowPlayers == true
    end

    -- Check NPC hostility/faction
    if model:GetAttribute("Boss") ~= nil or model:GetAttribute("BossId") ~= nil then
        return true
    end
    if model:GetAttribute("CurseKind") ~= nil or model:GetAttribute("CurseGrade") ~= nil or model:GetAttribute("Vengeful") ~= nil then
        return true
    end
    local faction = model:GetAttribute("Faction")
    if faction == "Curse" or faction == "CurseUser" or faction == "Ritual" then
        return true
    end
    if tonumber(model:GetAttribute("KaisenAggro")) == LocalPlayer.UserId or model:GetAttribute("KaisenState") == "fight" then
        return true
    end
    if Factions and type(Factions.Hostile) == "function" then
        local ok, hostile = pcall(Factions.Hostile, myChar, model)
        if ok and hostile then return true end
    end
    return false
end

local function getDisplayName(model)
    if not model then return "Unknown" end
    local plr = Players:GetPlayerFromCharacter(model)
    if plr then return plr.DisplayName end
    for _, attr in ipairs({ "Boss", "CurseUserName", "KaisenName", "CurseName", "DisplayName" }) do
        local v = model:GetAttribute(attr)
        if type(v) == "string" and v ~= "" then
            return v
        end
    end
    return model.Name
end

local function isInSafeZone(pos)
    if not SafeZone or type(SafeZone.At) ~= "function" then return false end
    local ok, res = pcall(SafeZone.At, pos)
    return ok and res == true
end

local function getEntityRoot(inst)
    if not inst or not inst.Parent then return nil end
    if inst:IsA("BasePart") then return inst end
    if inst:IsA("Model") then
        return inst:FindFirstChild("HumanoidRootPart") or inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart")
    end
    return nil
end

local function fireInput(action, isDown, args)
    if EntityPacket and EntityPacket.Input then
        pcall(function()
            EntityPacket.Input:Fire(action, isDown, args)
        end)
    end
end

local function getM1Payload()
    if M1ArgsResolver and EntityReplicator and EntityReplicator.Entity then
        local ok, res = pcall(M1ArgsResolver, EntityReplicator.Entity)
        if ok and type(res) == "string" then
            return res
        end
    end
    return "Default"
end

local function safeFirePrompt(prompt)
    if not (prompt and prompt.Parent and prompt.Enabled) then return false end
    if type(fireproximityprompt) == "function" then
        local ok = pcall(fireproximityprompt, prompt)
        if ok then return true end
    end
    local ok = pcall(function()
        prompt:InputHoldBegin()
        local dur = tonumber(prompt.HoldDuration) or 0
        if dur > 0 then
            task.wait(math.min(dur + 0.08, 4))
        end
        prompt:InputHoldEnd()
    end)
    return ok
end

local function moveToCFrame(hrp, targetCF)
    if not (hrp and hrp.Parent) then return end
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero

    local dist = (hrp.Position - targetCF.Position).Magnitude
    if Config.MoveMode == "Instant CFrame" or dist <= 18 then
        hrp.CFrame = targetCF
        return
    end

    local dt = 0.05
    local step = Config.MoveSpeed * dt
    local alpha = math.clamp(step / dist, 0.05, 1)
    local nextPos = hrp.Position:Lerp(targetCF.Position, alpha)
    hrp.CFrame = CFrame.new(nextPos) * targetCF.Rotation
end

local function getCombatCFrame(targetRoot, mode, dist)
    local pos = targetRoot.Position
    if mode == "Above" then
        local camPos = pos + Vector3.new(0, dist, 0)
        return CFrame.lookAt(camPos, pos)
    end
    local backPos = (targetRoot.CFrame * CFrame.new(0, 0, dist)).Position
    return CFrame.lookAt(backPos, pos)
end

local function isRangedWeapon()
    local char = LocalPlayer.Character
    if not char then return false end
    local w = char:GetAttribute("Weapon")
    if WeaponStats and WeaponStats.K and WeaponStats.K.Ranged then
        return WeaponStats.K.Ranged[w] == true
    end
    return w == "Bow" or w == "Glock" or w == "DualPistols"
end

local function getEntitiesFolder()
    local world = Workspace:FindFirstChild("World")
    return world and world:FindFirstChild("Entities")
end

local function getNearestHostile(maxDist, includePlayers)
    local char, hrp = getMyChar()
    if not char then return nil, math.huge end

    local bestModel, bestDist = nil, maxDist or math.huge
    local entities = getEntitiesFolder()
    if entities then
        for _, model in ipairs(entities:GetChildren()) do
            if isHostileTarget(char, model, includePlayers) then
                local tRoot = model:FindFirstChild("HumanoidRootPart")
                if tRoot then
                    local d = (tRoot.Position - hrp.Position).Magnitude
                    if d < bestDist then
                        bestDist = d
                        bestModel = model
                    end
                end
            end
        end
    end

    if includePlayers then
        for _, plr in ipairs(Players:GetPlayers()) do
            local pChar = plr.Character
            if pChar and isHostileTarget(char, pChar, true) then
                local tRoot = pChar:FindFirstChild("HumanoidRootPart")
                if tRoot then
                    local d = (tRoot.Position - hrp.Position).Magnitude
                    if d < bestDist then
                        bestDist = d
                        bestModel = pChar
                    end
                end
            end
        end
    end
    return bestModel, bestDist
end

--==================================================
-- AUTO PARRY ENGINE (DUAL LAYER: VISUALPACKET + ANIMATOR)
--==================================================
local function triggerParry(isCritical)
    local now = os.clock()
    if now - LastParryAt < Config.ParryCooldown then return end
    local char = LocalPlayer.Character
    if not char then return end
    if char:GetAttribute("Dead") or char:GetAttribute("KnockedDown") or char:GetAttribute("Carried") then return end

    if isCritical then
        if Config.ParryCritMode == "Ignore" then return end
        if Config.ParryCritMode == "Perfect Dash" then
            LastParryAt = now
            fireInput("Dash", true, "S")
            task.delay(0.08, function()
                fireInput("Dash", false, "S")
            end)
            return
        end
    end

    LastParryAt = now
    fireInput("Block", true, {})
    local holdSec = math.clamp(Config.ParryHoldMs / 1000, 0.08, 0.35)
    task.delay(holdSec, function()
        fireInput("Block", false, {})
    end)
end

local function cancelPendingParry(attacker)
    local job = PendingParry[attacker]
    if job and job.thread then
        pcall(task.cancel, job.thread)
    end
    PendingParry[attacker] = nil
end

local function scheduleParry(attacker, delaySec, isCritical, track)
    if not Running or not Config.AutoParry then return end
    local char, hrp = getMyChar()
    if not char or not attacker or attacker == char then return end
    if Config.ParryAlliesSkip and isAllied(char, attacker) then return end
    if isDeadModel(attacker) then return end

    local tRoot = attacker:FindFirstChild("HumanoidRootPart")
    if not tRoot or (tRoot.Position - hrp.Position).Magnitude > (Config.ParryRange + 6) then
        return
    end

    cancelPendingParry(attacker)
    local scheduledAt = os.clock()
    local token = {}

    local waitTime = math.max(0, (delaySec or 0) - (Config.ParryLeadMs / 1000))
    local th = task.delay(waitTime, function()
        local cur = PendingParry[attacker]
        if not cur or cur.token ~= token then return end
        PendingParry[attacker] = nil
        if not Running or not Config.AutoParry then return end

        if Config.AntiFeint then
            local feintAt = FeintStamp[attacker]
            if feintAt and feintAt >= scheduledAt then
                return
            end
            if track and not track.IsPlaying then
                return
            end
        end

        local myChar, myRoot = getMyChar()
        if not myChar or isDeadModel(attacker) then return end
        local eRoot = attacker:FindFirstChild("HumanoidRootPart")
        if not eRoot then return end
        if (eRoot.Position - myRoot.Position).Magnitude <= Config.ParryRange then
            triggerParry(isCritical)
        end
    end)

    PendingParry[attacker] = {
        token = token,
        thread = th,
        at = scheduledAt,
    }
end

-- Layer A: VisualPacket Telegraph Detection (Combat/Indicator & Combat/Feint)
if VisualPacket and VisualPacket.OnClientEvent then
    trackConn(VisualPacket.OnClientEvent:Connect(function(packet)
        if not Running or not Config.AutoParry then return end
        if type(packet) ~= "table" or type(packet.Props) ~= "table" then return end

        local visual = packet.Visual
        local props = packet.Props
        local attacker = props.Character or props.Attacker
        if typeof(attacker) ~= "Instance" or not attacker:IsA("Model") then return end

        if CombatFeintMod and visual == CombatFeintMod then
            FeintStamp[attacker] = os.clock()
            if Config.AntiFeint then
                cancelPendingParry(attacker)
            end
            return
        end

        if CombatIndicatorMod and visual == CombatIndicatorMod then
            local isCrit = (props.Spot == "Critical")
            local char = LocalPlayer.Character
            if not char or attacker == char then return end

            -- Inspect active playing track for exact HitAt windup
            local hum = attacker:FindFirstChildOfClass("Humanoid")
            local anim = hum and hum:FindFirstChildOfClass("Animator")
            local hitDelay = isCrit and 0.28 or HitGuess
            local activeTrack = nil

            if anim then
                for _, tr in ipairs(anim:GetPlayingAnimationTracks()) do
                    if tr.IsPlaying and tr.Animation then
                        local numId = string.match(tr.Animation.AnimationId or "", "%d+")
                        if numId and (HitAtMap[numId] or WeaponAttackAnimIds[numId]) then
                            activeTrack = tr
                            local spd = math.max(math.abs(tr.Speed), 0.25)
                            local rawDelay = HitAtMap[numId] or WeaponAttackAnimIds[numId] or HitGuess
                            hitDelay = math.max(0, (rawDelay / spd) - tr.TimePosition)
                            break
                        end
                    end
                end
            end

            local leadOffset = isCrit and 0.08 or (PerfectWindow * 0.55)
            scheduleParry(attacker, math.max(0, hitDelay - leadOffset), isCrit, activeTrack)
        elseif Config.AutoDashAttack and CombatSwingMod and visual == CombatSwingMod then
            local char, hrp = getMyChar()
            if not char or attacker == char then return end
            local eRoot = attacker:FindFirstChild("HumanoidRootPart")
            if eRoot and (eRoot.Position - hrp.Position).Magnitude <= Config.ParryRange then
                if not PendingParry[attacker] then
                    scheduleParry(attacker, 0.05, false, nil)
                end
            end
        end
    end))
end

-- Layer B: Event-driven Animator.AnimationPlayed hook on nearby entities (low overhead!)
local function attachEntityAnimator(model)
    if EnemyAnimConns[model] then return end
    local hum = model:FindFirstChildOfClass("Humanoid")
    local anim = hum and hum:FindFirstChildOfClass("Animator")
    if not anim then return end

    EnemyAnimConns[model] = anim.AnimationPlayed:Connect(function(track)
        if not Running or not Config.AutoParry then return end
        local char, hrp = getMyChar()
        if not char or model == char then return end
        if Config.ParryAlliesSkip and isAllied(char, model) then return end
        local eRoot = model:FindFirstChild("HumanoidRootPart")
        if not eRoot or (eRoot.Position - hrp.Position).Magnitude > (Config.ParryRange + 6) then return end

        local animObj = track.Animation
        if not animObj then return end
        local numId = string.match(animObj.AnimationId or "", "%d+")
        if not numId then return end

        local rawHitAt = HitAtMap[numId] or WeaponAttackAnimIds[numId]
        if not rawHitAt then return end

        local spd = math.max(math.abs(track.Speed), 0.25)
        local delaySec = math.max(0, (rawHitAt / spd) - (PerfectWindow * 0.5))
        local isCrit = animObj.Name == "Critical"
        scheduleParry(model, delaySec, isCrit, track)
    end)
end

local function cleanupAnimHook(model)
    local conn = EnemyAnimConns[model]
    if conn then
        pcall(function() conn:Disconnect() end)
        EnemyAnimConns[model] = nil
    end
    cancelPendingParry(model)
    FeintStamp[model] = nil
end

trackThread(task.spawn(function()
    while Running do
        if Config.AutoParry then
            local char, hrp = getMyChar()
            if char then
                local trackRadius = Config.ParryRange + 30
                local entities = getEntitiesFolder()
                if entities then
                    for _, model in ipairs(entities:GetChildren()) do
                        local r = model:FindFirstChild("HumanoidRootPart")
                        if r and model ~= char and not isDeadModel(model) and not isCivilian(model) then
                            if (r.Position - hrp.Position).Magnitude <= trackRadius then
                                attachEntityAnimator(model)
                            elseif EnemyAnimConns[model] then
                                cleanupAnimHook(model)
                            end
                        elseif EnemyAnimConns[model] then
                            cleanupAnimHook(model)
                        end
                    end
                end
                for _, plr in ipairs(Players:GetPlayers()) do
                    local pChar = plr.Character
                    if pChar and pChar ~= char then
                        local r = pChar:FindFirstChild("HumanoidRootPart")
                        if r and (r.Position - hrp.Position).Magnitude <= trackRadius then
                            attachEntityAnimator(pChar)
                        elseif EnemyAnimConns[pChar] then
                            cleanupAnimHook(pChar)
                        end
                    end
                end
            end
        else
            for m in pairs(EnemyAnimConns) do
                cleanupAnimHook(m)
            end
        end
        for m in pairs(EnemyAnimConns) do
            if not m or not m.Parent then
                cleanupAnimHook(m)
            end
        end
        for m in pairs(FeintStamp) do
            if not m or not m.Parent then
                FeintStamp[m] = nil
            end
        end
        task.wait(0.35)
    end
end))

--==================================================
-- COMBAT ENGINE (FAST INPUT, LONG ATTACK, EXECUTE, ABSORB)
--==================================================
local function performAttackCycle(forcedTarget)
    local char, hrp, hum = getMyChar()
    if not char then return end
    if char:GetAttribute("KnockedDown") or char:GetAttribute("Carried") then return end

    local now = os.clock()
    if now - LastAttackAt < Config.FastAttackDelay then
        return
    end
    LastAttackAt = now

    local target = forcedTarget
    if not target or isDeadModel(target) then
        local searchRange = (Config.LongAttack or Config.AutoFarmHostiles) and Config.LongAttackRange or 20
        target = getNearestHostile(searchRange, false)
    end

    if target then
        local tRoot = target:FindFirstChild("HumanoidRootPart")
        if tRoot then
            local dist = (tRoot.Position - hrp.Position).Magnitude

            if Config.LongAttack and dist <= Config.LongAttackRange then
                if isRangedWeapon() or Config.LongAttackMode == "Ranged Only" then
                    fireInput("Aim", true, tRoot.Position)
                elseif dist > Config.MagnetDistance + 1.5 then
                    local mode = Config.LongAttackMode == "Above" and "Above" or "Behind"
                    local cf = getCombatCFrame(tRoot, mode, Config.MagnetDistance)
                    hrp.AssemblyLinearVelocity = Vector3.zero
                    hrp.CFrame = cf
                end
            elseif Config.AutoAim and dist <= 28 then
                fireInput("Aim", true, tRoot.Position)
                local flatLook = Vector3.new(tRoot.Position.X, hrp.Position.Y, tRoot.Position.Z)
                if (flatLook - hrp.Position).Magnitude > 0.2 then
                    hrp.CFrame = CFrame.lookAt(hrp.Position, flatLook)
                end
            end

            -- Auto Execute nearby knocked targets
            if Config.AutoExecute and target:GetAttribute("KnockedDown") == true and dist <= 7 then
                fireInput("Execute", true, {})
                task.delay(0.08, function()
                    fireInput("Execute", false, {})
                end)
            end
        end
    end

    if Config.AutoCritical and (now - LastCritAt >= 2.2) then
        LastCritAt = now
        fireInput("Critical", true, {})
        task.delay(0.06, function()
            fireInput("Critical", false, {})
        end)
    end

    if Config.AutoSkillWeave and (now - LastSkillAt >= 1.35) then
        local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
        if backpack then
            for _, tool in ipairs(backpack:GetChildren()) do
                if tool:IsA("Tool") and tool:GetAttribute("WeaponClass") ~= nil then
                    LastSkillAt = now
                    pcall(function()
                        hum:EquipTool(tool)
                    end)
                    break
                end
            end
        end
    end

    fireInput("M1", true, getM1Payload())
end

trackConn(RunService.Heartbeat:Connect(function()
    if not Running then return end
    local char, hrp, hum = getMyChar()
    if not char then return end

    -- Fast Attack loop
    if Config.FastAttack then
        performAttackCycle(nil)
    end

    -- Player Movement Overrides (lightweight)
    if Config.WalkSpeedEnabled and hum.WalkSpeed ~= Config.WalkSpeedValue then
        hum.WalkSpeed = Config.WalkSpeedValue
    end
    if Config.JumpPowerEnabled then
        hum.UseJumpPower = true
        if hum.JumpPower ~= Config.JumpPowerValue then
            hum.JumpPower = Config.JumpPowerValue
        end
    end
    if Config.NoFallStun and hrp.AssemblyLinearVelocity.Y < -35 then
        local v = hrp.AssemblyLinearVelocity
        hrp.AssemblyLinearVelocity = Vector3.new(v.X, -32, v.Z)
    end
end))

trackConn(RunService.Stepped:Connect(function()
    if not Running or not Config.Noclip then return end
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in ipairs(char:GetChildren()) do
        if part:IsA("BasePart") and part.CanCollide then
            part.CanCollide = false
        end
    end
end))

trackConn(UserInputService.JumpRequest:Connect(function()
    if not Running or not Config.InfiniteAirJump then return end
    local char, _, hum = getMyChar()
    if char and hum then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end))

--==================================================
-- AUTO EXECUTE / ABSORB / LOOT / CHARGE / SENSE LOOP
--==================================================
local function scanPromptsAndCollect()
    local char, hrp = getMyChar()
    if not char then return end
    local now = os.clock()
    if now - LastPromptAt < 0.25 then return end

    local missionOwner = LocalPlayer:GetAttribute("MissionWith")
    if type(missionOwner) ~= "number" then
        missionOwner = LocalPlayer.UserId
    end

    if Config.AutoExecute then
        local entities = getEntitiesFolder()
        if entities then
            for _, model in ipairs(entities:GetChildren()) do
                if model ~= char and model:GetAttribute("KnockedDown") == true and not isDeadModel(model) and not isCivilian(model) then
                    local r = model:FindFirstChild("HumanoidRootPart")
                    if r and (r.Position - hrp.Position).Magnitude <= 6.2 then
                        LastPromptAt = now
                        fireInput("Execute", true, {})
                        task.delay(0.08, function()
                            fireInput("Execute", false, {})
                        end)
                        break
                    end
                end
            end
        end
    end

    if Config.AutoAbsorb then
        local entities = getEntitiesFolder()
        if entities then
            for _, model in ipairs(entities:GetChildren()) do
                if model:GetAttribute("Curse") == true then
                    local pr = model:FindFirstChild("CurseFeastAbsorb", true)
                    if pr and pr:IsA("ProximityPrompt") and pr.Enabled then
                        local r = getEntityRoot(model)
                        if r and (r.Position - hrp.Position).Magnitude <= (pr.MaxActivationDistance + 4) then
                            LastPromptAt = now
                            if not safeFirePrompt(pr) and CurseFeastRemote then
                                pcall(function() CurseFeastRemote:FireServer("absorb", model) end)
                            end
                            break
                        end
                    end
                end
            end
        end
    end

    if Config.AutoCollectLoot then
        for _, bag in ipairs(CollectionService:GetTagged("LootBag")) do
            if bag:GetAttribute("For") == missionOwner and not bag:GetAttribute("Looted") then
                local pr = bag:FindFirstChildWhichIsA("ProximityPrompt", true)
                local root = getEntityRoot(bag)
                if pr and pr.Enabled and root and (root.Position - hrp.Position).Magnitude <= 35 then
                    LastPromptAt = now
                    if (root.Position - hrp.Position).Magnitude > (pr.MaxActivationDistance - 1) then
                        hrp.CFrame = CFrame.new(root.Position + Vector3.new(0, 2, 0))
                    end
                    safeFirePrompt(pr)
                    break
                end
            end
        end

        for _, drop in ipairs(CollectionService:GetTagged("Dropped")) do
            local pr = drop:FindFirstChildWhichIsA("ProximityPrompt", true)
            local root = getEntityRoot(drop)
            if pr and pr.Enabled and root and (root.Position - hrp.Position).Magnitude <= 25 then
                LastPromptAt = now
                safeFirePrompt(pr)
                break
            end
        end
    end
end

trackThread(task.spawn(function()
    while Running do
        local char = LocalPlayer.Character
        if char and char.Parent then
            local now = os.clock()

            if Config.AutoChargeCE and (now - LastChargeAt >= 0.4) then
                local ce = tonumber(char:GetAttribute("CursedEnergy"))
                local maxCe = tonumber(char:GetAttribute("MaxCursedEnergy"))
                if ce and maxCe and maxCe > 0 then
                    local pct = (ce / maxCe) * 100
                    if pct <= Config.ChargeBelowPct and not char:GetAttribute("CursedCharging") then
                        LastChargeAt = now
                        fireInput("Charge", true, {})
                    elseif pct >= 95 and char:GetAttribute("CursedCharging") then
                        LastChargeAt = now
                        fireInput("Charge", false, {})
                    end
                end
            end

            if Config.AutoCursedSense and (now - LastSenseAt >= 8) then
                LastSenseAt = now
                fireInput("CursedSense", true, "Sensing")
            end

            if Config.AutoExecute or Config.AutoAbsorb or Config.AutoCollectLoot then
                pcall(scanPromptsAndCollect)
            end
        end
        task.wait(0.25)
    end
end))

--==================================================
-- AUTO QUEST & AUTO FARM ENGINE
--==================================================
local function findStoryPrompt()
    local char, hrp = getMyChar()
    if not char then return nil, nil end

    local bestPrompt, bestPos, bestDist = nil, nil, math.huge
    for _, folderName in ipairs({ "StoryPeople", "StoryCarry", "StoryClient" }) do
        local folder = Workspace:FindFirstChild(folderName)
        if folder then
            for _, obj in ipairs(folder:GetChildren()) do
                local owner = obj:GetAttribute("StoryOwner")
                if owner == nil or owner == LocalPlayer.UserId then
                    local pr = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
                    if pr and pr.Enabled then
                        local pos = (getEntityRoot(obj) and getEntityRoot(obj).Position) or obj:GetAttribute("Ground")
                        if typeof(pos) == "Vector3" then
                            local d = (pos - hrp.Position).Magnitude
                            if d < bestDist then
                                bestDist = d
                                bestPrompt = pr
                                bestPos = pos
                            end
                        end
                    end
                end
            end
        end
    end

    if MissionMarkers and MissionMarkers.Extra and MissionMarkers.Extra.story_quest then
        local sq = MissionMarkers.Extra.story_quest
        if sq.model and sq.model.Parent then
            local pr = sq.model:FindFirstChildWhichIsA("ProximityPrompt", true)
            if pr and pr.Enabled then
                local r = getEntityRoot(sq.model)
                return pr, r and r.Position or sq.base
            end
        elseif typeof(sq.base) == "Vector3" then
            return bestPrompt, sq.base
        end
    end

    return bestPrompt, bestPos
end

local function stepStoryQuest(char, hrp)
    -- Follow Story Residue trail when on "follow" step
    if LocalPlayer:GetAttribute("QuestStep") == "follow" then
        local sc = Workspace:FindFirstChild("StoryClient")
        if sc then
            local closestPart, closestDist = nil, math.huge
            for _, p in ipairs(sc:GetChildren()) do
                if p.Name == "StoryResidue" and p:IsA("BasePart") then
                    local d = (p.Position - hrp.Position).Magnitude
                    if d > 6 and d < closestDist then
                        closestDist = d
                        closestPart = p
                    end
                end
            end
            if closestPart then
                moveToCFrame(hrp, CFrame.new(closestPart.Position + Vector3.new(0, 3, 0)))
                return true
            end
        end
    end

    -- Auto-advance open Story dialogue if requested
    if Config.AutoAdvanceDialogue and LocalPlayer:GetAttribute("InDialogue") == true then
        local storyGui = PlayerGui:FindFirstChild("Story")
        if storyGui then
            local btn = storyGui:FindFirstChildWhichIsA("TextButton", true)
            if btn and btn.Visible and type(firesignal) == "function" then
                pcall(firesignal, btn.Activated)
            end
        end
    end

    local pr, pos = findStoryPrompt()
    if pos then
        if (pos - hrp.Position).Magnitude > 7 then
            moveToCFrame(hrp, CFrame.new(pos + Vector3.new(0, 2.5, 0)))
        elseif pr then
            safeFirePrompt(pr)
        end
        return true
    end
    return false
end

local function findMissionObjective()
    local char, hrp = getMyChar()
    if not char then return nil, nil end

    local missionOwner = LocalPlayer:GetAttribute("MissionWith")
    if type(missionOwner) ~= "number" then
        missionOwner = LocalPlayer.UserId
    end

    local bestPrompt, bestPromptPos, bestPromptDist = nil, nil, math.huge
    local world = Workspace:FindFirstChild("World")
    if world then
        for _, folderName in ipairs({ "Missions", "Entities" }) do
            local f = world:FindFirstChild(folderName)
            if f then
                for _, desc in ipairs(f:GetDescendants()) do
                    if desc:IsA("ProximityPrompt") and desc:GetAttribute("MissionPrompt") == true and desc.Enabled then
                        local ownerAttr = desc:GetAttribute("For")
                        if ownerAttr == nil or ownerAttr == missionOwner then
                            local root = getEntityRoot(desc.Parent)
                            if root then
                                local d = (root.Position - hrp.Position).Magnitude
                                if d < bestPromptDist then
                                    bestPromptDist = d
                                    bestPrompt = desc
                                    bestPromptPos = root.Position
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- Prefer close interactive MissionPrompt directly when in range
    if bestPrompt and bestPromptDist <= 18 then
        return bestPrompt, bestPromptPos
    end

    -- Live MissionMarkers targets table
    if MissionMarkers and type(MissionMarkers.State) == "function" then
        local ok, state = pcall(MissionMarkers.State)
        if ok and type(state) == "table" and state.on and type(state.targets) == "table" then
            local nearestAt, nearestDist = nil, math.huge
            for _, tgt in ipairs(state.targets) do
                if typeof(tgt.at) == "Vector3" then
                    local d = (tgt.at - hrp.Position).Magnitude
                    if d < nearestDist then
                        nearestDist = d
                        nearestAt = tgt.at
                    end
                end
            end
            if nearestAt then
                return bestPrompt, nearestAt
            end
        end
    end

    return bestPrompt, bestPromptPos
end

local function stepMissions(char, hrp)
    local now = os.clock()
    if LocalPlayer:GetAttribute("MissionCover") == true then
        return true
    end

    local phoneState = LocalPlayer:GetAttribute("PhoneState")
    local missionCall = LocalPlayer:GetAttribute("MissionCall")

    -- Auto answer Ijichi mission call
    if Config.AutoAnswerCall and missionCall == "ringing" and (now - LastCallAnswerAt >= 1.2) then
        LastCallAnswerAt = now
        local callAction = LocalPlayer:FindFirstChild("PlayerScripts")
            and LocalPlayer.PlayerScripts:FindFirstChild("Missions")
            and LocalPlayer.PlayerScripts.Missions:FindFirstChild("CallAction")
        if callAction and callAction:IsA("BindableEvent") then
            pcall(function() callAction:Fire("answer") end)
        elseif MissionActionRemote then
            pcall(function() MissionActionRemote:FireServer("answer") end)
        end
        task.delay(0.4, function()
            if MissionActionRemote and Running then
                pcall(function() MissionActionRemote:FireServer("go") end)
            end
        end)
        return true
    end

    if missionCall == "talking" and MissionActionRemote and (now - LastCallAnswerAt >= 1.5) then
        LastCallAnswerAt = now
        pcall(function() MissionActionRemote:FireServer("go") end)
        return true
    end

    -- Auto Clock-In when idle off-shift
    if Config.AutoClockIn and (phoneState == nil or phoneState == "off") and missionCall == nil then
        if PhoneRemote and (now - LastClockInAt >= 3.0) then
            LastClockInAt = now
            pcall(function() PhoneRemote:FireServer("In") end)
        end
    end

    local markersActive = false
    if MissionMarkers and type(MissionMarkers.State) == "function" then
        local ok, st = pcall(MissionMarkers.State)
        if ok and type(st) == "table" and st.on then
            markersActive = true
        end
    end

    -- Active mission execution
    if phoneState == "job" or markersActive then
        -- Fight nearby mission hostiles first
        local enemy, dist = getNearestHostile(Config.FarmRange, false)
        if enemy then
            local eRoot = enemy:FindFirstChild("HumanoidRootPart")
            if eRoot then
                local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance)
                moveToCFrame(hrp, cf)
                if dist <= 14 then
                    performAttackCycle(enemy)
                end
                return true
            end
        end

        local obj, pos = findMissionObjective()
        if pos then
            if (pos - hrp.Position).Magnitude > 7 then
                moveToCFrame(hrp, CFrame.new(pos + Vector3.new(0, 3, 0)))
            elseif obj and obj:IsA("ProximityPrompt") then
                safeFirePrompt(obj)
            end
            return true
        end
    end

    return false
end

trackThread(task.spawn(function()
    while Running do
        local char, hrp = getMyChar()
        if char and (Config.AutoQuest or Config.AutoFarmHostiles) then
            -- Never run while inside main menu or cutscene
            if LocalPlayer:GetAttribute("InMenu") ~= true and LocalPlayer:GetAttribute("InCutscene") ~= true then
                local handled = false

                if Config.AutoQuest then
                    if Config.QuestMode == "Both" or Config.QuestMode == "Missions Only" then
                        local ok, res = pcall(stepMissions, char, hrp)
                        if ok and res then handled = true end
                    end
                    if not handled and (Config.QuestMode == "Both" or Config.QuestMode == "Story Only") then
                        local ok, res = pcall(stepStoryQuest, char, hrp)
                        if ok and res then handled = true end
                    end
                end

                if not handled and Config.AutoFarmHostiles then
                    local enemy, dist = getNearestHostile(Config.FarmRange, false)
                    if enemy then
                        local eRoot = enemy:FindFirstChild("HumanoidRootPart")
                        if eRoot and not isInSafeZone(eRoot.Position) then
                            local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance)
                            moveToCFrame(hrp, cf)
                            if dist <= 12 then
                                performAttackCycle(enemy)
                            end
                        end
                    end
                end
            end
        end
        task.wait(0.08)
    end
end))

--==================================================
-- LIGHTWEIGHT ESP ENGINE (POOLED INSTANCES, ZERO PER-FRAME OVERHEAD)
--==================================================
local ESPStorage = Instance.new("Folder")
ESPStorage.Name = "ZeroSnow_ESP"
local guiRoot = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui") or PlayerGui
pcall(function() ESPStorage.Parent = guiRoot end)

local ESPCache = {} -- [Instance] = { gui = BillboardGui, hl = Highlight, label = TextLabel }

local function removeESP(target)
    local entry = ESPCache[target]
    if entry then
        if entry.gui then pcall(function() entry.gui:Destroy() end) end
        if entry.hl then pcall(function() entry.hl:Destroy() end) end
        ESPCache[target] = nil
    end
end

local function ensureESP(target, adorneePart, text, color)
    local entry = ESPCache[target]
    if not entry then
        local bg = Instance.new("BillboardGui")
        bg.Name = "ZS_Tag"
        bg.AlwaysOnTop = true
        bg.Size = UDim2.fromOffset(180, 32)
        bg.StudsOffset = Vector3.new(0, 3.2, 0)
        bg.MaxDistance = 2000
        bg.Adornee = adorneePart

        local tl = Instance.new("TextLabel")
        tl.BackgroundTransparency = 1
        tl.Size = UDim2.fromScale(1, 1)
        tl.Font = Enum.Font.GothamBold
        tl.TextSize = 13
        tl.TextColor3 = color
        tl.TextStrokeTransparency = 0.25
        tl.Text = text
        tl.Parent = bg
        bg.Parent = ESPStorage

        local hl = Instance.new("Highlight")
        hl.Name = "ZS_HL"
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.FillColor = color
        hl.OutlineColor = Color3.new(1, 1, 1)
        hl.FillTransparency = 0.72
        hl.OutlineTransparency = 0.3
        hl.Adornee = target
        hl.Parent = ESPStorage

        ESPCache[target] = { gui = bg, hl = hl, label = tl }
    else
        if entry.gui.Adornee ~= adorneePart then
            entry.gui.Adornee = adorneePart
        end
        entry.label.Text = text
        entry.label.TextColor3 = color
        entry.hl.FillColor = color
    end
end

trackThread(task.spawn(function()
    while Running do
        local anyESP = Config.ESP_Hostiles or Config.ESP_Players or Config.ESP_LootAndMission or Config.ESP_Shrines
        if not anyESP then
            for target in pairs(ESPCache) do
                removeESP(target)
            end
            task.wait(0.8)
        else
            local aliveKeys = {}
            local char, hrp = getMyChar()
            local myPos = hrp and hrp.Position

            if Config.ESP_Hostiles and myPos then
                local entities = getEntitiesFolder()
                if entities then
                    for _, model in ipairs(entities:GetChildren()) do
                        if isHostileTarget(char, model, false) then
                            local r = model:FindFirstChild("HumanoidRootPart")
                            local hum = model:FindFirstChildOfClass("Humanoid")
                            if r and hum then
                                aliveKeys[model] = true
                                local dist = math.floor((r.Position - myPos).Magnitude)
                                local isBoss = model:GetAttribute("Boss") ~= nil or model:GetAttribute("BossId") ~= nil
                                local col = isBoss and Color3.fromRGB(251, 113, 133) or Color3.fromRGB(125, 211, 252)
                                ensureESP(model, r, string.format("%s [%dHP | %dm]", getDisplayName(model), math.floor(hum.Health), dist), col)
                            end
                        end
                    end
                end
            end

            if Config.ESP_Players and myPos then
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer and plr.Character then
                        local pChar = plr.Character
                        local r = pChar:FindFirstChild("HumanoidRootPart")
                        local hum = pChar:FindFirstChildOfClass("Humanoid")
                        if r and hum and hum.Health > 0 then
                            aliveKeys[pChar] = true
                            local dist = math.floor((r.Position - myPos).Magnitude)
                            ensureESP(pChar, r, string.format("%s [%dHP | %dm]", plr.DisplayName, math.floor(hum.Health), dist), Color3.fromRGB(250, 204, 21))
                        end
                    end
                end
            end

            if Config.ESP_LootAndMission and myPos then
                for _, bag in ipairs(CollectionService:GetTagged("LootBag")) do
                    if not bag:GetAttribute("Looted") then
                        local r = getEntityRoot(bag)
                        if r then
                            aliveKeys[bag] = true
                            local dist = math.floor((r.Position - myPos).Magnitude)
                            ensureESP(bag, r, string.format("Loot Bag [%dm]", dist), Color3.fromRGB(134, 239, 172))
                        end
                    end
                end
                for _, drop in ipairs(CollectionService:GetTagged("Dropped")) do
                    local r = getEntityRoot(drop)
                    if r then
                        aliveKeys[drop] = true
                        local dist = math.floor((r.Position - myPos).Magnitude)
                        ensureESP(drop, r, string.format("Drop [%dm]", dist), Color3.fromRGB(253, 224, 71))
                    end
                end
            end

            if Config.ESP_Shrines and myPos then
                for _, tag in ipairs({ "Shrine", "QuestShrine" }) do
                    for _, obj in ipairs(CollectionService:GetTagged(tag)) do
                        local r = getEntityRoot(obj)
                        if r then
                            aliveKeys[obj] = true
                            local dist = math.floor((r.Position - myPos).Magnitude)
                            ensureESP(obj, r, string.format("Shrine [%dm]", dist), Color3.fromRGB(192, 132, 252))
                        end
                    end
                end
            end

            for target in pairs(ESPCache) do
                if not aliveKeys[target] or not target.Parent then
                    removeESP(target)
                end
            end
            task.wait(0.4)
        end
    end
end))

--==================================================
-- ANTI-AFK & LOW-FX PERFORMANCE HELPER
--==================================================
trackConn(LocalPlayer.Idled:Connect(function()
    if Running and Config.AntiAFK and VirtualUser then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end))

local function toggleLowFX(enable)
    pcall(function()
        Lighting.GlobalShadows = not enable
    end)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
            pcall(function()
                obj.Enabled = not enable
            end)
        end
    end
end

--==================================================
-- WINDUI INTERFACE (ZEROSNOW)
--==================================================
local Window = WindUI:CreateWindow({
    Title = MENU_TITLE,
    Icon = MENU_ICON,
    Author = "Calamity • DeltaX Optimized",
    Folder = "ZeroSnow",
    Size = UDim2.fromOffset(580, 440),
    Transparent = true,
    Theme = "ZeroSnow",
    Resizable = true,
    OpenButton = {
        Title = MENU_TITLE,
        Icon = MENU_ICON,
        Enabled = true,
        OnlyMobile = false,
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 2,
        Color = ColorSequence.new(Color3.fromHex("#7dd3fc"), Color3.fromHex("#e0f2fe")),
        Draggable = true,
    },
})

pcall(function()
    Window:EditOpenButton({
        Title = MENU_TITLE,
        Icon = MENU_ICON,
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 2,
        Color = ColorSequence.new(Color3.fromHex("#7dd3fc"), Color3.fromHex("#e0f2fe")),
        OnlyMobile = false,
        Enabled = true,
        Draggable = true,
    })
end)

pcall(function()
    Window:Tag({
        Title = MENU_VERSION,
        Icon = "sparkles",
        Color = Color3.fromHex("#38bdf8"),
    })
end)

-- TAB 1: COMBAT
local CombatTab = Window:Tab({ Title = "Combat", Icon = "swords" })

local ParrySec = CombatTab:Section({ Title = "Auto Parry Engine", Opened = true })
ParrySec:Toggle({
    Title = "Auto Parry",
    Desc = "Event-driven parry using HitAt timing & VisualPacket glints.",
    Value = false,
    Callback = function(v)
        Config.AutoParry = v
    end,
})
ParrySec:Toggle({
    Title = "Anti-Feint Cancel",
    Desc = "Aborts scheduled parry if enemy feints or stops swing early.",
    Value = true,
    Callback = function(v)
        Config.AntiFeint = v
    end,
})
ParrySec:Dropdown({
    Title = "Critical Attack Response",
    Desc = "Action when red Critical flash appears.",
    Values = { "Parry", "Perfect Dash", "Ignore" },
    Value = "Parry",
    Multi = false,
    Callback = function(v)
        Config.ParryCritMode = v
    end,
})
ParrySec:Toggle({
    Title = "Skip Allies / Party",
    Value = true,
    Callback = function(v)
        Config.ParryAlliesSkip = v
    end,
})
ParrySec:Slider({
    Title = "Parry Range (Studs)",
    Step = 1,
    Value = { Min = 10, Max = 45, Default = 24 },
    Callback = function(v)
        Config.ParryRange = tonumber(v) or 24
    end,
})
ParrySec:Slider({
    Title = "Reaction Lead / Ping Offset (ms)",
    Desc = "Triggers earlier by X ms to compensate network latency.",
    Step = 5,
    Value = { Min = 0, Max = 160, Default = 30 },
    Callback = function(v)
        Config.ParryLeadMs = tonumber(v) or 30
    end,
})
ParrySec:Slider({
    Title = "Parry Hold Duration (ms)",
    Step = 5,
    Value = { Min = 80, Max = 260, Default = 135 },
    Callback = function(v)
        Config.ParryHoldMs = tonumber(v) or 135
    end,
})
ParrySec:Toggle({
    Title = "Parry Backup on Swing VFX",
    Desc = "Catches fast swings without glint.",
    Value = false,
    Callback = function(v)
        Config.AutoDashAttack = v
    end,
})

CombatTab:Divider()

local AttackSec = CombatTab:Section({ Title = "Fast Input & Long Attack (Reach Snap)", Opened = true })
AttackSec:Paragraph({
    Title = "Server Validation Info",
    Desc = "Damage & melee cooldowns are server-checked. Fast Attack optimizes M1 packet cadence & weaves Critical/Skills; Long Attack snaps behind target or Aim-locks ranged weapons.",
})
AttackSec:Toggle({
    Title = "Fast Attack (Packet Input Cadence)",
    Desc = "Sends EntityPacket M1 faster than default 0.1s hold loop.",
    Value = false,
    Callback = function(v)
        Config.FastAttack = v
    end,
})
AttackSec:Slider({
    Title = "Attack Cadence (ms)",
    Step = 10,
    Value = { Min = 40, Max = 180, Default = 60 },
    Callback = function(v)
        Config.FastAttackDelay = (tonumber(v) or 60) / 1000
    end,
})
AttackSec:Toggle({
    Title = "Long Attack / Target Magnet",
    Desc = "Snaps behind hostile target or auto-aims ranged weapons.",
    Value = false,
    Callback = function(v)
        Config.LongAttack = v
    end,
})
AttackSec:Dropdown({
    Title = "Long Attack Mode",
    Values = { "Behind", "Above", "Ranged Only" },
    Value = "Behind",
    Multi = false,
    Callback = function(v)
        Config.LongAttackMode = v
    end,
})
AttackSec:Slider({
    Title = "Long Attack Range (Studs)",
    Step = 5,
    Value = { Min = 15, Max = 140, Default = 65 },
    Callback = function(v)
        Config.LongAttackRange = tonumber(v) or 65
    end,
})
AttackSec:Slider({
    Title = "Magnet Offset (Studs)",
    Step = 0.5,
    Value = { Min = 3, Max = 9, Default = 5.5 },
    Callback = function(v)
        Config.MagnetDistance = tonumber(v) or 5.5
    end,
})
AttackSec:Toggle({
    Title = "Auto Critical (R)",
    Value = false,
    Callback = function(v)
        Config.AutoCritical = v
    end,
})
AttackSec:Toggle({
    Title = "Auto Skill Weave",
    Desc = "Automatically weaves available WeaponClass techniques.",
    Value = false,
    Callback = function(v)
        Config.AutoSkillWeave = v
    end,
})
AttackSec:Toggle({
    Title = "Auto Execute Knocked",
    Value = false,
    Callback = function(v)
        Config.AutoExecute = v
    end,
})
AttackSec:Toggle({
    Title = "Auto Absorb Cursed Orbs",
    Value = false,
    Callback = function(v)
        Config.AutoAbsorb = v
    end,
})

-- TAB 2: QUESTS & FARM
local QuestTab = Window:Tab({ Title = "Quests", Icon = "compass" })

local QuestSec = QuestTab:Section({ Title = "Auto Quest (Missions & Story)", Opened = true })
QuestSec:Toggle({
    Title = "Auto Quest",
    Desc = "Completes Jujutsu Tech Missions & Story Quests safely (ignores Civilians).",
    Value = false,
    Callback = function(v)
        Config.AutoQuest = v
    end,
})
QuestSec:Dropdown({
    Title = "Quest Mode",
    Values = { "Both", "Missions Only", "Story Only" },
    Value = "Both",
    Multi = false,
    Callback = function(v)
        Config.QuestMode = v
    end,
})
QuestSec:Toggle({
    Title = "Auto Clock-In Phone",
    Value = true,
    Callback = function(v)
        Config.AutoClockIn = v
    end,
})
QuestSec:Toggle({
    Title = "Auto Answer Ijichi Call",
    Value = true,
    Callback = function(v)
        Config.AutoAnswerCall = v
    end,
})
QuestSec:Toggle({
    Title = "Auto Advance Story Dialogue",
    Value = true,
    Callback = function(v)
        Config.AutoAdvanceDialogue = v
    end,
})
QuestSec:Button({
    Title = "Manual Clock In / Out",
    Desc = "Toggles Phone Jujutsu Tech work status.",
    Icon = "phone",
    Callback = function()
        if PhoneRemote then
            local state = LocalPlayer:GetAttribute("PhoneState")
            pcall(function()
                PhoneRemote:FireServer(state == "waiting" and "Out" or "In")
            end)
        end
    end,
})

QuestTab:Divider()

local FarmSec = QuestTab:Section({ Title = "Auto Farm & Navigation", Opened = true })
FarmSec:Toggle({
    Title = "Auto Farm Hostiles / Curses",
    Desc = "Automatically farms nearest curse, curse user, or boss.",
    Value = false,
    Callback = function(v)
        Config.AutoFarmHostiles = v
    end,
})
FarmSec:Toggle({
    Title = "Auto Collect LootBags & Drops",
    Value = false,
    Callback = function(v)
        Config.AutoCollectLoot = v
    end,
})
FarmSec:Dropdown({
    Title = "Travel Method",
    Values = { "Tween", "Instant CFrame" },
    Value = "Tween",
    Multi = false,
    Callback = function(v)
        Config.MoveMode = v
    end,
})
FarmSec:Slider({
    Title = "Travel Speed",
    Step = 10,
    Value = { Min = 40, Max = 350, Default = 140 },
    Callback = function(v)
        Config.MoveSpeed = tonumber(v) or 140
    end,
})
FarmSec:Dropdown({
    Title = "Farm Position",
    Values = { "Behind", "Above" },
    Value = "Behind",
    Multi = false,
    Callback = function(v)
        Config.FarmOffsetMode = v
    end,
})
FarmSec:Slider({
    Title = "Farm Offset (Studs)",
    Step = 0.5,
    Value = { Min = 3, Max = 10, Default = 5.5 },
    Callback = function(v)
        Config.FarmDistance = tonumber(v) or 5.5
    end,
})

-- TAB 3: VISUALS & CURSED ASSIST
local AssistTab = Window:Tab({ Title = "Assist", Icon = "eye" })

local EnergySec = AssistTab:Section({ Title = "Cursed Energy & Senses", Opened = true })
EnergySec:Toggle({
    Title = "Auto Charge Cursed Energy",
    Desc = "Automatically holds Charge (C) when CE drops below threshold.",
    Value = false,
    Callback = function(v)
        Config.AutoChargeCE = v
        if not v then
            fireInput("Charge", false, {})
        end
    end,
})
EnergySec:Slider({
    Title = "Charge Below (%)",
    Step = 5,
    Value = { Min = 10, Max = 90, Default = 40 },
    Callback = function(v)
        Config.ChargeBelowPct = tonumber(v) or 40
    end,
})
EnergySec:Toggle({
    Title = "Auto Cursed Sense (J)",
    Value = false,
    Callback = function(v)
        Config.AutoCursedSense = v
    end,
})

AssistTab:Divider()

local ESPSec = AssistTab:Section({ Title = "Lightweight ESP", Opened = true })
ESPSec:Toggle({
    Title = "ESP Curses & Hostiles",
    Value = false,
    Callback = function(v)
        Config.ESP_Hostiles = v
    end,
})
ESPSec:Toggle({
    Title = "ESP Players",
    Value = false,
    Callback = function(v)
        Config.ESP_Players = v
    end,
})
ESPSec:Toggle({
    Title = "ESP LootBags & Drops",
    Value = false,
    Callback = function(v)
        Config.ESP_LootAndMission = v
    end,
})
ESPSec:Toggle({
    Title = "ESP Shrines",
    Value = false,
    Callback = function(v)
        Config.ESP_Shrines = v
    end,
})

-- TAB 4: PLAYER & PERFORMANCE
local MiscTab = Window:Tab({ Title = "Player", Icon = "sliders-horizontal" })

local MoveSec = MiscTab:Section({ Title = "Movement & Survivability", Opened = true })
MoveSec:Toggle({
    Title = "Custom WalkSpeed",
    Value = false,
    Callback = function(v)
        Config.WalkSpeedEnabled = v
    end,
})
MoveSec:Slider({
    Title = "WalkSpeed",
    Step = 1,
    Value = { Min = 16, Max = 100, Default = 28 },
    Callback = function(v)
        Config.WalkSpeedValue = tonumber(v) or 28
    end,
})
MoveSec:Toggle({
    Title = "Custom JumpPower",
    Value = false,
    Callback = function(v)
        Config.JumpPowerEnabled = v
    end,
})
MoveSec:Slider({
    Title = "JumpPower",
    Step = 2,
    Value = { Min = 50, Max = 160, Default = 65 },
    Callback = function(v)
        Config.JumpPowerValue = tonumber(v) or 65
    end,
})
MoveSec:Toggle({
    Title = "Infinite Air Jump",
    Value = false,
    Callback = function(v)
        Config.InfiniteAirJump = v
    end,
})
MoveSec:Toggle({
    Title = "Noclip",
    Value = false,
    Callback = function(v)
        Config.Noclip = v
    end,
})
MoveSec:Toggle({
    Title = "Soft Fall Velocity Cap",
    Desc = "Prevents excessive fall speed accumulation.",
    Value = false,
    Callback = function(v)
        Config.NoFallStun = v
    end,
})

MiscTab:Divider()

local SystemSec = MiscTab:Section({ Title = "DeltaX Optimization & Menu", Opened = true })
SystemSec:Toggle({
    Title = "Low-FX / FPS Boost",
    Desc = "Disables heavy particles & global shadows for smoother mobile FPS.",
    Value = false,
    Callback = function(v)
        Config.LowFXMode = v
        toggleLowFX(v)
    end,
})
SystemSec:Toggle({
    Title = "Anti-AFK",
    Value = true,
    Callback = function(v)
        Config.AntiAFK = v
    end,
})
SystemSec:Keybind({
    Title = "Menu Toggle Keybind",
    Value = Enum.KeyCode.RightShift,
    Callback = function(key)
        pcall(function()
            if typeof(key) == "EnumItem" then
                Window:SetToggleKey(key)
            elseif type(key) == "string" and Enum.KeyCode[key] then
                Window:SetToggleKey(Enum.KeyCode[key])
            end
        end)
    end,
})
SystemSec:Button({
    Title = "TP to Nearest Shrine",
    Icon = "sparkles",
    Callback = function()
        local char, hrp = getMyChar()
        if not char then return end
        local best, bestD = nil, math.huge
        for _, obj in ipairs(CollectionService:GetTagged("Shrine")) do
            local r = getEntityRoot(obj)
            if r then
                local d = (r.Position - hrp.Position).Magnitude
                if d < bestD then
                    bestD = d
                    best = r
                end
            end
        end
        if best then
            hrp.CFrame = best.CFrame + Vector3.new(0, 4, 0)
        end
    end,
})
SystemSec:Button({
    Title = "Rejoin Server",
    Icon = "rotate-ccw",
    Callback = function()
        pcall(function()
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        end)
    end,
})
SystemSec:Button({
    Title = "Unload ZeroSnow",
    Icon = "power",
    Callback = function()
        if UnloadFn then UnloadFn() end
    end,
})

--==================================================
-- UNLOAD HANDLER
--==================================================
UnloadFn = function()
    if not Running then return end
    Running = false

    for _, conn in ipairs(Connections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(Connections)

    for m in pairs(EnemyAnimConns) do
        cleanupAnimHook(m)
    end
    for _, th in ipairs(Threads) do
        pcall(task.cancel, th)
    end
    table.clear(Threads)

    if ESPStorage then
        pcall(function() ESPStorage:Destroy() end)
    end
    pcall(function()
        fireInput("Block", false, {})
        fireInput("Charge", false, {})
    end)
    pcall(function()
        Window:Destroy()
    end)
end

_env.ZeroSnowUnload = UnloadFn

pcall(function()
    WindUI:Notify({
        Title = MENU_TITLE,
        Content = "ZeroSnow loaded! Optimized for DeltaX & Calamity.",
        Icon = MENU_ICON,
        Duration = 3,
    })
end)
