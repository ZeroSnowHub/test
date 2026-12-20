local _env = (type(getgenv) == "function" and getgenv()) or _G
if _env.ZeroSnowUnload then
    pcall(_env.ZeroSnowUnload)
    _env.ZeroSnowUnload = nil
    task.wait(0.15)
end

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
local StatsService = safeService("Stats")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 15)

local MENU_TITLE = "ZeroSnow"
local MENU_VERSION = "v1.0.0"
local CUSTOM_ASSET_ID = ""

local ICON_B64 = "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"

local function decodeBase64(b64)
    local cryptLib = _env.crypt or crypt
    if type(cryptLib) == "table" then
        if type(cryptLib.base64decode) == "function" then
            local ok, res = pcall(cryptLib.base64decode, b64)
            if ok and type(res) == "string" and #res > 0 then return res end
        elseif type(cryptLib.base64) == "table" and type(cryptLib.base64.decode) == "function" then
            local ok, res = pcall(cryptLib.base64.decode, b64)
            if ok and type(res) == "string" and #res > 0 then return res end
        end
    end
    local b64Lib = _env.base64 or base64
    if type(b64Lib) == "table" and type(b64Lib.decode) == "function" then
        local ok, res = pcall(b64Lib.decode, b64)
        if ok and type(res) == "string" and #res > 0 then return res end
    end
    local b64Fn = _env.base64_decode or base64_decode
    if type(b64Fn) == "function" then
        local ok, res = pcall(b64Fn, b64)
        if ok and type(res) == "string" and #res > 0 then return res end
    end
    if not bit32 then return nil end

    local alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local map = {}
    for i = 1, 64 do
        map[string.byte(alpha, i)] = i - 1
    end
    local clean = string.gsub(b64, "[^%w%+/=]", "")
    local out = table.create(math.ceil(#clean * 0.75))
    local outIdx = 0
    for i = 1, #clean, 4 do
        local c1 = string.byte(clean, i)
        local c2 = string.byte(clean, i + 1)
        local c3 = string.byte(clean, i + 2)
        local c4 = string.byte(clean, i + 3)
        local a = map[c1]
        local b = map[c2]
        if not a or not b then break end
        local c = map[c3]
        local d = map[c4]
        local n = a * 262144 + b * 4096 + (c or 0) * 64 + (d or 0)
        outIdx = outIdx + 1
        if c and d then
            out[outIdx] = string.char(
                bit32.band(bit32.rshift(n, 16), 255),
                bit32.band(bit32.rshift(n, 8), 255),
                bit32.band(n, 255)
            )
        elseif c then
            out[outIdx] = string.char(
                bit32.band(bit32.rshift(n, 16), 255),
                bit32.band(bit32.rshift(n, 8), 255)
            )
        else
            out[outIdx] = string.char(bit32.band(bit32.rshift(n, 16), 255))
        end
    end
    return table.concat(out)
end

local function resolveMenuIcon()
    if CUSTOM_ASSET_ID ~= "" then
        return CUSTOM_ASSET_ID, true
    end
    local assetFn = (type(getcustomasset) == "function" and getcustomasset)
        or (type(getsynasset) == "function" and getsynasset)
    local writeFn = type(writefile) == "function" and writefile
    if not assetFn or not writeFn then
        return "snowflake", false
    end

    local folder = "ZeroSnow"
    local iconPath = folder .. "/zerosnow_icon_128.png"
    local canUseFolder = true
    if type(isfolder) == "function" and type(makefolder) == "function" then
        if not isfolder(folder) then
            canUseFolder = pcall(makefolder, folder)
        end
    end
    if not canUseFolder then
        iconPath = "zerosnow_icon_128.png"
    end

    local function ensureIconFile(path)
        if type(isfile) == "function" and type(readfile) == "function" then
            local okRead, existing = pcall(function()
                if isfile(path) then return readfile(path) end
                return nil
            end)
            if okRead and type(existing) == "string" and #existing == 9906 then
                return true
            end
        end
        local raw = decodeBase64(ICON_B64)
        if not raw or #raw ~= 9906 then
            return false
        end
        return pcall(writeFn, path, raw)
    end

    local written = ensureIconFile(iconPath)
    if not written and iconPath ~= "zerosnow_icon_128.png" then
        iconPath = "zerosnow_icon_128.png"
        written = ensureIconFile(iconPath)
    end
    if not written then
        return "snowflake", false
    end

    local okAsset, uri = pcall(assetFn, iconPath)
    if okAsset and type(uri) == "string" and uri ~= "" then
        return uri, true
    end
    return "snowflake", false
end

local MENU_ICON, IS_CUSTOM_IMAGE = resolveMenuIcon()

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

local function safeReq(inst)
    if not inst then return nil end
    local ok, mod = pcall(require, inst)
    return ok and mod or nil
end

local TitanFolder = ReplicatedStorage:FindFirstChild("Titan")
local RemotesFolder = TitanFolder and TitanFolder:FindFirstChild("Remotes")
local PacketsFolder = ReplicatedStorage:FindFirstChild("Networking") and ReplicatedStorage.Networking:FindFirstChild("Packets")
local VisualsFolder = ReplicatedStorage:FindFirstChild("Utilities") and ReplicatedStorage.Utilities:FindFirstChild("Visuals")
local ReplicatorFolder = VisualsFolder and VisualsFolder:FindFirstChild("Replicator")
local ReplicatorCombatFolder = ReplicatorFolder and ReplicatorFolder:FindFirstChild("Combat")
local WeaponsReplicatorFolder = ReplicatorFolder and ReplicatorFolder:FindFirstChild("Weapons")
local BossesReplicatorFolder = ReplicatorFolder and ReplicatorFolder:FindFirstChild("Bosses")
local AbilitiesReplicatorFolder = ReplicatorFolder and ReplicatorFolder:FindFirstChild("Abilities")

local EntityPacket = PacketsFolder and safeReq(PacketsFolder:FindFirstChild("EntityPacket"))
local VisualPacket = PacketsFolder and safeReq(PacketsFolder:FindFirstChild("VisualPacket"))
local EntityReplicator = ReplicatedStorage:FindFirstChild("Entity")
    and ReplicatedStorage.Entity:FindFirstChild("Replicators")
    and safeReq(ReplicatedStorage.Entity.Replicators:FindFirstChild("EntityReplicator"))

local M1ArgsResolver = ReplicatedStorage:FindFirstChild("Entity")
    and ReplicatedStorage.Entity:FindFirstChild("Control")
    and ReplicatedStorage.Entity:FindFirstChild("Control"):FindFirstChild("ClientInput")
    and safeReq(ReplicatedStorage.Entity.Control.ClientInput:FindFirstChild("M1"))

local WeaponStats = TitanFolder and safeReq(TitanFolder:FindFirstChild("WeaponStats"))
local GuardModule = TitanFolder and safeReq(TitanFolder:FindFirstChild("Guard"))
local Factions = TitanFolder and safeReq(TitanFolder:FindFirstChild("Factions"))
local SafeZone = TitanFolder and safeReq(TitanFolder:FindFirstChild("SafeZone"))
local MissionMarkers = VisualsFolder and safeReq(VisualsFolder:FindFirstChild("MissionMarkers"))

local CombatIndicatorMod = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Indicator")
local CombatFeintMod = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Feint")
local CombatSwingMod = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Swing")
local CombatParryMod = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Parry")
local CombatGuardFXMod = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("GuardFX")

local BowTargetMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Bow") and WeaponsReplicatorFolder.Bow:FindFirstChild("Target")
local BowArrowMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Bow") and WeaponsReplicatorFolder.Bow:FindFirstChild("Arrow")
local GlockTargetMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Glock") and WeaponsReplicatorFolder.Glock:FindFirstChild("Target")
local GlockShotMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Glock") and WeaponsReplicatorFolder.Glock:FindFirstChild("Shot")
local DualPistolsShotMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("DualPistols") and WeaponsReplicatorFolder.DualPistols:FindFirstChild("Shot")
local RunAttackMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("RunAttack")
local ThrownToolMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("ThrownTool")
local RapierHeavyMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Rapier") and WeaponsReplicatorFolder.Rapier:FindFirstChild("Heavy")
local RapierBarrageMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Rapier") and WeaponsReplicatorFolder.Rapier:FindFirstChild("Barrage")
local RapierThrustMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Rapier") and WeaponsReplicatorFolder.Rapier:FindFirstChild("Thrust")
local KatanaHeavyMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Katana") and WeaponsReplicatorFolder.Katana:FindFirstChild("Heavy")
local TantoHeavyMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Tanto") and WeaponsReplicatorFolder.Tanto:FindFirstChild("Heavy")
local AxeHeavyMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Axe") and WeaponsReplicatorFolder.Axe:FindFirstChild("Heavy")
local PlayfulCloudHeavyMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("PlayfulCloud") and WeaponsReplicatorFolder.PlayfulCloud:FindFirstChild("Heavy")
local PlayfulCloudSwingMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("PlayfulCloud") and WeaponsReplicatorFolder.PlayfulCloud:FindFirstChild("Swing")
local SplitSoulHeavyMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("SplitSoul") and WeaponsReplicatorFolder.SplitSoul:FindFirstChild("Heavy")
local ThousandMilesHeavyMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("ThousandMiles") and WeaponsReplicatorFolder.ThousandMiles:FindFirstChild("Heavy")
local ThousandMilesSwingMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("ThousandMiles") and WeaponsReplicatorFolder.ThousandMiles:FindFirstChild("Swing")
local KamutokeHeavyMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Kamutoke") and WeaponsReplicatorFolder.Kamutoke:FindFirstChild("Heavy")
local FistCritMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Fist") and WeaponsReplicatorFolder.Fist:FindFirstChild("FistCritical")
local FeralCritMod = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Feral") and WeaponsReplicatorFolder.Feral:FindFirstChild("FistCritical")

local BossMahoragaMod = BossesReplicatorFolder and BossesReplicatorFolder:FindFirstChild("Mahoraga")
local BossOgiMod = BossesReplicatorFolder and BossesReplicatorFolder:FindFirstChild("Ogi")
local BossTojiMod = BossesReplicatorFolder and BossesReplicatorFolder:FindFirstChild("Toji")

local GeneralRushMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("General") and AbilitiesReplicatorFolder.General:FindFirstChild("Rush")
local KatanaBattoMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Katana") and AbilitiesReplicatorFolder.Katana:FindFirstChild("BattoDraw")
local ShrineDismantleMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Shrine") and AbilitiesReplicatorFolder.Shrine:FindFirstChild("Dismantle")
local ShrineWebDismantleMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Shrine") and AbilitiesReplicatorFolder.Shrine:FindFirstChild("WebDismantle")
local ShrineCleaveMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Shrine") and AbilitiesReplicatorFolder.Shrine:FindFirstChild("Cleave")
local DisasterFireBlastMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Disaster Flames") and AbilitiesReplicatorFolder["Disaster Flames"]:FindFirstChild("FireBlast")
local DischargeBlastMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Cursed Energy Discharge") and AbilitiesReplicatorFolder["Cursed Energy Discharge"]:FindFirstChild("Discharge")
local PiercingBloodMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Blood Manipulation") and AbilitiesReplicatorFolder["Blood Manipulation"]:FindFirstChild("PiercingBlood")
local ReversalRedMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Limitless") and AbilitiesReplicatorFolder.Limitless:FindFirstChild("ReversalRed")
local LapseBlueMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Limitless") and AbilitiesReplicatorFolder.Limitless:FindFirstChild("LapseBlue")
local HollowPurpleMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Limitless") and AbilitiesReplicatorFolder.Limitless:FindFirstChild("HollowPurple")
local AngelMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Technique Extinguishment") and AbilitiesReplicatorFolder["Technique Extinguishment"]:FindFirstChild("Angel")
local DivergentFistMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Strength") and AbilitiesReplicatorFolder.Strength:FindFirstChild("DivergentFist")
local FrameRushMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Projection Sorcery") and AbilitiesReplicatorFolder["Projection Sorcery"]:FindFirstChild("FrameRush")
local PureLoveMod = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Rika") and AbilitiesReplicatorFolder.Rika:FindFirstChild("PureLove")

local PhoneRemote = RemotesFolder and RemotesFolder:FindFirstChild("Phone")
local MissionActionRemote = RemotesFolder and RemotesFolder:FindFirstChild("MissionAction")
local StoryActRemote = RemotesFolder and RemotesFolder:FindFirstChild("StoryAct")
local CurseFeastRemote = RemotesFolder and RemotesFolder:FindFirstChild("CurseFeast")

local Runtime = {
    Modules = {
        Journal = TitanFolder and safeReq(TitanFolder:FindFirstChild("Journal")),
        ChallengeBosses = TitanFolder and safeReq(TitanFolder:FindFirstChild("ChallengeBosses")),
        BossWhere = TitanFolder and safeReq(TitanFolder:FindFirstChild("BossWhere")),
        Config = TitanFolder and safeReq(TitanFolder:FindFirstChild("Config")),
        Regions = TitanFolder and safeReq(TitanFolder:FindFirstChild("Regions")),
        Bounty = TitanFolder and safeReq(TitanFolder:FindFirstChild("Bounty")),
        Raids = TitanFolder and safeReq(TitanFolder:FindFirstChild("Raids")),
    },
    Remotes = {
        InvestStat = RemotesFolder and RemotesFolder:FindFirstChild("InvestStat"),
        Raids = RemotesFolder and RemotesFolder:FindFirstChild("Raids"),
        BossRoom = RemotesFolder and RemotesFolder:FindFirstChild("BossRoom"),
        ClashChant = RemotesFolder and RemotesFolder:FindFirstChild("ClashChant"),
        VeilChant = RemotesFolder and RemotesFolder:FindFirstChild("VeilChant"),
        Contracts = RemotesFolder and RemotesFolder:FindFirstChild("Contracts"),
        BountyTake = RemotesFolder and RemotesFolder:FindFirstChild("BountyTake"),
        PickupEvent = RemotesFolder and RemotesFolder:FindFirstChild("PickupEvent"),
        CarryBox = RemotesFolder and RemotesFolder:FindFirstChild("CarryBox"),
        CaseUI = RemotesFolder and RemotesFolder:FindFirstChild("CaseUI"),
    },
    BlockAnimIds = {},
    GuardActiveUntil = setmetatable({}, { __mode = "k" }),
    NoFog = { Active = false, Bound = false, SavedLighting = nil, SavedAtmos = nil, SavedDOF = nil },
    Raid = { Lobby = nil, EndedAt = nil, LastActionAt = 0, PatIdx = 1 },
    Boss = { StatusText = "Scanning bosses...", LastStatusAt = 0, LastPromptAt = 0 },
    Contract = { State = "off", Target = nil, UserId = nil, Pos = nil, LastActionAt = 0 },
    Bounty = { LastActionAt = 0, ActiveTargetName = nil },
    Patrol = { Idx = 1, LastStepAt = 0 },
    Stats = { LastSpendAt = 0 },
    Teleport = { List = {}, Labels = {}, ByLabel = {} },
    UI = {},
}

local PerfectWindow = (GuardModule and GuardModule.Knobs and GuardModule.Knobs.PerfectWindow) or 0.1
local HitGuess = (WeaponStats and WeaponStats.K and WeaponStats.K.HitGuess) or 0.33
local HitAtMap = {}

if WeaponStats and WeaponStats.K and type(WeaponStats.K.HitAt) == "table" then
    for id, delaySec in pairs(WeaponStats.K.HitAt) do
        HitAtMap[tostring(id)] = tonumber(delaySec) or HitGuess
    end
end

local NON_ATTACK_ANIMS = {
    Idle = true, VeilIdle = true, Move = true, Walk = true, Run = true,
    Spawn = true, Hurt = true, Die = true, Death = true, Stun = true,
    Knockback = true, WallSlam = true, Blockbreak = true, Carried = true,
    Drop = true, Pickup = true, Block = true, Parry = true, Guard = true,
    Equip = true, Unequip = true, PutAway = true, TakeOut = true, Look = true,
    ToEar = true, Ear = true, Wrap = true, Clean = true, Reload = true,
    Lurk = true, Hover = true, Fly = true, ArsenalOpen = true, ArsenalHold = true,
    Nuzzle = true, Hug = true, Growl = true, Drift = true, Linger = true,
    Prowl = true, Refuse = true, Heal = true, BoxCarry = true, Sign = true,
    Hold = true, PureLoveHold = true, KneeSlide = true, Chant = true,
    Victim = true, RedLockVictim = true, AssassinateVictim = true,
    MahoragaHold = true, MahoBrace = true, Sink = true, Emerge = true,
    Aim = true, Adapt = true, Cry = true, TraversalSprint = true,
    Running = true, Crouch = true, Screech = true, Howl = true, Paw = true,
    W = true, A = true, S = true, D = true, Forward = true, Back = true,
    Left = true, Right = true, Idle1 = true,
}

local WEAPON_SWING_TIMINGS = {
    Axe = 0.40,
    Rapier = 0.27,
    PlayfulCloud = 0.32,
    InvertedSpear = 0.28,
    DualPistols = 0.28,
    Bow = 0.24,
}

local function classifyAnimName(animName, pathHint)
    local lower = string.lower(animName or "")
    local hint = string.lower(pathHint or "")
    if lower == "" then return nil, false, false end
    if string.find(lower, "idle", 1, true)
        or string.find(lower, "walk", 1, true)
        or string.find(lower, "hurt", 1, true)
        or string.find(lower, "stun", 1, true)
        or string.find(lower, "spawn", 1, true)
        or string.find(lower, "victim", 1, true)
        or string.find(lower, "carried", 1, true)
        or string.find(lower, "equip", 1, true)
        or string.find(lower, "parried", 1, true)
        or string.find(lower, "blockreact", 1, true)
    then
        return nil, false, false
    end

    local isCrit = string.find(lower, "crit", 1, true) ~= nil
        or string.find(lower, "heavy", 1, true) ~= nil
        or string.find(lower, "twostrike", 1, true) ~= nil
        or string.find(lower, "purelovefire", 1, true) ~= nil
        or string.find(lower, "pureloveblast", 1, true) ~= nil
        or string.find(lower, "meteorthrow", 1, true) ~= nil

    local isMulti = string.find(lower, "combo", 1, true) ~= nil
        or string.find(lower, "thrash", 1, true) ~= nil
        or string.find(lower, "frenzy", 1, true) ~= nil
        or string.find(lower, "barrage", 1, true) ~= nil
        or string.find(lower, "flurry", 1, true) ~= nil
        or string.find(lower, "storm", 1, true) ~= nil
        or string.find(lower, "pummel", 1, true) ~= nil
        or string.find(lower, "mahocut", 1, true) ~= nil
        or string.find(lower, "rain", 1, true) ~= nil
        or string.find(lower, "doubleshot", 1, true) ~= nil
        or string.find(lower, "cuts", 1, true) ~= nil
        or string.find(lower, "kicks", 1, true) ~= nil
        or string.find(hint, "barrage", 1, true) ~= nil
        or string.find(hint, "flurry", 1, true) ~= nil
        or string.find(hint, "threestroke", 1, true) ~= nil
        or string.find(hint, "fullmoon", 1, true) ~= nil
        or string.find(hint, "triplekick", 1, true) ~= nil
        or string.find(hint, "turbocombo", 1, true) ~= nil

    local hitAt = HitGuess
    for weaponName, val in pairs(WEAPON_SWING_TIMINGS) do
        if string.find(hint, string.lower(weaponName), 1, true) then
            hitAt = val
            break
        end
    end

    if isCrit then
        hitAt = 0.42
    elseif string.find(lower, "lunge", 1, true)
        or string.find(lower, "straight", 1, true)
        or string.find(lower, "charge", 1, true)
        or string.find(lower, "ram", 1, true)
        or string.find(lower, "pounce", 1, true)
        or string.find(lower, "grab", 1, true)
        or string.find(lower, "crush", 1, true)
        or string.find(lower, "slam", 1, true)
        or string.find(lower, "dive", 1, true)
        or string.find(lower, "stomp", 1, true)
        or string.find(lower, "kick", 1, true)
        or string.find(lower, "reach", 1, true)
    then
        hitAt = 0.35
    elseif string.find(lower, "runattack", 1, true)
        or string.find(lower, "thrust", 1, true)
        or string.find(lower, "shot", 1, true)
        or string.find(lower, "draw", 1, true)
    then
        hitAt = 0.24
    elseif string.find(lower, "bite", 1, true)
        or string.find(lower, "slash", 1, true)
        or string.find(lower, "claw", 1, true)
        or string.find(lower, "strike", 1, true)
        or string.find(lower, "whip", 1, true)
        or string.find(lower, "punch", 1, true)
        or string.find(lower, "spit", 1, true)
        or string.find(lower, "web", 1, true)
        or string.find(lower, "spray", 1, true)
        or string.find(lower, "rear", 1, true)
        or string.find(lower, "hurl", 1, true)
        or string.find(lower, "reap", 1, true)
        or string.find(lower, "breath", 1, true)
        or string.find(lower, "cut", 1, true)
        or string.find(lower, "palm", 1, true)
        or string.find(lower, "sweep", 1, true)
        or string.find(lower, "attempt", 1, true)
        or string.find(lower, "swing", 1, true)
        or isMulti
    then
        hitAt = 0.26
    end

    return hitAt, isCrit, isMulti
end

local AttackAnimMeta = {}
do
    local function registerAnimTree(rootFolder)
        if not rootFolder then return end
        for _, desc in ipairs(rootFolder:GetDescendants()) do
            if desc:IsA("Animation") and not NON_ATTACK_ANIMS[desc.Name] then
                local parentName = desc.Parent and desc.Parent.Name or ""
                if parentName ~= "Parried" and parentName ~= "BlockReact" and parentName ~= "Cancels" then
                    local numId = string.match(desc.AnimationId or "", "%d+")
                    if numId then
                        local attrDelay = desc:GetAttribute("HitAt")
                            or desc:GetAttribute("Windup")
                            or desc:GetAttribute("Release")
                            or desc:GetAttribute("Delay")
                        local fullHint = desc:GetFullName()
                        local guessHitAt, isCrit, isMulti = classifyAnimName(desc.Name, fullHint)
                        local exactHitAt = HitAtMap[numId]
                        local finalHitAt = exactHitAt or tonumber(attrDelay) or guessHitAt
                        if finalHitAt then
                            local prev = AttackAnimMeta[numId]
                            if not prev or exactHitAt then
                                AttackAnimMeta[numId] = {
                                    hitAt = finalHitAt,
                                    isCrit = isCrit,
                                    multiHit = isMulti,
                                    name = desc.Name,
                                }
                            end
                        end
                    end
                end
            end
        end
    end

    local anims = ReplicatedStorage:FindFirstChild("Animations")
    if anims then
        registerAnimTree(anims:FindFirstChild("Weapons"))
        registerAnimTree(anims:FindFirstChild("Skills"))
        registerAnimTree(anims:FindFirstChild("Combat") and anims.Combat:FindFirstChild("Finisher"))
        local combatFolder = anims:FindFirstChild("Combat")
        if combatFolder and combatFolder:FindFirstChild("Block") then
            for _, d in ipairs(combatFolder.Block:GetDescendants()) do
                if d:IsA("Animation") then
                    local id = string.match(d.AnimationId or "", "%d+")
                    if id then Runtime.BlockAnimIds[id] = true end
                end
            end
        end
        local weaponsFolder = anims:FindFirstChild("Weapons")
        if weaponsFolder then
            for _, d in ipairs(weaponsFolder:GetDescendants()) do
                if d:IsA("Animation") and string.find(string.lower(d.Name), "block", 1, true) and not string.find(string.lower(d.Name), "react", 1, true) and not string.find(string.lower(d.Name), "break", 1, true) then
                    local id = string.match(d.AnimationId or "", "%d+")
                    if id then Runtime.BlockAnimIds[id] = true end
                end
            end
        end
    end

    local models = ReplicatedStorage:FindFirstChild("Models")
    if models then
        for _, child in ipairs(models:GetChildren()) do
            if child.Name ~= "Phone" and child.Name ~= "Carry" and child.Name ~= "Bandage" then
                registerAnimTree(child)
            end
        end
    end
end

local Running = true
local Connections = {}
local Threads = {}
local EnemyAnimConns = {}
local PendingAnimWaiters = {}
local ParryWatcherConns = {}
local PendingParry = {}
local FeintStamp = {}
local LastParryAt = 0
local LastParryTriggerBy = {}
local ParryState = {
    Blocking = false,
    BlockToken = 0,
    BlockStartedAt = 0,
    HoldM1Until = 0,
    AvgDt = 0.0167,
    LastDt = 0.0167,
    LastTrackScanAt = 0,
    LastFeintAt = 0,
    HandledTracks = setmetatable({}, { __mode = "k" }),
    EntitiesRef = nil,
    TenShadowsRef = nil,
    PlayersWatched = false,
}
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
    AutoParry = false,

    FastAttack = false,
    FastAttackDelay = 0.06,
    AutoCritical = false,
    AutoGuardBreak = false,
    AutoClash = false,
    AutoSkillWeave = false,
    AutoAim = true,
    LongAttack = false,
    LongAttackMode = "Behind",
    LongAttackRange = 65,
    MagnetDistance = 5.5,
    AutoExecute = false,
    AutoAbsorb = false,

    AutoQuest = false,
    QuestMode = "Both",
    AutoClockIn = true,
    AutoAnswerCall = true,
    AutoAdvanceDialogue = true,
    AutoJob = false,
    JobMode = "Kagemura Contracts",
    AutoFarmHostiles = false,
    FarmTargetFilter = "All Hostiles",
    FarmPatrol = true,
    FarmRange = 260,
    FarmOffsetMode = "Behind",
    FarmDistance = 5.5,
    AutoCollectLoot = false,
    AutoLootRange = 180,
    AutoLootMove = true,
    MoveMode = "Tween",
    MoveSpeed = 140,

    AutoRaid = false,
    SelectedRaid = "Ton Room (ton)",
    RaidGrade = 1,
    AutoSkipRaidWait = true,
    AutoLeaveRaid = true,

    AutoBoss = false,
    SelectedBoss = "Nearest Alive",

    AutoStats = false,
    AutoStatTarget = "Strength",
    AutoStatAmount = 1,

    AutoChargeCE = false,
    ChargeBelowPct = 40,
    AutoCursedSense = false,
    ESP_Hostiles = false,
    ESP_Players = false,
    ESP_LootAndMission = false,
    ESP_Shrines = false,
    NoFog = false,

    WalkSpeedEnabled = false,
    WalkSpeedValue = 28,
    JumpPowerEnabled = false,
    JumpPowerValue = 65,
    InfiniteAirJump = false,
    Noclip = false,
    NoFallStun = false,
    AntiAFK = true,
    LowFXMode = false,

    TeleportCategory = "All Locations",
    TeleportTarget = "",
    TeleportMethod = "Instant CFrame",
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

local function getEntityRoot(inst)
    if not inst or not inst.Parent then return nil end
    if inst:IsA("BasePart") then return inst end
    if inst:IsA("Model") then
        return inst:FindFirstChild("HumanoidRootPart")
            or inst:FindFirstChild("Root")
            or inst.PrimaryPart
            or inst:FindFirstChild("Torso")
            or inst:FindFirstChild("UpperTorso")
            or inst:FindFirstChildWhichIsA("BasePart")
    end
    return nil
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
    local hpAttr = model:GetAttribute("Health")
    if type(hpAttr) == "number" and hpAttr <= 0 then
        return true
    end
    if hum then
        if hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then
            return true
        end
    end
    return not getEntityRoot(model)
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

local function isOwnOrOwnSummon(myChar, targetChar)
    if not targetChar or targetChar == myChar then return true end
    local summonOf = targetChar:GetAttribute("SummonOf")
    if type(summonOf) == "number" and summonOf == LocalPlayer.UserId then
        return true
    end
    return false
end

function Runtime.isBlocking(model)
    if not model or not model.Parent then return false end
    local stamp = Runtime.GuardActiveUntil[model]
    if stamp and os.clock() < stamp then
        return true
    end
    for _, attr in ipairs({ "Blocking", "IsBlocking", "Guarding", "IsGuarding", "Guard" }) do
        if model:GetAttribute(attr) == true then
            return true
        end
    end
    local hum = model:FindFirstChildOfClass("Humanoid")
    local anim = hum and hum:FindFirstChildOfClass("Animator")
    if not anim then
        local ac = model:FindFirstChildOfClass("AnimationController")
        anim = ac and ac:FindFirstChildOfClass("Animator") or model:FindFirstChildWhichIsA("Animator", true)
    end
    if anim then
        for _, tr in ipairs(anim:GetPlayingAnimationTracks()) do
            if tr.IsPlaying and tr.Animation then
                local id = string.match(tr.Animation.AnimationId or "", "%d+")
                if id and Runtime.BlockAnimIds[id] then
                    return true
                end
                local n = string.lower(tr.Animation.Name or "")
                if (string.find(n, "block", 1, true) or string.find(n, "guard", 1, true))
                    and not string.find(n, "break", 1, true)
                    and not string.find(n, "react", 1, true)
                then
                    return true
                end
            end
        end
    end
    return false
end

local function isHostileTarget(myChar, model, allowPlayers, filterMode)
    if not model or model == myChar or not model.Parent then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    local root = getEntityRoot(model)
    if not (root and root:IsA("BasePart")) then return false end
    if isDeadModel(model, hum) then return false end
    if isCivilian(model) then return false end
    if isAllied(myChar, model) then return false end

    local plr = Players:GetPlayerFromCharacter(model)
    if plr then
        if filterMode == "Bosses Only" or filterMode == "Curses Only" or filterMode == "Curse Users & NPCs" then
            return false
        end
        return allowPlayers == true
    end

    local isBoss = model:GetAttribute("Boss") ~= nil
        or model:GetAttribute("BossId") ~= nil
        or model:GetAttribute("ChallengeBoss") ~= nil
    local faction = model:GetAttribute("Faction")
    local isCurse = model:GetAttribute("CurseKind") ~= nil
        or model:GetAttribute("CurseGrade") ~= nil
        or model:GetAttribute("Vengeful") ~= nil
        or model:GetAttribute("Curse") ~= nil
        or faction == "Curse"
    local isCurseUserOrNPC = faction == "CurseUser"
        or faction == "Ritual"
        or tonumber(model:GetAttribute("KaisenAggro")) == LocalPlayer.UserId
        or model:GetAttribute("KaisenState") == "fight"
        or model:GetAttribute("HostileNPC") ~= nil
        or CollectionService:HasTag(model, "ContractStandIn")

    if filterMode == "Bosses Only" then
        return isBoss
    elseif filterMode == "Curses Only" then
        return isCurse
    elseif filterMode == "Curse Users & NPCs" then
        return isCurseUserOrNPC or (not isCurse and isBoss)
    end

    if isBoss or isCurse or isCurseUserOrNPC then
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

local function getNearestHostile(maxDist, includePlayers, filterMode)
    local char, hrp = getMyChar()
    if not char then return nil, math.huge end

    local bestModel, bestDist = nil, maxDist or math.huge
    local entities = getEntitiesFolder()
    if entities then
        for _, model in ipairs(entities:GetChildren()) do
            if isHostileTarget(char, model, includePlayers, filterMode) then
                local tRoot = getEntityRoot(model)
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

    local raidArena = Workspace:FindFirstChild("RaidArena")
    if raidArena then
        for _, model in ipairs(raidArena:GetDescendants()) do
            if model:IsA("Model") and isHostileTarget(char, model, false, filterMode) then
                local tRoot = getEntityRoot(model)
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
            if pChar and isHostileTarget(char, pChar, true, filterMode) then
                local tRoot = getEntityRoot(pChar)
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

local function getNetworkRTT()
    if StatsService then
        local ok, ms = pcall(function()
            return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if ok and type(ms) == "number" and ms > 0 then
            return math.clamp(ms / 1000, 0.015, 0.28)
        end
    end
    local ok, pingSec = pcall(function()
        return LocalPlayer:GetNetworkPing()
    end)
    if ok and type(pingSec) == "number" and pingSec > 0 then
        return math.clamp(pingSec * 2, 0.015, 0.28)
    end
    return 0.06
end

local function getMyBehavior()
    local ent = EntityReplicator and EntityReplicator.Entity
    return ent and ent.Behavior or nil
end

local function getEntityAnimator(model)
    if not model or not model.Parent then return nil end
    local hum = model:FindFirstChildOfClass("Humanoid")
    local anim = hum and hum:FindFirstChildOfClass("Animator")
    if anim then return anim end
    local ac = model:FindFirstChildOfClass("AnimationController")
    anim = ac and ac:FindFirstChildOfClass("Animator")
    if anim then return anim end
    return model:FindFirstChildWhichIsA("Animator", true)
end

local function releaseParryBlock(tokenMatch)
    if tokenMatch ~= nil and ParryState.BlockToken ~= tokenMatch then
        return
    end
    if ParryState.Blocking then
        ParryState.Blocking = false
        ParryState.HoldM1Until = math.max(ParryState.HoldM1Until, os.clock() + 0.02)
        fireInput("Block", false, {})
    end
end

local function resetParryState()
    table.clear(PendingParry)
    ParryState.BlockToken = ParryState.BlockToken + 1
    if ParryState.Blocking then
        ParryState.Blocking = false
        fireInput("Block", false, {})
    end
    ParryState.HoldM1Until = 0
end

function ParryState.getLead()
    local rtt = getNetworkRTT()
    local effDt = math.clamp(math.max(ParryState.AvgDt or 0.0167, (ParryState.LastDt or 0.0167) * 0.80), 0.008, 0.11)
    return math.clamp(rtt + 0.036 + effDt * 0.72, 0.055, 0.36)
end

function ParryState.getHoldSec()
    local effDt = math.clamp(math.max(ParryState.AvgDt or 0.0167, ParryState.LastDt or 0.0167), 0.008, 0.11)
    return math.clamp(PerfectWindow + effDt + 0.038, 0.135, 0.25)
end

local function needFeintForParry(beh, now)
    if beh then
        if beh:HasCooldown("Feint") or beh:GetBehavior("Blocking") ~= nil then
            return false
        end
        return beh:HasTag("Swing") or beh:HasTag("Action") or beh:GetBehavior("Swing") ~= nil
    end
    return (now - LastAttackAt) <= 0.25 and (now - ParryState.LastFeintAt) >= 0.12
end

function ParryState.tryPreFeint(now, deadlineAt)
    if (now - ParryState.LastFeintAt) < 0.08 then
        return false
    end
    local beh = getMyBehavior()
    if needFeintForParry(beh, now) then
        ParryState.LastFeintAt = now
        ParryState.HoldM1Until = math.max(ParryState.HoldM1Until, deadlineAt + 0.18)
        fireInput("M2", true, {})
        task.delay(0.016, function()
            if Running then
                fireInput("M2", false, {})
            end
        end)
        return true
    end
    return false
end

local function executeParryBlock()
    if not Running or not Config.AutoParry then return end
    local char = LocalPlayer.Character
    if not char or not char.Parent then return end
    if char:GetAttribute("Dead") or char:GetAttribute("KnockedDown") or char:GetAttribute("Carried") then return end

    local now = os.clock()
    if now - LastParryAt < 0.058 then return end

    local beh = getMyBehavior()
    if beh and (beh:HasTag("Stun") or beh:HasTag("TrueStun")) then
        return
    end

    if ParryState.Blocking and (now - ParryState.BlockStartedAt) <= 0.045 then
        ParryState.HoldM1Until = math.max(ParryState.HoldM1Until, now + 0.12)
        return
    end

    ParryState.BlockToken = ParryState.BlockToken + 1
    local tok = ParryState.BlockToken

    local holdSec = ParryState.getHoldSec()
    LastParryAt = now
    ParryState.HoldM1Until = now + holdSec + 0.04

    local needFeint = needFeintForParry(beh, now)

    local function pressAndReleaseBlock()
        if not Running or not Config.AutoParry or ParryState.BlockToken ~= tok then return end
        local pressTime = os.clock()
        ParryState.Blocking = true
        ParryState.BlockStartedAt = pressTime
        ParryState.HoldM1Until = pressTime + holdSec + 0.03
        LastParryAt = pressTime
        fireInput("Block", true, {})
        task.delay(holdSec, function()
            releaseParryBlock(tok)
        end)
    end

    if needFeint or ParryState.Blocking then
        if ParryState.Blocking then
            ParryState.Blocking = false
            fireInput("Block", false, {})
        end
        if needFeint then
            ParryState.LastFeintAt = now
            fireInput("M2", true, {})
        end
        task.defer(function()
            if not Running or not Config.AutoParry or ParryState.BlockToken ~= tok then return end
            if needFeint then
                fireInput("M2", false, {})
            end
            pressAndReleaseBlock()
        end)
        return
    end

    pressAndReleaseBlock()
end

local function cancelPendingParryForAttacker(attacker)
    for k, entry in pairs(PendingParry) do
        if k == attacker or (entry.attacker == attacker and not entry.isProjectile) then
            PendingParry[k] = nil
        end
    end
end

local function isThreatToMe(attacker, myRoot, explicitVictim, origin, dir, projRadius, maxRangeHint)
    if not attacker or not attacker.Parent or not myRoot then return false, nil end
    local myChar = LocalPlayer.Character
    if not myChar or isOwnOrOwnSummon(myChar, attacker) or isCivilian(attacker) then return false, nil end

    if explicitVictim ~= nil then
        if explicitVictim == myChar or explicitVictim == LocalPlayer then
            return true, nil
        end
        if typeof(explicitVictim) == "Instance" then
            return false, nil
        end
    end

    if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" and dir.Magnitude > 0.05 then
        local unitDir = dir.Unit
        local delta = myRoot.Position - origin
        local forward = delta:Dot(unitDir)
        local limit = (maxRangeHint or 300) + 18
        if forward >= -8 and forward <= limit then
            local perp = (delta - unitDir * math.max(forward, 0)).Magnitude
            if perp <= (projRadius or 16) then
                return true, math.max(0, forward - 3)
            end
        end
        return false, nil
    end

    local eRoot = getEntityRoot(attacker)
    if not eRoot then return false, nil end
    local toMe = myRoot.Position - eRoot.Position
    local dist = toMe.Magnitude
    if dist <= 32 then
        return true, nil
    end
    if dist <= 220 then
        local toMeDir = toMe.Unit
        local lookDot = eRoot.CFrame.LookVector:Dot(toMeDir)
        local moveDot = eRoot.AssemblyLinearVelocity:Dot(toMeDir)
        if lookDot >= 0.25
            or moveDot >= 8
            or attacker:GetAttribute("Boss") ~= nil
            or attacker:GetAttribute("BossId") ~= nil
            or tonumber(attacker:GetAttribute("KaisenAggro")) == LocalPlayer.UserId
            or attacker:GetAttribute("Target") == LocalPlayer.Name
        then
            return true, nil
        end
    end
    return false, nil
end

local function isShotPointedAtMe(attacker, myRoot, targetPos)
    if not attacker or not attacker.Parent or not myRoot or typeof(targetPos) ~= "Vector3" then
        return false
    end
    local eRoot = getEntityRoot(attacker)
    if not eRoot then return false end
    local origin = eRoot.Position
    local seg = targetPos - origin
    local segLen = seg.Magnitude
    if segLen < 0.5 then return false end
    local unit = seg / segLen
    local proj = (myRoot.Position - origin):Dot(unit)
    if proj < -4 or proj > segLen + 14 then return false end
    local closest = origin + unit * math.clamp(proj, 0, segLen)
    return (myRoot.Position - closest).Magnitude <= 12
end

local function enqueueParry(slotKey, attacker, rawDelay, isCrit, opts)
    if not Running or not Config.AutoParry then return end
    local myChar, myRoot = getMyChar()
    if not myChar or not myRoot or not attacker or isOwnOrOwnSummon(myChar, attacker) then return end
    if isCivilian(attacker) or isDeadModel(attacker) then return end

    local opts2 = opts or {}
    local isProj = opts2.isProjectile == true
    local targetLead = ParryState.getLead()
    local now = os.clock()
    local safeRawDelay = math.max(0, tonumber(rawDelay) or HitGuess)
    local waitSec = math.max(0, safeRawDelay - targetLead)
    local windupSec = math.max(0, tonumber(opts2.windup) or 0)

    local existing = PendingParry[slotKey]
    if existing and not isProj then
        if (now - existing.scheduledAt) < 0.09 and not opts2.track and existing.track and (existing.fireAt - now) <= (waitSec + 0.08) then
            return
        end
    end

    local entry = {
        key = slotKey,
        attacker = attacker,
        fireAt = now + waitSec,
        hitAt = now + safeRawDelay,
        scheduledAt = now,
        launchAt = now + windupSec,
        leadSec = targetLead,
        isCrit = isCrit == true,
        multiHit = opts2.multiHit == true,
        track = opts2.track,
        rawHitAt = opts2.rawHitAt,
        isProjectile = isProj,
        origin = opts2.origin,
        dir = opts2.dir,
        speed = opts2.speed,
        radius = opts2.radius,
        explicitVictim = opts2.explicitVictim,
        preFeinted = false,
        timerArmed = false,
    }
    PendingParry[slotKey] = entry

    if waitSec <= 0.08 and ParryState.tryPreFeint and ParryState.tryPreFeint(now, entry.fireAt) then
        entry.preFeinted = true
    end

    if waitSec <= 0.004 and ParryState.processEntry then
        entry.timerArmed = true
        ParryState.processEntry(slotKey, entry, now, myRoot)
    elseif waitSec <= 0.11 and ParryState.processEntry then
        entry.timerArmed = true
        task.delay(waitSec + 0.001, function()
            if not Running or not Config.AutoParry then return end
            local _, curRoot = getMyChar()
            if curRoot and PendingParry[slotKey] == entry then
                ParryState.processEntry(slotKey, entry, os.clock(), curRoot)
            end
        end)
    end
end

local function getEarliestParryDelay()
    if not Running or not Config.AutoParry then return math.huge end
    local now = os.clock()
    local minDelay = math.huge
    for _, entry in pairs(PendingParry) do
        local d = entry.fireAt - now
        if d < minDelay then
            minDelay = d
        end
    end
    return minDelay
end

local function shouldPauseAttackForParry()
    if not Running or not Config.AutoParry then return false end
    local now = os.clock()
    if ParryState.Blocking or now < ParryState.HoldM1Until then
        return true
    end
    local beh = getMyBehavior()
    if beh and (beh:GetBehavior("Blocking") ~= nil or beh:GetBehavior("Parry") ~= nil) then
        return true
    end
    return getEarliestParryDelay() <= 0.30
end

local function resolveActiveTrackTiming(attacker, fallbackDelay)
    local anim = getEntityAnimator(attacker)
    if not anim then return fallbackDelay, nil, nil end
    local bestTrack, bestMeta, bestRem = nil, nil, math.huge
    for _, tr in ipairs(anim:GetPlayingAnimationTracks()) do
        if tr.IsPlaying and tr.Animation then
            local numId = string.match(tr.Animation.AnimationId or "", "%d+")
            local meta = numId and AttackAnimMeta[numId]
            if not meta then
                local gHit, gCrit, gMulti = classifyAnimName(tr.Animation.Name, tr.Animation:GetFullName())
                if gHit then
                    meta = { hitAt = gHit, isCrit = gCrit, multiHit = gMulti, name = tr.Animation.Name }
                end
            end
            if meta then
                local rawHit = meta.hitAt
                if tr.Length and tr.Length > 0.05 and rawHit > tr.Length * 0.90 then
                    rawHit = tr.Length * 0.65
                end
                local spd = math.max(math.abs(tr.Speed), 0.25)
                local rem = math.max(0, (rawHit - tr.TimePosition) / spd)
                if rem < bestRem then
                    bestRem = rem
                    bestTrack = tr
                    bestMeta = meta
                end
            end
        end
    end
    if bestTrack and bestMeta then
        return bestRem, bestTrack, bestMeta.hitAt, bestMeta.multiHit
    end
    return fallbackDelay, nil, nil, false
end

if VisualPacket and VisualPacket.OnClientEvent then
    local function handleVisualPacket(packet)
        if not Running then return end
        if type(packet) ~= "table" or type(packet.Props) ~= "table" then return end

        local myChar, myRoot = getMyChar()
        if not myChar or not myRoot then return end

        local visual = packet.Visual
        local props = packet.Props

        if CombatGuardFXMod and visual == CombatGuardFXMod then
            local targetChar = props.Character
            if typeof(targetChar) == "Instance" and targetChar ~= myChar then
                if props.Index == "Line" or props.Index == "Hard" or props.Index == "Unbroken" or props.Index == "Still" then
                    Runtime.GuardActiveUntil[targetChar] = os.clock() + 1.8
                elseif props.Index == "Break" or props.Index == "Deflect" or props.Index == "Turn" then
                    Runtime.GuardActiveUntil[targetChar] = nil
                end
            end
            if Config.AutoParry and targetChar == myChar and (props.Index == "Perfect" or props.Index == "Deflect" or props.Index == "Turn") then
                LastParryAt = 0
                local curTok = ParryState.BlockToken
                ParryState.HoldM1Until = os.clock() + 0.025
                task.delay(0.02, function()
                    releaseParryBlock(curTok)
                end)
            end
            return
        elseif not Config.AutoParry then
            return
        elseif CombatParryMod and visual == CombatParryMod then
            if props.Character == myChar then
                LastParryAt = 0
                local curTok = ParryState.BlockToken
                ParryState.HoldM1Until = os.clock() + 0.025
                task.delay(0.02, function()
                    releaseParryBlock(curTok)
                end)
            end
            return
        end

        local attacker = props.Character or props.Attacker
        if typeof(attacker) ~= "Instance" or not attacker:IsA("Model") then return end

        if CombatFeintMod and visual == CombatFeintMod then
            FeintStamp[attacker] = os.clock()
            cancelPendingParryForAttacker(attacker)
            return
        end

        if (BowTargetMod and visual == BowTargetMod) or (GlockTargetMod and visual == GlockTargetMod) then
            if props.Victim == myChar and not props.Cancel then
                local waitTime = tonumber(props.Time) or 0.35
                enqueueParry(attacker, attacker, waitTime, props.Heavy == true or props.Power == true, {
                    isProjectile = true,
                    explicitVictim = myChar,
                })
            end
            return
        end

        if (GlockShotMod and visual == GlockShotMod) or (DualPistolsShotMod and visual == DualPistolsShotMod) then
            if isShotPointedAtMe(attacker, myRoot, props.To) then
                enqueueParry("Shot_" .. tostring(attacker), attacker, 0.01, props.Heavy == true, {
                    isProjectile = true,
                })
            end
            return
        end

        if BowArrowMod and visual == BowArrowMod then
            local origin = props.Origin or props.From
            local dir = props.Direction or (typeof(props.To) == "Vector3" and typeof(origin) == "Vector3" and (props.To - origin) or nil)
            if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" and dir.Magnitude > 0.05 then
                local speed = tonumber(props.Speed) or 220
                local range = tonumber(props.Range) or 160
                local threat, rayDist = isThreatToMe(attacker, myRoot, props.Victim, origin, dir, 12, range)
                if threat then
                    local travel = (rayDist or 0) / math.max(speed, 1)
                    enqueueParry(props.Id or ("Arrow_" .. tostring(attacker)), attacker, travel, props.Heavy == true, {
                        isProjectile = true,
                        origin = origin,
                        dir = dir,
                        speed = speed,
                        radius = 12,
                        explicitVictim = props.Victim,
                    })
                end
            end
            return
        end

        if ThrownToolMod and visual == ThrownToolMod then
            local origin = props.Origin or props.From
            local dir = props.Direction or (typeof(props.To) == "Vector3" and typeof(origin) == "Vector3" and (props.To - origin) or nil)
            if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" and dir.Magnitude > 0.05 then
                local speed = tonumber(props.Speed) or 160
                local threat, rayDist = isThreatToMe(attacker, myRoot, props.Victim, origin, dir, 12, 160)
                if threat then
                    enqueueParry("Throw_" .. tostring(attacker), attacker, (rayDist or 0) / math.max(speed, 1), false, {
                        isProjectile = true,
                        origin = origin,
                        dir = dir,
                        speed = speed,
                        radius = 12,
                    })
                end
            elseif isThreatToMe(attacker, myRoot, props.Victim) then
                enqueueParry(attacker, attacker, 0.22, false)
            end
            return
        end

        if (RunAttackMod and visual == RunAttackMod) or (GeneralRushMod and visual == GeneralRushMod and props.Index == "Go") or (FrameRushMod and visual == FrameRushMod) then
            if isThreatToMe(attacker, myRoot, props.Face or props.Victim) then
                enqueueParry(attacker, attacker, 0.20, false)
            end
            return
        end

        if KatanaBattoMod and visual == KatanaBattoMod then
            if props.Index == "Set" or props.Index == "Draw" then
                if isThreatToMe(attacker, myRoot, props.Victim) then
                    enqueueParry(attacker, attacker, props.Index == "Set" and 0.20 or 0.04, true)
                end
            end
            return
        end

        if ShrineCleaveMod and visual == ShrineCleaveMod then
            if props.Index == "Blitz" or props.Index == "Begin" then
                if isThreatToMe(attacker, myRoot, props.Victim) then
                    local t = tonumber(props.Time) or 0.16
                    enqueueParry(attacker, attacker, t, false, { multiHit = true })
                end
            end
            return
        end

        if ShrineWebDismantleMod and visual == ShrineWebDismantleMod then
            if typeof(props.Center) == "Vector3" and typeof(props.Direction) == "Vector3" then
                local speed = tonumber(props.Speed) or 175
                local threat, rayDist = isThreatToMe(attacker, myRoot, nil, props.Center, props.Direction, 18, 120)
                if threat then
                    enqueueParry(props.Id or ("WebD_" .. tostring(attacker)), attacker, (rayDist or 0) / math.max(speed, 1), false, {
                        isProjectile = true,
                        origin = props.Center,
                        dir = props.Direction,
                        speed = speed,
                        radius = 18,
                    })
                end
            end
            return
        end

        if RapierBarrageMod and visual == RapierBarrageMod then
            if isThreatToMe(attacker, myRoot, props.Victim) then
                enqueueParry(attacker, attacker, 0.28, false, { multiHit = true })
            end
            return
        end

        if (RapierHeavyMod and visual == RapierHeavyMod)
            or (RapierThrustMod and visual == RapierThrustMod)
            or (KatanaHeavyMod and visual == KatanaHeavyMod)
            or (TantoHeavyMod and visual == TantoHeavyMod)
            or (AxeHeavyMod and visual == AxeHeavyMod)
            or (PlayfulCloudHeavyMod and visual == PlayfulCloudHeavyMod)
            or (PlayfulCloudSwingMod and visual == PlayfulCloudSwingMod)
            or (SplitSoulHeavyMod and visual == SplitSoulHeavyMod)
            or (ThousandMilesHeavyMod and visual == ThousandMilesHeavyMod)
            or (ThousandMilesSwingMod and visual == ThousandMilesSwingMod)
            or (KamutokeHeavyMod and visual == KamutokeHeavyMod)
            or (FistCritMod and visual == FistCritMod)
            or (FeralCritMod and visual == FeralCritMod)
            or (DivergentFistMod and visual == DivergentFistMod)
            or (LapseBlueMod and visual == LapseBlueMod)
            or (AngelMod and visual == AngelMod)
        then
            if isThreatToMe(attacker, myRoot, props.Victim) then
                local hitDelay, activeTrack, rawHit, isMulti = resolveActiveTrackTiming(attacker, 0.24)
                enqueueParry(attacker, attacker, hitDelay, true, {
                    track = activeTrack,
                    rawHitAt = rawHit,
                    multiHit = isMulti,
                })
            end
            return
        end

        if HollowPurpleMod and visual == HollowPurpleMod then
            local origin = props.Origin
            local dir = props.Direction
            if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" then
                local speed = tonumber(props.Speed) or 180
                local range = tonumber(props.Range) or 260
                local threat, rayDist = isThreatToMe(attacker, myRoot, nil, origin, dir, 24, range)
                if threat then
                    enqueueParry(props.Id or ("Purple_" .. tostring(attacker)), attacker, (rayDist or 0) / math.max(speed, 1), true, {
                        isProjectile = true,
                        origin = origin,
                        dir = dir,
                        speed = speed,
                        radius = 24,
                    })
                end
            end
            return
        end

        if PureLoveMod and visual == PureLoveMod then
            local origin = props.Origin
            local dir = props.Direction
            if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" and dir.Magnitude > 0.05 then
                local range = tonumber(props.Range) or 220
                local threat, rayDist = isThreatToMe(attacker, myRoot, props.Victim, origin, dir, 22, range)
                if threat then
                    local speed = tonumber(props.Speed) or 260
                    local windup = (props.Index == "Charge") and 0.65 or 0.01
                    local travel = (rayDist or 0) / math.max(speed, 1)
                    enqueueParry(props.Id or ("PureLove_" .. tostring(attacker)), attacker, windup + travel, true, {
                        isProjectile = true,
                        windup = windup,
                        origin = origin,
                        dir = dir,
                        speed = speed,
                        radius = 22,
                        explicitVictim = props.Victim,
                    })
                end
            end
            return
        end

        if ShrineDismantleMod and visual == ShrineDismantleMod then
            local origin = props.Origin
            local dir = props.Direction
            local speed = tonumber(props.Speed) or 900
            local range = tonumber(props.Range) or 90
            local windup = tonumber(props.Windup) or 0.26
            local threat, rayDist = isThreatToMe(attacker, myRoot, props.Victim, origin, dir, 14, range)
            if threat then
                local travel = (rayDist or 0) / math.max(speed, 1)
                local key = props.Id or ("Dismantle_" .. tostring(os.clock()))
                enqueueParry(key, attacker, windup + travel, false, {
                    isProjectile = true,
                    windup = windup,
                    origin = origin,
                    dir = dir,
                    speed = speed,
                    radius = 14,
                    explicitVictim = props.Victim,
                })
            end
            return
        end

        if DisasterFireBlastMod and visual == DisasterFireBlastMod then
            if props.Index == 2 and typeof(props.Origin) == "Vector3" then
                local speed = tonumber(props.Speed) or 135
                local range = tonumber(props.Range) or 110
                local sizeFactor = tonumber(props.Size) or 1
                local threat, rayDist = isThreatToMe(attacker, myRoot, nil, props.Origin, props.Direction, 14 + sizeFactor * 2, range)
                if threat then
                    local travel = (rayDist or 0) / math.max(speed, 1)
                    enqueueParry(props.Id or ("FireBlast_" .. tostring(os.clock())), attacker, travel, false, {
                        isProjectile = true,
                        origin = props.Origin,
                        dir = props.Direction,
                        speed = speed,
                        radius = 14 + sizeFactor * 2,
                    })
                end
            end
            return
        end

        if DischargeBlastMod and visual == DischargeBlastMod then
            if typeof(props.Origin) == "Vector3" and typeof(props.Direction) == "Vector3" and props.Speed then
                local speed = tonumber(props.Speed) or 180
                local range = tonumber(props.Range) or 160
                local threat, rayDist = isThreatToMe(attacker, myRoot, props.Seek, props.Origin, props.Direction, 16, range)
                if threat then
                    local travel = (rayDist or 0) / math.max(speed, 1)
                    enqueueParry(props.Id or ("Discharge_" .. tostring(os.clock())), attacker, travel, false, {
                        isProjectile = true,
                        origin = props.Origin,
                        dir = props.Direction,
                        speed = speed,
                        radius = 16,
                        explicitVictim = props.Seek,
                    })
                end
            end
            return
        end

        if PiercingBloodMod and visual == PiercingBloodMod then
            if props.Index == "Fire" and typeof(props.Origin) == "Vector3" and typeof(props.Direction) == "Vector3" then
                local threat = isThreatToMe(attacker, myRoot, nil, props.Origin, props.Direction, 14, 240)
                if threat then
                    enqueueParry("PiercingBlood_" .. tostring(attacker), attacker, 0.02, false, {
                        isProjectile = true,
                    })
                end
            end
            return
        end

        if ReversalRedMod and visual == ReversalRedMod then
            local origin = props.Origin
            local dir = props.Direction
            if typeof(origin) == "Vector3" and typeof(dir) == "Vector3" then
                local speed = tonumber(props.Speed) or 160
                local range = tonumber(props.Range) or 140
                local threat, rayDist = isThreatToMe(attacker, myRoot, props.Victim, origin, dir, 18, range)
                if threat then
                    local travel = (rayDist or 0) / math.max(speed, 1)
                    enqueueParry(props.Id or ("Red_" .. tostring(os.clock())), attacker, travel, false, {
                        isProjectile = true,
                        origin = origin,
                        dir = dir,
                        speed = speed,
                        radius = 18,
                    })
                end
            end
            return
        end

        if BossMahoragaMod and visual == BossMahoragaMod then
            local idx = props.Index
            if idx == "Slash" or idx == "Draw" then
                local threat = isThreatToMe(attacker, myRoot, props.Victim)
                if threat then
                    local windup = tonumber(props.In) or 0.16
                    enqueueParry(attacker, attacker, windup, false)
                end
            end
            return
        end

        if BossOgiMod and visual == BossOgiMod then
            local idx = props.Index
            if idx == "Extend" and typeof(props.Origin) == "Vector3" and typeof(props.Direction) == "Vector3" then
                local speed = tonumber(props.Speed) or 75
                local range = tonumber(props.Range) or 35
                local threat, rayDist = isThreatToMe(attacker, myRoot, props.Victim, props.Origin, props.Direction, 14, range)
                if threat then
                    local travel = (rayDist or 0) / math.max(speed, 1)
                    enqueueParry(props.Id or ("OgiExtend_" .. tostring(os.clock())), attacker, travel, false, {
                        isProjectile = true,
                        origin = props.Origin,
                        dir = props.Direction,
                        speed = speed,
                        radius = 14,
                    })
                end
            elseif idx == "ThrustGlint" or idx == "DrawSet" or idx == "SurgeSet" or idx == "FullSet" then
                local threat = isThreatToMe(attacker, myRoot, props.Victim)
                if threat then
                    enqueueParry(attacker, attacker, 0.24, false)
                end
            end
            return
        end

        if BossTojiMod and visual == BossTojiMod then
            local idx = props.Index
            if idx == "Stab" or idx == "Phase" or idx == "Vanish" then
                local threat = isThreatToMe(attacker, myRoot, props.Victim)
                if threat then
                    enqueueParry(attacker, attacker, 0.22, false)
                end
            end
            return
        end

        if CombatIndicatorMod and visual == CombatIndicatorMod then
            local threat = isThreatToMe(attacker, myRoot, props.Victim)
            if not threat then return end

            local isCrit = (props.Spot == "Critical")
            local fallbackDelay = isCrit and 0.40 or 0.22
            local hitDelay, activeTrack, rawHit, isMulti = resolveActiveTrackTiming(attacker, fallbackDelay)
            enqueueParry(attacker, attacker, hitDelay, isCrit, {
                track = activeTrack,
                rawHitAt = rawHit,
                multiHit = isMulti,
            })

            if not activeTrack then
                task.defer(function()
                    if not Running or not Config.AutoParry or not PendingParry[attacker] then return end
                    local refinedDelay, tr, rHit, mHit = resolveActiveTrackTiming(attacker, nil)
                    if tr and refinedDelay and PendingParry[attacker] then
                        local now = os.clock()
                        local lead = PendingParry[attacker].leadSec or 0.08
                        PendingParry[attacker].track = tr
                        PendingParry[attacker].rawHitAt = rHit
                        PendingParry[attacker].multiHit = mHit == true
                        PendingParry[attacker].fireAt = now + math.max(0, refinedDelay - lead)
                    end
                end)
            end
        elseif CombatSwingMod and visual == CombatSwingMod then
            local threat = isThreatToMe(attacker, myRoot, props.Victim)
            if not threat then return end
            local now = os.clock()
            if not PendingParry[attacker] and (now - (LastParryTriggerBy[attacker] or 0) > 0.16) then
                local hitDelay, activeTrack, rawHit, isMulti = resolveActiveTrackTiming(attacker, 0.08)
                enqueueParry(attacker, attacker, math.min(hitDelay, 0.13), false, {
                    track = activeTrack,
                    rawHitAt = rawHit,
                    multiHit = isMulti,
                })
            end
        end
    end

    trackConn(VisualPacket.OnClientEvent:Connect(function(packet)
        pcall(handleVisualPacket, packet)
    end))
end

local function clearAnimWaiter(model)
    local w = PendingAnimWaiters[model]
    if w then
        pcall(function() w:Disconnect() end)
        PendingAnimWaiters[model] = nil
    end
end

local function attachEntityAnimator(model)
    if not model or not model.Parent then return end
    local char = LocalPlayer.Character
    if char and isOwnOrOwnSummon(char, model) then return end
    if isCivilian(model) then return end

    local anim = getEntityAnimator(model)
    local existing = EnemyAnimConns[model]
    if existing then
        if existing.anim == anim and anim and anim.Parent then
            return
        end
        pcall(function() existing.conn:Disconnect() end)
        EnemyAnimConns[model] = nil
    end

    if not anim then
        if not PendingAnimWaiters[model] then
            PendingAnimWaiters[model] = model.DescendantAdded:Connect(function(desc)
                if not Running or not Config.AutoParry then
                    clearAnimWaiter(model)
                    return
                end
                if desc:IsA("Animator") then
                    clearAnimWaiter(model)
                    task.defer(function()
                        if Running and Config.AutoParry and model.Parent then
                            attachEntityAnimator(model)
                        end
                    end)
                end
            end)
        end
        return
    end

    clearAnimWaiter(model)

    local conn = anim.AnimationPlayed:Connect(function(track)
        if not Running or not Config.AutoParry then return end
        local myChar, myRoot = getMyChar()
        if not myChar or not myRoot or isOwnOrOwnSummon(myChar, model) then return end
        if isDeadModel(model) or isCivilian(model) then return end

        local animObj = track.Animation
        if not animObj then return end
        if NON_ATTACK_ANIMS[animObj.Name] then return end

        local numId = string.match(animObj.AnimationId or "", "%d+")
        local meta = numId and AttackAnimMeta[numId]
        if not meta then
            local gHit, gCrit, gMulti = classifyAnimName(animObj.Name, animObj:GetFullName())
            if not gHit then return end
            meta = { hitAt = gHit, isCrit = gCrit, multiHit = gMulti, name = animObj.Name }
        end

        local threat = isThreatToMe(model, myRoot)
        if not threat then return end

        local rawHitAt = meta.hitAt
        if track.Length and track.Length > 0.05 and rawHitAt > track.Length * 0.90 then
            rawHitAt = track.Length * 0.65
        end
        local spd = math.max(math.abs(track.Speed), 0.25)
        local rem = math.max(0, (rawHitAt - track.TimePosition) / spd)

        enqueueParry(model, model, rem, meta.isCrit, {
            track = track,
            rawHitAt = rawHitAt,
            multiHit = meta.multiHit,
        })
    end)

    EnemyAnimConns[model] = { conn = conn, anim = anim }
end

local function cleanupAnimHook(model)
    clearAnimWaiter(model)
    local entry = EnemyAnimConns[model]
    if entry then
        if type(entry) == "table" and entry.conn then
            pcall(function() entry.conn:Disconnect() end)
        else
            pcall(function() entry:Disconnect() end)
        end
        EnemyAnimConns[model] = nil
    end
    cancelPendingParryForAttacker(model)
    FeintStamp[model] = nil
    LastParryTriggerBy[model] = nil
end

local function clearWatcherConns()
    for _, c in ipairs(ParryWatcherConns) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(ParryWatcherConns)
    ParryState.EntitiesRef = nil
    ParryState.TenShadowsRef = nil
    ParryState.PlayersWatched = false
    for m in pairs(PendingAnimWaiters) do
        clearAnimWaiter(m)
    end
end

local function hookPlayerWatcher(plr)
    if not plr or plr == LocalPlayer then return end
    if plr.Character then
        attachEntityAnimator(plr.Character)
    end
    table.insert(ParryWatcherConns, plr.CharacterAdded:Connect(function(newChar)
        if not Running or not Config.AutoParry then return end
        task.defer(function()
            if Running and Config.AutoParry and newChar.Parent then
                attachEntityAnimator(newChar)
            end
        end)
    end))
end

local function syncAllAnimHooks()
    if not Running or not Config.AutoParry then
        clearWatcherConns()
        for m in pairs(EnemyAnimConns) do
            cleanupAnimHook(m)
        end
        resetParryState()
        return
    end

    local char = LocalPlayer.Character
    local entities = getEntitiesFolder()
    if entities then
        for _, model in ipairs(entities:GetChildren()) do
            if not isOwnOrOwnSummon(char, model) and not isDeadModel(model) and not isCivilian(model) then
                attachEntityAnimator(model)
            end
        end
        if ParryState.EntitiesRef ~= entities then
            ParryState.EntitiesRef = entities
            table.insert(ParryWatcherConns, entities.ChildAdded:Connect(function(child)
                if not Running or not Config.AutoParry then return end
                task.defer(function()
                    if Running and Config.AutoParry and child.Parent then
                        attachEntityAnimator(child)
                    end
                end)
            end))
        end
    end

    local tenShadows = Workspace:FindFirstChild("TenShadows")
    if tenShadows then
        for _, model in ipairs(tenShadows:GetChildren()) do
            if model:IsA("Model") and not isOwnOrOwnSummon(char, model) and not isDeadModel(model) then
                attachEntityAnimator(model)
            end
        end
        if ParryState.TenShadowsRef ~= tenShadows then
            ParryState.TenShadowsRef = tenShadows
            table.insert(ParryWatcherConns, tenShadows.ChildAdded:Connect(function(child)
                if not Running or not Config.AutoParry then return end
                task.defer(function()
                    if Running and Config.AutoParry and child.Parent then
                        attachEntityAnimator(child)
                    end
                end)
            end))
        end
    end

    if not ParryState.PlayersWatched then
        ParryState.PlayersWatched = true
        for _, plr in ipairs(Players:GetPlayers()) do
            hookPlayerWatcher(plr)
        end
        table.insert(ParryWatcherConns, Players.PlayerAdded:Connect(function(plr)
            if not Running or not Config.AutoParry then return end
            hookPlayerWatcher(plr)
        end))
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        local pChar = plr.Character
        if pChar and pChar ~= char and not isDeadModel(pChar) then
            attachEntityAnimator(pChar)
        end
    end
end

trackThread(task.spawn(function()
    while Running do
        if Config.AutoParry then
            syncAllAnimHooks()
        elseif next(EnemyAnimConns) ~= nil or #ParryWatcherConns > 0 then
            syncAllAnimHooks()
        end
        for m in pairs(EnemyAnimConns) do
            if not m or not m.Parent or isDeadModel(m) then
                cleanupAnimHook(m)
            end
        end
        for m in pairs(FeintStamp) do
            if not m or not m.Parent then
                FeintStamp[m] = nil
            end
        end
        task.wait(0.45)
    end
end))

local function performAttackCycle(forcedTarget)
    local char, hrp, hum = getMyChar()
    if not char then return end
    if char:GetAttribute("KnockedDown") or char:GetAttribute("Carried") then return end

    if shouldPauseAttackForParry() then
        return
    end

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
        local tRoot = getEntityRoot(target)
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

            if Config.AutoExecute and target:GetAttribute("KnockedDown") == true and dist <= 7 then
                fireInput("Execute", true, {})
                task.delay(0.08, function()
                    fireInput("Execute", false, {})
                end)
            end
        end
    end

    if target and Config.AutoGuardBreak and Runtime.isBlocking(target) and (now - LastCritAt >= 1.05) and getEarliestParryDelay() > 0.45 then
        local tRoot = getEntityRoot(target)
        if tRoot and (tRoot.Position - hrp.Position).Magnitude <= (isRangedWeapon() and 95 or 16) then
            LastCritAt = now
            Runtime.GuardActiveUntil[target] = nil
            if isRangedWeapon() then
                fireInput("Aim", true, tRoot.Position)
            end
            fireInput("M1", false, {})
            fireInput("Critical", true, {})
            task.delay(0.06, function()
                fireInput("Critical", false, {})
            end)
            return
        end
    end

    if Config.AutoCritical and (now - LastCritAt >= 2.2) and getEarliestParryDelay() > 0.65 then
        LastCritAt = now
        fireInput("Critical", true, {})
        task.delay(0.06, function()
            fireInput("Critical", false, {})
        end)
    end

    if Config.AutoSkillWeave and (now - LastSkillAt >= 1.35) and getEarliestParryDelay() > 0.50 then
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

function ParryState.processEntry(k, entry, now, hrp)
    local attacker = entry.attacker
    local valid = true
    if not attacker or not attacker.Parent then
        if not entry.isProjectile then valid = false end
    elseif not entry.isProjectile then
        if isDeadModel(attacker) then
            valid = false
        else
            local feintAt = FeintStamp[attacker]
            if feintAt and feintAt >= entry.scheduledAt then
                valid = false
            elseif entry.track then
                if not entry.track.IsPlaying then
                    valid = false
                elseif entry.rawHitAt then
                    local rHit = entry.rawHitAt
                    if entry.track.Length and entry.track.Length > 0.05 and rHit > entry.track.Length * 0.90 then
                        rHit = entry.track.Length * 0.65
                    end
                    local spd = math.max(math.abs(entry.track.Speed), 0.25)
                    if (entry.track.TimePosition - rHit) / spd > 0.09 then
                        valid = false
                    else
                        local lead = ParryState.getLead()
                        local rem = math.max(0, (rHit - entry.track.TimePosition) / spd)
                        entry.leadSec = lead
                        entry.hitAt = now + rem
                        entry.fireAt = now + math.max(0, rem - lead)
                    end
                end
            end
        end
    elseif entry.origin and entry.dir and entry.speed then
        local threat, rayDist = isThreatToMe(attacker, hrp, entry.explicitVictim, entry.origin, entry.dir, entry.radius or 16, 350)
        if threat and rayDist then
            local lead = ParryState.getLead()
            local traveled = math.max(0, now - (entry.launchAt or entry.scheduledAt)) * entry.speed
            local remDist = math.max(0, rayDist - traveled)
            local windupRem = math.max(0, (entry.launchAt or now) - now)
            local remTime = windupRem + (remDist / math.max(entry.speed, 1))
            entry.leadSec = lead
            entry.hitAt = now + remTime
            entry.fireAt = now + math.max(0, remTime - lead)
        elseif not threat and now > (entry.hitAt + 0.20) then
            valid = false
        end
    end

    if not valid then
        PendingParry[k] = nil
        return
    end

    if not entry.preFeinted then
        local preHorizon = 0.052 + math.clamp(ParryState.AvgDt or 0.0167, 0.016, 0.065)
        if now >= entry.fireAt - preHorizon then
            if ParryState.tryPreFeint(now, entry.fireAt) then
                entry.preFeinted = true
            end
        end
    end

    if now >= entry.fireAt then
        if now > (entry.hitAt + 0.09) then
            PendingParry[k] = nil
            return
        end
        if (now - LastParryAt) < 0.058 then
            if ParryState.Blocking and (now - ParryState.BlockStartedAt) <= 0.090 and entry.hitAt <= (ParryState.BlockStartedAt + 0.105) then
                PendingParry[k] = nil
            else
                entry.fireAt = LastParryAt + 0.058
            end
        else
            PendingParry[k] = nil
            local okThreat = entry.isProjectile or isThreatToMe(attacker, hrp, entry.explicitVictim)
            if okThreat then
                LastParryTriggerBy[attacker] = now
                if entry.track and not entry.multiHit then
                    ParryState.HandledTracks[entry.track] = now
                end
                executeParryBlock()
                if entry.multiHit and entry.track and entry.track.IsPlaying then
                    local trackLen = entry.track.Length or 0
                    local spd = math.max(math.abs(entry.track.Speed), 0.25)
                    local trackRem = trackLen > 0 and ((trackLen - entry.track.TimePosition) / spd) or 0.5
                    if trackRem > 0.15 then
                        local nextLead = ParryState.getLead()
                        PendingParry[k] = {
                            key = k,
                            attacker = attacker,
                            fireAt = now + math.max(0.065, 0.165 - nextLead),
                            hitAt = now + 0.17,
                            scheduledAt = now,
                            launchAt = now,
                            leadSec = nextLead,
                            isCrit = false,
                            multiHit = true,
                            track = entry.track,
                            rawHitAt = nil,
                            isProjectile = false,
                            explicitVictim = entry.explicitVictim,
                            preFeinted = false,
                            timerArmed = false,
                        }
                    end
                end
            end
        end
    elseif not entry.timerArmed then
        local remFire = entry.fireAt - now
        if remFire > 0 and remFire <= 0.095 then
            entry.timerArmed = true
            task.delay(remFire + 0.001, function()
                if not Running or not Config.AutoParry then return end
                local _, curRoot = getMyChar()
                if curRoot and PendingParry[k] == entry then
                    ParryState.processEntry(k, entry, os.clock(), curRoot)
                end
            end)
        end
    end
end

function ParryState.scanActiveTracks(now, hrp, myChar)
    if (now - ParryState.LastTrackScanAt) < 0.03 then return end
    ParryState.LastTrackScanAt = now

    local function checkModel(model)
        if not model or not model.Parent or PendingParry[model] then return end
        if isOwnOrOwnSummon(myChar, model) or isDeadModel(model) or isCivilian(model) then return end
        local mRoot = getEntityRoot(model)
        if not mRoot or (mRoot.Position - hrp.Position).Magnitude > 55 then return end

        local rem, tr, rawHit, isMulti = resolveActiveTrackTiming(model, nil)
        if not tr or not rem or rem > 0.42 then return end

        local prevHandled = ParryState.HandledTracks[tr]
        if prevHandled and (now - prevHandled) < 0.55 and tr.TimePosition >= 0.08 then
            return
        end
        if rawHit and tr.TimePosition > (rawHit + 0.05) then
            return
        end
        if not isThreatToMe(model, hrp) then return end

        enqueueParry(model, model, rem, false, {
            track = tr,
            rawHitAt = rawHit,
            multiHit = isMulti,
        })
    end

    for model in pairs(EnemyAnimConns) do
        checkModel(model)
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        local pChar = plr.Character
        if pChar and pChar ~= myChar then
            checkModel(pChar)
        end
    end
end

function ParryState.step(frameDt)
    if not Running then return end
    pcall(function()
        local myChar, hrp = getMyChar()
        if not myChar or not hrp then return end

        local now = os.clock()
        if type(frameDt) == "number" and frameDt > 0 and frameDt < 0.5 then
            local clampedDt = math.clamp(frameDt, 0.008, 0.12)
            ParryState.LastDt = clampedDt
            ParryState.AvgDt = ParryState.AvgDt * 0.78 + clampedDt * 0.22
        end

        local maxHold = math.max(0.24, ParryState.getHoldSec() + 0.05)
        if ParryState.Blocking and (now - ParryState.BlockStartedAt >= maxHold) then
            ParryState.BlockToken = ParryState.BlockToken + 1
            ParryState.Blocking = false
            fireInput("Block", false, {})
        end

        if Config.AutoParry then
            ParryState.scanActiveTracks(now, hrp, myChar)
            for k, entry in pairs(PendingParry) do
                ParryState.processEntry(k, entry, now, hrp)
            end
        end
    end)
end

trackConn(RunService.PreSimulation:Connect(function()
    if not Running or not Config.AutoParry then return end
    ParryState.step(nil)
end))

trackConn(RunService.Heartbeat:Connect(function(dt)
    if not Running then return end
    local char, hrp, hum = getMyChar()
    if not char then return end

    ParryState.step(dt)

    if Config.FastAttack and not shouldPauseAttackForParry() then
        performAttackCycle(nil)
    end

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

if Runtime.Remotes.VeilChant and Runtime.Remotes.VeilChant:IsA("RemoteEvent") then
    trackConn(Runtime.Remotes.VeilChant.OnClientEvent:Connect(function(token, keys, window)
        if not Running or not Config.AutoClash or keys == nil or token == nil then return end
        local w = tonumber(window) or 1.2
        local waitSec = math.clamp(math.max(0.16, w * 0.25), 0.15, math.max(0.17, w - 0.12))
        task.delay(waitSec, function()
            if Running and Config.AutoClash and Runtime.Remotes.VeilChant then
                pcall(function()
                    Runtime.Remotes.VeilChant:FireServer(token, true)
                end)
            end
        end)
    end))
end

if Runtime.Remotes.ClashChant and Runtime.Remotes.ClashChant:IsA("RemoteEvent") then
    trackConn(Runtime.Remotes.ClashChant.OnClientEvent:Connect(function(token, keys, window)
        if not Running or not Config.AutoClash or keys == nil or token == nil then return end
        local w = tonumber(window) or 1.2
        local code = type(keys) == "table" and table.concat(keys) or tostring(keys)
        local waitSec = math.clamp(math.max(0.16, w * 0.25), 0.15, math.max(0.17, w - 0.12))
        task.delay(waitSec, function()
            if Running and Config.AutoClash and Runtime.Remotes.ClashChant then
                pcall(function()
                    Runtime.Remotes.ClashChant:FireServer(token, true, code)
                end)
            end
        end)
    end))
end

function Runtime.setNoFog(enable)
    local nf = Runtime.NoFog
    nf.Active = enable == true
    if nf.Active then
        if not nf.SavedLighting then
            nf.SavedLighting = {
                FogEnd = Lighting.FogEnd,
                FogStart = Lighting.FogStart,
                LightHold = Lighting:GetAttribute("LightHold"),
            }
        end
        Lighting:SetAttribute("LightHold", true)
        Lighting.FogStart = 1000000
        Lighting.FogEnd = 1000000
        local atmos = Lighting:FindFirstChildOfClass("Atmosphere")
        if atmos then
            if not nf.SavedAtmos then
                nf.SavedAtmos = { Density = atmos.Density, Haze = atmos.Haze, Glare = atmos.Glare, Offset = atmos.Offset }
            end
            atmos.Density = 0
            atmos.Haze = 0
            atmos.Glare = 0
        end
        for _, ef in ipairs(Lighting:GetChildren()) do
            if ef:IsA("DepthOfFieldEffect") and ef.Name == "WorldFocus" then
                if nf.SavedDOF == nil then nf.SavedDOF = ef.Enabled end
                ef.Enabled = false
            end
        end
        if not nf.Bound then
            nf.Bound = true
            RunService:BindToRenderStep("ZeroSnowNoFog", Enum.RenderPriority.Last.Value + 1, function()
                if not Running or not Runtime.NoFog.Active then return end
                Lighting:SetAttribute("LightHold", true)
                if Lighting.FogEnd < 900000 then
                    Lighting.FogStart = 1000000
                    Lighting.FogEnd = 1000000
                end
                local a = Lighting:FindFirstChildOfClass("Atmosphere")
                if a then
                    a.Density = 0
                    a.Haze = 0
                    a.Glare = 0
                end
                local wf = Lighting:FindFirstChild("WorldFocus")
                if wf and wf:IsA("DepthOfFieldEffect") and wf.Enabled then
                    wf.Enabled = false
                end
            end)
        end
    else
        if nf.Bound then
            nf.Bound = false
            pcall(function() RunService:UnbindFromRenderStep("ZeroSnowNoFog") end)
        end
        if nf.SavedLighting then
            pcall(function()
                Lighting:SetAttribute("LightHold", nf.SavedLighting.LightHold)
                Lighting.FogStart = nf.SavedLighting.FogStart
                Lighting.FogEnd = nf.SavedLighting.FogEnd
            end)
            nf.SavedLighting = nil
        end
        local atmos = Lighting:FindFirstChildOfClass("Atmosphere")
        if atmos and nf.SavedAtmos then
            pcall(function()
                atmos.Density = nf.SavedAtmos.Density
                atmos.Haze = nf.SavedAtmos.Haze
                atmos.Glare = nf.SavedAtmos.Glare
                atmos.Offset = nf.SavedAtmos.Offset
            end)
            nf.SavedAtmos = nil
        end
        if nf.SavedDOF ~= nil then
            local wf = Lighting:FindFirstChild("WorldFocus")
            if wf and wf:IsA("DepthOfFieldEffect") then
                pcall(function() wf.Enabled = nf.SavedDOF end)
            end
            nf.SavedDOF = nil
        end
    end
end

function Runtime.stepAutoStats()
    if not Config.AutoStats or not Runtime.Remotes.InvestStat then return end
    local now = os.clock()
    if now - Runtime.Stats.LastSpendAt < 0.45 then return end
    local pts = tonumber(LocalPlayer:GetAttribute("InvestmentPoints")) or 0
    if pts <= 0 then return end

    local cap = tonumber(LocalPlayer:GetAttribute("StatCap")) or (Runtime.Modules.Config and Runtime.Modules.Config.CapPerGrade) or 50
    local allStats = { "Strength", "Defense", "Agility", "Intelligence", "Output", "Barrier", "Reserves" }
    local char = LocalPlayer.Character

    local function readStatVal(name)
        local v = tonumber(LocalPlayer:GetAttribute(name))
        if v == nil and char then
            v = tonumber(char:GetAttribute(name))
        end
        return v or 0
    end

    local chosen = nil
    if Config.AutoStatTarget == "Balanced" then
        local lowest = math.huge
        for _, sName in ipairs(allStats) do
            local val = readStatVal(sName)
            if val < cap and val < lowest then
                lowest = val
                chosen = sName
            end
        end
    else
        local val = readStatVal(Config.AutoStatTarget)
        if val < cap then
            chosen = Config.AutoStatTarget
        end
    end

    if chosen then
        Runtime.Stats.LastSpendAt = now
        local amt = math.min(pts, tonumber(Config.AutoStatAmount) or 1)
        if amt ~= 10 and amt ~= 1 then amt = 1 end
        task.spawn(function()
            pcall(function()
                Runtime.Remotes.InvestStat:InvokeServer(chosen, amt)
            end)
        end)
    end
end

function Runtime.collectLoot(char, hrp)
    local now = os.clock()
    local maxRange = tonumber(Config.AutoLootRange) or 180
    local missionOwner = LocalPlayer:GetAttribute("MissionWith")
    if type(missionOwner) ~= "number" then
        missionOwner = LocalPlayer.UserId
    end

    local function tryGrab(obj, pr, root)
        if not root then return false end
        local d = (root.Position - hrp.Position).Magnitude
        if d > maxRange then return false end
        LastPromptAt = now
        if pr and pr.Enabled then
            if d > (pr.MaxActivationDistance - 1) then
                if Config.AutoLootMove then
                    moveToCFrame(hrp, CFrame.new(root.Position + Vector3.new(0, 2.2, 0)))
                else
                    return false
                end
            end
            if (root.Position - hrp.Position).Magnitude <= (pr.MaxActivationDistance + 3) then
                safeFirePrompt(pr)
                return true
            end
            return true
        elseif type(firetouchinterest) == "function" then
            local touch = root:FindFirstChildOfClass("TouchTransmitter") or (obj and obj:FindFirstChildWhichIsA("TouchTransmitter", true))
            if touch and touch.Parent then
                pcall(firetouchinterest, hrp, touch.Parent, 0)
                pcall(firetouchinterest, hrp, touch.Parent, 1)
                return true
            end
        end
        return false
    end

    for _, bag in ipairs(CollectionService:GetTagged("LootBag")) do
        local owner = bag:GetAttribute("For")
        if (owner == nil or owner == missionOwner or owner == LocalPlayer.UserId) and not bag:GetAttribute("Looted") then
            local pr = bag:FindFirstChildWhichIsA("ProximityPrompt", true)
            local root = getEntityRoot(bag)
            if tryGrab(bag, pr, root) then return true end
        end
    end

    for _, tagName in ipairs({ "Dropped", "RaidChest", "HealthPack" }) do
        for _, drop in ipairs(CollectionService:GetTagged(tagName)) do
            local pr = drop:FindFirstChildWhichIsA("ProximityPrompt", true)
            local root = getEntityRoot(drop)
            if tryGrab(drop, pr, root) then return true end
        end
    end

    for _, folderName in ipairs({ "Drops", "Loot", "RaidArena" }) do
        local f = Workspace:FindFirstChild(folderName)
        if f then
            for _, item in ipairs(f:GetChildren()) do
                local pr = item:FindFirstChildWhichIsA("ProximityPrompt", true)
                local root = getEntityRoot(item)
                if pr and root and tryGrab(item, pr, root) then
                    return true
                end
            end
        end
    end
    return false
end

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
                    local r = getEntityRoot(model)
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
        if Runtime.collectLoot(char, hrp) then
            return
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

            if Config.AutoStats then
                pcall(Runtime.stepAutoStats)
            end

            if Config.AutoExecute or Config.AutoAbsorb or Config.AutoCollectLoot then
                pcall(scanPromptsAndCollect)
            end
        end
        task.wait(0.25)
    end
end))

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

    if Config.AutoAdvanceDialogue and LocalPlayer:GetAttribute("InDialogue") == true then
        for _, guiName in ipairs({ "Story", "Dialogue", "Talk", "Choices" }) do
            local g = PlayerGui:FindFirstChild(guiName)
            if g then
                for _, desc in ipairs(g:GetDescendants()) do
                    if (desc:IsA("TextButton") or desc:IsA("ImageButton")) and desc.Visible and desc.Active then
                        if type(firesignal) == "function" then
                            pcall(firesignal, desc.Activated)
                        end
                        break
                    end
                end
            end
        end
        if StoryActRemote and StoryActRemote:IsA("RemoteEvent") then
            pcall(function() StoryActRemote:FireServer("next") end)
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
        for _, folderName in ipairs({ "Missions", "Entities", "MissionDropOffs", "Interactables" }) do
            local f = world:FindFirstChild(folderName)
            if f then
                for _, desc in ipairs(f:GetDescendants()) do
                    if desc:IsA("ProximityPrompt") and desc.Enabled and (desc:GetAttribute("MissionPrompt") == true or folderName == "Missions" or folderName == "MissionDropOffs") then
                        local ownerAttr = desc:GetAttribute("For")
                        if ownerAttr == nil or ownerAttr == missionOwner or ownerAttr == LocalPlayer.UserId then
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

    if bestPrompt and bestPromptDist <= 22 then
        return bestPrompt, bestPromptPos
    end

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

    if Config.AutoCollectLoot then
        Runtime.collectLoot(char, hrp)
    end

    local phoneState = LocalPlayer:GetAttribute("PhoneState")
    local missionCall = LocalPlayer:GetAttribute("MissionCall")

    if Config.AutoAnswerCall and missionCall == "ringing" and (now - LastCallAnswerAt >= 1.0) then
        LastCallAnswerAt = now
        local callAction = LocalPlayer:FindFirstChild("PlayerScripts")
            and LocalPlayer.PlayerScripts:FindFirstChild("Missions")
            and LocalPlayer.PlayerScripts.Missions:FindFirstChild("CallAction")
        if callAction and callAction:IsA("BindableEvent") then
            pcall(function() callAction:Fire("answer") end)
        elseif MissionActionRemote then
            pcall(function() MissionActionRemote:FireServer("answer") end)
        end
        task.delay(0.35, function()
            if MissionActionRemote and Running then
                pcall(function() MissionActionRemote:FireServer("go") end)
            end
        end)
        return true
    end

    if missionCall == "talking" and MissionActionRemote and (now - LastCallAnswerAt >= 1.2) then
        LastCallAnswerAt = now
        pcall(function() MissionActionRemote:FireServer("go") end)
        return true
    end

    if Config.AutoClockIn and (phoneState == nil or phoneState == "off") and missionCall == nil then
        if PhoneRemote and (now - LastClockInAt >= 2.8) then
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

    if phoneState == "job" or markersActive then
        local obj, pos = findMissionObjective()
        local enemy, dist = getNearestHostile(Config.FarmRange, false, "All Hostiles")
        if obj and obj.Enabled and pos and (pos - hrp.Position).Magnitude <= 14 and (not enemy or dist > 20) then
            safeFirePrompt(obj)
            return true
        end
        if enemy then
            local eRoot = getEntityRoot(enemy)
            if eRoot then
                local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance)
                moveToCFrame(hrp, cf)
                if dist <= 14 then
                    performAttackCycle(enemy)
                end
                return true
            end
        end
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

Runtime.Boss.Defs = {
    { Key = "choso", Name = "Choso", Kind = "Mist", Door = Vector3.new(1271, 26, 2228), Gate = "Map.Setup.Grotto.MistGate" },
    { Key = "naoya", Name = "Naoya Zenin", Kind = "WorldBoss", Door = Vector3.new(942, 99, -665), Gate = "Map.Setup.NaoyaHeir" },
    { Key = "jogo", Name = "Jogo", Kind = "Mist", Door = Vector3.new(850, 30, -2404), Gate = "Map.Setup.JogoRoom.MistGate" },
    { Key = "hanami", Name = "Hanami", Kind = "Mist", Door = Vector3.new(-2855, 30, 524), Gate = "Map.Setup.HanamiRoom.MistGate" },
    { Key = "toji", Name = "Toji Fushiguro", Kind = "WorldBoss", Door = Vector3.new(-626, 4, -146), Gate = "Map.Setup.TojiGrounds" },
    { Key = "yuta", Name = "Yuta Okkotsu", Kind = "WorldBoss", Door = Vector3.new(152, 5, 2342), Gate = "Map.Setup.ChallengeGrounds.Yuta" },
    { Key = "meimei", Name = "Mei Mei", Kind = "WorldBoss", Door = Vector3.new(1236, 39, -2886), Gate = "Map.Setup.ChallengeGrounds.MeiMei" },
    { Key = "maki", Name = "Maki Zen'in", Kind = "WorldBoss", Door = Vector3.new(-1560, 26.7, -206), Gate = "Map.Setup.ChallengeGrounds.Maki" },
}

if Runtime.Modules.Journal and type(Runtime.Modules.Journal.Bosses) == "table" then
    local existing = {}
    for _, b in ipairs(Runtime.Boss.Defs) do existing[string.lower(b.Key)] = b end
    for _, jb in ipairs(Runtime.Modules.Journal.Bosses) do
        local k = tostring(jb.Key or jb.Id or jb.Name or "")
        if k ~= "" then
            local lk = string.lower(k)
            if not existing[lk] then
                table.insert(Runtime.Boss.Defs, {
                    Key = k,
                    Name = jb.Name or k,
                    Kind = jb.Kind or "Boss",
                    Door = typeof(jb.Door) == "Vector3" and jb.Door or nil,
                    Gate = type(jb.Gate) == "string" and jb.Gate or nil,
                })
            else
                if typeof(jb.Door) == "Vector3" then existing[lk].Door = jb.Door end
                if type(jb.Gate) == "string" then existing[lk].Gate = jb.Gate end
                if type(jb.Name) == "string" then existing[lk].Name = jb.Name end
            end
        end
    end
end

function Runtime.resolveWorkspacePath(pathStr)
    if type(pathStr) ~= "string" or pathStr == "" then return nil end
    local cur = Workspace
    for seg in string.gmatch(pathStr, "[^%.]+") do
        if seg ~= "Workspace" and seg ~= "workspace" then
            cur = cur and cur:FindFirstChild(seg)
        end
    end
    return cur
end

function Runtime.findLiveBossModel(def)
    local entities = getEntitiesFolder()
    if not entities then return nil end
    local keyLow = string.lower(def.Key or "")
    local nameLow = string.lower(def.Name or "")
    for _, m in ipairs(entities:GetChildren()) do
        if not isDeadModel(m) then
            local bId = string.lower(tostring(m:GetAttribute("BossId") or m:GetAttribute("Boss") or m:GetAttribute("ChallengeBoss") or ""))
            local mName = string.lower(m.Name or "")
            if (bId ~= "" and (bId == keyLow or string.find(bId, keyLow, 1, true) or (nameLow ~= "" and string.find(bId, nameLow, 1, true))))
                or (keyLow ~= "" and string.find(mName, keyLow, 1, true) and (m:GetAttribute("Boss") ~= nil or m:GetAttribute("BossId") ~= nil or m:GetAttribute("ChallengeBoss") ~= nil))
            then
                return m
            end
        end
    end
    return nil
end

function Runtime.formatTimer(sec)
    local s = math.max(0, math.ceil(sec))
    local mins = math.floor(s / 60)
    local rem = s % 60
    return string.format("%d:%02d", mins, rem)
end

function Runtime.getBossStatuses()
    local now = Workspace:GetServerTimeNow()
    local out = {}
    for _, def in ipairs(Runtime.Boss.Defs) do
        local gate = Runtime.resolveWorkspacePath(def.Gate)
        local model = Runtime.findLiveBossModel(def)
        local backAt = tonumber(TitanFolder and TitanFolder:GetAttribute("BossBack_" .. def.Key)) or (gate and tonumber(gate:GetAttribute("BackAt"))) or 0
        local openAt = (gate and tonumber(gate:GetAttribute("OpenAt"))) or 0
        local sealed = gate and gate:GetAttribute("Sealed") ~= nil and def.Kind ~= "WorldBoss"

        local state, detail = "READY", "Ready"
        if model then
            local hum = model:FindFirstChildOfClass("Humanoid")
            local pct = (hum and hum.MaxHealth > 0) and math.floor((hum.Health / hum.MaxHealth) * 100) or 100
            state = "ALIVE"
            detail = "ALIVE (" .. tostring(pct) .. "%)"
        elseif now < backAt then
            state = "DEAD"
            detail = "DEAD (" .. Runtime.formatTimer(backAt - now) .. ")"
        elseif now < openAt then
            state = "DEAD"
            detail = "OPEN IN (" .. Runtime.formatTimer(openAt - now) .. ")"
        elseif sealed then
            state = "IN_FIGHT"
            detail = "IN FIGHT"
        end
        table.insert(out, {
            def = def,
            gate = gate,
            model = model,
            state = state,
            detail = detail,
        })
    end
    return out
end

if Runtime.Remotes.BossRoom and Runtime.Remotes.BossRoom:IsA("RemoteEvent") then
    trackConn(Runtime.Remotes.BossRoom.OnClientEvent:Connect(function(pkt)
        if not Running or not Config.AutoBoss then return end
        if type(pkt) == "table" and pkt.K == "Ask" and pkt.Id ~= nil then
            pcall(function()
                Runtime.Remotes.BossRoom:FireServer({ K = "Answer", Id = pkt.Id, Yes = true })
            end)
        end
    end))
end

function Runtime.stepBoss(char, hrp)
    local statuses = Runtime.getBossStatuses()
    local chosen = nil
    if Config.SelectedBoss == "Nearest Alive" then
        local bestDist = math.huge
        for _, st in ipairs(statuses) do
            if st.model then
                local r = getEntityRoot(st.model)
                if r then
                    local d = (r.Position - hrp.Position).Magnitude
                    if d < bestDist then
                        bestDist = d
                        chosen = st
                    end
                end
            end
        end
        if not chosen then
            for _, st in ipairs(statuses) do
                if st.state == "READY" and st.def.Door then
                    local d = (st.def.Door - hrp.Position).Magnitude
                    if d < bestDist then
                        bestDist = d
                        chosen = st
                    end
                end
            end
        end
    else
        for _, st in ipairs(statuses) do
            if st.def.Name == Config.SelectedBoss then
                chosen = st
                break
            end
        end
    end
    if not chosen then return false end

    if chosen.model and not isDeadModel(chosen.model) then
        local eRoot = getEntityRoot(chosen.model)
        if eRoot then
            local d = (eRoot.Position - hrp.Position).Magnitude
            local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance)
            moveToCFrame(hrp, cf)
            if d <= 16 or isRangedWeapon() then
                performAttackCycle(chosen.model)
            end
            return true
        end
    end

    if chosen.state == "READY" then
        local targetPos = chosen.def.Door
        if not targetPos and chosen.gate then
            local gr = getEntityRoot(chosen.gate)
            targetPos = gr and gr.Position or nil
        end
        if targetPos then
            local d = (targetPos - hrp.Position).Magnitude
            if d > 12 then
                moveToCFrame(hrp, CFrame.new(targetPos + Vector3.new(0, 3, 0)))
                return true
            elseif chosen.gate and (os.clock() - Runtime.Boss.LastPromptAt >= 1.0) then
                local pr = chosen.gate:FindFirstChildWhichIsA("ProximityPrompt", true)
                if pr and pr.Enabled then
                    Runtime.Boss.LastPromptAt = os.clock()
                    safeFirePrompt(pr)
                end
                return true
            end
        end
    end
    return false
end

Runtime.Raid.Zones = {
    ["Ton Room (ton)"] = { Key = "ton", Pos = Vector3.new(850, 95.25, -676) },
    ["Disciplinary Pit (pit)"] = { Key = "pit", Pos = Vector3.new(1540, 83.35, -600) },
    ["Cursed Warehouse (vault)"] = { Key = "vault", Pos = Vector3.new(-1719, 71.95, 607) },
}

if Runtime.Remotes.Raids and Runtime.Remotes.Raids:IsA("RemoteEvent") then
    trackConn(Runtime.Remotes.Raids.OnClientEvent:Connect(function(kind, data)
        if not Running then return end
        if kind == "Lobby" and type(data) == "table" then
            Runtime.Raid.Lobby = data
        elseif kind == "Result" or kind == "End" or kind == "Clear" or kind == "Cleared" then
            Runtime.Raid.EndedAt = os.clock()
        end
    end))
end

function Runtime.stepRaid(char, hrp)
    local inRaid = LocalPlayer:GetAttribute("InRaid") ~= nil
        or ReplicatedStorage:FindFirstChild("RaidLive") ~= nil
        or Workspace:FindFirstChild("RaidArena") ~= nil
    local now = os.clock()

    if inRaid then
        if Config.AutoCollectLoot then
            if Runtime.collectLoot(char, hrp) then return true end
        end

        local enemy, dist = getNearestHostile(600, false, "All Hostiles")
        if enemy then
            Runtime.Raid.EndedAt = nil
            local eRoot = getEntityRoot(enemy)
            if eRoot then
                local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance)
                moveToCFrame(hrp, cf)
                if dist <= 15 or isRangedWeapon() then
                    performAttackCycle(enemy)
                end
                return true
            end
        end

        if Runtime.Raid.EndedAt and Config.AutoLeaveRaid and (now - Runtime.Raid.EndedAt >= 2.2) then
            if Runtime.Remotes.Raids and (now - Runtime.Raid.LastActionAt >= 2.0) then
                Runtime.Raid.LastActionAt = now
                Runtime.Raid.EndedAt = nil
                pcall(function() Runtime.Remotes.Raids:FireServer("Leave") end)
            end
            return true
        end

        if Runtime.Remotes.Raids and (now - Runtime.Raid.LastActionAt >= 1.5) then
            Runtime.Raid.LastActionAt = now
            pcall(function()
                Runtime.Remotes.Raids:FireServer("Ready")
                if Config.AutoSkipRaidWait then
                    Runtime.Remotes.Raids:FireServer("Skip")
                end
            end)
        end
        return true
    end

    local zoneInfo = Runtime.Raid.Zones[Config.SelectedRaid] or Runtime.Raid.Zones["Ton Room (ton)"]
    local zonePos = zoneInfo.Pos
    for _, z in ipairs(CollectionService:GetTagged("RaidZone")) do
        if z:GetAttribute("Raid") == zoneInfo.Key then
            local zr = getEntityRoot(z)
            if zr then zonePos = zr.Position break end
        end
    end

    if (zonePos - hrp.Position).Magnitude > 14 then
        moveToCFrame(hrp, CFrame.new(zonePos + Vector3.new(0, 3, 0)))
        return true
    end

    if Runtime.Remotes.Raids and (now - Runtime.Raid.LastActionAt >= 1.4) then
        Runtime.Raid.LastActionAt = now
        pcall(function()
            Runtime.Remotes.Raids:FireServer("Grade", tonumber(Config.RaidGrade) or 1)
            local lb = Runtime.Raid.Lobby
            if not lb or lb.State == "open" then
                Runtime.Remotes.Raids:FireServer("Start")
            end
        end)
    end
    return true
end

if Runtime.Remotes.Contracts and Runtime.Remotes.Contracts:IsA("RemoteEvent") then
    trackConn(Runtime.Remotes.Contracts.OnClientEvent:Connect(function(payload, extra)
        if not Running then return end
        if type(payload) == "table" then
            if payload.State then Runtime.Contract.State = payload.State end
            if payload.Kind then Runtime.Contract.State = payload.Kind end
            if typeof(payload.Target) == "Instance" then Runtime.Contract.Target = payload.Target end
            if typeof(payload.Character) == "Instance" then Runtime.Contract.Target = payload.Character end
            if payload.UserId then Runtime.Contract.UserId = tonumber(payload.UserId) end
            if typeof(payload.Pos) == "Vector3" then Runtime.Contract.Pos = payload.Pos end
        elseif type(payload) == "string" then
            Runtime.Contract.State = payload
            if type(extra) == "table" then
                if typeof(extra.Target) == "Instance" then Runtime.Contract.Target = extra.Target end
                if typeof(extra.Pos) == "Vector3" then Runtime.Contract.Pos = extra.Pos end
                if extra.UserId then Runtime.Contract.UserId = tonumber(extra.UserId) end
            end
        end
    end))
end

function Runtime.findContractTarget()
    if Runtime.Contract.Target and Runtime.Contract.Target.Parent and not isDeadModel(Runtime.Contract.Target) then
        return Runtime.Contract.Target
    end
    if Runtime.Contract.UserId then
        local plr = Players:GetPlayerByUserId(Runtime.Contract.UserId)
        if plr and plr.Character and not isDeadModel(plr.Character) then
            return plr.Character
        end
    end
    for _, model in ipairs(CollectionService:GetTagged("ContractStandIn")) do
        if model:IsA("Model") and not isDeadModel(model) then
            local uid = tonumber(model:GetAttribute("UserId"))
            if not Runtime.Contract.UserId or uid == Runtime.Contract.UserId then
                return model
            end
        end
    end
    return nil
end

function Runtime.stepJob(char, hrp)
    local now = os.clock()
    local mode = Config.JobMode

    if mode == "Kagemura Contracts" or mode == "All Jobs" then
        local cTarget = Runtime.findContractTarget()
        if cTarget then
            local tRoot = getEntityRoot(cTarget)
            if tRoot then
                local d = (tRoot.Position - hrp.Position).Magnitude
                moveToCFrame(hrp, getCombatCFrame(tRoot, Config.FarmOffsetMode, Config.FarmDistance))
                if cTarget:GetAttribute("KnockedDown") == true and d <= 8 then
                    fireInput("Execute", true, {})
                    task.delay(0.08, function() fireInput("Execute", false, {}) end)
                elseif d <= 15 or isRangedWeapon() then
                    performAttackCycle(cTarget)
                end
                return true
            end
        elseif Runtime.Contract.Pos and (Runtime.Contract.Pos - hrp.Position).Magnitude > 18 and (Runtime.Contract.State == "searching" or Runtime.Contract.State == "found" or Runtime.Contract.State == "hunting") then
            moveToCFrame(hrp, CFrame.new(Runtime.Contract.Pos + Vector3.new(0, 4, 0)))
            return true
        end

        if Runtime.Remotes.Contracts and (now - Runtime.Contract.LastActionAt >= 1.8) then
            Runtime.Contract.LastActionAt = now
            pcall(function()
                if Runtime.Contract.State == "result" then
                    Runtime.Remotes.Contracts:FireServer("Ack")
                    Runtime.Contract.State = "off"
                    Runtime.Contract.Target = nil
                    Runtime.Contract.Pos = nil
                elseif Runtime.Contract.State == "off" or Runtime.Contract.State == nil then
                    Runtime.Remotes.Contracts:FireServer("Take")
                end
            end)
            if mode == "Kagemura Contracts" then
                return true
            end
        end
    end

    if mode == "Bounty Boards" or mode == "All Jobs" then
        if Runtime.Remotes.BountyTake and Runtime.Modules.Bounty and (now - Runtime.Bounty.LastActionAt >= 2.2) then
            Runtime.Bounty.LastActionAt = now
            task.spawn(function()
                pcall(function()
                    local st = Runtime.Remotes.BountyTake:InvokeServer("status", "me")
                    if type(st) == "table" and st.done then
                        Runtime.Remotes.BountyTake:InvokeServer("turnin", "me")
                    end
                    local board = Runtime.Modules.Bounty.Board()
                    local taken = st and st.taken
                    if (not taken or next(taken) == nil) and type(board) == "table" and #board > 0 then
                        for _, entry in ipairs(board) do
                            if entry.key and entry.kind ~= "player" then
                                Runtime.Remotes.BountyTake:InvokeServer("take", entry.key)
                                Runtime.Bounty.ActiveTargetName = entry.name
                                break
                            end
                        end
                    end
                end)
            end)
        end
        if Runtime.Bounty.ActiveTargetName then
            local entities = getEntitiesFolder()
            if entities then
                for _, m in ipairs(entities:GetChildren()) do
                    if string.find(string.lower(getDisplayName(m)), string.lower(Runtime.Bounty.ActiveTargetName), 1, true) and not isDeadModel(m) then
                        local r = getEntityRoot(m)
                        if r then
                            moveToCFrame(hrp, getCombatCFrame(r, Config.FarmOffsetMode, Config.FarmDistance))
                            performAttackCycle(m)
                            return true
                        end
                    end
                end
            end
        end
    end

    if mode == "Jujutsu Tech Calls" or mode == "All Jobs" then
        if stepMissions(char, hrp) then
            return true
        end
    end

    return false
end

Runtime.Patrol.Points = {
    Vector3.new(-1420, 65, 810),
    Vector3.new(309, 5, 1207),
    Vector3.new(812, 36, -1920),
    Vector3.new(-3027, 28, 188),
    Vector3.new(1504, 50, -2503),
    Vector3.new(850, 97, -676),
    Vector3.new(1540, 86, -600),
}

function Runtime.stepPatrol(hrp)
    local now = os.clock()
    if now - Runtime.Patrol.LastStepAt < 0.05 then return end
    Runtime.Patrol.LastStepAt = now
    local pt = Runtime.Patrol.Points[Runtime.Patrol.Idx]
    if pt then
        if (pt - hrp.Position).Magnitude <= 18 then
            Runtime.Patrol.Idx = (Runtime.Patrol.Idx % #Runtime.Patrol.Points) + 1
        else
            moveToCFrame(hrp, CFrame.new(pt))
        end
    end
end

function Runtime.buildTeleportCatalog()
    local list = {}
    local seen = {}

    local function addLoc(cat, name, pos)
        if typeof(pos) ~= "Vector3" then return end
        local key = cat .. "::" .. name
        if seen[key] then return end
        seen[key] = true
        table.insert(list, { Category = cat, Name = name, Label = "[" .. cat .. "] " .. name, Pos = pos })
    end

    addLoc("Key Places & Shrines", "Jujutsu High", Vector3.new(-1420, 62, 810))
    addLoc("Key Places & Shrines", "Tokyo Shrine", Vector3.new(615, 3, 1115))
    addLoc("Key Places & Shrines", "Magistrate Office", Vector3.new(224, 7, 1363))
    addLoc("Key Places & Shrines", "Library", Vector3.new(-1810, 76, 827))
    addLoc("Key Places & Shrines", "Kagenuma Bank", Vector3.new(314, 3, 1192))
    addLoc("Key Places & Shrines", "Zenin Pit (Arena)", Vector3.new(-12000, 2602, 19000))
    addLoc("Key Places & Shrines", "Black Market / Kagemura Broker", Vector3.new(415, 13, -2490))

    addLoc("Raids", "Ton Room (Raid)", Vector3.new(850, 95.25, -676))
    addLoc("Raids", "Disciplinary Pit (Raid)", Vector3.new(1540, 83.35, -600))
    addLoc("Raids", "Cursed Warehouse (Raid)", Vector3.new(-1719, 71.95, 607))
    addLoc("Raids", "Pit Door", Vector3.new(1471, 88, -577))

    for _, def in ipairs(Runtime.Boss.Defs) do
        if def.Door then
            addLoc("Bosses", def.Name, def.Door)
        else
            local gate = Runtime.resolveWorkspacePath(def.Gate)
            local gr = gate and getEntityRoot(gate)
            if gr then addLoc("Bosses", def.Name, gr.Position) end
        end
    end

    addLoc("Shops & Services", "Weapon Shop - Jujutsu High", Vector3.new(-1420, 62, 810))
    addLoc("Shops & Services", "Weapon Shop - Kagenuma", Vector3.new(309, 2, 1207))
    addLoc("Shops & Services", "Weapon Shop - Kuchiba", Vector3.new(-3027, 25, 188))
    addLoc("Shops & Services", "Weapon Shop - Shimonuma", Vector3.new(812, 34, -1920))
    addLoc("Shops & Services", "Weapon Shop - Fuyumine", Vector3.new(1504, 48, -2503))
    addLoc("Shops & Services", "Tailor - Kuchiba", Vector3.new(-3030, 25, -4))
    addLoc("Shops & Services", "Tailor - Shimonuma", Vector3.new(774, 35, -1823))
    addLoc("Shops & Services", "Tailor - Fuyumine", Vector3.new(1431, 48, -2510))
    addLoc("Shops & Services", "Food Shop - Kagenuma", Vector3.new(46, 2, 1241))
    addLoc("Shops & Services", "Food Shop - Kuchiba", Vector3.new(-3092, 25, 252))
    addLoc("Shops & Services", "Food Shop - Shimonuma", Vector3.new(892, 24, -1961))
    addLoc("Shops & Services", "Food Shop - Fuyumine", Vector3.new(1513, 49, -2411))
    addLoc("Shops & Services", "Kagemura Fence", Vector3.new(324, 12, -2489))
    addLoc("Shops & Services", "Kagemura Smith", Vector3.new(352, 12, -2437))
    addLoc("Shops & Services", "Kagemura Cook", Vector3.new(312, 14, -2510))

    for _, pinFolder in ipairs({ "ShopPins1129", "FoodShopPins", "JournalPins1211b" }) do
        local pf = ReplicatedStorage:FindFirstChild(pinFolder)
        if pf then
            for k, v in pairs(pf:GetAttributes()) do
                if typeof(v) == "Vector3" then
                    local cat = pinFolder == "JournalPins1211b" and "Key Places & Shrines" or "Shops & Services"
                    addLoc(cat, tostring(k), v)
                end
            end
        end
    end

    for _, shrine in ipairs(CollectionService:GetTagged("Shrine")) do
        local r = getEntityRoot(shrine)
        if r then addLoc("Key Places & Shrines", "Shrine: " .. shrine.Name, r.Position) end
    end

    for _, z in ipairs(CollectionService:GetTagged("RaidZone")) do
        local r = getEntityRoot(z)
        if r then addLoc("Raids", "RaidZone: " .. tostring(z:GetAttribute("Raid") or z.Name), r.Position) end
    end

    for _, bb in ipairs(CollectionService:GetTagged("BountyBoard")) do
        local r = getEntityRoot(bb)
        if r then addLoc("NPCs & Boards", "Bounty Board (" .. bb.Name .. ")", r.Position) end
    end

    local setup = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("Setup")
    if setup then
        for _, child in ipairs(setup:GetChildren()) do
            if child.Name == "Bathhouses" or child.Name == "Banks" or child.Name == "Shrines" then
                for _, item in ipairs(child:GetChildren()) do
                    local r = getEntityRoot(item)
                    if r then addLoc("Shops & Services", child.Name .. ": " .. item.Name, r.Position) end
                end
            elseif child.Name == "Kaisen" then
                for _, npc in ipairs(child:GetDescendants()) do
                    if npc:IsA("Model") then
                        local r = getEntityRoot(npc)
                        if r then addLoc("NPCs & Boards", "Kaisen: " .. npc.Name, r.Position) end
                    end
                end
            end
        end
    end

    if Runtime.Modules.Regions and type(Runtime.Modules.Regions.LIST) == "table" then
        for _, reg in ipairs(Runtime.Modules.Regions.LIST) do
            if type(reg) == "table" and reg.Name then
                local pos = nil
                if type(reg.Boxes) == "table" and reg.Boxes[1] and typeof(reg.Boxes[1].CFrame) == "CFrame" then
                    pos = reg.Boxes[1].CFrame.Position
                elseif type(reg.Polys) == "table" and reg.Polys[1] and typeof(reg.Polys[1][1]) == "Vector2" then
                    local pts = reg.Polys[1]
                    local sx, sz = 0, 0
                    for _, pt in ipairs(pts) do sx = sx + pt.X; sz = sz + pt.Y end
                    pos = Vector3.new(sx / #pts, (reg.Y and reg.Y[1] or 20) + 12, sz / #pts)
                end
                if pos then addLoc("Regions / Districts", reg.Name, pos) end
            end
        end
    end

    table.sort(list, function(a, b)
        if a.Category == b.Category then return a.Name < b.Name end
        return a.Category < b.Category
    end)

    Runtime.Teleport.List = list
    Runtime.Teleport.ByLabel = {}
    local labels = {}
    for _, item in ipairs(list) do
        if Config.TeleportCategory == "All Locations" or item.Category == Config.TeleportCategory then
            table.insert(labels, item.Label)
            Runtime.Teleport.ByLabel[item.Label] = item.Pos
        end
    end
    Runtime.Teleport.Labels = labels
    return labels
end

function Runtime.teleportToPosition(pos)
    local char, hrp = getMyChar()
    if not char or typeof(pos) ~= "Vector3" then return end
    local destCF = CFrame.new(pos + Vector3.new(0, 3.5, 0))
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    local twSvc = safeService("TweenService")
    if Config.TeleportMethod == "Tween" and twSvc then
        local dist = (hrp.Position - destCF.Position).Magnitude
        local dur = math.clamp(dist / math.max(Config.MoveSpeed, 60), 0.15, 8)
        local ok, tw = pcall(function()
            return twSvc:Create(hrp, TweenInfo.new(dur, Enum.EasingStyle.Linear), { CFrame = destCF })
        end)
        if ok and tw then
            tw:Play()
            return
        end
    end
    hrp.CFrame = destCF
    task.delay(0.05, function()
        if hrp and hrp.Parent then
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.CFrame = destCF
        end
    end)
end

trackThread(task.spawn(function()
    while Running do
        local char, hrp = getMyChar()
        if char and (Config.AutoRaid or Config.AutoBoss or Config.AutoJob or Config.AutoQuest or Config.AutoFarmHostiles) then
            if LocalPlayer:GetAttribute("InMenu") ~= true and LocalPlayer:GetAttribute("InCutscene") ~= true then
                local handled = false

                if Config.AutoRaid then
                    local ok, res = pcall(Runtime.stepRaid, char, hrp)
                    if ok and res then handled = true end
                end

                if not handled and Config.AutoBoss then
                    local ok, res = pcall(Runtime.stepBoss, char, hrp)
                    if ok and res then handled = true end
                end

                if not handled and Config.AutoJob then
                    local ok, res = pcall(Runtime.stepJob, char, hrp)
                    if ok and res then handled = true end
                end

                if not handled and Config.AutoQuest then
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
                    local enemy, dist = getNearestHostile(Config.FarmRange, false, Config.FarmTargetFilter)
                    if enemy then
                        local eRoot = getEntityRoot(enemy)
                        if eRoot and not isInSafeZone(eRoot.Position) then
                            local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance)
                            moveToCFrame(hrp, cf)
                            if dist <= 12 then
                                performAttackCycle(enemy)
                            end
                        end
                    elseif Config.FarmPatrol then
                        Runtime.stepPatrol(hrp)
                    end
                end
            end
        end
        task.wait(0.08)
    end
end))

local ESPStorage = Instance.new("Folder")
ESPStorage.Name = "ZeroSnow_ESP"
local guiRoot = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui") or PlayerGui
pcall(function() ESPStorage.Parent = guiRoot end)

local ESPCache = {}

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
                            local r = getEntityRoot(model)
                            local hum = model:FindFirstChildOfClass("Humanoid")
                            local hp = hum and hum.Health or tonumber(model:GetAttribute("Health")) or 100
                            if r and hp > 0 then
                                aliveKeys[model] = true
                                local dist = math.floor((r.Position - myPos).Magnitude)
                                local isBoss = model:GetAttribute("Boss") ~= nil or model:GetAttribute("BossId") ~= nil
                                local col = isBoss and Color3.fromRGB(251, 113, 133) or Color3.fromRGB(125, 211, 252)
                                ensureESP(model, r, string.format("%s [%dHP | %dm]", getDisplayName(model), math.floor(hp), dist), col)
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

if IS_CUSTOM_IMAGE then
    local function patchIconInstance(img)
        img.Image = MENU_ICON
        img.ImageColor3 = Color3.new(1, 1, 1)
        img.ImageTransparency = 0
        img.ImageRectSize = Vector2.zero
        img.ImageRectOffset = Vector2.zero
        img.ScaleType = Enum.ScaleType.Fit
        img.Visible = true
    end

    local function syncWindUIIcon()
        if not Running then return end
        local roots = {}
        if type(gethui) == "function" then
            local okG, g = pcall(gethui)
            if okG and g then table.insert(roots, g) end
        end
        pcall(function() table.insert(roots, safeService("CoreGui")) end)
        if PlayerGui then table.insert(roots, PlayerGui) end

        for _, root in ipairs(roots) do
            if root then
                pcall(function()
                    for _, gui in ipairs(root:GetChildren()) do
                        if gui:IsA("ScreenGui") and gui.Name ~= "ZeroSnow_ESP" and gui.Name ~= "ZeroSnowFastTest" then
                            local hasMenuTitle = false
                            for _, desc in ipairs(gui:GetDescendants()) do
                                if desc:IsA("ImageLabel") and desc.Image == MENU_ICON then
                                    patchIconInstance(desc)
                                elseif desc:IsA("TextLabel") and desc.Text == MENU_TITLE then
                                    hasMenuTitle = true
                                end
                            end
                            if hasMenuTitle then
                                for _, desc in ipairs(gui:GetDescendants()) do
                                    if desc:IsA("TextLabel") and desc.Text == MENU_TITLE and desc.Parent then
                                        local parent = desc.Parent
                                        for _, sib in ipairs(parent:GetChildren()) do
                                            if sib:IsA("ImageLabel") and sib.Name ~= "Shadow" and (sib.Image == "" or sib.Image == MENU_ICON) and sib.AbsoluteSize.X <= 64 then
                                                patchIconInstance(sib)
                                            end
                                        end
                                        if parent.Parent then
                                            for _, sib in ipairs(parent.Parent:GetChildren()) do
                                                if sib:IsA("ImageLabel") and sib.Name ~= "Shadow" and (sib.Image == "" or sib.Image == MENU_ICON) and sib.AbsoluteSize.X > 0 and sib.AbsoluteSize.X <= 64 then
                                                    patchIconInstance(sib)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)
            end
        end
    end

    task.defer(syncWindUIIcon)
    task.delay(0.3, syncWindUIIcon)
    task.delay(1.0, syncWindUIIcon)
end

local FarmTab = Window:Tab({ Title = "Farm", Icon = "compass" })

local QuestSec = FarmTab:Section({ Title = "Auto Quest (Missions & Story)", Opened = true })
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
QuestSec:Toggle({
    Title = "Auto Job (Contracts / Bounties / Calls)",
    Desc = "Automates Kagemura Contracts, Bounty Boards, or Jujutsu Tech Calls.",
    Value = false,
    Callback = function(v)
        Config.AutoJob = v
    end,
})
QuestSec:Dropdown({
    Title = "Job Mode",
    Values = { "Kagemura Contracts", "Jujutsu Tech Calls", "Bounty Boards", "All Jobs" },
    Value = "Kagemura Contracts",
    Multi = false,
    Callback = function(v)
        Config.JobMode = v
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

FarmTab:Divider()

local FarmSec = FarmTab:Section({ Title = "Auto Farm & Drops", Opened = true })
FarmSec:Toggle({
    Title = "Auto Farm Hostiles / Curses",
    Desc = "Farms Curses, Curse Users, NPCs, or Bosses based on filter.",
    Value = false,
    Callback = function(v)
        Config.AutoFarmHostiles = v
    end,
})
FarmSec:Dropdown({
    Title = "Farm Target Filter",
    Values = { "All Hostiles", "Curses Only", "Curse Users & NPCs", "Bosses Only" },
    Value = "All Hostiles",
    Multi = false,
    Callback = function(v)
        Config.FarmTargetFilter = v
    end,
})
FarmSec:Toggle({
    Title = "Auto Patrol Spawn Hotspots",
    Desc = "Moves between map hotspots when no matching hostiles are in range.",
    Value = true,
    Callback = function(v)
        Config.FarmPatrol = v
    end,
})
FarmSec:Toggle({
    Title = "Auto Collect LootBags & Drops",
    Value = false,
    Callback = function(v)
        Config.AutoCollectLoot = v
    end,
})
FarmSec:Toggle({
    Title = "Move / TP to Distant Drops",
    Value = true,
    Callback = function(v)
        Config.AutoLootMove = v
    end,
})
FarmSec:Slider({
    Title = "Loot Scan Range (Studs)",
    Step = 10,
    Value = { Min = 30, Max = 400, Default = 180 },
    Callback = function(v)
        Config.AutoLootRange = tonumber(v) or 180
    end,
})
FarmSec:Toggle({
    Title = "Auto Absorb Cursed Orbs",
    Value = false,
    Callback = function(v)
        Config.AutoAbsorb = v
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

FarmTab:Divider()

Runtime.UI.RaidSec = FarmTab:Section({ Title = "Auto Raid", Opened = true })
Runtime.UI.RaidSec:Toggle({
    Title = "Auto Raid",
    Desc = "Enters RaidZone, votes Grade, starts & clears Raid waves.",
    Value = false,
    Callback = function(v)
        Config.AutoRaid = v
    end,
})
Runtime.UI.RaidSec:Dropdown({
    Title = "Raid Zone",
    Values = { "Ton Room (ton)", "Disciplinary Pit (pit)", "Cursed Warehouse (vault)" },
    Value = "Ton Room (ton)",
    Multi = false,
    Callback = function(v)
        Config.SelectedRaid = v
    end,
})
Runtime.UI.RaidSec:Dropdown({
    Title = "Raid Grade",
    Values = { "1", "2", "3", "4", "5", "6" },
    Value = "1",
    Multi = false,
    Callback = function(v)
        Config.RaidGrade = tonumber(v) or 1
    end,
})
Runtime.UI.RaidSec:Toggle({
    Title = "Auto Skip Wave Wait",
    Value = true,
    Callback = function(v)
        Config.AutoSkipRaidWait = v
    end,
})
Runtime.UI.RaidSec:Toggle({
    Title = "Auto Leave After Clear",
    Value = true,
    Callback = function(v)
        Config.AutoLeaveRaid = v
    end,
})

FarmTab:Divider()

Runtime.UI.BossSec = FarmTab:Section({ Title = "Auto Boss & Live Tracker", Opened = true })
Runtime.UI.BossStatusPara = Runtime.UI.BossSec:Paragraph({
    Title = "Live Boss Status",
    Desc = "Scanning bosses...",
})
do
    local bossNames = { "Nearest Alive" }
    for _, def in ipairs(Runtime.Boss.Defs) do
        table.insert(bossNames, def.Name)
    end
    Runtime.UI.BossSec:Dropdown({
        Title = "Target Boss",
        Values = bossNames,
        Value = "Nearest Alive",
        Multi = false,
        Callback = function(v)
            Config.SelectedBoss = v
        end,
    })
end
Runtime.UI.BossSec:Toggle({
    Title = "Auto Boss",
    Desc = "Hunts spawned bosses, accepts BossRoom prompts & triggers gates.",
    Value = false,
    Callback = function(v)
        Config.AutoBoss = v
    end,
})
Runtime.UI.BossSec:Button({
    Title = "TP to Selected Boss Door",
    Icon = "skull",
    Callback = function()
        for _, st in ipairs(Runtime.getBossStatuses()) do
            if Config.SelectedBoss == "Nearest Alive" and st.model then
                local r = getEntityRoot(st.model)
                if r then Runtime.teleportToPosition(r.Position) return end
            elseif st.def.Name == Config.SelectedBoss then
                local pos = st.def.Door or (st.gate and getEntityRoot(st.gate) and getEntityRoot(st.gate).Position)
                if pos then Runtime.teleportToPosition(pos) return end
            end
        end
    end,
})

trackThread(task.spawn(function()
    while Running do
        local statuses = Runtime.getBossStatuses()
        local lines = {}
        for _, st in ipairs(statuses) do
            table.insert(lines, st.def.Name .. ": " .. st.detail)
        end
        local text = table.concat(lines, "\n")
        if text ~= Runtime.Boss.StatusText and Runtime.UI.BossStatusPara and Runtime.UI.BossStatusPara.SetDesc then
            Runtime.Boss.StatusText = text
            pcall(function()
                Runtime.UI.BossStatusPara:SetDesc(text)
            end)
        end
        task.wait(1.0)
    end
end))

local CombatTab = Window:Tab({ Title = "Combat", Icon = "swords" })

local ParrySec = CombatTab:Section({ Title = "Auto Parry Engine", Opened = true })
ParrySec:Toggle({
    Title = "Auto Parry",
    Desc = "100% Perfect Block across players, mobs, bosses, and long-range skills with smart M1 anti-conflict.",
    Value = false,
    Callback = function(v)
        Config.AutoParry = v
        syncAllAnimHooks()
    end,
})

CombatTab:Divider()

local AttackSec = CombatTab:Section({ Title = "Auto M1 & Attack Assist", Opened = true })
AttackSec:Paragraph({
    Title = "Server Limit Notice",
    Desc = "Swing speed & cooldowns are server-checked (~1-2 hits/s). Auto M1 removes manual hold delay and pairs with Aim-Lock, Target Magnet, Critical, and Skills.",
})
AttackSec:Toggle({
    Title = "Auto M1 (Packet Input)",
    Desc = "Automatically swings at max allowed server cadence without holding click.",
    Value = false,
    Callback = function(v)
        Config.FastAttack = v
    end,
})
AttackSec:Slider({
    Title = "Input Cadence (ms)",
    Step = 10,
    Value = { Min = 40, Max = 180, Default = 60 },
    Callback = function(v)
        Config.FastAttackDelay = (tonumber(v) or 60) / 1000
    end,
})
AttackSec:Toggle({
    Title = "Auto Aim Target",
    Desc = "Locks aim and faces nearest hostile while attacking.",
    Value = true,
    Callback = function(v)
        Config.AutoAim = v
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
    Title = "Auto Guard Break (R on Block)",
    Desc = "Automatically breaks enemy/player block with Heavy Attack without M1 hang.",
    Value = false,
    Callback = function(v)
        Config.AutoGuardBreak = v
    end,
})
AttackSec:Toggle({
    Title = "Auto Clash / Veil Chant",
    Desc = "Automatically wins 3-button & Round 1-3 Clash minigames.",
    Value = false,
    Callback = function(v)
        Config.AutoClash = v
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

CombatTab:Divider()

local EnergySec = CombatTab:Section({ Title = "Cursed Energy & Senses", Opened = true })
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

local VisualTab = Window:Tab({ Title = "Visual", Icon = "eye" })

local ESPSec = VisualTab:Section({ Title = "ESP Overlays", Opened = true })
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

VisualTab:Divider()

local DisplaySec = VisualTab:Section({ Title = "Display & Effects", Opened = true })
DisplaySec:Toggle({
    Title = "Low-FX / FPS Boost",
    Desc = "Disables heavy particles & global shadows for smoother mobile FPS.",
    Value = false,
    Callback = function(v)
        Config.LowFXMode = v
        toggleLowFX(v)
    end,
})
DisplaySec:Toggle({
    Title = "No Fog & Clear Vision",
    Desc = "Removes map fog, atmosphere haze, and WorldFocus blur.",
    Value = false,
    Callback = function(v)
        Config.NoFog = v
        Runtime.setNoFog(v)
    end,
})

local MiscTab = Window:Tab({ Title = "Misc", Icon = "sliders-horizontal" })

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

Runtime.UI.StatsSec = MiscTab:Section({ Title = "Auto Stats", Opened = true })
Runtime.UI.StatsSec:Toggle({
    Title = "Auto Invest Stats",
    Desc = "Automatically spends InvestmentPoints respecting StatCap.",
    Value = false,
    Callback = function(v)
        Config.AutoStats = v
    end,
})
Runtime.UI.StatsSec:Dropdown({
    Title = "Stat Priority",
    Values = { "Strength", "Defense", "Agility", "Intelligence", "Output", "Barrier", "Reserves", "Balanced" },
    Value = "Strength",
    Multi = false,
    Callback = function(v)
        Config.AutoStatTarget = v
    end,
})
Runtime.UI.StatsSec:Dropdown({
    Title = "Amount Per Tick",
    Values = { "1", "10" },
    Value = "1",
    Multi = false,
    Callback = function(v)
        Config.AutoStatAmount = tonumber(v) or 1
    end,
})

MiscTab:Divider()

Runtime.UI.TeleportSec = MiscTab:Section({ Title = "Map & Location Teleport", Opened = true })
do
    local tpLabels = Runtime.buildTeleportCatalog()
    Config.TeleportTarget = tpLabels[1] or ""

    Runtime.UI.TeleportSec:Dropdown({
        Title = "Location Category",
        Values = { "All Locations", "Key Places & Shrines", "Bosses", "Raids", "Shops & Services", "Regions / Districts", "NPCs & Boards" },
        Value = "All Locations",
        Multi = false,
        Callback = function(v)
            Config.TeleportCategory = v
            local refreshed = Runtime.buildTeleportCatalog()
            Config.TeleportTarget = refreshed[1] or ""
            local dd = Runtime.UI.TpDropdown
            if dd then
                if dd.Refresh then
                    pcall(function() dd:Refresh(refreshed) end)
                elseif dd.SetValues then
                    pcall(function() dd:SetValues(refreshed) end)
                end
            end
        end,
    })

    Runtime.UI.TpDropdown = Runtime.UI.TeleportSec:Dropdown({
        Title = "Destination",
        Values = tpLabels,
        Value = Config.TeleportTarget,
        Multi = false,
        Callback = function(v)
            Config.TeleportTarget = v
        end,
    })

    Runtime.UI.TeleportSec:Dropdown({
        Title = "Teleport Travel Mode",
        Values = { "Instant CFrame", "Tween" },
        Value = "Instant CFrame",
        Multi = false,
        Callback = function(v)
            Config.TeleportMethod = v
        end,
    })

    Runtime.UI.TeleportSec:Button({
        Title = "Teleport to Selected Location",
        Icon = "map-pin",
        Callback = function()
            local pos = Runtime.Teleport.ByLabel[Config.TeleportTarget]
            if pos then
                Runtime.teleportToPosition(pos)
            end
        end,
    })

    Runtime.UI.TeleportSec:Button({
        Title = "Refresh Location List",
        Icon = "refresh-cw",
        Callback = function()
            local refreshed = Runtime.buildTeleportCatalog()
            if not Runtime.Teleport.ByLabel[Config.TeleportTarget] then
                Config.TeleportTarget = refreshed[1] or ""
            end
            local dd = Runtime.UI.TpDropdown
            if dd then
                if dd.Refresh then
                    pcall(function() dd:Refresh(refreshed) end)
                elseif dd.SetValues then
                    pcall(function() dd:SetValues(refreshed) end)
                end
            end
        end,
    })
end

MiscTab:Divider()

local SystemSec = MiscTab:Section({ Title = "System", Opened = true })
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

UnloadFn = function()
    if not Running then return end
    Running = false

    for _, conn in ipairs(Connections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(Connections)

    clearWatcherConns()
    resetParryState()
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
        Runtime.setNoFog(false)
    end)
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
