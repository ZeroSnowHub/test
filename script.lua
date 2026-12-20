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

local TenShadowsRepFolder = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Ten Shadows")

local PhoneRemote = RemotesFolder and RemotesFolder:FindFirstChild("Phone")
local MissionActionRemote = RemotesFolder and RemotesFolder:FindFirstChild("MissionAction")
local StoryActRemote = RemotesFolder and RemotesFolder:FindFirstChild("StoryAct")
local CurseFeastRemote = RemotesFolder and RemotesFolder:FindFirstChild("CurseFeast")

local Runtime = {
    Visuals = {
        CombatIndicator = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Indicator"),
        CombatFeint = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Feint"),
        CombatSwing = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Swing"),
        CombatParry = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("Parry"),
        CombatGuardFX = ReplicatorCombatFolder and ReplicatorCombatFolder:FindFirstChild("GuardFX"),

        BowTarget = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Bow") and WeaponsReplicatorFolder.Bow:FindFirstChild("Target"),
        BowArrow = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Bow") and WeaponsReplicatorFolder.Bow:FindFirstChild("Arrow"),
        GlockTarget = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Glock") and WeaponsReplicatorFolder.Glock:FindFirstChild("Target"),
        GlockShot = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Glock") and WeaponsReplicatorFolder.Glock:FindFirstChild("Shot"),
        DualPistolsShot = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("DualPistols") and WeaponsReplicatorFolder.DualPistols:FindFirstChild("Shot"),
        RunAttack = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("RunAttack"),
        ThrownTool = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("ThrownTool"),
        RapierHeavy = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Rapier") and WeaponsReplicatorFolder.Rapier:FindFirstChild("Heavy"),
        RapierBarrage = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Rapier") and WeaponsReplicatorFolder.Rapier:FindFirstChild("Barrage"),
        RapierThrust = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Rapier") and WeaponsReplicatorFolder.Rapier:FindFirstChild("Thrust"),
        KatanaHeavy = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Katana") and WeaponsReplicatorFolder.Katana:FindFirstChild("Heavy"),
        TantoHeavy = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Tanto") and WeaponsReplicatorFolder.Tanto:FindFirstChild("Heavy"),
        AxeHeavy = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Axe") and WeaponsReplicatorFolder.Axe:FindFirstChild("Heavy"),
        PlayfulCloudHeavy = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("PlayfulCloud") and WeaponsReplicatorFolder.PlayfulCloud:FindFirstChild("Heavy"),
        PlayfulCloudSwing = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("PlayfulCloud") and WeaponsReplicatorFolder.PlayfulCloud:FindFirstChild("Swing"),
        SplitSoulHeavy = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("SplitSoul") and WeaponsReplicatorFolder.SplitSoul:FindFirstChild("Heavy"),
        ThousandMilesHeavy = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("ThousandMiles") and WeaponsReplicatorFolder.ThousandMiles:FindFirstChild("Heavy"),
        ThousandMilesSwing = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("ThousandMiles") and WeaponsReplicatorFolder.ThousandMiles:FindFirstChild("Swing"),
        KamutokeHeavy = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Kamutoke") and WeaponsReplicatorFolder.Kamutoke:FindFirstChild("Heavy"),
        FistCrit = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Fist") and WeaponsReplicatorFolder.Fist:FindFirstChild("FistCritical"),
        FeralCrit = WeaponsReplicatorFolder and WeaponsReplicatorFolder:FindFirstChild("Feral") and WeaponsReplicatorFolder.Feral:FindFirstChild("FistCritical"),

        BossMahoraga = BossesReplicatorFolder and BossesReplicatorFolder:FindFirstChild("Mahoraga"),
        BossOgi = BossesReplicatorFolder and BossesReplicatorFolder:FindFirstChild("Ogi"),
        BossToji = BossesReplicatorFolder and BossesReplicatorFolder:FindFirstChild("Toji"),

        GeneralRush = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("General") and AbilitiesReplicatorFolder.General:FindFirstChild("Rush"),
        KatanaBatto = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Katana") and AbilitiesReplicatorFolder.Katana:FindFirstChild("BattoDraw"),
        ShrineDismantle = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Shrine") and AbilitiesReplicatorFolder.Shrine:FindFirstChild("Dismantle"),
        ShrineWebDismantle = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Shrine") and AbilitiesReplicatorFolder.Shrine:FindFirstChild("WebDismantle"),
        ShrineCleave = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Shrine") and AbilitiesReplicatorFolder.Shrine:FindFirstChild("Cleave"),
        DisasterFireBlast = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Disaster Flames") and AbilitiesReplicatorFolder["Disaster Flames"]:FindFirstChild("FireBlast"),
        DischargeBlast = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Cursed Energy Discharge") and AbilitiesReplicatorFolder["Cursed Energy Discharge"]:FindFirstChild("Discharge"),
        PiercingBlood = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Blood Manipulation") and AbilitiesReplicatorFolder["Blood Manipulation"]:FindFirstChild("PiercingBlood"),
        ReversalRed = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Limitless") and AbilitiesReplicatorFolder.Limitless:FindFirstChild("ReversalRed"),
        LapseBlue = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Limitless") and AbilitiesReplicatorFolder.Limitless:FindFirstChild("LapseBlue"),
        HollowPurple = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Limitless") and AbilitiesReplicatorFolder.Limitless:FindFirstChild("HollowPurple"),
        Angel = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Technique Extinguishment") and AbilitiesReplicatorFolder["Technique Extinguishment"]:FindFirstChild("Angel"),
        DivergentFist = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Strength") and AbilitiesReplicatorFolder.Strength:FindFirstChild("DivergentFist"),
        FrameRush = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Projection Sorcery") and AbilitiesReplicatorFolder["Projection Sorcery"]:FindFirstChild("FrameRush"),
        PureLove = AbilitiesReplicatorFolder and AbilitiesReplicatorFolder:FindFirstChild("Rika") and AbilitiesReplicatorFolder.Rika:FindFirstChild("PureLove"),

        Shadows = TenShadowsRepFolder and TenShadowsRepFolder:FindFirstChild("Shadows"),
        Nue = TenShadowsRepFolder and TenShadowsRepFolder:FindFirstChild("Nue"),
        Mahoraga = TenShadowsRepFolder and TenShadowsRepFolder:FindFirstChild("Mahoraga"),
        Toad = TenShadowsRepFolder and TenShadowsRepFolder:FindFirstChild("Toad"),
        PiercingOx = TenShadowsRepFolder and TenShadowsRepFolder:FindFirstChild("PiercingOx"),
        RoundDeer = TenShadowsRepFolder and TenShadowsRepFolder:FindFirstChild("RoundDeer"),
    },
    Modules = {
        Journal = TitanFolder and safeReq(TitanFolder:FindFirstChild("Journal")),
        ChallengeBosses = TitanFolder and safeReq(TitanFolder:FindFirstChild("ChallengeBosses")),
        BossWhere = TitanFolder and safeReq(TitanFolder:FindFirstChild("BossWhere")),
        Config = TitanFolder and safeReq(TitanFolder:FindFirstChild("Config")),
        Regions = TitanFolder and safeReq(TitanFolder:FindFirstChild("Regions")),
        Bounty = TitanFolder and safeReq(TitanFolder:FindFirstChild("Bounty")),
        Raids = TitanFolder and safeReq(TitanFolder:FindFirstChild("Raids")),
        Items = TitanFolder and safeReq(TitanFolder:FindFirstChild("Items")),
        CurseKinds = TitanFolder and safeReq(TitanFolder:FindFirstChild("CurseKinds")),
        SkillTree = TitanFolder and safeReq(TitanFolder:FindFirstChild("SkillTree")),
        Zone = TitanFolder and safeReq(TitanFolder:FindFirstChild("Zone")),
        Flow = TitanFolder and safeReq(TitanFolder:FindFirstChild("Flow")),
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
        Belongings = RemotesFolder and RemotesFolder:FindFirstChild("Belongings"),
        Job = RemotesFolder and RemotesFolder:FindFirstChild("Job"),
        KaisenTalk = RemotesFolder and RemotesFolder:FindFirstChild("KaisenTalk"),
        KaisenInfo = RemotesFolder and RemotesFolder:FindFirstChild("KaisenInfo"),
        Standing = RemotesFolder and RemotesFolder:FindFirstChild("Standing"),
        Spar = RemotesFolder and RemotesFolder:FindFirstChild("Spar"),
        Guide = RemotesFolder and RemotesFolder:FindFirstChild("Guide"),
        TenShadows = RemotesFolder and RemotesFolder:FindFirstChild("TenShadows"),
    },
    BlockAnimIds = {},
    GuardActiveUntil = setmetatable({}, { __mode = "k" }),
    NoFog = { Active = false, Bound = false, SavedLighting = nil, SavedAtmos = nil, SavedDOF = nil },
    Combat = { ChargeUntil = 0, LastChargePulse = 0, LastChargeSent = false, LastChargeWindowAt = 0, LastWeaponDrawAt = 0, M1StreakCount = 0, LastM1CountedAt = 0, ActiveTarget = nil, ActiveUntil = 0, LastThreatCheckAt = 0, LastThreatTarget = nil, LastThreatSide = 0, SkillCooldowns = setmetatable({}, { __mode = "k" }), Evading = false, EvadeBasePos = nil, ReturnCF = nil },
    Clash = { BusyUntil = 0, Seq = 0, Pendings = {}, Sent = {} },
    Settings = { Ready = false, SavePending = false, File = "ZeroSnow/settings.json", FallbackFile = "zerosnow_settings.json" },
    Farm = { Options = { "All Hostiles", "All Curses", "Curse Users & NPCs", "Bosses" }, LastOptSig = "" },
    Loot = { Items = {}, Options = {}, AutoBelongUntil = 0 },
    Raid = { Lobby = nil, EndedAt = nil, LastActionAt = 0, LastLeaveAt = 0, PatIdx = 1, ArenaRef = nil, Actors = setmetatable({}, { __mode = "k" }) },
    Boss = { LastPromptAt = 0, StatusText = "" },
    Contract = { State = "off", Target = nil, UserId = nil, Pos = nil, LastActionAt = 0 },
    Bounty = { LastActionAt = 0, ActiveTargetName = nil },
    Grade = { Info = nil, LastPollAt = 0, Polling = false, Trial = nil, Underworld = nil, LastActionAt = 0, LastPhoneAt = 0, LastStandAt = 0, LastGuideAt = 0, BusyTalk = false, TalkStartedAt = 0, NpcCooldowns = {}, PatrolAt = 0 },
    TenShadow = { Order = { "Toad", "Rabbit Escape", "Nue", "Great Serpent", "Piercing Ox", "Round Deer", "Max Elephant", "Mahoraga" }, Set = { ["Divine Dogs"] = true, ["Toad"] = true, ["Rabbit Escape"] = true, ["Nue"] = true, ["Great Serpent"] = true, ["Piercing Ox"] = true, ["Round Deer"] = true, ["Max Elephant"] = true, ["Mahoraga"] = true }, EvadeUntil = 0, EvadePos = nil, LastSummonAt = 0, AnchorPos = nil, LastRitual = nil },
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
    Victim = true, RedLockVictim = true, AssassinateVictim = true, AssassinateAttacker = true,
    MahoragaHold = true, MahoBrace = true, Sink = true, Emerge = true,
    Aim = true, Adapt = true, Cry = true, TraversalSprint = true,
    Running = true, Crouch = true, Screech = true, Howl = true, Paw = true,
    W = true, A = true, S = true, D = true, Forward = true, Back = true,
    Left = true, Right = true, Idle1 = true, Hop = true, Fall = true,
    Rise = true, Lay = true, Charge = true, Pose = true, User = true, Out = true,
    Start = true, Whiff = true, Lower = true, RecoilLand = true, RecoilAir = true,
    RecoilKick = true, SweepGather = true, ChargeCatch = true, MeteorStartup = true,
    MeteorCharge = true, HeadPain = true, ForeheadIdle = true, Flight = true,
    Vault1 = true, Vault2 = true, Vault3 = true, Backflip = true, WallJump = true,
    WallJump2 = true, Garden = true, Flood = true, Toad = true, Ox = true,
}

local NonAttackAnimIds = {
    ["180435571"] = true, ["180435792"] = true, ["180426354"] = true, ["180436334"] = true,
    ["180436148"] = true, ["125750702"] = true, ["180436100"] = true,
    ["507766388"] = true, ["507766666"] = true, ["507766951"] = true, ["507767714"] = true,
    ["507784897"] = true, ["507765000"] = true, ["507767968"] = true, ["507765644"] = true,
}

local WEAPON_SWING_TIMINGS = {
    Axe = 0.40,
    Rapier = 0.27,
    PlayfulCloud = 0.32,
    InvertedSpear = 0.28,
    DualPistols = 0.28,
    Bow = 0.24,
}

local function classifyAnimName(animName, pathHint, allowSwingsFolder)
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
        or string.find(lower, "block", 1, true)
        or string.find(lower, "parry", 1, true)
        or string.find(lower, "guard", 1, true)
        or string.find(lower, "dash", 1, true)
        or string.find(lower, "jump", 1, true)
        or string.find(lower, "fall", 1, true)
        or string.find(lower, "climb", 1, true)
        or string.find(lower, "sit", 1, true)
        or string.find(lower, "swim", 1, true)
        or string.find(lower, "sprint", 1, true)
        or string.find(lower, "crouch", 1, true)
        or string.find(lower, "vault", 1, true)
        or string.find(lower, "cancel", 1, true)
        or string.find(lower, "death", 1, true)
        or string.find(lower, "die", 1, true)
        or string.find(lower, "chant", 1, true)
        or string.find(lower, "adapt", 1, true)
        or string.find(lower, "heal", 1, true)
        or lower == "run"
        or lower == "running"
        or lower == "charge"
        or lower == "cursedcharge"
        or lower == "animation"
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
        return 0.42, true, isMulti
    elseif string.find(lower, "lunge", 1, true)
        or string.find(lower, "straight", 1, true)
        or string.find(lower, "chargepunch", 1, true)
        or string.find(lower, "chargego", 1, true)
        or string.find(lower, "ram", 1, true)
        or string.find(lower, "pounce", 1, true)
        or string.find(lower, "grab", 1, true)
        or string.find(lower, "crush", 1, true)
        or string.find(lower, "slam", 1, true)
        or string.find(lower, "dive", 1, true)
        or string.find(lower, "stomp", 1, true)
        or string.find(lower, "kick", 1, true)
        or string.find(lower, "reach", 1, true)
        or string.find(lower, "suplex", 1, true)
        or string.find(lower, "piledriver", 1, true)
    then
        return 0.35, false, isMulti
    elseif string.find(lower, "runattack", 1, true)
        or string.find(lower, "thrust", 1, true)
        or string.find(lower, "shot", 1, true)
        or string.find(lower, "draw", 1, true)
        or string.find(lower, "battodraw", 1, true)
    then
        return 0.24, false, isMulti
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
        or string.find(lower, "coil", 1, true)
        or string.find(lower, "lash", 1, true)
        or string.find(lower, "slap", 1, true)
        or string.find(lower, "cleave", 1, true)
        or string.find(lower, "dismantle", 1, true)
        or string.find(lower, "fuga", 1, true)
        or string.find(lower, "burst", 1, true)
        or string.find(lower, "blast", 1, true)
        or string.find(lower, "rush", 1, true)
        or string.find(lower, "repel", 1, true)
        or string.find(lower, "snapback", 1, true)
        or string.find(lower, "redlockuser", 1, true)
        or string.find(lower, "pointblank", 1, true)
        or string.find(lower, "voidsnatch", 1, true)
        or isMulti
    then
        return 0.26, false, isMulti
    elseif allowSwingsFolder and (string.find(hint, ".swings.", 1, true) or string.find(hint, ".skills.", 1, true)) then
        return hitAt, false, isMulti
    end

    return nil, false, false
end

local AttackAnimMeta = {}
do
    local function markNonAttackTree(rootFolder)
        if not rootFolder then return end
        for _, desc in ipairs(rootFolder:GetDescendants()) do
            if desc:IsA("Animation") then
                local id = string.match(desc.AnimationId or "", "%d+")
                if id then
                    NonAttackAnimIds[id] = true
                end
            end
        end
    end

    local function registerAnimTree(rootFolder)
        if not rootFolder then return end
        for _, desc in ipairs(rootFolder:GetDescendants()) do
            if desc:IsA("Animation") then
                local parentName = desc.Parent and desc.Parent.Name or ""
                local fullHint = desc:GetFullName()
                local lowerHint = string.lower(fullHint)
                local isBlockedFolder = parentName == "Parried" or parentName == "BlockReact" or parentName == "Cancels"
                    or string.find(lowerHint, ".stun.", 1, true)
                    or string.find(lowerHint, ".block.", 1, true)
                    or string.find(lowerHint, ".parry.", 1, true)
                    or string.find(lowerHint, ".grip.", 1, true)
                    or string.find(lowerHint, ".finisher.", 1, true)
                    or string.find(lowerHint, ".gestures.", 1, true)
                local numId = string.match(desc.AnimationId or "", "%d+")
                if numId then
                    if isBlockedFolder or NON_ATTACK_ANIMS[desc.Name] then
                        NonAttackAnimIds[numId] = true
                    else
                        local attrDelay = desc:GetAttribute("HitAt")
                            or desc:GetAttribute("Windup")
                            or desc:GetAttribute("Release")
                            or desc:GetAttribute("Delay")
                        local guessHitAt, isCrit, isMulti = classifyAnimName(desc.Name, fullHint, true)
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
                        else
                            NonAttackAnimIds[numId] = true
                        end
                    end
                end
            end
        end
    end

    local anims = ReplicatedStorage:FindFirstChild("Animations")
    if anims then
        local combatFolder = anims:FindFirstChild("Combat")
        markNonAttackTree(combatFolder)
        markNonAttackTree(anims:FindFirstChild("Dashes"))
        markNonAttackTree(anims:FindFirstChild("Movement"))
        markNonAttackTree(anims:FindFirstChild("Npcs"))
        markNonAttackTree(anims:FindFirstChild("Vengeful"))
        for _, nm in ipairs({ "Running", "TraversalSprint", "Blockbreak", "Carried", "Drop", "Pickup" }) do
            local obj = anims:FindFirstChild(nm)
            if obj and obj:IsA("Animation") then
                local id = string.match(obj.AnimationId or "", "%d+")
                if id then NonAttackAnimIds[id] = true end
            end
        end

        registerAnimTree(anims:FindFirstChild("Weapons"))
        registerAnimTree(anims:FindFirstChild("Skills"))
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
            if child.Name == "Phone" or child.Name == "Carry" or child.Name == "Bandage" or child.Name == "Kusakabe" then
                markNonAttackTree(child)
            else
                registerAnimTree(child)
                for _, d in ipairs(child:GetDescendants()) do
                    if d:IsA("Animation") and string.find(string.lower(d.Name), "block", 1, true) and not string.find(string.lower(d.Name), "react", 1, true) and not string.find(string.lower(d.Name), "break", 1, true) then
                        local id = string.match(d.AnimationId or "", "%d+")
                        if id then Runtime.BlockAnimIds[id] = true end
                    end
                end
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
    RaidArenaRef = nil,
    PlayersWatched = false,
    LastStepAt = 0,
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
    LowHpEvade = false,
    LowHpThreshold = 35,
    RecoverHpThreshold = 85,
    LowHpHeight = 120,

    AutoQuest = false,
    AutoJob = false,
    AutoGradeSorcerer = false,
    AutoGradeKiller = false,
    AutoTenShadow = false,
    SelectedShikigami = "Auto Next",
    AutoFarmHostiles = false,
    SelectedFarmMob = "All Hostiles",
    FarmPatrol = true,
    FarmOffsetMode = "Behind",
    FarmDistance = 5.5,

    AutoCollectLoot = false,
    SelectedLootItem = "Loot Bag",

    AutoRaid = false,
    SelectedRaid = "Ton Room",
    RaidGrade = 1,
    AutoSkipRaidWait = true,
    AutoLeaveRaid = false,

    AutoBoss = false,
    SelectedBoss = "Choso",

    AutoStats = false,
    SelectedStats = { "Strength" },

    ESP_NPC = false,
    ESP_Curse = false,
    ESP_Boss = false,
    ESP_Players = false,
    ESP_Material = false,
    ESP_Shrines = false,
    NoFog = false,

    WalkSpeedEnabled = false,
    WalkSpeedValue = 28,
    JumpPowerEnabled = false,
    JumpPowerValue = 65,
    InfiniteAirJump = false,
    Noclip = false,
    AntiAFK = true,
    LowFXMode = false,

    TeleportCategory = "All Locations",
    TeleportTarget = "",
    MenuKey = "RightShift",
}

function Runtime.writeSettingsNow()
    if type(writefile) ~= "function" or not HttpService then return end
    local payload = {}
    for k, v in pairs(Config) do
        if type(v) == "table" then
            local arr = {}
            for _, item in ipairs(v) do
                if type(item) == "string" and item ~= "" then
                    table.insert(arr, item)
                end
            end
            payload[k] = arr
        elseif type(v) == "boolean" or type(v) == "number" or type(v) == "string" then
            payload[k] = v
        end
    end
    local okEnc, encoded = pcall(function()
        return HttpService:JSONEncode(payload)
    end)
    if not okEnc or type(encoded) ~= "string" then return end
    if type(isfolder) == "function" and type(makefolder) == "function" then
        if not isfolder("ZeroSnow") then
            pcall(makefolder, "ZeroSnow")
        end
    end
    local okW = pcall(writefile, Runtime.Settings.File, encoded)
    if not okW then
        pcall(writefile, Runtime.Settings.FallbackFile, encoded)
    end
end

function Runtime.saveConfig()
    if not Runtime.Settings.Ready then return end
    if Runtime.Settings.SavePending then return end
    Runtime.Settings.SavePending = true
    task.delay(0.15, function()
        Runtime.Settings.SavePending = false
        if Running then
            Runtime.writeSettingsNow()
        end
    end)
end

function Runtime.loadConfig()
    if type(isfile) ~= "function" or type(readfile) ~= "function" or not HttpService then return end
    local raw = nil
    for _, fPath in ipairs({ Runtime.Settings.File, Runtime.Settings.FallbackFile }) do
        local okRead, txt = pcall(function()
            if isfile(fPath) then return readfile(fPath) end
            return nil
        end)
        if okRead and type(txt) == "string" and #txt > 2 then
            raw = txt
            break
        end
    end
    if not raw then return end
    local okDec, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not okDec or type(decoded) ~= "table" then return end
    for k, defVal in pairs(Config) do
        local saved = decoded[k]
        if saved ~= nil then
            if type(defVal) == "boolean" and type(saved) == "boolean" then
                Config[k] = saved
            elseif type(defVal) == "number" and type(saved) == "number" then
                Config[k] = saved
            elseif type(defVal) == "string" and type(saved) == "string" and saved ~= "" then
                if k == "MenuKey" then
                    if Enum.KeyCode[saved] then Config[k] = saved end
                else
                    Config[k] = saved
                end
            elseif type(defVal) == "table" and type(saved) == "table" then
                local cleanArr = {}
                for _, item in ipairs(saved) do
                    if type(item) == "string" and item ~= "" then
                        table.insert(cleanArr, item)
                    end
                end
                if #cleanArr > 0 then
                    Config[k] = cleanArr
                end
            end
        end
    end
    Config.WalkSpeedValue = math.clamp(tonumber(Config.WalkSpeedValue) or 28, 16, 100)
    Config.JumpPowerValue = math.clamp(tonumber(Config.JumpPowerValue) or 65, 50, 160)
    Config.RaidGrade = math.clamp(math.floor(tonumber(Config.RaidGrade) or 1), 1, 6)
end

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
    if targetChar and (targetChar:GetAttribute("Faction") == "Ritual" or targetChar:GetAttribute("Prime") ~= nil) then
        return false
    end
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
    if targetChar:GetAttribute("Faction") == "Ritual" or targetChar:GetAttribute("Prime") ~= nil then
        return false
    end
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

local function getDisplayName(model)
    if not model then return "Unknown" end
    local plr = Players:GetPlayerFromCharacter(model)
    if plr then return plr.DisplayName end
    for _, attr in ipairs({ "Boss", "ChallengeBoss", "BossId", "CurseUserName", "KaisenName", "CurseName", "DisplayName" }) do
        local v = model:GetAttribute(attr)
        if type(v) == "string" and v ~= "" then
            return v
        end
    end
    return model.Name
end

function Runtime.toTitleCase(str)
    local s = tostring(str or ""):gsub("[%[%]]", ""):gsub("^%s+", ""):gsub("%s+$", "")
    if s == "" then return "" end
    local res = s:gsub("(%a)([%w']*)", function(first, rest)
        return string.upper(first) .. string.lower(rest)
    end)
    res = res:gsub("%f[%a]Npc%f[%A]", "NPC")
    res = res:gsub("%f[%a]Npcs%f[%A]", "NPCs")
    res = res:gsub("%f[%a]Esp%f[%A]", "ESP")
    return res
end

function Runtime.pickSingleValue(val, fallback)
    if type(val) == "string" and val ~= "" then
        return val
    elseif type(val) == "table" then
        for _, item in ipairs(val) do
            if type(item) == "string" and item ~= "" then
                return item
            elseif type(item) == "table" then
                local lbl = item.Title or item.Name or item.Value
                if type(lbl) == "string" and lbl ~= "" then
                    return lbl
                end
            end
        end
        for k, v in pairs(val) do
            if type(k) == "string" and v == true then
                return k
            elseif type(v) == "string" and v ~= "" then
                return v
            end
        end
    end
    return fallback
end

function Runtime.normalizeSelection(val, fallback)
    local out = {}
    if type(val) == "string" then
        if val ~= "" then table.insert(out, val) end
    elseif type(val) == "table" then
        for _, item in ipairs(val) do
            if type(item) == "string" and item ~= "" then
                table.insert(out, item)
            elseif type(item) == "table" then
                local lbl = item.Title or item.Name or item.Value
                if type(lbl) == "string" and lbl ~= "" then
                    table.insert(out, lbl)
                end
            end
        end
        if #out == 0 then
            for k, v in pairs(val) do
                if type(k) == "string" and v == true then
                    table.insert(out, k)
                elseif type(v) == "string" and v ~= "" then
                    table.insert(out, v)
                end
            end
        end
    end
    if #out == 0 and type(fallback) == "table" then
        for _, f in ipairs(fallback) do table.insert(out, f) end
    end
    return out
end

local function isSelectionMatched(selectedList, defaultKey, model, isBoss, isCurse, isCurseUserOrNPC)
    if type(selectedList) ~= "table" or #selectedList == 0 then
        return true
    end
    local specificCount = 0
    for _, sel in ipairs(selectedList) do
        if sel ~= defaultKey and sel ~= "All Hostiles" then
            specificCount = specificCount + 1
        end
    end
    if specificCount == 0 then
        return true
    end
    local dName = nil
    for _, sel in ipairs(selectedList) do
        if sel == "All Curses" and isCurse then
            return true
        elseif sel == "Curse Users & NPCs" and isCurseUserOrNPC then
            return true
        elseif sel == "Bosses" and isBoss then
            return true
        elseif sel ~= defaultKey and sel ~= "All Hostiles" then
            if not dName then dName = string.lower(getDisplayName(model)) end
            local mName = string.lower(model.Name)
            local sLow = string.lower(tostring(sel))
            if dName == sLow or mName == sLow or string.find(dName, sLow, 1, true) then
                return true
            end
        end
    end
    return false
end

local function isHostileTarget(myChar, model, allowPlayers, selectionFilter)
    if not model or model == myChar or not model.Parent then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    local root = getEntityRoot(model)
    if not (root and root:IsA("BasePart")) then return false end
    if isDeadModel(model, hum) then return false end
    if isCivilian(model) then return false end
    if isAllied(myChar, model) then return false end

    local plr = Players:GetPlayerFromCharacter(model)
    if plr then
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
    local isRaidFoe = model:GetAttribute("RaidFoe") ~= nil
        or model:GetAttribute("RaidThief") == true
    local isCurseUserOrNPC = faction == "CurseUser"
        or faction == "Ritual"
        or tonumber(model:GetAttribute("KaisenAggro")) == LocalPlayer.UserId
        or model:GetAttribute("KaisenState") == "fight"
        or model:GetAttribute("HostileNPC") ~= nil
        or CollectionService:HasTag(model, "ContractStandIn")
        or (isRaidFoe and not isCurse)

    local hostile = isBoss or isCurse or isCurseUserOrNPC or isRaidFoe
    if not hostile and Factions and type(Factions.Hostile) == "function" then
        local ok, res = pcall(Factions.Hostile, myChar, model)
        if ok and res then hostile = true end
    end
    if not hostile then return false end

    if type(selectionFilter) == "table" then
        return isSelectionMatched(selectionFilter, "All Hostiles", model, isBoss, isCurse, isCurseUserOrNPC)
    elseif type(selectionFilter) == "string" and selectionFilter ~= "" then
        if selectionFilter == "All Hostiles" then
            return true
        elseif selectionFilter == "Bosses Only" or selectionFilter == "Bosses" then
            return isBoss
        elseif selectionFilter == "Curses Only" or selectionFilter == "All Curses" then
            return isCurse
        elseif selectionFilter == "Curse Users & NPCs" then
            return isCurseUserOrNPC or (not isCurse and isBoss)
        else
            local sLow = string.lower(selectionFilter)
            local dName = string.lower(getDisplayName(model))
            local mName = string.lower(model.Name)
            local cKind = string.lower(tostring(model:GetAttribute("CurseKind") or ""))
            return dName == sLow or mName == sLow or cKind == sLow or string.find(dName, sLow, 1, true) ~= nil
        end
    end
    return true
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
    local char = hrp.Parent
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum and hum.Sit then
        hum.Sit = false
    end
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    hrp.CFrame = targetCF
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
end

local function getEntitiesFolder()
    local world = Workspace:FindFirstChild("World")
    return world and world:FindFirstChild("Entities")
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

local function registerRaidArenaModel(m)
    if m and m:IsA("Model") and m.Parent and (m:FindFirstChildOfClass("Humanoid") or m:FindFirstChildOfClass("AnimationController")) then
        Runtime.Raid.Actors[m] = true
    end
end

local function syncRaidArenaActors()
    local arena = Workspace:FindFirstChild("RaidArena")
    if not arena then
        if Runtime.Raid.ArenaRef ~= nil then
            Runtime.Raid.ArenaRef = nil
            table.clear(Runtime.Raid.Actors)
        end
        return nil
    end
    if Runtime.Raid.ArenaRef ~= arena then
        Runtime.Raid.ArenaRef = arena
        table.clear(Runtime.Raid.Actors)
        for _, child in ipairs(arena:GetChildren()) do
            if child:IsA("Model") then
                registerRaidArenaModel(child)
            elseif child:IsA("Folder") then
                for _, sub in ipairs(child:GetChildren()) do
                    if sub:IsA("Model") then
                        registerRaidArenaModel(sub)
                    end
                end
            end
        end
        trackConn(arena.DescendantAdded:Connect(function(desc)
            if not Running then return end
            if desc:IsA("Humanoid") or desc:IsA("AnimationController") then
                local m = desc.Parent
                if m and m:IsA("Model") then
                    Runtime.Raid.Actors[m] = true
                end
            elseif desc:IsA("Model") and desc.Parent == arena then
                task.defer(function()
                    if Running and desc.Parent then
                        registerRaidArenaModel(desc)
                    end
                end)
            end
        end))
    end
    for m in pairs(Runtime.Raid.Actors) do
        if not m or not m.Parent then
            Runtime.Raid.Actors[m] = nil
        end
    end
    return arena
end

local function getCombatCFrame(targetRoot, mode, dist, targetModel)
    local pos = targetRoot.Position
    local reqDist = tonumber(dist) or 4.4
    if mode == "Above" and not Config.AutoParry then
        local camPos = pos + Vector3.new(0, math.clamp(reqDist, 3.5, 16), 0)
        return CFrame.lookAt(camPos, pos)
    end
    local look = targetRoot.CFrame.LookVector
    local flatLook = Vector3.new(look.X, 0, look.Z)
    if flatLook.Magnitude < 0.05 then
        flatLook = Vector3.new(0, 0, -1)
    else
        flatLook = flatLook.Unit
    end
    local baseCF = CFrame.lookAt(pos, pos + flatLook)
    local stickDist = math.clamp(reqDist, 3.4, 4.6)

    local tgt = targetModel or targetRoot.Parent
    local now = os.clock()
    local cState = Runtime.Combat
    local chosenSide = cState.LastThreatSide or 0

    if cState.LastThreatTarget ~= tgt or (now - (cState.LastThreatCheckAt or 0)) >= 0.035 then
        cState.LastThreatTarget = tgt
        cState.LastThreatCheckAt = now
        chosenSide = 0

        local myChar = LocalPlayer.Character
        local threats = {}
        local entities = getEntitiesFolder()
        local function considerThreatModel(m)
            if m and m ~= tgt and m ~= myChar and m.Parent and m:IsA("Model") and not isDeadModel(m) and not isCivilian(m) and not isAllied(myChar, m) then
                local r = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
                if r and r:IsA("BasePart") and (r.Position - pos).Magnitude <= 24 then
                    local activeAtk = PendingParry[m] ~= nil or (m:GetAttribute("InCombat") == true)
                    if not activeAtk then
                        local hum = m:FindFirstChildOfClass("Humanoid")
                        local anim = hum and hum:FindFirstChildOfClass("Animator")
                        if anim then
                            for _, tr in ipairs(anim:GetPlayingAnimationTracks()) do
                                if tr.IsPlaying and tr.Animation and not NON_ATTACK_ANIMS[tr.Animation.Name] then
                                    activeAtk = true
                                    break
                                end
                            end
                        end
                    end
                    table.insert(threats, { pos = r.Position, look = r.CFrame.LookVector, active = activeAtk })
                end
            end
        end

        if entities then
            for _, m in ipairs(entities:GetChildren()) do
                considerThreatModel(m)
            end
        end
        syncRaidArenaActors()
        for m in pairs(Runtime.Raid.Actors) do
            considerThreatModel(m)
        end

        if #threats > 0 then
            local sideOffsets = { 0, -1.45, 1.45 }
            local bestRisk = math.huge
            for idx, offX in ipairs(sideOffsets) do
                local zDist = idx == 1 and stickDist or (stickDist * 0.92)
                local cand = (baseCF * CFrame.new(offX, 0, zDist)).Position
                local risk = (idx == 1) and 0 or 0.35
                for _, th in ipairs(threats) do
                    local delta = cand - th.pos
                    local d = delta.Magnitude
                    if d < 18 then
                        local weight = th.active and 2.8 or 1.0
                        risk = risk + (18 - d) * weight
                        if d > 0.2 and th.look:Dot(delta / d) > 0.35 then
                            risk = risk + 4.8 * weight
                        end
                    end
                end
                if risk < bestRisk then
                    bestRisk = risk
                    chosenSide = offX
                end
            end
        end
        cState.LastThreatSide = chosenSide
    end

    local finalZ = (chosenSide == 0) and stickDist or (stickDist * 0.92)
    local bestPos = (baseCF * CFrame.new(chosenSide, 0, finalZ)).Position
    return CFrame.lookAt(bestPos, pos)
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

    syncRaidArenaActors()
    for model in pairs(Runtime.Raid.Actors) do
        if model.Parent and isHostileTarget(char, model, false, filterMode) then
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

    if Config.AutoTenShadow or LocalPlayer:GetAttribute("ShadowRitual") ~= nil or LocalPlayer:GetAttribute("CaughtRitual") ~= nil then
        local tsFolder = Workspace:FindFirstChild("TenShadows")
        if tsFolder then
            for _, model in ipairs(tsFolder:GetChildren()) do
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

local function releaseParryBlock(tokenMatch)
    if tokenMatch ~= nil and ParryState.BlockToken ~= tokenMatch then
        return
    end
    if ParryState.Blocking then
        ParryState.BlockToken = ParryState.BlockToken + 1
        ParryState.Blocking = false
        ParryState.HoldM1Until = 0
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
    local effDt = math.clamp(math.max(ParryState.AvgDt or 0.0167, (ParryState.LastDt or 0.0167) * 0.85), 0.008, 0.12)
    return math.clamp(rtt + 0.042 + effDt * 0.85, 0.062, 0.38)
end

function ParryState.getHoldSec()
    local effDt = math.clamp(math.max(ParryState.AvgDt or 0.0167, ParryState.LastDt or 0.0167), 0.008, 0.09)
    return math.clamp(PerfectWindow + effDt + 0.032, 0.13, 0.21)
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
        ParryState.HoldM1Until = math.max(ParryState.HoldM1Until, deadlineAt + 0.015)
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
    local beh = getMyBehavior()
    if beh and (beh:HasTag("Stun") or beh:HasTag("TrueStun")) then
        return
    end

    local holdSec = ParryState.getHoldSec()
    local maxCrowdHit = 0
    for _, pe in pairs(PendingParry) do
        if type(pe.hitAt) == "number" and pe.hitAt >= now and pe.hitAt <= (now + 0.18) and pe.hitAt > maxCrowdHit then
            maxCrowdHit = pe.hitAt
        end
    end
    if maxCrowdHit > now then
        holdSec = math.clamp(math.max(holdSec, (maxCrowdHit - now) + 0.065), 0.135, 0.23)
    end

    if ParryState.Blocking and (now - ParryState.BlockStartedAt) < 0.105 then
        ParryState.BlockToken = ParryState.BlockToken + 1
        local keepTok = ParryState.BlockToken
        ParryState.HoldM1Until = math.max(ParryState.HoldM1Until, now + holdSec + 0.015)
        task.delay(holdSec, function()
            releaseParryBlock(keepTok)
        end)
        return
    end

    if (now - LastParryAt) < 0.055 and not ParryState.Blocking then return end

    ParryState.BlockToken = ParryState.BlockToken + 1
    local tok = ParryState.BlockToken

    LastParryAt = now
    ParryState.HoldM1Until = now + holdSec + 0.015

    if Runtime.Combat.LastChargeSent or LocalPlayer:GetAttribute("CursedCharging") == true then
        Runtime.Combat.LastChargeSent = false
        fireInput("Charge", false, {})
    end
    local cam = Workspace.CurrentCamera
    fireInput("M1", false, cam and cam.CFrame.LookVector or Vector3.new(0, 0, -1))
    if (now - LastCritAt) <= 0.45 then
        fireInput("Critical", false, {})
    end

    local needFeint = needFeintForParry(beh, now)

    local didPress = false
    local function pressAndReleaseBlock()
        if didPress or not Running or not Config.AutoParry or ParryState.BlockToken ~= tok then return end
        didPress = true
        local pressTime = os.clock()
        ParryState.Blocking = true
        ParryState.BlockStartedAt = pressTime
        ParryState.HoldM1Until = pressTime + holdSec + 0.012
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
            fireInput("M2", false, {})
        end
        task.defer(function()
            if not Running or not Config.AutoParry or ParryState.BlockToken ~= tok then return end
            pressAndReleaseBlock()
        end)
        task.delay(0.018, function()
            if not didPress and Running and Config.AutoParry and ParryState.BlockToken == tok and not ParryState.Blocking then
                pressAndReleaseBlock()
            end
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
    if attacker:GetAttribute("Dead") == true
        or attacker:GetAttribute("KnockedDown") == true
        or attacker:GetAttribute("Carried") == true
        or attacker:GetAttribute("Stun") == true
        or attacker:GetAttribute("TrueStun") == true
        or Runtime.isBlocking(attacker)
    then
        return false, nil
    end
    local toMe = myRoot.Position - eRoot.Position
    local dist = toMe.Magnitude
    if dist <= 11.5 then
        return true, nil
    end
    local toMeDir = dist > 0.05 and (toMe / dist) or Vector3.new(0, 0, -1)
    local lookDot = eRoot.CFrame.LookVector:Dot(toMeDir)
    local moveDot = eRoot.AssemblyLinearVelocity:Dot(toMeDir)
    if dist <= 22.0 then
        if lookDot >= 0.1 or moveDot >= 3.0 or attacker:GetAttribute("Boss") ~= nil or attacker:GetAttribute("Faction") == "Ritual" then
            return true, nil
        end
        return false, nil
    end
    if dist <= 54 then
        if (attacker:GetAttribute("Boss") ~= nil or attacker:GetAttribute("BossId") ~= nil or attacker:GetAttribute("Faction") == "Ritual") and lookDot >= 0.45 then
            return true, nil
        end
        if lookDot >= 0.45 and moveDot >= 8 then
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

    if waitSec <= 0.035 and (isProj or isThreatToMe(attacker, myRoot, opts2.explicitVictim)) and ParryState.tryPreFeint and ParryState.tryPreFeint(now, entry.fireAt) then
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
    return getEarliestParryDelay() <= 0.05
end

local function resolveActiveTrackTiming(attacker, fallbackDelay)
    local anim = getEntityAnimator(attacker)
    if not anim then return fallbackDelay, nil, nil, false end
    local bestTrack, bestMeta, bestRem = nil, nil, math.huge
    for _, tr in ipairs(anim:GetPlayingAnimationTracks()) do
        if tr.IsPlaying and tr.Animation and not NON_ATTACK_ANIMS[tr.Animation.Name] then
            local numId = string.match(tr.Animation.AnimationId or "", "%d+")
            if not (numId and NonAttackAnimIds[numId]) then
                local meta = numId and AttackAnimMeta[numId]
                if not meta then
                    local gHit, gCrit, gMulti = classifyAnimName(tr.Animation.Name, tr.Animation:GetFullName(), false)
                    if gHit then
                        meta = { hitAt = gHit, isCrit = gCrit, multiHit = gMulti, name = tr.Animation.Name }
                    end
                end
                if meta and (not tr.Looped or meta.multiHit) then
                    local rawHit = meta.hitAt
                    if tr.Length and tr.Length > 0.05 and rawHit > tr.Length * 0.90 then
                        rawHit = tr.Length * 0.65
                    end
                    if tr.TimePosition <= (rawHit + 0.05) then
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
        local V = Runtime.Visuals

        if V.CombatGuardFX and visual == V.CombatGuardFX then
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
                if getEarliestParryDelay() > 0.07 then
                    local curTok = ParryState.BlockToken
                    ParryState.HoldM1Until = 0
                    task.delay(0.005, function()
                        releaseParryBlock(curTok)
                    end)
                end
            end
            return
        end

        if Config.AutoTenShadow and Runtime.handleTenShadowVisualPacket then
            pcall(Runtime.handleTenShadowVisualPacket, visual, props, myChar, myRoot)
        end

        if not Config.AutoParry then
            return
        elseif V.CombatParry and visual == V.CombatParry then
            if props.Character == myChar then
                LastParryAt = 0
                if getEarliestParryDelay() > 0.07 then
                    local curTok = ParryState.BlockToken
                    ParryState.HoldM1Until = 0
                    task.delay(0.005, function()
                        releaseParryBlock(curTok)
                    end)
                end
            end
            return
        end

        local attacker = props.Character or props.Attacker
        if typeof(attacker) ~= "Instance" or not attacker:IsA("Model") then return end

        if V.CombatFeint and visual == V.CombatFeint then
            FeintStamp[attacker] = os.clock()
            cancelPendingParryForAttacker(attacker)
            return
        end

        if (V.BowTarget and visual == V.BowTarget) or (V.GlockTarget and visual == V.GlockTarget) then
            if props.Victim == myChar and not props.Cancel then
                local waitTime = tonumber(props.Time) or 0.35
                enqueueParry(attacker, attacker, waitTime, props.Heavy == true or props.Power == true, {
                    isProjectile = true,
                    explicitVictim = myChar,
                })
            end
            return
        end

        if (V.GlockShot and visual == V.GlockShot) or (V.DualPistolsShot and visual == V.DualPistolsShot) then
            if isShotPointedAtMe(attacker, myRoot, props.To) then
                enqueueParry("Shot_" .. tostring(attacker), attacker, 0.01, props.Heavy == true, {
                    isProjectile = true,
                })
            end
            return
        end

        if V.BowArrow and visual == V.BowArrow then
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

        if V.ThrownTool and visual == V.ThrownTool then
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

        if (V.RunAttack and visual == V.RunAttack) or (V.GeneralRush and visual == V.GeneralRush and props.Index == "Go") or (V.FrameRush and visual == V.FrameRush) then
            if isThreatToMe(attacker, myRoot, props.Face or props.Victim) then
                enqueueParry(attacker, attacker, 0.20, false)
            end
            return
        end

        if V.KatanaBatto and visual == V.KatanaBatto then
            if props.Index == "Set" or props.Index == "Draw" then
                if isThreatToMe(attacker, myRoot, props.Victim) then
                    enqueueParry(attacker, attacker, props.Index == "Set" and 0.20 or 0.04, true)
                end
            end
            return
        end

        if V.ShrineCleave and visual == V.ShrineCleave then
            if props.Index == "Blitz" or props.Index == "Begin" then
                if isThreatToMe(attacker, myRoot, props.Victim) then
                    local t = tonumber(props.Time) or 0.16
                    enqueueParry(attacker, attacker, t, false, { multiHit = true })
                end
            end
            return
        end

        if V.ShrineWebDismantle and visual == V.ShrineWebDismantle then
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

        if V.RapierBarrage and visual == V.RapierBarrage then
            if isThreatToMe(attacker, myRoot, props.Victim) then
                enqueueParry(attacker, attacker, 0.28, false, { multiHit = true })
            end
            return
        end

        if (V.RapierHeavy and visual == V.RapierHeavy)
            or (V.RapierThrust and visual == V.RapierThrust)
            or (V.KatanaHeavy and visual == V.KatanaHeavy)
            or (V.TantoHeavy and visual == V.TantoHeavy)
            or (V.AxeHeavy and visual == V.AxeHeavy)
            or (V.PlayfulCloudHeavy and visual == V.PlayfulCloudHeavy)
            or (V.PlayfulCloudSwing and visual == V.PlayfulCloudSwing)
            or (V.SplitSoulHeavy and visual == V.SplitSoulHeavy)
            or (V.ThousandMilesHeavy and visual == V.ThousandMilesHeavy)
            or (V.ThousandMilesSwing and visual == V.ThousandMilesSwing)
            or (V.KamutokeHeavy and visual == V.KamutokeHeavy)
            or (V.FistCrit and visual == V.FistCrit)
            or (V.FeralCrit and visual == V.FeralCrit)
            or (V.DivergentFist and visual == V.DivergentFist)
            or (V.LapseBlue and visual == V.LapseBlue)
            or (V.Angel and visual == V.Angel)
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

        if V.HollowPurple and visual == V.HollowPurple then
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

        if V.PureLove and visual == V.PureLove then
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

        if V.ShrineDismantle and visual == V.ShrineDismantle then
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

        if V.DisasterFireBlast and visual == V.DisasterFireBlast then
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

        if V.DischargeBlast and visual == V.DischargeBlast then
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

        if V.PiercingBlood and visual == V.PiercingBlood then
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

        if V.ReversalRed and visual == V.ReversalRed then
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

        if V.BossMahoraga and visual == V.BossMahoraga then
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

        if V.BossOgi and visual == V.BossOgi then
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

        if Runtime.Visuals.Shadows and visual == Runtime.Visuals.Shadows then
            local idx = props.Index
            if idx == "Bite" or idx == "Rend" or idx == "Claw" or idx == "Slice" or idx == "Kick" then
                if isThreatToMe(attacker, myRoot, props.Victim) then
                    enqueueParry(attacker, attacker, 0.14, false)
                end
            elseif idx == "Drop" or idx == "Stomp" or idx == "Quake" or idx == "Erupt" or idx == "Crush" then
                if isThreatToMe(attacker, myRoot, props.Victim) then
                    enqueueParry(attacker, attacker, 0.18, true)
                end
            end
            return
        end

        if Runtime.Visuals.PiercingOx and visual == Runtime.Visuals.PiercingOx then
            if (props.Index == "Charge" or props.Index == "Lane") and isThreatToMe(attacker, myRoot, props.Victim) then
                enqueueParry(attacker, attacker, 0.22, true)
            end
            return
        end

        if Runtime.Visuals.Nue and visual == Runtime.Visuals.Nue then
            if (props.Index == "Catch" or props.Index == "Gust" or props.Index == "Land") and isThreatToMe(attacker, myRoot, props.Victim) then
                enqueueParry(attacker, attacker, 0.18, false)
            end
            return
        end

        if V.BossToji and visual == V.BossToji then
            local idx = props.Index
            if idx == "Stab" or idx == "Phase" or idx == "Vanish" then
                local threat = isThreatToMe(attacker, myRoot, props.Victim)
                if threat then
                    enqueueParry(attacker, attacker, 0.22, false)
                end
            end
            return
        end

        if V.CombatIndicator and visual == V.CombatIndicator then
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
        elseif V.CombatSwing and visual == V.CombatSwing then
            local threat = isThreatToMe(attacker, myRoot, props.Victim)
            if not threat then return end
            local now = os.clock()
            if not PendingParry[attacker] and (now - (LastParryTriggerBy[attacker] or 0) > 0.16) then
                local hitDelay, activeTrack, rawHit, isMulti = resolveActiveTrackTiming(attacker, 0.08)
                if activeTrack and ParryState.HandledTracks[activeTrack] and (now - ParryState.HandledTracks[activeTrack]) < 0.75 then
                    return
                end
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
        if numId and NonAttackAnimIds[numId] then return end
        local meta = numId and AttackAnimMeta[numId]
        if not meta then
            local gHit, gCrit, gMulti = classifyAnimName(animObj.Name, animObj:GetFullName(), false)
            if not gHit then return end
            meta = { hitAt = gHit, isCrit = gCrit, multiHit = gMulti, name = animObj.Name }
        end
        if track.Looped and not meta.multiHit then return end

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
    ParryState.RaidArenaRef = nil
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

    local raidArena = syncRaidArenaActors()
    for model in pairs(Runtime.Raid.Actors) do
        if model.Parent and not isOwnOrOwnSummon(char, model) and not isDeadModel(model) and not isCivilian(model) then
            attachEntityAnimator(model)
        end
    end
    if raidArena and ParryState.RaidArenaRef ~= raidArena then
        ParryState.RaidArenaRef = raidArena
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
        task.wait(0.20)
    end
end))

local function getCombatStateCE(char)
    local noCE = LocalPlayer:GetAttribute("Energy") == "none" or (char and char:GetAttribute("Energy") == "none")
    if noCE then return false, 0, 100, false end
    local ce = (tonumber(LocalPlayer:GetAttribute("CursedEnergy")) or (char and tonumber(char:GetAttribute("CursedEnergy"))) or 0)
        + (tonumber(LocalPlayer:GetAttribute("CursedReservoir")) or (char and tonumber(char:GetAttribute("CursedReservoir"))) or 0)
    local maxCe = tonumber(LocalPlayer:GetAttribute("MaxCursedEnergy")) or (char and tonumber(char:GetAttribute("MaxCursedEnergy"))) or 100
    local charging = LocalPlayer:GetAttribute("CursedCharging") == true or (char and char:GetAttribute("CursedCharging") == true)
    return true, ce, math.max(maxCe, 1), charging
end

local function releaseChargeIfActive()
    if Runtime.Combat.LastChargeSent or LocalPlayer:GetAttribute("CursedCharging") == true then
        Runtime.Combat.LastChargeSent = false
        fireInput("Charge", false, {})
    end
end

Runtime.NON_AUTO_SKILLS = {
    ["Reversed Cursed Technique"] = true,
    ["Veil"] = true,
    ["Simple Domain"] = true,
    ["Domain Amplification"] = true,
    ["Shadow Swim"] = true,
    ["Infinity"] = true,
    ["Swap"] = true,
    ["Invert"] = true,
    ["Teleport"] = true,
    ["Angelic Flight"] = true,
    ["Flight"] = true,
    ["Lapse Leap"] = true,
    ["Unseal"] = true,
    ["Learn"] = true,
    ["Output Charge"] = true,
    ["Round Deer"] = true,
    ["New Shadow Style"] = true,
    ["Hollow Wicker Basket"] = true,
    ["Call Rika"] = true,
    ["Arsenal"] = true,
    ["Carry"] = true,
    ["Bandage"] = true,
    ["Phone"] = true,
}

Runtime.SKILL_ACTIVE_ATTRS = {
    ["Max Elephant"] = "ElephantAim",
    ["Lapse Blue"] = "LapseBlue",
    ["Flowing Red Scale"] = "RedScaleUp",
    ["Slicing Exorcism"] = "SliceWindow",
    ["Frame Rush"] = "FrameRushUp",
    ["Air Frames"] = "AirFramesAgain",
    ["Chimera Shadow Garden"] = "ShadowGardenUp",
    ["Hollow Purple"] = "PurpleForming",
    ["Frame Barrage"] = "FrameBarrageAgain",
    ["Afterimage Ring"] = "AfterimageRingAgain",
    ["Unlimited Void"] = "VoidRunUp",
}

function Runtime.getSkillCost(char, tool)
    if not tool then return 0 end
    local costs = Runtime.Modules.Config and Runtime.Modules.Config.CursedEnergy and Runtime.Modules.Config.CursedEnergy.Costs
    local entry = costs and costs[tool.Name]
    local baseCost = (type(entry) == "table" and tonumber(entry.Cast)) or tonumber(tool:GetAttribute("Cost")) or tonumber(tool:GetAttribute("CECost")) or 0
    if baseCost <= 0 then
        return 0
    end
    local activeAttr = Runtime.SKILL_ACTIVE_ATTRS[tool.Name]
    if activeAttr and char and char:GetAttribute(activeAttr) == true then
        return 0
    end
    local rtoUntil = tonumber(LocalPlayer:GetAttribute("RTOUntil"))
    local tech = LocalPlayer:GetAttribute("Technique")
    if rtoUntil and tech ~= nil and tool:GetAttribute("WeaponClass") == tech and Workspace:GetServerTimeNow() < rtoUntil then
        if (tonumber(LocalPlayer:GetAttribute("RCTEfficiency")) or 100) > 0 then
            return 0
        end
    end
    if Runtime.Modules.SkillTree and type(Runtime.Modules.SkillTree.CastOf) == "function" then
        local okCast, modCost = pcall(Runtime.Modules.SkillTree.CastOf, LocalPlayer, tool.Name, baseCost)
        if okCast and type(modCost) == "number" then
            baseCost = modCost
        end
    end
    if Runtime.Modules.Flow and type(Runtime.Modules.Flow.Cost) == "function" then
        local okFlow, flowCost = pcall(Runtime.Modules.Flow.Cost, LocalPlayer, baseCost)
        if okFlow and type(flowCost) == "number" then
            baseCost = flowCost
        end
    end
    return math.max(0, baseCost)
end

function Runtime.isSkillAvailable(char, tool, cost, now)
    if not (tool and tool:IsA("Tool")) then return false end
    if Runtime.NON_AUTO_SKILLS[tool.Name] then return false end
    if tool:GetAttribute("WeaponClass") == nil then
        return false
    end
    if tool:GetAttribute("WeaponClass") == "Ten Shadows" then
        if LocalPlayer:GetAttribute("ShadowRitual") ~= nil then
            return false
        end
        if Runtime.TenShadow and Runtime.TenShadow.Set and Runtime.TenShadow.Set[tool.Name] then
            local tamedStr = "," .. tostring(LocalPlayer:GetAttribute("TamedShadows") or "") .. ","
            if tool.Name == "Mahoraga" or not string.find(tamedStr, "," .. tool.Name .. ",", 1, true) then
                return false
            end
        end
    end
    local lastUsed = Runtime.Combat.SkillCooldowns[tool] or 0
    if (now - lastUsed) < 1.15 then return false end

    local srvNow = Workspace:GetServerTimeNow()
    local noSpace = string.gsub(tool.Name, "%s", "")
    local deadVal = LocalPlayer:GetAttribute("ShadowDead_" .. noSpace) or (char and char:GetAttribute("ShadowDead_" .. noSpace))
    if deadVal == true or (type(deadVal) == "number" and deadVal > srvNow) then
        return false
    end
    local vReady = tonumber(tool:GetAttribute("VesselReady"))
    if vReady and vReady > srvNow then
        return false
    end
    local vAt = tonumber(tool:GetAttribute("VesselAt"))
    local myHum = char and char:FindFirstChildOfClass("Humanoid")
    if tool:GetAttribute("VesselKey") ~= nil and vAt and myHum and myHum.MaxHealth > 0 and myHum.Health > (myHum.MaxHealth * vAt + 1e-6) then
        return false
    end

    local cdBase = string.gsub(string.gsub(tool.Name, " and ", "And"), "%s", "")
    local cdAttr = LocalPlayer:GetAttribute(cdBase .. "Cooldown")
    if cdAttr == nil and char then cdAttr = char:GetAttribute(cdBase .. "Cooldown") end
    if cdAttr == true or (type(cdAttr) == "number" and cdAttr > srvNow) then
        return false
    end
    local beh = getMyBehavior()
    if beh and type(beh.HasCooldown) == "function" then
        local okCd, onCd = pcall(function()
            return beh:HasCooldown(cdBase) or beh:HasCooldown(tool.Name) or beh:HasCooldown("Skills")
        end)
        if okCd and onCd then return false end
    end
    local zoneMod = Runtime.Modules.Zone
    if zoneMod and type(zoneMod.Ultimates) == "table" and zoneMod.Ultimates[tool.Name] then
        local isDomainUp = char and (char:GetAttribute("DomainUp") ~= nil or char:GetAttribute("DomainShards") == noSpace)
        local activeAttr = Runtime.SKILL_ACTIVE_ATTRS[tool.Name]
        local isActiveAttr = activeAttr and char and char:GetAttribute(activeAttr) == true
        if not isDomainUp and not isActiveAttr then
            local zn = tonumber(tool:GetAttribute("ZoneNeed"))
            if type(zoneMod.InOverdrive) == "function" then
                local okOd, inOd = pcall(zoneMod.InOverdrive, LocalPlayer)
                if okOd and inOd then
                    return true
                end
            end
            if zn and type(zoneMod.Of) == "function" then
                local okZ, curZ = pcall(zoneMod.Of, LocalPlayer)
                if okZ and type(curZ) == "number" and curZ + 1e-6 < zn then return false end
            elseif type(zoneMod.Open) == "function" then
                local okO, isOpen = pcall(zoneMod.Open, LocalPlayer, tool.Name)
                if okO and not isOpen then return false end
            end
        end
    end
    return true
end

local function performAttackCycle(forcedTarget)
    local char, hrp, hum = getMyChar()
    if not char or not hrp or not hum then return end
    local now = os.clock()
    if char:GetAttribute("KnockedDown") or char:GetAttribute("Carried") then
        Runtime.Combat.ChargeUntil = 0
        releaseChargeIfActive()
        return
    end

    if Runtime.Combat.Evading or now < (Runtime.Clash.BusyUntil or 0) or LocalPlayer:GetAttribute("InVeilChant") == true then
        releaseChargeIfActive()
        local cam = Workspace.CurrentCamera
        fireInput("M1", false, cam and cam.CFrame.LookVector or Vector3.new(0, 0, -1))
        return
    end

    if Config.AutoParry and shouldPauseAttackForParry() then
        Runtime.Combat.ChargeUntil = 0
        releaseChargeIfActive()
        local cam = Workspace.CurrentCamera
        fireInput("M1", false, cam and cam.CFrame.LookVector or Vector3.new(0, 0, -1))
        return
    end

    local target = forcedTarget
    if not target or isDeadModel(target) then
        target = getNearestHostile(80, false)
    end
    if not target or isDeadModel(target) then
        Runtime.Combat.ActiveTarget = nil
        Runtime.Combat.ChargeUntil = 0
        releaseChargeIfActive()
        return
    end

    Runtime.Combat.ActiveTarget = target
    Runtime.Combat.ActiveUntil = now + 0.35

    local tRoot = getEntityRoot(target)
    if not tRoot then return end

    local dist = (tRoot.Position - hrp.Position).Magnitude
    if isRangedWeapon() then
        fireInput("Aim", true, tRoot.Position)
    else
        local mode = Config.FarmOffsetMode == "Above" and "Above" or "Behind"
        local cf = getCombatCFrame(tRoot, mode, Config.FarmDistance, target)
        moveToCFrame(hrp, cf)
        dist = (tRoot.Position - hrp.Position).Magnitude
        fireInput("Aim", true, tRoot.Position)
    end

    if char:GetAttribute("HasWeapon") ~= true then
        if (now - (Runtime.Combat.LastWeaponDrawAt or 0)) >= 0.85 then
            Runtime.Combat.LastWeaponDrawAt = now
            Runtime.Combat.ChargeUntil = 0
            releaseChargeIfActive()
            fireInput("Weapon", true, {})
            task.delay(0.05, function()
                if Running then
                    fireInput("Weapon", false, {})
                end
            end)
        end
    end

    if target:GetAttribute("KnockedDown") == true and dist <= 8.5 then
        Runtime.Combat.ChargeUntil = 0
        releaseChargeIfActive()
        fireInput("Execute", true, {})
        task.delay(0.08, function()
            fireInput("Execute", false, {})
        end)
        return
    end

    local safeParryGap = (not Config.AutoParry) or (getEarliestParryDelay() > 0.13)
    local hasCE, ce, maxCe, isChargingAttr = getCombatStateCE(char)
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    local scanPools = {}
    if backpack then table.insert(scanPools, backpack) end
    table.insert(scanPools, char)

    local zoneMod = Runtime.Modules.Zone
    local affordableSkills = {}
    local needCESkills = {}
    for _, pool in ipairs(scanPools) do
        for _, tool in ipairs(pool:GetChildren()) do
            if tool:IsA("Tool") and tool:GetAttribute("WeaponClass") ~= nil and not Runtime.NON_AUTO_SKILLS[tool.Name] then
                local cost = Runtime.getSkillCost(char, tool)
                if Runtime.isSkillAvailable(char, tool, cost, now) then
                    local isUlt = zoneMod and type(zoneMod.Ultimates) == "table" and zoneMod.Ultimates[tool.Name] and 1 or 0
                    local lastUse = Runtime.Combat.SkillCooldowns[tool] or 0
                    if cost <= 0 or (hasCE and ce >= cost) then
                        table.insert(affordableSkills, {
                            tool = tool,
                            cost = cost,
                            isUlt = isUlt,
                            lastUse = lastUse,
                        })
                    elseif hasCE and cost > 0 and cost <= maxCe and ce < cost then
                        table.insert(needCESkills, {
                            tool = tool,
                            cost = cost,
                            missing = cost - ce,
                            isUlt = isUlt,
                        })
                    end
                end
            end
        end
    end

    if #affordableSkills > 1 then
        table.sort(affordableSkills, function(a, b)
            if a.isUlt ~= b.isUlt then
                return a.isUlt < b.isUlt
            end
            if a.lastUse ~= b.lastUse then
                return a.lastUse < b.lastUse
            end
            return a.cost > b.cost
        end)
    end
    if #needCESkills > 1 then
        table.sort(needCESkills, function(a, b)
            if a.isUlt ~= b.isUlt then
                return a.isUlt < b.isUlt
            end
            return a.missing < b.missing
        end)
    end

    local myBeh = getMyBehavior()
    local critOnCd = (LocalPlayer:GetAttribute("CriticalCooldown") == true)
        or (char:GetAttribute("CriticalCooldown") == true)
        or (myBeh and type(myBeh.HasCooldown) == "function" and (myBeh:HasCooldown("Critical") or myBeh:HasCooldown("Heavy")))
    local isEnemyBlocking = Runtime.isBlocking(target)
    local critGap = isEnemyBlocking and 0.42 or 0.55
    local canCritBurst = safeParryGap and not critOnCd and (dist <= (isRangedWeapon() and 95 or 18)) and (now - LastCritAt >= critGap)

    local chosenEntry = affordableSkills[1]
    local skillRange = isRangedWeapon() and 95 or 30
    local canCastSkill = safeParryGap and chosenEntry ~= nil and (now - LastSkillAt) >= 0.22 and dist <= skillRange

    if canCritBurst and (isEnemyBlocking or not canCastSkill) then
        LastCritAt = now
        Runtime.GuardActiveUntil[target] = nil
        Runtime.Combat.M1StreakCount = 0
        Runtime.Combat.ChargeUntil = 0
        LastAttackAt = now + 0.04
        releaseChargeIfActive()
        fireInput("M1", false, Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.LookVector or (tRoot.Position - hrp.Position).Unit)
        fireInput("Aim", true, tRoot.Position)
        fireInput("Critical", true, {})
        task.delay(0.04, function()
            if Running then
                fireInput("Critical", false, {})
            end
        end)
        return
    end

    if canCastSkill then
        local chosenSkill = chosenEntry.tool
        local holdDur = (chosenSkill:GetAttribute("HoldKey") == true) and 0.22 or 0.045
        LastSkillAt = now
        Runtime.Combat.M1StreakCount = 0
        Runtime.Combat.SkillCooldowns[chosenSkill] = now
        Runtime.Combat.ChargeUntil = 0
        LastAttackAt = now + math.max(0.035, holdDur - 0.015)
        releaseChargeIfActive()
        fireInput("M1", false, Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.LookVector or (tRoot.Position - hrp.Position).Unit)
        fireInput("Aim", true, tRoot.Position)
        fireInput("Ability", true, chosenSkill)
        task.delay(holdDur, function()
            if Running then
                if target and target.Parent and not isDeadModel(target) then
                    local tr = getEntityRoot(target)
                    if tr then
                        fireInput("Aim", true, tr.Position)
                    end
                end
                fireInput("Ability", false, chosenSkill)
            end
        end)
        return
    end

    local needSkillEntry = needCESkills[1]
    local canChargeForSkill = hasCE
        and needSkillEntry ~= nil
        and #affordableSkills == 0
        and safeParryGap
        and ((not Config.AutoParry) or (getEarliestParryDelay() > 0.20))
        and dist <= (isRangedWeapon() and 95 or 32)
    if canChargeForSkill then
        local activelyCharging = (Runtime.Combat.LastChargeSent or isChargingAttr) and now < (Runtime.Combat.ChargeUntil or 0)
        if activelyCharging or now >= (Runtime.Combat.LastChargeWindowAt or 0) then
            if not activelyCharging then
                Runtime.Combat.ChargeUntil = now + 1.25
                Runtime.Combat.LastChargeWindowAt = now + 2.45
                fireInput("M1", false, Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.LookVector or (tRoot.Position - hrp.Position).Unit)
            end
            if not Runtime.Combat.LastChargeSent and not isChargingAttr then
                Runtime.Combat.LastChargeSent = true
                fireInput("Charge", true, {})
            end
            return
        end
    end

    if Runtime.Combat.LastChargeSent or isChargingAttr then
        Runtime.Combat.ChargeUntil = 0
        releaseChargeIfActive()
    end

    if Config.AutoParry and shouldPauseAttackForParry() then
        return
    end
    if (now - LastAttackAt) < 0.045 then
        return
    end
    LastAttackAt = now
    Runtime.Combat.LastM1CountedAt = now
    Runtime.Combat.M1StreakCount = (Runtime.Combat.M1StreakCount or 0) + 1
    fireInput("M1", true, getM1Payload())
    task.delay(0.025, function()
        if Running and not (Config.AutoParry and shouldPauseAttackForParry()) then
            local cam = Workspace.CurrentCamera
            local lv = (cam and cam.CFrame.LookVector) or (tRoot and tRoot.Parent and hrp and hrp.Parent and (tRoot.Position - hrp.Position).Unit) or Vector3.new(0, 0, -1)
            fireInput("M1", false, lv)
        end
    end)
end

function ParryState.processEntry(k, entry, now, hrp)
    local attacker = entry.attacker
    local valid = true
    if not attacker or not attacker.Parent then
        if not entry.isProjectile then valid = false end
    elseif not entry.isProjectile then
        if isDeadModel(attacker)
            or attacker:GetAttribute("Stun") == true
            or attacker:GetAttribute("TrueStun") == true
            or attacker:GetAttribute("KnockedDown") == true
            or attacker:GetAttribute("Carried") == true
            or Runtime.isBlocking(attacker)
        then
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
        local preHorizon = 0.032 + math.clamp(ParryState.AvgDt or 0.0167, 0.012, 0.035)
        if now >= entry.fireAt - preHorizon then
            if (entry.isProjectile or isThreatToMe(attacker, hrp, entry.explicitVictim)) and ParryState.tryPreFeint(now, entry.fireAt) then
                entry.preFeinted = true
            end
        end
    end

    if now >= entry.fireAt then
        if now > (entry.hitAt + 0.09) then
            PendingParry[k] = nil
            return
        end
        if (now - LastParryAt) < 0.055 then
            if ParryState.Blocking then
                ParryState.BlockToken = ParryState.BlockToken + 1
                local holdTok = ParryState.BlockToken
                local ext = math.clamp(math.max(ParryState.getHoldSec(), (entry.hitAt - now) + 0.05), 0.115, 0.18)
                ParryState.HoldM1Until = math.max(ParryState.HoldM1Until, now + ext)
                task.delay(ext, function()
                    releaseParryBlock(holdTok)
                end)
                PendingParry[k] = nil
            else
                entry.fireAt = LastParryAt + 0.055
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
        if not mRoot or (mRoot.Position - hrp.Position).Magnitude > 26 then return end

        local rem, tr, rawHit, isMulti = resolveActiveTrackTiming(model, nil)
        if not tr or not rem or rem > 0.42 then return end

        local prevHandled = ParryState.HandledTracks[tr]
        local trackCooldown = isMulti and 0.45 or math.max((tr.Length and tr.Length > 0.1) and (tr.Length + 0.15) or 0.95, 0.95)
        if prevHandled and (now - prevHandled) < trackCooldown and tr.TimePosition >= 0.08 then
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

    local entities = getEntitiesFolder()
    if entities then
        for _, m in ipairs(entities:GetChildren()) do
            if not EnemyAnimConns[m] and m ~= myChar and not isDeadModel(m) and not isCivilian(m) and not isOwnOrOwnSummon(myChar, m) then
                local r = getEntityRoot(m)
                if r and (r.Position - hrp.Position).Magnitude <= 36 then
                    attachEntityAnimator(m)
                end
            end
        end
    end
    syncRaidArenaActors()
    for m in pairs(Runtime.Raid.Actors) do
        if not EnemyAnimConns[m] and m ~= myChar and not isDeadModel(m) and not isCivilian(m) and not isOwnOrOwnSummon(myChar, m) then
            local r = getEntityRoot(m)
            if r and (r.Position - hrp.Position).Magnitude <= 36 then
                attachEntityAnimator(m)
            end
        end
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
    local stepNow = os.clock()
    if frameDt ~= nil and (stepNow - (ParryState.LastStepAt or 0)) < 0.004 then
        return
    end
    ParryState.LastStepAt = stepNow
    pcall(function()
        local myChar, hrp = getMyChar()
        if not myChar or not hrp then return end

        local now = os.clock()
        if type(frameDt) == "number" and frameDt > 0 and frameDt < 0.5 then
            local clampedDt = math.clamp(frameDt, 0.008, 0.12)
            ParryState.LastDt = clampedDt
            ParryState.AvgDt = ParryState.AvgDt * 0.78 + clampedDt * 0.22
        end

        local maxHold = math.clamp(ParryState.getHoldSec() + 0.03, 0.145, 0.21)
        if ParryState.Blocking and ((not Config.AutoParry) or (now - ParryState.BlockStartedAt >= maxHold)) then
            ParryState.BlockToken = ParryState.BlockToken + 1
            ParryState.Blocking = false
            fireInput("Block", false, {})
        end

        if Config.AutoParry then
            if now < (Runtime.Clash.BusyUntil or 0) or LocalPlayer:GetAttribute("InVeilChant") == true then
                if ParryState.Blocking then
                    ParryState.BlockToken = ParryState.BlockToken + 1
                    ParryState.Blocking = false
                    fireInput("Block", false, {})
                end
                return
            end
            ParryState.scanActiveTracks(now, hrp, myChar)
            for k, entry in pairs(PendingParry) do
                ParryState.processEntry(k, entry, now, hrp)
            end
        end
    end)
end

function Runtime.stickBehindActiveTarget()
    if not Running or Runtime.Combat.Evading then return end
    if not (Config.AutoRaid or Config.AutoBoss or Config.AutoFarmHostiles or Config.AutoJob or Config.AutoQuest or Config.AutoGradeSorcerer or Config.AutoGradeKiller or Config.AutoTenShadow) then
        return
    end
    local now = os.clock()
    if Config.AutoTenShadow and now < (Runtime.TenShadow.EvadeUntil or 0) then
        return
    end
    if now < (Runtime.Clash.BusyUntil or 0) or LocalPlayer:GetAttribute("InVeilChant") == true then
        return
    end
    if LocalPlayer:GetAttribute("InMenu") == true or LocalPlayer:GetAttribute("InCutscene") == true then
        return
    end
    local activeTgt = Runtime.Combat.ActiveTarget
    if not activeTgt or now > (Runtime.Combat.ActiveUntil or 0) or not activeTgt.Parent or isDeadModel(activeTgt) then
        return
    end
    local char, hrp = getMyChar()
    if not char or not hrp or char:GetAttribute("KnockedDown") or char:GetAttribute("Carried") then
        return
    end
    local aRoot = getEntityRoot(activeTgt)
    if aRoot and not isRangedWeapon() then
        moveToCFrame(hrp, getCombatCFrame(aRoot, Config.FarmOffsetMode, Config.FarmDistance, activeTgt))
    end
end

trackConn(RunService.PreRender:Connect(function()
    Runtime.stickBehindActiveTarget()
end))

trackConn(RunService.PreSimulation:Connect(function(dt)
    if not Running then return end
    Runtime.stickBehindActiveTarget()
    if Config.AutoParry then
        ParryState.step(dt)
    end
end))

function Runtime.updateLowHpEvade(char, hrp, hum)
    if not Running then
        Runtime.Combat.Evading = false
        Runtime.Combat.EvadeBasePos = nil
        Runtime.Combat.ReturnCF = nil
        return false
    end
    if not char or not hrp or not hum or hum.Health <= 0 or hum.MaxHealth <= 0 or char:GetAttribute("Dead") == true then
        Runtime.Combat.Evading = false
        Runtime.Combat.EvadeBasePos = nil
        Runtime.Combat.ReturnCF = nil
        return false
    end
    if not Config.LowHpEvade then
        if Runtime.Combat.Evading then
            local ret = Runtime.Combat.ReturnCF
            Runtime.Combat.Evading = false
            Runtime.Combat.EvadeBasePos = nil
            Runtime.Combat.ReturnCF = nil
            if ret and typeof(ret) == "CFrame" then
                moveToCFrame(hrp, ret)
            end
        end
        return false
    end
    if LocalPlayer:GetAttribute("InMenu") == true or LocalPlayer:GetAttribute("InCutscene") == true or LocalPlayer:GetAttribute("InVeilChant") == true or os.clock() < (Runtime.Clash.BusyUntil or 0) then
        return Runtime.Combat.Evading == true
    end
    if char:GetAttribute("KnockedDown") or char:GetAttribute("Carried") then
        return Runtime.Combat.Evading == true
    end
    if Config.AutoRaid and Runtime.isRaidFinished and Runtime.isRaidFinished() then
        if Runtime.Combat.Evading then
            local ret = Runtime.Combat.ReturnCF
            Runtime.Combat.Evading = false
            Runtime.Combat.EvadeBasePos = nil
            Runtime.Combat.ReturnCF = nil
            if ret and typeof(ret) == "CFrame" then
                moveToCFrame(hrp, ret)
            end
        end
        return false
    end

    local hpPct = (hum.Health / math.max(hum.MaxHealth, 1)) * 100
    local lowPct = math.clamp(tonumber(Config.LowHpThreshold) or 35, 5, 95)
    local resumePct = math.clamp(math.max(tonumber(Config.RecoverHpThreshold) or 85, lowPct + 5), 10, 100)
    local height = math.clamp(tonumber(Config.LowHpHeight) or 120, 40, 300)

    local inRitual = LocalPlayer:GetAttribute("ShadowRitual") ~= nil or LocalPlayer:GetAttribute("CaughtRitual") ~= nil
    if inRitual and Config.AutoTenShadow then
        height = math.min(height, 21)
    end

    if Runtime.Combat.Evading then
        if hpPct >= (resumePct - 0.1) then
            local ret = Runtime.Combat.ReturnCF
            Runtime.Combat.Evading = false
            Runtime.Combat.EvadeBasePos = nil
            Runtime.Combat.ReturnCF = nil
            local tgt = Runtime.Combat.ActiveTarget
            local autoCombat = Config.AutoRaid or Config.AutoBoss or Config.AutoFarmHostiles or Config.AutoJob or Config.AutoQuest or Config.AutoGradeSorcerer or Config.AutoGradeKiller or Config.AutoTenShadow
            if autoCombat and tgt and tgt.Parent and not isDeadModel(tgt) then
                local tRoot = getEntityRoot(tgt)
                if tRoot then
                    moveToCFrame(hrp, getCombatCFrame(tRoot, Config.FarmOffsetMode, Config.FarmDistance, tgt))
                    return false
                end
            end
            if ret and typeof(ret) == "CFrame" then
                moveToCFrame(hrp, ret)
            end
            return false
        end
        local base = Runtime.Combat.EvadeBasePos or hrp.Position
        Runtime.Combat.EvadeBasePos = base
        local skyCF = inRitual and CFrame.new(base.X + 34, base.Y + height, base.Z) or CFrame.new(base.X, base.Y + height, base.Z)
        moveToCFrame(hrp, skyCF)
        return true
    end

    if hpPct <= lowPct then
        Runtime.Combat.Evading = true
        Runtime.Combat.ReturnCF = hrp.CFrame
        Runtime.Combat.EvadeBasePos = hrp.Position
        releaseChargeIfActive()
        local cam = Workspace.CurrentCamera
        fireInput("M1", false, cam and cam.CFrame.LookVector or Vector3.new(0, 0, -1))
        if ParryState.Blocking then
            ParryState.BlockToken = ParryState.BlockToken + 1
            ParryState.Blocking = false
            fireInput("Block", false, {})
        end
        local skyCF = inRitual and CFrame.new(hrp.Position.X + 34, hrp.Position.Y + height, hrp.Position.Z) or CFrame.new(hrp.Position.X, hrp.Position.Y + height, hrp.Position.Z)
        moveToCFrame(hrp, skyCF)
        return true
    end
    return false
end

trackConn(RunService.Heartbeat:Connect(function(dt)
    if not Running then return end
    local char, hrp, hum = getMyChar()
    if not char then return end

    local evadingNow = Runtime.updateLowHpEvade(char, hrp, hum)
    if (os.clock() - (ParryState.LastStepAt or 0)) >= 0.024 or not Config.AutoParry then
        ParryState.step(dt)
    end

    if not evadingNow then
        Runtime.stickBehindActiveTarget()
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

function Runtime.isClashActive()
    return Config.AutoParry or Config.AutoFarmHostiles or Config.AutoBoss or Config.AutoRaid or Config.AutoJob or Config.AutoQuest or Config.AutoGradeSorcerer or Config.AutoGradeKiller or Config.AutoTenShadow
end

do
    local clashState = _env.ZeroSnowClashState
    if type(clashState) ~= "table" then
        clashState = { Active = true, Pending = {}, Sent = {}, Remotes = {} }
        _env.ZeroSnowClashState = clashState
    else
        clashState.Active = true
        table.clear(clashState.Pending)
        table.clear(clashState.Sent)
        if type(clashState.Remotes) ~= "table" then
            clashState.Remotes = {}
        end
    end

    if not _env.ZeroSnowClashHooked and type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
        local okHook = pcall(function()
            local oldNamecall
            oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
                local st = _env.ZeroSnowClashState
                if st and st.Active and st.Remotes and st.Remotes[self] then
                    local okMethod, method = pcall(getnamecallmethod)
                    if okMethod and method == "FireServer" then
                        local okCaller, isOwn = pcall(checkcaller)
                        if not (okCaller and isOwn) then
                            local a1, a2 = ...
                            if type(a1) == "string" then
                                if a2 == false and st.Pending[a1] then
                                    return nil
                                elseif a2 == true then
                                    st.Sent[a1] = os.clock()
                                end
                            end
                        end
                    end
                end
                return oldNamecall(self, ...)
            end)
        end)
        if okHook then
            _env.ZeroSnowClashHooked = true
        end
    end

    local hookedRemotes = {}
    local vimService = safeService("VirtualInputManager")

    local function extractClashKeys(keys)
        local list = {}
        if type(keys) == "table" then
            for _, k in ipairs(keys) do
                local s = string.upper(tostring(k or ""))
                if s ~= "" then
                    table.insert(list, s)
                end
            end
        elseif type(keys) == "string" then
            for ch in string.gmatch(keys, "%S") do
                table.insert(list, string.upper(ch))
            end
        end
        return list
    end

    local function refreshClashBusyUntil()
        if next(Runtime.Clash.Pendings) == nil then
            Runtime.Clash.BusyUntil = 0
        end
    end

    local function triggerChantStep(slotIdx, keyName)
        local touched = false
        local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local gui = pg and pg:FindFirstChild("CursedChant")
        if gui and type(getconnections) == "function" then
            local chantV2 = gui:FindFirstChild("ChantV2")
            local holderV2 = chantV2 and chantV2:FindFirstChild("Chant")
            if holderV2 then
                local track = holderV2:FindFirstChild("TimeTrack")
                if track and not track.Visible then
                    return
                end
                local slotV2 = holderV2:FindFirstChild("Key" .. tostring(slotIdx) .. "Slot")
                if slotV2 and track and track.Visible and math.abs(track.Position.X.Offset - slotV2.Position.X.Offset) > 24 then
                    return
                end
                local tapBtn = slotV2 and slotV2:FindFirstChild("Tap")
                if tapBtn and slotIdx <= 3 then
                    local okConns, conns = pcall(getconnections, tapBtn.InputBegan)
                    if okConns and type(conns) == "table" and #conns > 0 then
                        for _, conn in ipairs(conns) do
                            local fn = conn and conn.Function
                            if type(fn) == "function" then
                                local okCall = pcall(fn, {
                                    UserInputType = Enum.UserInputType.Touch,
                                    UserInputState = Enum.UserInputState.Begin,
                                })
                                if okCall then
                                    touched = true
                                end
                            end
                        end
                    end
                end
            else
                local holderOld = gui:FindFirstChild("Chant")
                local tapBtn = holderOld and holderOld:FindFirstChild("Tap" .. tostring(slotIdx))
                if tapBtn and slotIdx <= 3 then
                    local okConns, conns = pcall(getconnections, tapBtn.InputBegan)
                    if okConns and type(conns) == "table" and #conns > 0 then
                        for _, conn in ipairs(conns) do
                            local fn = conn and conn.Function
                            if type(fn) == "function" then
                                local okCall = pcall(fn, {
                                    UserInputType = Enum.UserInputType.Touch,
                                    UserInputState = Enum.UserInputState.Begin,
                                })
                                if okCall then
                                    touched = true
                                end
                            end
                        end
                    end
                end
            end
        end
        if not touched and vimService and keyName and keyName ~= "" then
            local kc = Enum.KeyCode[keyName]
            if kc then
                pcall(function()
                    vimService:SendKeyEvent(true, kc, false, game)
                end)
                task.delay(0.024, function()
                    pcall(function()
                        vimService:SendKeyEvent(false, kc, false, game)
                    end)
                end)
            end
        end
    end

    local function bindChantRemote(remote, isClash)
        if not remote or not remote:IsA("RemoteEvent") or hookedRemotes[remote] then
            return
        end
        hookedRemotes[remote] = true
        clashState.Remotes[remote] = true
        trackConn(remote.OnClientEvent:Connect(function(token, keys, window)
            if not Running or not Runtime.isClashActive() or type(token) ~= "string" then
                return
            end
            if keys == nil then
                clashState.Pending[token] = nil
                Runtime.Clash.Pendings[token] = nil
                refreshClashBusyUntil()
                return
            end

            local keyList = extractClashKeys(keys)
            local keyCount = #keyList
            if keyCount == 0 then
                return
            end

            local w = tonumber(window) or (isClash and 0.8 or 0.9)
            local perKey = math.clamp(math.max(0.15, w * 0.21), 0.145, math.min(0.22, math.max(0.16, w * 0.42)))
            local totalKeyTime = keyCount * perKey

            Runtime.Clash.Seq = (Runtime.Clash.Seq or 0) + 1
            local seq = Runtime.Clash.Seq
            clashState.Pending[token] = seq
            clashState.Sent[token] = nil
            Runtime.Clash.Pendings[token] = seq
            Runtime.Clash.BusyUntil = math.max(Runtime.Clash.BusyUntil or 0, os.clock() + totalKeyTime + 0.18)

            releaseChargeIfActive()
            if ParryState.Blocking then
                ParryState.BlockToken = ParryState.BlockToken + 1
                ParryState.Blocking = false
                fireInput("Block", false, {})
            end

            for idx, keyName in ipairs(keyList) do
                task.delay(idx * perKey, function()
                    if not Running or not Runtime.isClashActive() or clashState.Pending[token] ~= seq or clashState.Sent[token] then
                        return
                    end
                    triggerChantStep(idx, keyName)
                end)
            end

            local code = table.concat(keyList)
            task.delay(totalKeyTime + 0.035, function()
                if Running and Runtime.isClashActive() and clashState.Pending[token] == seq and not clashState.Sent[token] then
                    clashState.Sent[token] = os.clock()
                    pcall(function()
                        if isClash then
                            remote:FireServer(token, true, code)
                        else
                            remote:FireServer(token, true)
                        end
                    end)
                end
                task.delay(0.15, function()
                    if clashState.Pending[token] == seq then
                        clashState.Pending[token] = nil
                    end
                    if Runtime.Clash.Pendings[token] == seq then
                        Runtime.Clash.Pendings[token] = nil
                        refreshClashBusyUntil()
                    end
                end)
            end)
        end))
    end

    bindChantRemote(Runtime.Remotes.VeilChant, false)
    bindChantRemote(Runtime.Remotes.ClashChant, true)
    if RemotesFolder then
        trackConn(RemotesFolder.ChildAdded:Connect(function(child)
            if not Running then return end
            if child.Name == "VeilChant" and child:IsA("RemoteEvent") then
                Runtime.Remotes.VeilChant = child
                bindChantRemote(child, false)
            elseif child.Name == "ClashChant" and child:IsA("RemoteEvent") then
                Runtime.Remotes.ClashChant = child
                bindChantRemote(child, true)
            end
        end))
    end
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
    if now - Runtime.Stats.LastSpendAt < 0.18 then return end
    local pts = tonumber(LocalPlayer:GetAttribute("InvestmentPoints")) or 0
    if pts <= 0 then return end

    local baseCap = tonumber(LocalPlayer:GetAttribute("StatCap")) or (Runtime.Modules.Config and Runtime.Modules.Config.CapPerGrade) or 50
    local selected = Config.SelectedStats
    if type(selected) ~= "table" or #selected == 0 then
        selected = { "Strength" }
    end
    local char = LocalPlayer.Character

    local function readStatVal(name)
        local v = tonumber(LocalPlayer:GetAttribute(name))
        if v == nil and char then
            v = tonumber(char:GetAttribute(name))
        end
        return v or 0
    end

    local chosen = nil
    local lowest = math.huge
    for _, sName in ipairs(selected) do
        local sCap = tonumber(LocalPlayer:GetAttribute(tostring(sName) .. "Cap")) or baseCap
        local val = readStatVal(sName)
        if val < sCap and val < lowest then
            lowest = val
            chosen = sName
        end
    end

    if chosen then
        Runtime.Stats.LastSpendAt = now
        task.spawn(function()
            pcall(function()
                Runtime.Remotes.InvestStat:InvokeServer(chosen, 1)
            end)
        end)
    end
end

function Runtime.normalizeLootName(raw)
    local s = tostring(raw or ""):gsub("[%[%]]", ""):gsub("^%s+", ""):gsub("%s+$", "")
    if s == "" then return "" end
    local low = string.lower(s)
    if string.find(low, "wild_mushroom", 1, true) or string.find(low, "mushroom", 1, true) then
        return "Wild Mushroom"
    elseif string.find(low, "herb", 1, true) or string.find(low, "weed", 1, true) then
        return "Herbs"
    elseif string.find(low, "iron_ore", 1, true) or string.find(low, "iron ore", 1, true) or string.find(low, "orepile", 1, true) or string.find(low, "%f[%a]ore%f[%A]") then
        return "Iron Ore"
    elseif string.find(low, "boulder", 1, true) or string.find(low, "%f[%a]stone%f[%A]") then
        return "Stone"
    elseif string.find(low, "bamboo", 1, true) then
        return "Bamboo"
    elseif string.find(low, "%f[%a]wood%f[%A]") or string.find(low, "%f[%a]log%f[%A]") or string.find(low, "%f[%a]tree%f[%A]") then
        return "Wood"
    elseif string.find(low, "ice_shard", 1, true) or string.find(low, "ice shard", 1, true) or string.find(low, "lakeice", 1, true) or string.find(low, "river ice", 1, true) or string.find(low, "%f[%a]ice%f[%A]") then
        return "Ice Shard"
    elseif string.find(low, "lootbag", 1, true) or string.find(low, "loot bag", 1, true) then
        return "Loot Bag"
    elseif string.find(low, "belongings", 1, true) then
        return "Belongings"
    elseif string.find(low, "cursedorb", 1, true) or string.find(low, "cursed orb", 1, true) or string.find(low, "absorb", 1, true) then
        return "Cursed Orb"
    elseif string.find(low, "dropped yen", 1, true) or string.find(low, "%f[%a]yen%f[%A]") then
        return "Dropped Yen"
    elseif string.find(low, "severedhead", 1, true) or string.find(low, "severed head", 1, true) or string.find(low, "%f[%a]head%f[%A]") then
        return "Severed Head"
    end
    return Runtime.toTitleCase(s)
end

function Runtime.scanPlaceLootables()
    local missionOwner = LocalPlayer:GetAttribute("MissionWith")
    if type(missionOwner) ~= "number" then
        missionOwner = LocalPlayer.UserId
    end

    local found = {}
    local seenObj = {}
    local seenNames = {}

    local function pushEntry(label, obj, pr, root, pos)
        if not root or (obj and seenObj[obj]) then return end
        local clean = Runtime.normalizeLootName(label)
        if clean == "" then return end
        if obj then seenObj[obj] = true end
        if pr then seenObj[pr] = true end
        seenNames[clean] = true
        table.insert(found, {
            Label = clean,
            Object = obj,
            Prompt = pr,
            Root = root,
            Pos = pos or root.Position,
        })
    end

    local function isPromptOwnedOrFree(pr, ownerAttrName)
        if not pr then return true end
        local ov = pr:GetAttribute(ownerAttrName or "Owner")
        if ov == nil then return true end
        return ov == LocalPlayer.UserId or ov == missionOwner
    end

    for _, bag in ipairs(CollectionService:GetTagged("LootBag")) do
        local owner = bag:GetAttribute("For")
        if bag:IsDescendantOf(Workspace)
            and (owner == nil or owner == missionOwner or owner == LocalPlayer.UserId)
            and not bag:GetAttribute("Looted")
        then
            local pr = bag:FindFirstChildWhichIsA("ProximityPrompt", true)
            local root = getEntityRoot(bag)
            if root and (not pr or pr.Enabled) then
                pushEntry("Loot Bag", bag, pr, root)
            end
        end
    end

    for _, drop in ipairs(CollectionService:GetTagged("Dropped")) do
        if drop:IsDescendantOf(Workspace) and not drop:GetAttribute("Taken") and not drop:GetAttribute("Gone") then
            local pr = drop:FindFirstChildWhichIsA("ProximityPrompt", true)
            local root = getEntityRoot(drop)
            if root and (not pr or pr.Enabled) then
                local dropKind = drop:GetAttribute("Dropped")
                local belongs = drop:GetAttribute("Belongings")
                if type(belongs) == "string" and belongs ~= "" then
                    pushEntry("Belongings", drop, pr, root)
                elseif dropKind == "Yen" then
                    pushEntry("Dropped Yen", drop, pr, root)
                elseif dropKind == "Head" then
                    pushEntry("Severed Head", drop, pr, root)
                else
                    local nm = drop:GetAttribute("ItemName") or drop:GetAttribute("SenseName") or ""
                    if nm == "" and pr then
                        nm = (pr.ObjectText ~= "" and pr.ObjectText) or pr.ActionText or ""
                    end
                    if nm ~= "" then
                        pushEntry(nm, drop, pr, root)
                    end
                end
            end
        end
    end

    local severedFolder = Workspace:FindFirstChild("SeveredHeads")
    if severedFolder then
        for _, sh in ipairs(severedFolder:GetChildren()) do
            if not seenObj[sh] and not sh:GetAttribute("Taken") then
                local owner = sh:GetAttribute("Owner")
                if owner == nil or owner == LocalPlayer.UserId then
                    local pr = sh:FindFirstChildWhichIsA("ProximityPrompt", true)
                    local root = getEntityRoot(sh)
                    if root and (not pr or (pr.Enabled and isPromptOwnedOrFree(pr, "Owner"))) then
                        pushEntry("Severed Head", sh, pr, root)
                    end
                end
            end
        end
    end

    for _, shCopy in ipairs(CollectionService:GetTagged("SeveredHeadCopy")) do
        if shCopy:IsDescendantOf(Workspace) and not seenObj[shCopy] and not shCopy:GetAttribute("Taken") then
            local pr = shCopy:FindFirstChildWhichIsA("ProximityPrompt", true)
            local root = getEntityRoot(shCopy)
            if root and pr and pr.Enabled and isPromptOwnedOrFree(pr, "Owner") then
                pushEntry("Severed Head", shCopy, pr, root)
            end
        end
    end

    for _, orb in ipairs(CollectionService:GetTagged("CursedOrb")) do
        local owner = orb:GetAttribute("OrbFor")
        if orb:IsDescendantOf(Workspace) and (owner == nil or owner == LocalPlayer.UserId) then
            local pr = orb:FindFirstChildWhichIsA("ProximityPrompt", true)
            local root = orb:IsA("BasePart") and orb or getEntityRoot(orb)
            if root and (not pr or pr.Enabled) then
                pushEntry("Cursed Orb", orb, pr, root)
            end
        end
    end

    for _, obj in ipairs(CollectionService:GetTagged("CursedObject")) do
        if obj:IsDescendantOf(Workspace) and obj:GetAttribute("CursedKind") ~= "vault" then
            local pr = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
            local root = getEntityRoot(obj)
            if root and pr and pr.Enabled then
                local nm = obj:GetAttribute("ItemName") or obj:GetAttribute("SenseName") or obj.Name
                pushEntry(nm, obj, pr, root)
            end
        end
    end

    for _, tp in ipairs(CollectionService:GetTagged("TreePrompt")) do
        if tp:IsA("ProximityPrompt") and tp.Enabled and tp:IsDescendantOf(Workspace) and not seenObj[tp] then
            local modelAncestor = tp:FindFirstAncestorWhichIsA("Model")
            if not (modelAncestor and modelAncestor:GetAttribute("TreeFelled")) then
                local anchor = tp.Parent
                local root = anchor and (anchor:IsA("Attachment") and (anchor:FindFirstAncestorWhichIsA("BasePart") or anchor.Parent) or (anchor:IsA("BasePart") and anchor or getEntityRoot(anchor)))
                local pos = anchor and (anchor:IsA("Attachment") and anchor.WorldPosition or (root and root.Position))
                if root and pos then
                    local nm = (modelAncestor and string.find(string.lower(modelAncestor.Name), "bamboo", 1, true)) and "Bamboo" or "Wood"
                    pushEntry(nm, modelAncestor or root, tp, root, pos)
                end
            end
        end
    end

    for _, pr in ipairs(Workspace:GetDescendants()) do
        if pr:IsA("ProximityPrompt") and pr.Enabled and not seenObj[pr] then
            local pName = pr.Name
            local pParentName = pr.Parent and pr.Parent.Name or ""
            local actLow = string.lower(pr.ActionText or "")
            local objLow = string.lower(pr.ObjectText or "")
            local isUiOrNpc = pr:GetAttribute("BankPrompt") == true
                or pr:GetAttribute("PlaceTalk") == true
                or pr:GetAttribute("BountyPrompt") == true
                or pr:GetAttribute("ShrinePrompt") == true
                or pr:GetAttribute("FoodPrompt") == true
                or pr:GetAttribute("FoodSeatPrompt") == true
                or pr:GetAttribute("WeaponShopPrompt") == true
                or pr:GetAttribute("TailorPrompt") == true
                or pr:GetAttribute("StoryPrompt") == true
                or pr:GetAttribute("Kaisen") ~= nil
                or pr:GetAttribute("KaisenPrompt") == true
                or pr:GetAttribute("KaisenLoot") ~= nil
                or pr:GetAttribute("LibraryPrompt") == true
                or pr:GetAttribute("BathPrompt") ~= nil
                or pr:GetAttribute("MissionPrompt") == true
                or pr:GetAttribute("VengefulPrompt") == true
                or pr.Name == "CurseFeastAbsorb"
                or string.find(pName, "Kaisen", 1, true) ~= nil
                or string.find(pParentName, "Kaisen", 1, true) ~= nil
                or string.find(pName, "Bank", 1, true) ~= nil
                or string.find(pName, "Shrine", 1, true) ~= nil
                or string.find(pName, "Bounty", 1, true) ~= nil
                or string.find(pName, "Talk", 1, true) ~= nil
                or string.find(pName, "Seat", 1, true) ~= nil
                or string.find(pName, "Shop", 1, true) ~= nil
                or string.find(pName, "Tailor", 1, true) ~= nil
                or string.find(pName, "StationShed", 1, true) ~= nil
                or string.find(pName, "Bath", 1, true) ~= nil
                or string.find(actLow, "talk", 1, true) ~= nil
                or string.find(actLow, "greet", 1, true) ~= nil
                or string.find(actLow, "kneel", 1, true) ~= nil
                or string.find(actLow, "sit", 1, true) ~= nil
                or string.find(actLow, "soak", 1, true) ~= nil
                or string.find(actLow, "shop", 1, true) ~= nil
                or string.find(actLow, "bank", 1, true) ~= nil
                or string.find(actLow, "bount", 1, true) ~= nil
                or string.find(actLow, "go back", 1, true) ~= nil
                or string.find(actLow, "enter", 1, true) ~= nil
                or string.find(actLow, "leave", 1, true) ~= nil
                or string.find(actLow, "grip", 1, true) ~= nil
                or string.find(actLow, "carry", 1, true) ~= nil
                or string.find(actLow, "challenge", 1, true) ~= nil
                or (actLow == "open" and objLow == "storage")
            if not isUiOrNpc then
                local isGatherOrLoot = (pName == "Gather"
                    or pParentName == "GatherPoint"
                    or pr:GetAttribute("LootPrompt") == true
                    or pr:GetAttribute("TreePrompt") == true
                    or pr:GetAttribute("MinePrompt") == true
                    or pr:GetAttribute("OrePrompt") == true
                    or pr:GetAttribute("IcePrompt") == true
                    or pr:GetAttribute("StonePrompt") == true
                    or pr:GetAttribute("BambooPrompt") == true
                    or pr:GetAttribute("CursedOrbPrompt") == true
                    or pr:GetAttribute("SeveredHead") ~= nil
                    or pr:GetAttribute("Belongings") ~= nil)
                local isPickupVerb = string.find(actLow, "pick", 1, true) ~= nil
                    or string.find(actLow, "mine", 1, true) ~= nil
                    or string.find(actLow, "gather", 1, true) ~= nil
                    or string.find(actLow, "cut", 1, true) ~= nil
                    or string.find(actLow, "chop", 1, true) ~= nil
                    or string.find(actLow, "break", 1, true) ~= nil
                    or string.find(actLow, "chip", 1, true) ~= nil
                    or string.find(actLow, "collect", 1, true) ~= nil
                    or string.find(actLow, "harvest", 1, true) ~= nil
                if isGatherOrLoot or isPickupVerb then
                    local modelAncestor = pr:FindFirstAncestorWhichIsA("Model")
                    if not (modelAncestor and (modelAncestor:GetAttribute("TreeFelled") or modelAncestor:GetAttribute("Curse") == true or modelAncestor:GetAttribute("CursedKind") == "vault")) then
                        local orbOwner = pr:GetAttribute("OrbFor")
                        local headOwner = pr:GetAttribute("SeveredHead") ~= nil and pr:GetAttribute("Owner") or nil
                        if (orbOwner == nil or orbOwner == LocalPlayer.UserId) and (headOwner == nil or headOwner == LocalPlayer.UserId) then
                            local anchor = pr.Parent
                            local root = nil
                            local pos = nil
                            if anchor and anchor:IsA("Attachment") then
                                pos = anchor.WorldPosition
                                root = anchor:FindFirstAncestorWhichIsA("BasePart") or anchor.Parent
                            elseif anchor and anchor:IsA("BasePart") then
                                root = anchor
                                pos = anchor.Position
                            else
                                root = getEntityRoot(anchor)
                                pos = root and root.Position
                            end
                            if root and pos then
                                local lbl = ""
                                if pr:GetAttribute("CursedOrbPrompt") == true then
                                    lbl = "Cursed Orb"
                                elseif pr:GetAttribute("SeveredHead") ~= nil then
                                    lbl = "Severed Head"
                                elseif pr:GetAttribute("Belongings") ~= nil then
                                    lbl = "Belongings"
                                elseif pr:GetAttribute("TreePrompt") == true then
                                    lbl = (modelAncestor and string.find(string.lower(modelAncestor.Name), "bamboo", 1, true)) and "Bamboo" or "Wood"
                                else
                                    lbl = (pr.ObjectText ~= "" and pr.ObjectText)
                                        or (pr.ActionText ~= "" and pr.ActionText)
                                        or (modelAncestor and modelAncestor.Name ~= "Map" and modelAncestor.Name)
                                        or pParentName
                                end
                                pushEntry(lbl, modelAncestor or root, pr, root, pos)
                            end
                        end
                    end
                end
            end
        end
    end

    for _, folderName in ipairs({ "Dropped", "CursedOrbs", "SeveredHeads" }) do
        local f = Workspace:FindFirstChild(folderName)
        if f then
            for _, item in ipairs(f:GetChildren()) do
                if not seenObj[item] and not item:GetAttribute("Taken") and not item:GetAttribute("Gone") and not item:GetAttribute("Looted") then
                    local owner = item:GetAttribute("Owner") or item:GetAttribute("OrbFor") or item:GetAttribute("For")
                    if owner == nil or owner == LocalPlayer.UserId or owner == missionOwner then
                        local pr = item:FindFirstChildWhichIsA("ProximityPrompt", true)
                        local root = item:IsA("BasePart") and item or getEntityRoot(item)
                        if root and (not pr or pr.Enabled) then
                            local lbl = ""
                            if item:GetAttribute("Belongings") then
                                lbl = "Belongings"
                            elseif item:GetAttribute("Dropped") == "Yen" then
                                lbl = "Dropped Yen"
                            elseif item:GetAttribute("Dropped") == "Head" or folderName == "SeveredHeads" then
                                lbl = "Severed Head"
                            elseif folderName == "CursedOrbs" then
                                lbl = "Cursed Orb"
                            elseif pr then
                                lbl = item:GetAttribute("ItemName") or (pr.ObjectText ~= "" and pr.ObjectText) or pr.ActionText or item.Name
                            end
                            if lbl ~= "" then
                                pushEntry(lbl, item, pr, root)
                            end
                        end
                    end
                end
            end
        end
    end

    local namesList = {}
    for k in pairs(seenNames) do
        table.insert(namesList, k)
    end
    table.sort(namesList)

    Runtime.Loot.Items = found
    return found, namesList
end

function Runtime.buildLootCatalog()
    local set = {}
    local function addOpt(raw)
        local nm = Runtime.normalizeLootName(raw)
        if nm ~= "" then set[nm] = true end
    end

    for _, baseName in ipairs({
        "Bamboo",
        "Belongings",
        "Cursed Orb",
        "Dropped Yen",
        "Herbs",
        "Ice Shard",
        "Iron Ore",
        "Loot Bag",
        "Severed Head",
        "Stone",
        "Wild Mushroom",
        "Wood",
    }) do
        addOpt(baseName)
    end

    local _, liveNames = Runtime.scanPlaceLootables()
    for _, nm in ipairs(liveNames) do
        addOpt(nm)
    end

    local opts = {}
    for nm in pairs(set) do
        table.insert(opts, nm)
    end
    table.sort(opts)
    Runtime.Loot.Options = opts
    return opts
end

if Runtime.Remotes.Belongings and Runtime.Remotes.Belongings:IsA("RemoteEvent") then
    trackConn(Runtime.Remotes.Belongings.OnClientEvent:Connect(function(kind, bagId)
        if kind == "open" and bagId ~= nil and Config.AutoCollectLoot and os.clock() <= (Runtime.Loot.AutoBelongUntil or 0) then
            Runtime.Loot.AutoBelongUntil = 0
            pcall(function()
                Runtime.Remotes.Belongings:FireServer("all", bagId)
            end)
        end
    end))
end

function Runtime.collectLoot(char, hrp)
    local now = os.clock()
    local found = Runtime.scanPlaceLootables()
    local targetLow = string.lower(tostring(Config.SelectedLootItem or ""))
    if targetLow == "" then return false end

    local best, bestDist = nil, math.huge
    for _, entry in ipairs(found) do
        local eLow = string.lower(entry.Label)
        if eLow == targetLow or string.find(eLow, targetLow, 1, true) then
            local d = (entry.Pos - hrp.Position).Magnitude
            if d < bestDist then
                bestDist = d
                best = entry
            end
        end
    end
    if not best then return false end

    Runtime.Combat.ActiveTarget = nil
    LastPromptAt = now
    if best.Label == "Belongings" then
        Runtime.Loot.AutoBelongUntil = now + 2.5
    end
    local pr = best.Prompt
    if pr and pr.Enabled then
        if bestDist > math.max(4, pr.MaxActivationDistance - 2) then
            moveToCFrame(hrp, CFrame.new(best.Pos + Vector3.new(0, 2.5, 0)))
        end
        if (best.Pos - hrp.Position).Magnitude <= (pr.MaxActivationDistance + 5) then
            safeFirePrompt(pr)
        end
        return true
    else
        moveToCFrame(hrp, CFrame.new(best.Pos + Vector3.new(0, 2.5, 0)))
        if type(firetouchinterest) == "function" and best.Root then
            local touch = best.Root:FindFirstChildOfClass("TouchTransmitter") or (best.Object and best.Object:FindFirstChildWhichIsA("TouchTransmitter", true))
            if touch and touch.Parent then
                pcall(firetouchinterest, hrp, touch.Parent, 0)
                pcall(firetouchinterest, hrp, touch.Parent, 1)
                return true
            end
        end
        if type(fireclickdetector) == "function" and best.Object then
            local cd = best.Object:FindFirstChildWhichIsA("ClickDetector", true)
            if cd then
                pcall(fireclickdetector, cd)
                return true
            end
        end
        if Runtime.Remotes.PickupEvent and best.Object then
            pcall(function() Runtime.Remotes.PickupEvent:FireServer(best.Object) end)
        end
        return true
    end
end

local function scanPromptsAndCollect()
    local char, hrp = getMyChar()
    if not char then return end
    local now = os.clock()
    if now - LastPromptAt < 0.25 then return end

    local inAutoCombat = Config.AutoFarmHostiles or Config.AutoBoss or Config.AutoRaid or Config.AutoJob or Config.AutoQuest or Config.AutoGradeSorcerer or Config.AutoGradeKiller or Config.AutoTenShadow
    if inAutoCombat then
        local entities = getEntitiesFolder()
        if entities then
            for _, model in ipairs(entities:GetChildren()) do
                if model ~= char and model:GetAttribute("KnockedDown") == true and not isDeadModel(model) and not isCivilian(model) then
                    local r = getEntityRoot(model)
                    if r and (r.Position - hrp.Position).Magnitude <= 8 then
                        LastPromptAt = now
                        releaseChargeIfActive()
                        fireInput("Execute", true, {})
                        task.delay(0.08, function()
                            fireInput("Execute", false, {})
                        end)
                        break
                    end
                end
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
        Runtime.collectLoot(char, hrp)
    end
end

trackThread(task.spawn(function()
    local lastMobScanAt = 0
    local lastBossCheckAt = 0
    while Running do
        local now = os.clock()
        local char = LocalPlayer.Character
        if char and char.Parent then
            if Config.AutoStats then
                pcall(Runtime.stepAutoStats)
            end
            if Config.AutoCollectLoot or Config.AutoFarmHostiles or Config.AutoBoss or Config.AutoRaid or Config.AutoJob or Config.AutoQuest or Config.AutoGradeSorcerer or Config.AutoGradeKiller or Config.AutoTenShadow then
                pcall(scanPromptsAndCollect)
            end
        end

        if now - lastBossCheckAt >= 1.0 then
            lastBossCheckAt = now
            pcall(function()
                local para = Runtime.UI.BossStatusPara
                if para and para.SetDesc then
                    local statuses = Runtime.getBossStatuses()
                    local lines = {}
                    for _, st in ipairs(statuses) do
                        table.insert(lines, Runtime.toTitleCase(st.def.Name) .. ": " .. st.detail)
                    end
                    local text = table.concat(lines, "\n")
                    if text ~= Runtime.Boss.StatusText then
                        Runtime.Boss.StatusText = text
                        para:SetDesc(text)
                    end
                end
            end)
        end

        if now - lastMobScanAt >= 2.5 then
            lastMobScanAt = now
            pcall(function()
                local seen = {}
                local dynamicNames = {}
                local ck = Runtime.Modules.CurseKinds
                if ck and type(ck.List) == "table" then
                    for k, v in pairs(ck.List) do
                        local nm = Runtime.toTitleCase((type(v) == "table" and (v.Name or v.Title)) or tostring(k))
                        if nm ~= "" and not seen[nm] then
                            seen[nm] = true
                            table.insert(dynamicNames, nm)
                        end
                    end
                end
                local entities = getEntitiesFolder()
                if entities then
                    for _, m in ipairs(entities:GetChildren()) do
                        if isHostileTarget(char, m, false, nil) then
                            local nm = Runtime.toTitleCase(getDisplayName(m))
                            if nm ~= "" and not seen[nm] then
                                seen[nm] = true
                                table.insert(dynamicNames, nm)
                            end
                        end
                    end
                end
                local opts = { "All Hostiles", "All Curses", "Curse Users & NPCs", "Bosses" }
                local baseSet = { ["All Hostiles"] = true, ["All Curses"] = true, ["Curse Users & NPCs"] = true, ["Bosses"] = true }
                if type(Config.SelectedFarmMob) == "string" and Config.SelectedFarmMob ~= "" and not baseSet[Config.SelectedFarmMob] and not seen[Config.SelectedFarmMob] then
                    seen[Config.SelectedFarmMob] = true
                    table.insert(dynamicNames, Config.SelectedFarmMob)
                end
                table.sort(dynamicNames)
                for _, nm in ipairs(dynamicNames) do
                    table.insert(opts, nm)
                end
                local sig = table.concat(opts, "|")
                if sig ~= Runtime.Farm.LastOptSig then
                    Runtime.Farm.LastOptSig = sig
                    Runtime.Farm.Options = opts
                    local dd = Runtime.UI.FarmMobDropdown
                    if dd then
                        if dd.Refresh then pcall(function() dd:Refresh(opts) end)
                        elseif dd.SetValues then pcall(function() dd:SetValues(opts) end) end
                        if Config.SelectedFarmMob ~= "" then
                            if dd.Select then pcall(function() dd:Select(Config.SelectedFarmMob) end)
                            elseif dd.Set then pcall(function() dd:Set(Config.SelectedFarmMob) end) end
                        end
                        task.defer(function() Runtime.patchRegisteredDropdown(dd) end)
                    end
                end
            end)
        end
        task.wait(0.18)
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

    if LocalPlayer:GetAttribute("InDialogue") == true then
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
        end
        if pr and (pos - hrp.Position).Magnitude <= (pr.MaxActivationDistance + 4) then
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

    if missionCall == "ringing" and (now - LastCallAnswerAt >= 1.0) then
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

    if (phoneState == nil or phoneState == "off") and missionCall == nil then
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
        local enemy, dist = getNearestHostile(math.huge, false, nil)
        if obj and obj.Enabled and pos and (pos - hrp.Position).Magnitude <= 14 and (not enemy or dist > 20) then
            safeFirePrompt(obj)
            return true
        end
        if enemy then
            local eRoot = getEntityRoot(enemy)
            if eRoot then
                local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance, enemy)
                moveToCFrame(hrp, cf)
                performAttackCycle(enemy)
                return true
            end
        end
        if pos then
            if (pos - hrp.Position).Magnitude > 7 then
                moveToCFrame(hrp, CFrame.new(pos + Vector3.new(0, 3, 0)))
            end
            if obj and obj:IsA("ProximityPrompt") and (pos - hrp.Position).Magnitude <= (obj.MaxActivationDistance + 4) then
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
    local targetName = string.lower(tostring(Config.SelectedBoss or ""))
    if targetName == "" then return false end

    local chosen = nil
    for _, st in ipairs(statuses) do
        if string.lower(st.def.Name) == targetName then
            chosen = st
            break
        end
    end
    if not chosen then return false end

    if chosen.model and not isDeadModel(chosen.model) then
        local eRoot = getEntityRoot(chosen.model)
        if eRoot then
            local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance, chosen.model)
            moveToCFrame(hrp, cf)
            performAttackCycle(chosen.model)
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
            if d > 8 then
                moveToCFrame(hrp, CFrame.new(targetPos + Vector3.new(0, 3, 0)))
            end
            if chosen.gate and (os.clock() - Runtime.Boss.LastPromptAt >= 0.7) then
                local pr = chosen.gate:FindFirstChildWhichIsA("ProximityPrompt", true)
                if pr and pr.Enabled then
                    Runtime.Boss.LastPromptAt = os.clock()
                    safeFirePrompt(pr)
                end
            end
            return true
        end
    end
    return false
end

Runtime.Raid.Zones = {
    ["Ton Room"] = { Key = "ton", Pos = Vector3.new(850, 95.25, -676) },
    ["Disciplinary Pit"] = { Key = "pit", Pos = Vector3.new(1540, 83.35, -600) },
    ["Cursed Warehouse"] = { Key = "vault", Pos = Vector3.new(-1719, 71.95, 607) },
}

function Runtime.isRaidFinished()
    if Runtime.Raid.EndedAt then
        return true
    end
    local raidLive = ReplicatedStorage:FindFirstChild("RaidLive")
    local st = raidLive and raidLive:GetAttribute("State")
    if st == "won" or st == "lost" or st == "closing" then
        return true
    end
    if raidLive and (st == "wave" or st == "intro" or st == "rest") then
        return false
    end
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local hud = pg and pg:FindFirstChild("RaidHUD")
    if hud and hud.Enabled ~= false then
        local res = hud:FindFirstChild("Result", true) or hud:FindFirstChild("ResultStrip", true)
        if res and (not res:IsA("GuiObject") or res.Visible) then
            return true
        end
    end
    return false
end

if Runtime.Remotes.Raids and Runtime.Remotes.Raids:IsA("RemoteEvent") then
    trackConn(Runtime.Remotes.Raids.OnClientEvent:Connect(function(kind, data)
        if not Running then return end
        if kind == "Lobby" and type(data) == "table" then
            Runtime.Raid.Lobby = data
            Runtime.Raid.EndedAt = nil
        elseif kind == "Result" or kind == "Failed" or kind == "End" then
            Runtime.Raid.EndedAt = Runtime.Raid.EndedAt or os.clock()
        elseif kind == "Wave" or kind == "Intro" then
            Runtime.Raid.EndedAt = nil
        end
    end))
end

function Runtime.forceLeaveRaid()
    Config.AutoRaid = false
    if Runtime.UI.AutoRaidToggle and Runtime.UI.AutoRaidToggle.Set then
        pcall(function() Runtime.UI.AutoRaidToggle:Set(false) end)
    end
    Runtime.Raid.EndedAt = nil
    Runtime.Raid.LastActionAt = os.clock()
    Runtime.saveConfig()
    if Runtime.Remotes.Raids then
        pcall(function()
            Runtime.Remotes.Raids:FireServer("Leave")
        end)
    end
end

function Runtime.stepRaid(char, hrp)
    if os.clock() < (Runtime.Clash.BusyUntil or 0) or LocalPlayer:GetAttribute("InVeilChant") == true then
        return true
    end
    local inRaid = LocalPlayer:GetAttribute("InRaid") ~= nil
        or ReplicatedStorage:FindFirstChild("RaidLive") ~= nil
        or Workspace:FindFirstChild("RaidArena") ~= nil
    local now = os.clock()

    if inRaid then
        local finished = Runtime.isRaidFinished()
        if finished then
            Runtime.Combat.ActiveTarget = nil
            local finAt = Runtime.Raid.EndedAt or now
            Runtime.Raid.EndedAt = finAt
            if Config.AutoCollectLoot and ((not Config.AutoLeaveRaid) or (now - finAt) < 2.2) then
                if Runtime.collectLoot(char, hrp) then return true end
            end
            if Config.AutoLeaveRaid and Runtime.Remotes.Raids and (now - finAt) >= 0.35 and (now - (Runtime.Raid.LastLeaveAt or 0) >= 0.9) then
                Runtime.Raid.LastLeaveAt = now
                pcall(function()
                    Runtime.Remotes.Raids:FireServer("Leave")
                end)
            end
            return true
        end

        local enemy = getNearestHostile(math.huge, false, nil)
        if enemy then
            Runtime.Raid.EndedAt = nil
            local eRoot = getEntityRoot(enemy)
            if eRoot then
                local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance, enemy)
                moveToCFrame(hrp, cf)
                performAttackCycle(enemy)
                return true
            end
        end

        Runtime.Combat.ActiveTarget = nil
        if Config.AutoCollectLoot then
            if Runtime.collectLoot(char, hrp) then return true end
        end

        local arena = Workspace:FindFirstChild("RaidArena")
        local markers = arena and arena:FindFirstChild("Markers")
        local middle = markers and markers:FindFirstChild("Middle")
        if middle and middle:IsA("BasePart") and (middle.Position - hrp.Position).Magnitude > 28 then
            moveToCFrame(hrp, CFrame.new(middle.Position + Vector3.new(0, 3, 0)))
        end

        if Runtime.Remotes.Raids and (now - Runtime.Raid.LastActionAt >= 0.9) then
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

    Runtime.Raid.EndedAt = nil
    Runtime.Raid.LastLeaveAt = 0

    local zoneInfo = Runtime.Raid.Zones[Config.SelectedRaid] or Runtime.Raid.Zones["Ton Room"]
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

    local cTarget = Runtime.findContractTarget()
    if cTarget then
        local tRoot = getEntityRoot(cTarget)
        if tRoot then
            moveToCFrame(hrp, getCombatCFrame(tRoot, Config.FarmOffsetMode, Config.FarmDistance, cTarget))
            Runtime.Combat.ActiveTarget = cTarget
            Runtime.Combat.ActiveUntil = now + 0.35
            local d = (tRoot.Position - hrp.Position).Magnitude
            if cTarget:GetAttribute("KnockedDown") == true and d <= 9 then
                releaseChargeIfActive()
                fireInput("Execute", true, {})
                task.delay(0.08, function() fireInput("Execute", false, {}) end)
            else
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
    end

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
                        moveToCFrame(hrp, getCombatCFrame(r, Config.FarmOffsetMode, Config.FarmDistance, m))
                        performAttackCycle(m)
                        return true
                    end
                end
            end
        end
    end

    if stepMissions(char, hrp) then
        return true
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

    local function prettySpace(s)
        local t = tostring(s or ""):gsub("[%[%]]", ""):gsub("_", " ")
        t = t:gsub("(%l)(%u)", "%1 %2")
        return Runtime.toTitleCase(t)
    end

    local function addLoc(cat, name, pos)
        if typeof(pos) ~= "Vector3" or pos.Magnitude < 5 then return end
        local cleanName = prettySpace(name)
        if cleanName == "" then return end
        local key = cat .. "::" .. string.lower(cleanName)
        if seen[key] then return end
        for _, existing in ipairs(list) do
            if existing.Category == cat and (existing.Pos - pos).Magnitude < 16 then
                return
            end
        end
        seen[key] = true
        table.insert(list, { Category = cat, Name = cleanName, Label = cleanName, Pos = pos })
    end

    addLoc("Key Places", "Jujutsu High", Vector3.new(-1420, 62, 810))
    addLoc("Key Places", "Magistrate Office", Vector3.new(224, 7, 1363))
    addLoc("Key Places", "Library", Vector3.new(-1810, 76, 827))
    addLoc("Key Places", "Kagenuma Bank", Vector3.new(314, 3, 1192))
    addLoc("Key Places", "Zenin Pit Arena", Vector3.new(-12000, 2619, 19198))
    addLoc("Key Places", "Black Market / Kagemura", Vector3.new(415, 13, -2490))
    addLoc("Key Places", "Operations Center", Vector3.new(102, 2, 1236))
    addLoc("Key Places", "Abandoned School", Vector3.new(1014, 2, -70))
    addLoc("Key Places", "Underground", Vector3.new(1221, 122, 727))

    addLoc("Raids", "Ton Room", Vector3.new(850, 95.25, -676))
    addLoc("Raids", "Disciplinary Pit", Vector3.new(1540, 83.35, -600))
    addLoc("Raids", "Cursed Warehouse", Vector3.new(-1719, 71.95, 607))
    addLoc("Raids", "The Pit Door", Vector3.new(1471, 88, -577))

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
    addLoc("Shops & Services", "Tailor - Kagenuma", Vector3.new(259, 3, 1196))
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

    for _, shrine in ipairs(CollectionService:GetTagged("Shrine")) do
        local r = getEntityRoot(shrine)
        if r then
            addLoc("Shrines", "Shrine - " .. shrine.Name, r.Position)
        end
    end

    for _, z in ipairs(CollectionService:GetTagged("RaidZone")) do
        local r = getEntityRoot(z)
        if r then
            addLoc("Raids", tostring(z:GetAttribute("Raid") or z.Name), r.Position)
        end
    end

    local setup = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("Setup")
    if setup then
        local shrinesFolder = setup:FindFirstChild("Shrines")
        if shrinesFolder then
            for _, item in ipairs(shrinesFolder:GetChildren()) do
                local r = getEntityRoot(item)
                if r then addLoc("Shrines", "Shrine - " .. item.Name, r.Position) end
            end
        end
        for _, childName in ipairs({ "Bathhouses", "Banks" }) do
            local child = setup:FindFirstChild(childName)
            if child then
                for _, item in ipairs(child:GetChildren()) do
                    local r = getEntityRoot(item)
                    if r then
                        local prefix = childName == "Bathhouses" and "Bathhouse" or "Bank"
                        local sub = tostring(item.Name):gsub("^Bathhouse_", ""):gsub("^Bank_", "")
                        addLoc("Shops & Services", prefix .. " - " .. sub, r.Position)
                    end
                end
            end
        end
    end

    table.sort(list, function(a, b)
        if Config.TeleportCategory == "All Locations" then
            return a.Name < b.Name
        end
        if a.Category == b.Category then return a.Name < b.Name end
        return a.Category < b.Category
    end)

    Runtime.Teleport.List = list
    Runtime.Teleport.ByLabel = {}
    local labels = {}
    local activeCat = tostring(Config.TeleportCategory or "All Locations")
    for _, item in ipairs(list) do
        if activeCat == "All Locations" or item.Category == activeCat then
            local lbl = item.Name
            if Runtime.Teleport.ByLabel[lbl] then
                lbl = item.Name .. " - " .. item.Category
            end
            table.insert(labels, lbl)
            Runtime.Teleport.ByLabel[lbl] = item.Pos
        end
    end
    Runtime.Teleport.Labels = labels
    return labels
end

function Runtime.refreshTeleportUI(preserveSelection)
    local refreshed = Runtime.buildTeleportCatalog()
    if not (preserveSelection and Config.TeleportTarget ~= "" and Runtime.Teleport.ByLabel[Config.TeleportTarget]) then
        Config.TeleportTarget = refreshed[1] or ""
    end
    local dd = Runtime.UI.TpDropdown
    if dd then
        if dd.Refresh then
            pcall(function() dd:Refresh(refreshed) end)
        elseif dd.SetValues then
            pcall(function() dd:SetValues(refreshed) end)
        end
        if Config.TeleportTarget ~= "" then
            if dd.Select then
                pcall(function() dd:Select(Config.TeleportTarget) end)
            elseif dd.Set then
                pcall(function() dd:Set(Config.TeleportTarget) end)
            end
        end
        task.defer(function()
            Runtime.patchRegisteredDropdown(dd)
        end)
    end
end

function Runtime.teleportToPosition(pos)
    local char, hrp = getMyChar()
    if not char or typeof(pos) ~= "Vector3" then return end
    local destCF = CFrame.new(pos + Vector3.new(0, 3.5, 0))
    moveToCFrame(hrp, destCF)
    task.delay(0.05, function()
        if hrp and hrp.Parent then
            moveToCFrame(hrp, destCF)
        end
    end)
end

function Runtime.pollGradeInfo()
    local g = Runtime.Grade
    local now = os.clock()
    if HttpService then
        local gt = LocalPlayer:GetAttribute("GradeTrial")
        if type(gt) == "string" and gt ~= "" then
            local ok, dec = pcall(function() return HttpService:JSONDecode(gt) end)
            g.Trial = (ok and type(dec) == "table") and dec or nil
        else
            g.Trial = nil
        end
        local uw = LocalPlayer:GetAttribute("UnderworldJob")
        if type(uw) == "string" and uw ~= "" then
            local ok, dec = pcall(function() return HttpService:JSONDecode(uw) end)
            g.Underworld = (ok and type(dec) == "table") and dec or nil
        else
            g.Underworld = nil
        end
    end
    if g.BusyTalk and (now - (g.TalkStartedAt or 0)) > 9.5 then
        g.BusyTalk = false
    end
    if not g.Polling and (now - (g.LastPollAt or 0)) >= 1.6 and Runtime.Remotes.Job then
        g.Polling = true
        g.LastPollAt = now
        task.spawn(function()
            local ok, res = pcall(function()
                return Runtime.Remotes.Job:InvokeServer("Info")
            end)
            if ok and type(res) == "table" then
                g.Info = res
            end
            g.Polling = false
        end)
    end
    return g.Info
end

function Runtime.gradeRank(gradeStr)
    local s = string.lower(tostring(gradeStr or ""))
    if string.find(s, "special grade 1", 1, true) then return 4 end
    if string.find(s, "special", 1, true) then return 6 end
    if string.find(s, "semi", 1, true) and string.find(s, "1", 1, true) then return 4 end
    if string.find(s, "semi", 1, true) and string.find(s, "2", 1, true) then return 2.5 end
    if string.find(s, "1", 1, true) then return 5 end
    if string.find(s, "2", 1, true) then return 3 end
    if string.find(s, "3", 1, true) then return 2 end
    if string.find(s, "4", 1, true) then return 1 end
    return 0
end

function Runtime.pickKaisenVouchOption(choices)
    if type(choices) ~= "table" then return nil end
    local best = nil
    local bestScore = -100
    for _, ch in ipairs(choices) do
        if type(ch) == "table" then
            local txt = string.lower(tostring(ch.Text or ch.Word or ch.Option or ch.Verb or ""))
            local verb = string.lower(tostring(ch.Verb or ""))
            local sc = 0
            if string.find(txt, "vouch", 1, true) or string.find(txt, "recommend", 1, true) then sc = sc + 50 end
            if string.find(txt, "spar", 1, true) or string.find(txt, "fight", 1, true) or string.find(txt, "test", 1, true) then sc = sc + 35 end
            if string.find(txt, "yes", 1, true) or string.find(txt, "sure", 1, true) or string.find(txt, "ready", 1, true) or string.find(txt, "accept", 1, true) or string.find(txt, "ask", 1, true) then sc = sc + 20 end
            if verb == "option" or ch.Option ~= nil then sc = sc + 10 end
            if string.find(txt, "bye", 1, true) or string.find(txt, "leave", 1, true) or string.find(txt, "nevermind", 1, true) or string.find(txt, "backoff", 1, true) or string.find(txt, "provoke", 1, true) then
                sc = sc - 60
            end
            if sc > bestScore then
                bestScore = sc
                best = ch
            end
        end
    end
    return (bestScore >= 0) and best or nil
end

function Runtime.findGojoEntity()
    local sp = Workspace:FindFirstChild("StoryPeople")
    if sp then
        for _, m in ipairs(sp:GetChildren()) do
            local n = string.lower(m.Name)
            local attr = string.lower(tostring(m:GetAttribute("StoryPerson") or ""))
            if string.find(n, "gojo", 1, true) or attr == "gojo" then
                return m
            end
        end
    end
    return nil
end

function Runtime.stepGradeSorcerer(char, hrp)
    local now = os.clock()
    local info = Runtime.pollGradeInfo()
    local promo = type(info) == "table" and info.Promo or nil
    local g = Runtime.Grade

    local entities = getEntitiesFolder()
    if entities then
        for _, m in ipairs(entities:GetChildren()) do
            if m ~= char and m:GetAttribute("Kaisen") ~= nil and not isDeadModel(m) then
                local yieldTo = tonumber(m:GetAttribute("KaisenYield"))
                if yieldTo == LocalPlayer.UserId then
                    local kid = m:GetAttribute("Kaisen")
                    local mr = getEntityRoot(m)
                    if mr and (mr.Position - hrp.Position).Magnitude > 12 then
                        moveToCFrame(hrp, CFrame.new(mr.Position + Vector3.new(0, 2, 0)))
                    end
                    if kid and Runtime.Remotes.KaisenTalk and (now - (g.LastActionAt or 0) >= 1.2) then
                        g.LastActionAt = now
                        task.spawn(function()
                            pcall(function() Runtime.Remotes.KaisenTalk:InvokeServer("spare", kid) end)
                        end)
                    end
                    return true
                end
                local aggro = tonumber(m:GetAttribute("KaisenAggro"))
                if aggro == LocalPlayer.UserId or m:GetAttribute("KaisenState") == "fight" then
                    local mr = getEntityRoot(m)
                    if mr then
                        moveToCFrame(hrp, getCombatCFrame(mr, Config.FarmOffsetMode, Config.FarmDistance, m))
                        performAttackCycle(m)
                        return true
                    end
                end
            end
        end
    end

    if g.BusyTalk then
        return true
    end

    local hasMarker = false
    if MissionMarkers and type(MissionMarkers.State) == "function" then
        local okSt, st = pcall(MissionMarkers.State)
        hasMarker = okSt and type(st) == "table" and st.on == true
    end
    local phoneState = LocalPlayer:GetAttribute("PhoneState")
    local missionCall = LocalPlayer:GetAttribute("MissionCall")
    if (promo and promo.Assessing == true) or phoneState == "job" or missionCall ~= nil or LocalPlayer:GetAttribute("MissionCover") == true or hasMarker then
        if stepMissions(char, hrp) then
            return true
        end
    end

    local retryIn = promo and (tonumber(promo.RetryIn) or 0) or 0
    if promo and promo.Ready == true and retryIn <= 0 then
        if PhoneRemote and phoneState ~= "waiting" and phoneState ~= "job" and (now - (g.LastPhoneAt or 0) >= 2.6) then
            g.LastPhoneAt = now
            pcall(function() PhoneRemote:FireServer("In") end)
        end
        local gojo = Runtime.findGojoEntity()
        if gojo then
            local gr = getEntityRoot(gojo)
            if gr and (gr.Position - hrp.Position).Magnitude > 10 then
                moveToCFrame(hrp, CFrame.new(gr.Position + Vector3.new(0, 3, 0)))
            end
            if now - (g.LastGuideAt or 0) >= 4.0 then
                g.LastGuideAt = now
                local pr = gojo:FindFirstChildWhichIsA("ProximityPrompt", true)
                if pr and pr.Enabled then
                    safeFirePrompt(pr)
                elseif Runtime.Remotes.Guide then
                    pcall(function() Runtime.Remotes.Guide:FireServer("gojo") end)
                end
            end
        end
        return true
    end

    if promo and promo.Special == true and not promo.SpecialDone then
        if Runtime.stepBoss(char, hrp) then
            return true
        end
        local sgTarget = getNearestHostile(math.huge, false, "All Hostiles")
        if sgTarget then
            local r = getEntityRoot(sgTarget)
            if r and not isInSafeZone(r.Position) then
                moveToCFrame(hrp, getCombatCFrame(r, Config.FarmOffsetMode, Config.FarmDistance, sgTarget))
                performAttackCycle(sgTarget)
                return true
            end
        end
    end

    if promo and promo.Full == true and not promo.Barred and not promo.Ready and retryIn <= 0 and Runtime.Remotes.KaisenTalk then
        local vouchWho = nil
        if HttpService then
            local gn = LocalPlayer:GetAttribute("GuideNext")
            if type(gn) == "string" and gn ~= "" then
                local okG, decG = pcall(function() return HttpService:JSONDecode(gn) end)
                if okG and type(decG) == "table" and decG.step == "vouchwho" and type(decG.name) == "string" then
                    vouchWho = string.lower(decG.name)
                end
            end
        end
        local minRank = Runtime.gradeRank(promo.Min)
        local needHead = (promo.Head == true and promo.HeadOk ~= true)
        local bestNpc, bestId, bestPos, bestScore = nil, nil, nil, -math.huge
        if entities then
            for _, m in ipairs(entities:GetChildren()) do
                local kid = m:GetAttribute("Kaisen")
                if kid ~= nil and not isDeadModel(m) and m:GetAttribute("KaisenState") ~= "fight" then
                    local sid = tostring(kid)
                    if now >= (g.NpcCooldowns[sid] or 0) then
                        local r = getEntityRoot(m)
                        if r then
                            local kGrade = Runtime.gradeRank(m:GetAttribute("KaisenGrade"))
                            local kTitle = string.lower(tostring(m:GetAttribute("KaisenTitle") or ""))
                            local kName = string.lower(tostring(m:GetAttribute("KaisenName") or m.Name))
                            local isHeadOrInst = string.find(kTitle, "instructor", 1, true) or string.find(kTitle, "head", 1, true) or string.find(sid, "Instructor", 1, true)
                            if kGrade >= minRank or isHeadOrInst then
                                local dist = (r.Position - hrp.Position).Magnitude
                                local sc = -dist * 0.02 + kGrade * 12
                                if vouchWho and string.find(kName, vouchWho, 1, true) then
                                    sc = sc + 250
                                end
                                if needHead and isHeadOrInst then
                                    sc = sc + 160
                                end
                                if sc > bestScore then
                                    bestScore = sc
                                    bestNpc = m
                                    bestId = kid
                                    bestPos = r.Position
                                end
                            end
                        end
                    end
                end
            end
        end
        if bestNpc and bestId and bestPos then
            if (bestPos - hrp.Position).Magnitude > 8 then
                moveToCFrame(hrp, CFrame.new(bestPos + Vector3.new(0, 2.5, 0)))
                return true
            end
            g.BusyTalk = true
            g.TalkStartedAt = now
            g.NpcCooldowns[tostring(bestId)] = now + 90
            task.spawn(function()
                pcall(function()
                    local res = Runtime.Remotes.KaisenTalk:InvokeServer("greet", bestId)
                    local tries = 0
                    while Running and Config.AutoGradeSorcerer and type(res) == "table" and tries < 6 do
                        tries = tries + 1
                        local ch = Runtime.pickKaisenVouchOption(res.choices)
                        if not ch then break end
                        task.wait(0.18)
                        if ch.Option ~= nil then
                            res = Runtime.Remotes.KaisenTalk:InvokeServer("option", bestId, tostring(ch.Option))
                        elseif ch.Verb then
                            res = Runtime.Remotes.KaisenTalk:InvokeServer(tostring(ch.Verb), bestId)
                        else
                            break
                        end
                    end
                    pcall(function() Runtime.Remotes.KaisenTalk:InvokeServer("bye", bestId) end)
                end)
                g.BusyTalk = false
            end)
            return true
        end
        if (now - (g.PatrolAt or 0)) >= 2.6 then
            g.PatrolAt = now
            Runtime.stepPatrol(hrp)
        end
        return true
    end

    if stepMissions(char, hrp) then
        return true
    end

    local enemy = getNearestHostile(math.huge, false, "All Curses") or getNearestHostile(math.huge, false, "All Hostiles")
    if enemy then
        local eRoot = getEntityRoot(enemy)
        if eRoot and not isInSafeZone(eRoot.Position) then
            moveToCFrame(hrp, getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance, enemy))
            performAttackCycle(enemy)
            return true
        end
    end
    Runtime.stepPatrol(hrp)
    return true
end

function Runtime.stepGradeKiller(char, hrp)
    local now = os.clock()
    local info = Runtime.pollGradeInfo()
    local promo = type(info) == "table" and info.Promo or nil
    local g = Runtime.Grade

    local cTarget = Runtime.findContractTarget()
    if cTarget then
        local tRoot = getEntityRoot(cTarget)
        if tRoot then
            moveToCFrame(hrp, getCombatCFrame(tRoot, Config.FarmOffsetMode, Config.FarmDistance, cTarget))
            if cTarget:GetAttribute("KnockedDown") == true and (tRoot.Position - hrp.Position).Magnitude <= 9 then
                releaseChargeIfActive()
                fireInput("Execute", true, {})
                task.delay(0.08, function() fireInput("Execute", false, {}) end)
            else
                performAttackCycle(cTarget)
            end
            return true
        end
    elseif Runtime.Contract.Pos and (Runtime.Contract.Pos - hrp.Position).Magnitude > 18 and (Runtime.Contract.State == "searching" or Runtime.Contract.State == "found" or Runtime.Contract.State == "hunting") then
        moveToCFrame(hrp, CFrame.new(Runtime.Contract.Pos + Vector3.new(0, 4, 0)))
        return true
    end

    local trial = g.Trial
    if type(trial) == "table" and type(trial.Pin) == "table" and #trial.Pin >= 3 then
        local pinPos = Vector3.new(tonumber(trial.Pin[1]) or 0, tonumber(trial.Pin[2]) or 0, tonumber(trial.Pin[3]) or 0)
        if (pinPos - hrp.Position).Magnitude > 22 then
            moveToCFrame(hrp, CFrame.new(pinPos + Vector3.new(0, 4, 0)))
            return true
        end
        local trialEnemy, trialDist = getNearestHostile(95, false, "All Hostiles")
        if trialEnemy and trialDist <= 95 then
            local tRoot = getEntityRoot(trialEnemy)
            if tRoot and not isInSafeZone(tRoot.Position) then
                moveToCFrame(hrp, getCombatCFrame(tRoot, Config.FarmOffsetMode, Config.FarmDistance, trialEnemy))
                performAttackCycle(trialEnemy)
                return true
            end
        end
    end

    local uw = g.Underworld
    if type(uw) == "table" then
        local uwEnemy = nil
        local entities = getEntitiesFolder()
        if type(uw.PinKaisen) == "string" and entities then
            for _, m in ipairs(entities:GetChildren()) do
                if tostring(m:GetAttribute("Kaisen") or "") == uw.PinKaisen and not isDeadModel(m) then
                    uwEnemy = m
                    break
                end
            end
        end
        if uwEnemy then
            local ur = getEntityRoot(uwEnemy)
            if ur then
                if uwEnemy:GetAttribute("KaisenState") == "fight" or uwEnemy:GetAttribute("KaisenAggro") == LocalPlayer.UserId or uwEnemy:GetAttribute("HostileNPC") ~= nil then
                    moveToCFrame(hrp, getCombatCFrame(ur, Config.FarmOffsetMode, Config.FarmDistance, uwEnemy))
                    performAttackCycle(uwEnemy)
                    return true
                elseif (ur.Position - hrp.Position).Magnitude > 10 then
                    moveToCFrame(hrp, CFrame.new(ur.Position + Vector3.new(0, 3, 0)))
                    return true
                end
            end
        elseif type(uw.Pin) == "table" and #uw.Pin >= 3 then
            local uwPos = Vector3.new(tonumber(uw.Pin[1]) or 0, tonumber(uw.Pin[2]) or 0, tonumber(uw.Pin[3]) or 0)
            if (uwPos - hrp.Position).Magnitude > 18 then
                moveToCFrame(hrp, CFrame.new(uwPos + Vector3.new(0, 4, 0)))
                return true
            end
        end
    end

    if Runtime.Remotes.Contracts and (now - Runtime.Contract.LastActionAt >= 2.0) then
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
    end

    if Runtime.Remotes.Standing and (now - (g.LastStandAt or 0) >= 4.2) then
        local needWork = (info and info.Job == "freelance") or (promo and promo.Route == "contract" and promo.Full == true)
        if needWork and not uw then
            g.LastStandAt = now
            pcall(function() Runtime.Remotes.Standing:FireServer("Work") end)
        end
    end

    local filter = (promo and promo.Full == true) and "All Curses" or "All Hostiles"
    local curse = getNearestHostile(math.huge, false, filter) or getNearestHostile(math.huge, false, "All Hostiles")
    if curse then
        local cRoot = getEntityRoot(curse)
        if cRoot and not isInSafeZone(cRoot.Position) then
            moveToCFrame(hrp, getCombatCFrame(cRoot, Config.FarmOffsetMode, Config.FarmDistance, curse))
            performAttackCycle(curse)
            return true
        end
    end

    Runtime.stepPatrol(hrp)
    return true
end

function Runtime.triggerTenShadowEvade(mode, duration, hazardPos, hazardDir)
    local myChar, myRoot = getMyChar()
    if not myChar or not myRoot then return end
    local dur = math.clamp(tonumber(duration) or 0.45, 0.25, 0.95)
    local now = os.clock()
    local target = Runtime.Combat.ActiveTarget
    local tRoot = (target and target.Parent) and getEntityRoot(target) or nil
    local anchor = tRoot and tRoot.Position or myRoot.Position
    local evadePos = anchor + Vector3.new(0, 19, 0)
    if mode == "lateral" then
        local fwd = (typeof(hazardDir) == "Vector3" and hazardDir.Magnitude > 0.1) and Vector3.new(hazardDir.X, 0, hazardDir.Z) or (tRoot and Vector3.new(tRoot.CFrame.LookVector.X, 0, tRoot.CFrame.LookVector.Z) or Vector3.new(0, 0, -1))
        if fwd.Magnitude < 0.05 then fwd = Vector3.new(0, 0, -1) else fwd = fwd.Unit end
        local side = fwd:Cross(Vector3.new(0, 1, 0))
        if side.Magnitude < 0.05 then side = Vector3.new(1, 0, 0) else side = side.Unit end
        local sign = ((math.floor(now * 2) % 2) == 0) and 1 or -1
        local base = (typeof(hazardPos) == "Vector3") and hazardPos or anchor
        evadePos = base + side * (18 * sign) + Vector3.new(0, 10, 0)
    end
    local delta = evadePos - anchor
    local flat = Vector3.new(delta.X, 0, delta.Z)
    if flat.Magnitude > 36 then
        flat = flat.Unit * 36
    end
    evadePos = anchor + Vector3.new(flat.X, math.clamp(delta.Y, 6, 20), flat.Z)
    Runtime.TenShadow.EvadePos = evadePos
    Runtime.TenShadow.EvadeUntil = math.max(Runtime.TenShadow.EvadeUntil or 0, now + dur)
end

function Runtime.handleTenShadowVisualPacket(visual, props, myChar, myRoot)
    if LocalPlayer:GetAttribute("ShadowRitual") == nil and LocalPlayer:GetAttribute("CaughtRitual") == nil then
        return
    end
    local idx = props.Index
    if not idx then return end
    local at = props.At or props.Origin or (typeof(props.Character) == "Instance" and getEntityRoot(props.Character) and getEntityRoot(props.Character).Position)
    if typeof(at) == "Vector3" and (at - myRoot.Position).Magnitude > 65 then
        return
    end
    if Runtime.Visuals.Shadows and visual == Runtime.Visuals.Shadows then
        if idx == "Drop" or idx == "Stomp" or idx == "Quake" or idx == "Erupt" or idx == "Burrow" or idx == "BurrowRun" or idx == "Telegraph" or idx == "Crush" or idx == "Devour" then
            Runtime.triggerTenShadowEvade("vertical", 0.52, at, props.Direction)
        elseif idx == "Spray" or idx == "Chase" or idx == "Lane" or idx == "Zone" or idx == "Slice" or idx == "Launch" then
            Runtime.triggerTenShadowEvade("lateral", 0.48, at, props.Direction)
        end
    elseif Runtime.Visuals.PiercingOx and visual == Runtime.Visuals.PiercingOx then
        if idx == "Charge" or idx == "Lane" then
            Runtime.triggerTenShadowEvade("lateral", 0.62, at, props.Direction)
        end
    elseif Runtime.Visuals.Nue and visual == Runtime.Visuals.Nue then
        if idx == "Catch" or idx == "Sky" or idx == "Gust" then
            Runtime.triggerTenShadowEvade("lateral", 0.50, at, props.Direction)
        end
    elseif Runtime.Visuals.Toad and visual == Runtime.Visuals.Toad then
        if idx == "Lash" or idx == "Snap" then
            Runtime.triggerTenShadowEvade("lateral", 0.42, at, props.Direction)
        end
    elseif Runtime.Visuals.RoundDeer and visual == Runtime.Visuals.RoundDeer then
        if idx == "Sweep" or idx == "Crack" then
            Runtime.triggerTenShadowEvade("vertical", 0.46, at, props.Direction)
        end
    elseif Runtime.Visuals.Mahoraga and visual == Runtime.Visuals.Mahoraga then
        if idx == "Begin" or idx == "Slash" or idx == "Draw" then
            Runtime.triggerTenShadowEvade("vertical", 0.48, at, props.Direction)
        end
    end
end

function Runtime.findRitualTarget(char, hrp, ritualName)
    local rLow = string.lower(tostring(ritualName or ""))
    local isRabbits = string.find(rLow, "rabbit", 1, true) ~= nil
    local best, bestScore = nil, -math.huge
    local containers = {}
    local ents = getEntitiesFolder()
    if ents then table.insert(containers, ents) end
    local ts = Workspace:FindFirstChild("TenShadows")
    if ts then table.insert(containers, ts) end
    for _, folder in ipairs(containers) do
        for _, m in ipairs(folder:GetChildren()) do
            if m:IsA("Model") and m ~= char and not isDeadModel(m) and not isCivilian(m) then
                local summonOf = m:GetAttribute("SummonOf")
                local isRit = m:GetAttribute("Faction") == "Ritual" or m:GetAttribute("Prime") ~= nil
                if isRit or (summonOf ~= LocalPlayer.UserId and rLow ~= "" and string.find(string.lower(getDisplayName(m) .. " " .. m.Name), rLow, 1, true)) then
                    local mr = getEntityRoot(m)
                    if mr then
                        local d = (mr.Position - hrp.Position).Magnitude
                        if d <= 220 then
                            local sc = -d
                            if m:GetAttribute("Faction") == "Ritual" then sc = sc + 300 end
                            if rLow ~= "" and string.find(string.lower(getDisplayName(m) .. " " .. m.Name), rLow, 1, true) then sc = sc + 200 end
                            if isRabbits then
                                if m:GetAttribute("Prime") == true or string.find(string.lower(m.Name), "prime", 1, true) then
                                    sc = sc + 1500
                                end
                                local mHum = m:FindFirstChildOfClass("Humanoid")
                                if mHum and mHum.MaxHealth >= 80 then
                                    sc = sc + 800
                                end
                            end
                            if sc > bestScore then
                                bestScore = sc
                                best = m
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

function Runtime.stepTenShadow(char, hrp)
    local now = os.clock()
    local ritualName = LocalPlayer:GetAttribute("ShadowRitual") or LocalPlayer:GetAttribute("CaughtRitual")
    local target = Runtime.findRitualTarget(char, hrp, ritualName)

    if target then
        local tRoot = getEntityRoot(target)
        if not tRoot then return true end

        local anim = getEntityAnimator(target)
        if anim then
            for _, tr in ipairs(anim:GetPlayingAnimationTracks()) do
                if tr.IsPlaying and tr.Animation then
                    local nLow = string.lower(tr.Animation.Name or "")
                    if string.find(nLow, "leap", 1, true)
                        or string.find(nLow, "barge", 1, true)
                        or string.find(nLow, "spray", 1, true)
                        or string.find(nLow, "quake", 1, true)
                        or string.find(nLow, "erupt", 1, true)
                        or string.find(nLow, "charge", 1, true)
                        or string.find(nLow, "dive", 1, true)
                        or string.find(nLow, "stomp", 1, true)
                        or string.find(nLow, "grab", 1, true)
                        or string.find(nLow, "crush", 1, true)
                        or string.find(nLow, "sweep", 1, true)
                    then
                        local rem = (tr.Length and tr.Length > 0) and (tr.Length - tr.TimePosition) or 0.45
                        if tr.TimePosition <= 0.45 or rem > 0.1 then
                            Runtime.triggerTenShadowEvade("vertical", math.clamp(rem, 0.35, 0.65), tRoot.Position, tRoot.CFrame.LookVector)
                        end
                        break
                    end
                end
            end
        end

        if now < (Runtime.TenShadow.EvadeUntil or 0) and typeof(Runtime.TenShadow.EvadePos) == "Vector3" then
            local anc = tRoot.Position
            local raw = Runtime.TenShadow.EvadePos
            local delta = raw - anc
            local flat = Vector3.new(delta.X, 0, delta.Z)
            if flat.Magnitude > 38 then flat = flat.Unit * 38 end
            local safePos = anc + Vector3.new(flat.X, math.clamp(delta.Y, 6, 20), flat.Z)
            moveToCFrame(hrp, CFrame.lookAt(safePos, anc))
            return true
        end

        moveToCFrame(hrp, getCombatCFrame(tRoot, "Behind", math.min(Config.FarmDistance or 5, 4.8), target))
        performAttackCycle(target)
        return true
    end

    if type(ritualName) == "string" then
        return true
    end

    if isInSafeZone(hrp.Position) then
        local safeSpot = Vector3.new(-1420, 65, 810)
        if not isInSafeZone(safeSpot) then
            moveToCFrame(hrp, CFrame.new(safeSpot))
            return true
        end
    end

    local tamedStr = "," .. tostring(LocalPlayer:GetAttribute("TamedShadows") or "") .. ","
    local tsTools = {}
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    for _, pool in ipairs({ backpack, char }) do
        if pool then
            for _, t in ipairs(pool:GetChildren()) do
                if t:IsA("Tool") and t:GetAttribute("WeaponClass") == "Ten Shadows" and Runtime.TenShadow.Set[t.Name] then
                    tsTools[t.Name] = t
                end
            end
        end
    end

    local chosenTool = nil
    local sel = Config.SelectedShikigami
    if type(sel) == "string" and sel ~= "Auto Next" and sel ~= "" then
        local cand = tsTools[sel]
        if cand and (sel == "Mahoraga" or not string.find(tamedStr, "," .. sel .. ",", 1, true)) then
            chosenTool = cand
        end
    end
    if not chosenTool then
        for _, name in ipairs(Runtime.TenShadow.Order) do
            local cand = tsTools[name]
            if cand and (name == "Mahoraga" or not string.find(tamedStr, "," .. name .. ",", 1, true)) then
                chosenTool = cand
                break
            end
        end
    end

    if chosenTool and (now - (Runtime.TenShadow.LastSummonAt or 0) >= 0.55) then
        local srvNow = Workspace:GetServerTimeNow()
        local noSpace = string.gsub(chosenTool.Name, "%s", "")
        local deadVal = LocalPlayer:GetAttribute("ShadowDead_" .. noSpace) or char:GetAttribute("ShadowDead_" .. noSpace)
        local isDead = deadVal == true or (type(deadVal) == "number" and deadVal > srvNow)
        local cdVal = LocalPlayer:GetAttribute(noSpace .. "Cooldown") or char:GetAttribute(noSpace .. "Cooldown")
        local onCd = cdVal == true or (type(cdVal) == "number" and cdVal > srvNow)
        if not isDead and not onCd then
            Runtime.TenShadow.LastSummonAt = now
            fireInput("Aim", true, hrp.Position + hrp.CFrame.LookVector * 20)
            fireInput("Ability", true, chosenTool)
            task.delay(0.05, function()
                if Running then
                    fireInput("Ability", false, chosenTool)
                end
            end)
        end
    end

    return true
end

trackThread(task.spawn(function()
    while Running do
        local char, hrp = getMyChar()
        if char and Config.AutoLeaveRaid and not Config.AutoRaid then
            local inR = LocalPlayer:GetAttribute("InRaid") ~= nil
                or ReplicatedStorage:FindFirstChild("RaidLive") ~= nil
                or Workspace:FindFirstChild("RaidArena") ~= nil
            if inR and Runtime.isRaidFinished() then
                local nowR = os.clock()
                local finAt = Runtime.Raid.EndedAt or nowR
                Runtime.Raid.EndedAt = finAt
                if (nowR - finAt) >= (Config.AutoCollectLoot and 1.2 or 0.35) and Runtime.Remotes.Raids and (nowR - (Runtime.Raid.LastLeaveAt or 0) >= 0.9) then
                    Runtime.Raid.LastLeaveAt = nowR
                    pcall(function()
                        Runtime.Remotes.Raids:FireServer("Leave")
                    end)
                end
            elseif not inR then
                Runtime.Raid.EndedAt = nil
                Runtime.Raid.LastLeaveAt = 0
            end
        end
        if char and not Runtime.Combat.Evading and (Config.AutoRaid or Config.AutoTenShadow or Config.AutoGradeSorcerer or Config.AutoGradeKiller or Config.AutoBoss or Config.AutoJob or Config.AutoQuest or Config.AutoFarmHostiles) then
            if os.clock() >= (Runtime.Clash.BusyUntil or 0) and LocalPlayer:GetAttribute("InVeilChant") ~= true and LocalPlayer:GetAttribute("InMenu") ~= true and LocalPlayer:GetAttribute("InCutscene") ~= true then
                local handled = false

                if Config.AutoRaid then
                    local ok, res = pcall(Runtime.stepRaid, char, hrp)
                    if ok and res then handled = true end
                end

                if not handled and Config.AutoTenShadow then
                    local ok, res = pcall(Runtime.stepTenShadow, char, hrp)
                    if ok and res then handled = true end
                end

                if not handled and Config.AutoGradeSorcerer then
                    local ok, res = pcall(Runtime.stepGradeSorcerer, char, hrp)
                    if ok and res then handled = true end
                end

                if not handled and Config.AutoGradeKiller then
                    local ok, res = pcall(Runtime.stepGradeKiller, char, hrp)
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
                    local okM, resM = pcall(stepMissions, char, hrp)
                    if okM and resM then
                        handled = true
                    else
                        local okS, resS = pcall(stepStoryQuest, char, hrp)
                        if okS and resS then handled = true end
                    end
                end

                if not handled and Config.AutoFarmHostiles then
                    pcall(function()
                        local enemy = getNearestHostile(math.huge, false, Config.SelectedFarmMob)
                        if enemy then
                            local eRoot = getEntityRoot(enemy)
                            if eRoot and not isInSafeZone(eRoot.Position) then
                                local cf = getCombatCFrame(eRoot, Config.FarmOffsetMode, Config.FarmDistance, enemy)
                                moveToCFrame(hrp, cf)
                                performAttackCycle(enemy)
                            end
                        elseif Config.FarmPatrol then
                            Runtime.Combat.ActiveTarget = nil
                            Runtime.stepPatrol(hrp)
                        else
                            Runtime.Combat.ActiveTarget = nil
                        end
                    end)
                end
            end
        end
        task.wait(0.03)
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
        local anyESP = Config.ESP_NPC or Config.ESP_Curse or Config.ESP_Boss or Config.ESP_Players or Config.ESP_Material or Config.ESP_Shrines
        if not anyESP then
            for target in pairs(ESPCache) do
                removeESP(target)
            end
            task.wait(0.8)
        else
            local aliveKeys = {}
            local char, hrp = getMyChar()
            local myPos = hrp and hrp.Position

            if (Config.ESP_NPC or Config.ESP_Curse or Config.ESP_Boss) and myPos then
                local entities = getEntitiesFolder()
                if entities then
                    for _, model in ipairs(entities:GetChildren()) do
                        if model ~= char and model:IsA("Model") and not Players:GetPlayerFromCharacter(model) then
                            local r = getEntityRoot(model)
                            local hum = model:FindFirstChildOfClass("Humanoid")
                            local hp = hum and hum.Health or tonumber(model:GetAttribute("Health")) or 100
                            if r and not isDeadModel(model, hum) then
                                local isBoss = model:GetAttribute("Boss") ~= nil
                                    or model:GetAttribute("BossId") ~= nil
                                    or model:GetAttribute("ChallengeBoss") ~= nil
                                local faction = model:GetAttribute("Faction")
                                local isCurse = not isBoss and (model:GetAttribute("CurseKind") ~= nil
                                    or model:GetAttribute("CurseGrade") ~= nil
                                    or model:GetAttribute("Vengeful") ~= nil
                                    or model:GetAttribute("Curse") ~= nil
                                    or faction == "Curse")
                                local isNpc = not isBoss and not isCurse and not isCivilian(model)
                                if isBoss and Config.ESP_Boss then
                                    aliveKeys[model] = true
                                    local dist = math.floor((r.Position - myPos).Magnitude)
                                    ensureESP(model, r, string.format("[BOSS] %s [%dHP | %dm]", getDisplayName(model), math.floor(hp), dist), Color3.fromRGB(251, 113, 133))
                                elseif isCurse and Config.ESP_Curse then
                                    aliveKeys[model] = true
                                    local dist = math.floor((r.Position - myPos).Magnitude)
                                    ensureESP(model, r, string.format("%s [%dHP | %dm]", getDisplayName(model), math.floor(hp), dist), Color3.fromRGB(167, 139, 250))
                                elseif isNpc and Config.ESP_NPC then
                                    aliveKeys[model] = true
                                    local dist = math.floor((r.Position - myPos).Magnitude)
                                    ensureESP(model, r, string.format("%s [%dHP | %dm]", getDisplayName(model), math.floor(hp), dist), Color3.fromRGB(125, 211, 252))
                                end
                            end
                        end
                    end
                end
                if Config.ESP_NPC then
                    local setup = Workspace:FindFirstChild("Map") and Workspace.Map:FindFirstChild("Setup")
                    local kaisenFolder = setup and setup:FindFirstChild("Kaisen")
                    if kaisenFolder then
                        for _, npc in ipairs(kaisenFolder:GetDescendants()) do
                            if npc:IsA("Model") and not aliveKeys[npc] then
                                local r = getEntityRoot(npc)
                                if r then
                                    aliveKeys[npc] = true
                                    local dist = math.floor((r.Position - myPos).Magnitude)
                                    ensureESP(npc, r, string.format("NPC: %s [%dm]", getDisplayName(npc), dist), Color3.fromRGB(94, 234, 212))
                                end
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

            if Config.ESP_Material and myPos then
                local tNow = os.clock()
                if #Runtime.Loot.Items == 0 or (tNow - (Runtime.Loot.LastEspScanAt or 0) >= 1.6) then
                    Runtime.Loot.LastEspScanAt = tNow
                    Runtime.scanPlaceLootables()
                end
                for _, entry in ipairs(Runtime.Loot.Items) do
                    local tgt = entry.Object or entry.Root
                    if tgt and tgt.Parent and entry.Root and entry.Root.Parent then
                        if not entry.Prompt or entry.Prompt.Enabled then
                            aliveKeys[tgt] = true
                            local dist = math.floor((entry.Root.Position - myPos).Magnitude)
                            ensureESP(tgt, entry.Root, string.format("%s [%dm]", entry.Label, dist), Color3.fromRGB(134, 239, 172))
                        end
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
    Author = "",
    Folder = "ZeroSnow",
    Size = UDim2.fromOffset(680, 490),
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

Runtime.UI.PatchedGuis = setmetatable({}, { __mode = "k" })
Runtime.UI.Dropdowns = {}

function Runtime.patchScrollingContainer(sf)
    if not (sf and sf:IsA("ScrollingFrame")) then return end
    pcall(function()
        local layout = sf:FindFirstChildOfClass("UIListLayout")
        if layout and layout.FillDirection == Enum.FillDirection.Vertical then
            sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
            sf.ScrollingDirection = Enum.ScrollingDirection.Y
            sf.ScrollBarThickness = 4
            local pad = sf:FindFirstChildOfClass("UIPadding")
            if not pad then
                pad = Instance.new("UIPadding")
                pad.Parent = sf
            end
            if pad.PaddingBottom.Offset < 24 then
                pad.PaddingBottom = UDim.new(0, 24)
            end
            if pad.PaddingRight.Offset < 8 then
                pad.PaddingRight = UDim.new(0, 8)
            end
        end
    end)
end

function Runtime.patchDropdownElementGui(obj)
    if not (obj and obj.Parent) then return end
    pcall(function()
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            if obj.TextTruncate ~= Enum.TextTruncate.None then
                obj.TextTruncate = Enum.TextTruncate.None
            end
        elseif obj:IsA("ScrollingFrame") then
            Runtime.patchScrollingContainer(obj)
            local parentObj = obj.Parent
            if parentObj and parentObj:IsA("GuiObject") then
                local sc = parentObj:FindFirstChildOfClass("UISizeConstraint") or obj:FindFirstChildOfClass("UISizeConstraint")
                if sc then
                    sc.MaxSize = Vector2.new(math.max(sc.MaxSize.X, 460), math.max(sc.MaxSize.Y, 360))
                end
                local pName = string.lower(parentObj.Name)
                local oName = string.lower(obj.Name)
                local looksDropdown = string.find(pName, "dropdown", 1, true)
                    or string.find(pName, "menu", 1, true)
                    or string.find(oName, "menu", 1, true)
                    or string.find(oName, "dropdown", 1, true)
                    or (parentObj.Size.X.Scale == 0 and parentObj.Size.X.Offset >= 100 and parentObj.Size.X.Offset < 320 and obj:FindFirstChildOfClass("UIListLayout"))
                if looksDropdown and parentObj.Size.X.Scale == 0 and parentObj.Size.X.Offset > 60 and parentObj.Size.X.Offset < 330 then
                    parentObj.Size = UDim2.new(0, 330, parentObj.Size.Y.Scale, parentObj.Size.Y.Offset)
                end
            end
            for _, row in ipairs(obj:GetChildren()) do
                if row:IsA("GuiObject") and not row:IsA("UIListLayout") and not row:IsA("UIPadding") and not row:IsA("UICorner") and not row:IsA("UIStroke") then
                    if row.Size.Y.Scale == 0 and row.Size.Y.Offset > 0 and row.Size.Y.Offset < 32 then
                        row.Size = UDim2.new(row.Size.X.Scale, row.Size.X.Offset, 0, 32)
                    end
                    for _, sub in ipairs(row:GetDescendants()) do
                        if sub:IsA("TextLabel") or sub:IsA("TextButton") then
                            sub.TextTruncate = Enum.TextTruncate.None
                            sub.TextWrapped = false
                        end
                    end
                end
            end
        elseif obj:IsA("GuiButton") or obj:IsA("Frame") then
            local sx = obj.Size.X
            local sy = obj.Size.Y
            if sx.Scale == 0 and sx.Offset >= 115 and sx.Offset <= 215 and sy.Scale == 0 and sy.Offset >= 24 and sy.Offset <= 42 then
                local hasArrow = false
                local hasValText = false
                for _, c in ipairs(obj:GetDescendants()) do
                    if c:IsA("ImageLabel") and c.AbsoluteSize.X > 0 and c.AbsoluteSize.X <= 24 then
                        hasArrow = true
                    elseif c:IsA("TextLabel") and c.Text ~= "" then
                        hasValText = true
                        c.TextTruncate = Enum.TextTruncate.None
                        c.TextWrapped = false
                    end
                end
                if hasArrow or hasValText then
                    obj.Size = UDim2.new(0, 260, sy.Scale, sy.Offset)
                end
            end
        end
    end)
end

function Runtime.patchRegisteredDropdown(dd)
    if type(dd) ~= "table" then return end
    local visited = {}
    local function walk(tbl, depth)
        if depth > 2 or type(tbl) ~= "table" or visited[tbl] then return end
        visited[tbl] = true
        for _, v in pairs(tbl) do
            if typeof(v) == "Instance" then
                Runtime.patchDropdownElementGui(v)
                for _, sub in ipairs(v:GetDescendants()) do
                    Runtime.patchDropdownElementGui(sub)
                end
            elseif type(v) == "table" then
                walk(v, depth + 1)
            end
        end
    end
    pcall(walk, dd, 0)
end

function Runtime.registerDropdown(dd)
    if dd then
        table.insert(Runtime.UI.Dropdowns, dd)
        task.defer(function()
            Runtime.patchRegisteredDropdown(dd)
        end)
    end
    return dd
end

function Runtime.syncWindUIChrome()
    if not Running then return end
    local roots = {}
    if type(gethui) == "function" then
        local okG, g = pcall(gethui)
        if okG and g then table.insert(roots, g) end
    end
    pcall(function() table.insert(roots, safeService("CoreGui")) end)
    if PlayerGui then table.insert(roots, PlayerGui) end

    local function patchIconInstance(img)
        img.Image = MENU_ICON
        img.ImageColor3 = Color3.new(1, 1, 1)
        img.ImageTransparency = 0
        img.ImageRectSize = Vector2.zero
        img.ImageRectOffset = Vector2.zero
        img.ScaleType = Enum.ScaleType.Fit
        img.Visible = true
    end

    for _, root in ipairs(roots) do
        if root then
            pcall(function()
                for _, gui in ipairs(root:GetChildren()) do
                    if gui:IsA("ScreenGui") and gui.Name ~= "ZeroSnow_ESP" and gui.Name ~= "ZeroSnowFastTest" then
                        local hasMenuTitle = false
                        for _, desc in ipairs(gui:GetDescendants()) do
                            if desc:IsA("TextLabel") and desc.Text == MENU_TITLE then
                                hasMenuTitle = true
                            elseif IS_CUSTOM_IMAGE and desc:IsA("ImageLabel") and desc.Image == MENU_ICON then
                                patchIconInstance(desc)
                            end
                        end
                        if hasMenuTitle then
                            for _, desc in ipairs(gui:GetDescendants()) do
                                Runtime.patchDropdownElementGui(desc)
                                if desc:IsA("TextLabel") and desc.Text == MENU_TITLE and desc.Parent then
                                    local parent = desc.Parent
                                    for _, sib in ipairs(parent:GetChildren()) do
                                        if sib ~= desc and sib:IsA("TextLabel") and (sib.Text == "" or string.match(sib.Text, "^%s*$")) then
                                            sib.Visible = false
                                        elseif IS_CUSTOM_IMAGE and sib:IsA("ImageLabel") and sib.Name ~= "Shadow" and (sib.Image == "" or sib.Image == MENU_ICON) and sib.AbsoluteSize.X <= 64 then
                                            patchIconInstance(sib)
                                        end
                                    end
                                    if IS_CUSTOM_IMAGE and parent.Parent then
                                        for _, sib in ipairs(parent.Parent:GetChildren()) do
                                            if sib:IsA("ImageLabel") and sib.Name ~= "Shadow" and (sib.Image == "" or sib.Image == MENU_ICON) and sib.AbsoluteSize.X > 0 and sib.AbsoluteSize.X <= 64 then
                                                patchIconInstance(sib)
                                            end
                                        end
                                    end
                                end
                            end
                            if not Runtime.UI.PatchedGuis[gui] then
                                Runtime.UI.PatchedGuis[gui] = true
                                trackConn(gui.DescendantAdded:Connect(function(added)
                                    if not Running then return end
                                    task.defer(function()
                                        Runtime.patchDropdownElementGui(added)
                                    end)
                                end))
                            end
                        end
                    end
                end
            end)
        end
    end
    for _, dd in ipairs(Runtime.UI.Dropdowns) do
        Runtime.patchRegisteredDropdown(dd)
    end
end

task.defer(Runtime.syncWindUIChrome)
task.delay(0.35, Runtime.syncWindUIChrome)
task.delay(1.1, Runtime.syncWindUIChrome)

local function syncChargeOnAutomationOff()
    if not (Config.AutoFarmHostiles or Config.AutoBoss or Config.AutoRaid or Config.AutoJob or Config.AutoQuest or Config.AutoGradeSorcerer or Config.AutoGradeKiller or Config.AutoTenShadow) then
        Runtime.Combat.ActiveTarget = nil
        Runtime.Combat.ChargeUntil = 0
        releaseChargeIfActive()
    end
end

function Runtime.ensureValidOption(list, curVal, fallback)
    if type(list) == "table" and curVal ~= nil then
        for _, v in ipairs(list) do
            if tostring(v) == tostring(curVal) then
                return v
            end
        end
    end
    return fallback
end

Runtime.loadConfig()

Runtime.UI.FarmTab = Window:Tab({ Title = "Farm", Icon = "compass" })

Runtime.UI.QuestSec = Runtime.UI.FarmTab:Section({ Title = "Auto Quest", Opened = true })
Runtime.UI.QuestSec:Toggle({
    Title = "Auto Quest",
    Value = Config.AutoQuest,
    Callback = function(v)
        Config.AutoQuest = v
        syncChargeOnAutomationOff()
        Runtime.saveConfig()
    end,
})

Runtime.UI.JobSec = Runtime.UI.FarmTab:Section({ Title = "Auto Job", Opened = true })
Runtime.UI.JobSec:Toggle({
    Title = "Auto Job",
    Value = Config.AutoJob,
    Callback = function(v)
        Config.AutoJob = v
        syncChargeOnAutomationOff()
        Runtime.saveConfig()
    end,
})

Runtime.UI.FarmTab:Divider()

Runtime.UI.FarmSec = Runtime.UI.FarmTab:Section({ Title = "Auto Farm", Opened = true })
Runtime.UI.FarmSec:Toggle({
    Title = "Auto Farm",
    Value = Config.AutoFarmHostiles,
    Callback = function(v)
        Config.AutoFarmHostiles = v
        syncChargeOnAutomationOff()
        Runtime.saveConfig()
    end,
})
do
    local baseOpts = { "All Hostiles", "All Curses", "Curse Users & NPCs", "Bosses" }
    local seen = {}
    for _, o in ipairs(baseOpts) do seen[o] = true end
    local dyn = {}
    local ck = Runtime.Modules.CurseKinds
    if ck and type(ck.List) == "table" then
        for k, v in pairs(ck.List) do
            local nm = Runtime.toTitleCase((type(v) == "table" and (v.Name or v.Title)) or tostring(k))
            if nm ~= "" and not seen[nm] then
                seen[nm] = true
                table.insert(dyn, nm)
            end
        end
    end
    if type(Config.SelectedFarmMob) == "string" and Config.SelectedFarmMob ~= "" and not seen[Config.SelectedFarmMob] then
        seen[Config.SelectedFarmMob] = true
        table.insert(dyn, Config.SelectedFarmMob)
    end
    table.sort(dyn)
    for _, nm in ipairs(dyn) do table.insert(baseOpts, nm) end
    Runtime.Farm.Options = baseOpts
    Config.SelectedFarmMob = Runtime.ensureValidOption(Runtime.Farm.Options, Config.SelectedFarmMob, "All Hostiles")
end
Runtime.UI.FarmMobDropdown = Runtime.registerDropdown(Runtime.UI.FarmSec:Dropdown({
    Title = "Mob Selection",
    Values = Runtime.Farm.Options,
    Value = Config.SelectedFarmMob,
    Multi = false,
    Callback = function(v)
        Config.SelectedFarmMob = Runtime.pickSingleValue(v, "All Hostiles")
        Runtime.saveConfig()
    end,
}))

Runtime.UI.FarmTab:Divider()

Runtime.UI.LootSec = Runtime.UI.FarmTab:Section({ Title = "Auto Loot", Opened = true })
do
    local initialLootOpts = Runtime.buildLootCatalog()
    Config.SelectedLootItem = Runtime.ensureValidOption(initialLootOpts, Config.SelectedLootItem, "Loot Bag")
    Runtime.UI.LootSec:Toggle({
        Title = "Auto Loot",
        Value = Config.AutoCollectLoot,
        Callback = function(v)
            Config.AutoCollectLoot = v
            Runtime.saveConfig()
        end,
    })
    Runtime.UI.LootDropdown = Runtime.registerDropdown(Runtime.UI.LootSec:Dropdown({
        Title = "Material / Item Selection",
        Values = initialLootOpts,
        Value = Config.SelectedLootItem,
        Multi = false,
        Callback = function(v)
            Config.SelectedLootItem = Runtime.pickSingleValue(v, Config.SelectedLootItem)
            Runtime.saveConfig()
        end,
    }))
end

Runtime.UI.FarmTab:Divider()

Runtime.UI.RaidSec = Runtime.UI.FarmTab:Section({ Title = "Auto Raid", Opened = true })
Runtime.UI.AutoRaidToggle = Runtime.UI.RaidSec:Toggle({
    Title = "Auto Raid",
    Value = Config.AutoRaid,
    Callback = function(v)
        Config.AutoRaid = v
        syncChargeOnAutomationOff()
        Runtime.saveConfig()
    end,
})
do
    local raidZones = { "Ton Room", "Disciplinary Pit", "Cursed Warehouse" }
    Config.SelectedRaid = Runtime.ensureValidOption(raidZones, Config.SelectedRaid, "Ton Room")
    Runtime.registerDropdown(Runtime.UI.RaidSec:Dropdown({
        Title = "Raid Zone",
        Values = raidZones,
        Value = Config.SelectedRaid,
        Multi = false,
        Callback = function(v)
            Config.SelectedRaid = Runtime.pickSingleValue(v, "Ton Room")
            Runtime.saveConfig()
        end,
    }))
end
do
    local gradeLabels = { "4", "3", "2", "S1", "1", "SG" }
    local gradeToIndex = { ["4"] = 1, ["3"] = 2, ["2"] = 3, ["S1"] = 4, ["1"] = 5, ["SG"] = 6 }
    local curIdx = math.clamp(math.floor(tonumber(Config.RaidGrade) or 1), 1, 6)
    Runtime.registerDropdown(Runtime.UI.RaidSec:Dropdown({
        Title = "Grade",
        Values = gradeLabels,
        Value = gradeLabels[curIdx] or "4",
        Multi = false,
        Callback = function(v)
            local picked = Runtime.pickSingleValue(v, "4")
            Config.RaidGrade = gradeToIndex[picked] or 1
            Runtime.saveConfig()
        end,
    }))
end
Runtime.UI.RaidSec:Toggle({
    Title = "Auto Skip Wait",
    Value = Config.AutoSkipRaidWait,
    Callback = function(v)
        Config.AutoSkipRaidWait = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.RaidSec:Toggle({
    Title = "Auto Leave",
    Value = Config.AutoLeaveRaid,
    Callback = function(v)
        Config.AutoLeaveRaid = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.RaidSec:Button({
    Title = "Force Leave Raid",
    Icon = "log-out",
    Callback = function()
        Runtime.forceLeaveRaid()
    end,
})

Runtime.UI.FarmTab:Divider()

Runtime.UI.BossSec = Runtime.UI.FarmTab:Section({ Title = "Auto Boss", Opened = true })
Runtime.UI.BossStatusPara = Runtime.UI.BossSec:Paragraph({
    Title = "Live Boss Status",
    Desc = "Scanning Bosses...",
})
do
    local bossNames = {}
    for _, def in ipairs(Runtime.Boss.Defs) do
        table.insert(bossNames, Runtime.toTitleCase(def.Name))
    end
    Config.SelectedBoss = Runtime.ensureValidOption(bossNames, Config.SelectedBoss, bossNames[1] or "Choso")
    Runtime.registerDropdown(Runtime.UI.BossSec:Dropdown({
        Title = "Selection",
        Values = bossNames,
        Value = Config.SelectedBoss,
        Multi = false,
        Callback = function(v)
            Config.SelectedBoss = Runtime.pickSingleValue(v, Config.SelectedBoss)
            Runtime.saveConfig()
        end,
    }))
end
Runtime.UI.BossSec:Toggle({
    Title = "Auto Boss",
    Value = Config.AutoBoss,
    Callback = function(v)
        Config.AutoBoss = v
        syncChargeOnAutomationOff()
        Runtime.saveConfig()
    end,
})

Runtime.UI.CombatTab = Window:Tab({ Title = "Combat", Icon = "swords" })

Runtime.UI.ParrySec = Runtime.UI.CombatTab:Section({ Title = "Auto Parry", Opened = true })
Runtime.UI.ParrySec:Toggle({
    Title = "Auto Parry",
    Value = Config.AutoParry,
    Callback = function(v)
        Config.AutoParry = v
        syncAllAnimHooks()
        Runtime.saveConfig()
    end,
})

Runtime.UI.CombatTab:Divider()

Runtime.UI.EvadeSec = Runtime.UI.CombatTab:Section({ Title = "Low HP Evade", Opened = true })
Runtime.UI.EvadeSec:Toggle({
    Title = "Low HP Evade",
    Value = Config.LowHpEvade,
    Callback = function(v)
        Config.LowHpEvade = v
        if not v and Runtime.Combat.Evading then
            local char, hrp = getMyChar()
            local ret = Runtime.Combat.ReturnCF
            Runtime.Combat.Evading = false
            Runtime.Combat.EvadeBasePos = nil
            Runtime.Combat.ReturnCF = nil
            if char and hrp and typeof(ret) == "CFrame" then
                moveToCFrame(hrp, ret)
            end
        end
        Runtime.saveConfig()
    end,
})
Runtime.UI.EvadeSec:Slider({
    Title = "Evade Below HP (%)",
    Step = 5,
    Value = { Min = 5, Max = 95, Default = Config.LowHpThreshold },
    Callback = function(v)
        Config.LowHpThreshold = math.clamp(tonumber(v) or 35, 5, 95)
        Runtime.saveConfig()
    end,
})
Runtime.UI.EvadeSec:Slider({
    Title = "Resume At HP (%)",
    Step = 5,
    Value = { Min = 10, Max = 100, Default = Config.RecoverHpThreshold },
    Callback = function(v)
        Config.RecoverHpThreshold = math.clamp(tonumber(v) or 85, 10, 100)
        Runtime.saveConfig()
    end,
})
Runtime.UI.EvadeSec:Slider({
    Title = "Evade Height",
    Step = 10,
    Value = { Min = 40, Max = 300, Default = Config.LowHpHeight },
    Callback = function(v)
        Config.LowHpHeight = math.clamp(tonumber(v) or 120, 40, 300)
        Runtime.saveConfig()
    end,
})

Runtime.UI.VisualTab = Window:Tab({ Title = "Visual", Icon = "eye" })

Runtime.UI.ESPSec = Runtime.UI.VisualTab:Section({ Title = "ESP", Opened = true })
Runtime.UI.ESPSec:Toggle({
    Title = "ESP NPC",
    Value = Config.ESP_NPC,
    Callback = function(v)
        Config.ESP_NPC = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.ESPSec:Toggle({
    Title = "ESP Curse",
    Value = Config.ESP_Curse,
    Callback = function(v)
        Config.ESP_Curse = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.ESPSec:Toggle({
    Title = "ESP Boss",
    Value = Config.ESP_Boss,
    Callback = function(v)
        Config.ESP_Boss = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.ESPSec:Toggle({
    Title = "ESP Player",
    Value = Config.ESP_Players,
    Callback = function(v)
        Config.ESP_Players = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.ESPSec:Toggle({
    Title = "ESP Material",
    Value = Config.ESP_Material,
    Callback = function(v)
        Config.ESP_Material = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.ESPSec:Toggle({
    Title = "ESP Shrine",
    Value = Config.ESP_Shrines,
    Callback = function(v)
        Config.ESP_Shrines = v
        Runtime.saveConfig()
    end,
})

Runtime.UI.VisualTab:Divider()

Runtime.UI.DisplaySec = Runtime.UI.VisualTab:Section({ Title = "Display & Effects", Opened = true })
Runtime.UI.DisplaySec:Toggle({
    Title = "Low-FX / FPS Boost",
    Desc = "Disables Heavy Particles & Global Shadows For Smoother Mobile FPS.",
    Value = Config.LowFXMode,
    Callback = function(v)
        Config.LowFXMode = v
        toggleLowFX(v)
        Runtime.saveConfig()
    end,
})
Runtime.UI.DisplaySec:Toggle({
    Title = "No Fog & Clear Vision",
    Desc = "Removes Map Fog, Atmosphere Haze, And WorldFocus Blur.",
    Value = Config.NoFog,
    Callback = function(v)
        Config.NoFog = v
        Runtime.setNoFog(v)
        Runtime.saveConfig()
    end,
})

Runtime.UI.MiscTab = Window:Tab({ Title = "Misc", Icon = "sliders-horizontal" })

Runtime.UI.MoveSec = Runtime.UI.MiscTab:Section({ Title = "Movement", Opened = true })
Runtime.UI.MoveSec:Toggle({
    Title = "Walkspeed",
    Value = Config.WalkSpeedEnabled,
    Callback = function(v)
        Config.WalkSpeedEnabled = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.MoveSec:Slider({
    Title = "Walkspeed",
    Step = 1,
    Value = { Min = 16, Max = 100, Default = Config.WalkSpeedValue },
    Callback = function(v)
        Config.WalkSpeedValue = tonumber(v) or 28
        Runtime.saveConfig()
    end,
})
Runtime.UI.MoveSec:Toggle({
    Title = "Jump",
    Value = Config.JumpPowerEnabled,
    Callback = function(v)
        Config.JumpPowerEnabled = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.MoveSec:Slider({
    Title = "Jump",
    Step = 2,
    Value = { Min = 50, Max = 160, Default = Config.JumpPowerValue },
    Callback = function(v)
        Config.JumpPowerValue = tonumber(v) or 65
        Runtime.saveConfig()
    end,
})
Runtime.UI.MoveSec:Toggle({
    Title = "Infinite Air Jump",
    Value = Config.InfiniteAirJump,
    Callback = function(v)
        Config.InfiniteAirJump = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.MoveSec:Toggle({
    Title = "Noclip",
    Value = Config.Noclip,
    Callback = function(v)
        Config.Noclip = v
        Runtime.saveConfig()
    end,
})

Runtime.UI.MiscTab:Divider()

Runtime.UI.StatsSec = Runtime.UI.MiscTab:Section({ Title = "Auto Stats", Opened = true })
Runtime.UI.StatsSec:Toggle({
    Title = "Auto Stats",
    Value = Config.AutoStats,
    Callback = function(v)
        Config.AutoStats = v
        Runtime.saveConfig()
    end,
})
Runtime.registerDropdown(Runtime.UI.StatsSec:Dropdown({
    Title = "Selection",
    Values = { "Strength", "Defense", "Agility", "Intelligence", "Output", "Barrier", "Reserves" },
    Value = Config.SelectedStats,
    Multi = true,
    AllowNone = true,
    Callback = function(v)
        Config.SelectedStats = Runtime.normalizeSelection(v, { "Strength" })
        Runtime.saveConfig()
    end,
}))

Runtime.UI.MiscTab:Divider()

Runtime.UI.TeleportSec = Runtime.UI.MiscTab:Section({ Title = "Location Teleport", Opened = true })
do
    local tpCats = { "All Locations", "Key Places", "Shrines", "Bosses", "Raids", "Shops & Services" }
    Config.TeleportCategory = Runtime.ensureValidOption(tpCats, Config.TeleportCategory, "All Locations")
    local tpLabels = Runtime.buildTeleportCatalog()
    Config.TeleportTarget = Runtime.ensureValidOption(tpLabels, Config.TeleportTarget, tpLabels[1] or "")

    Runtime.registerDropdown(Runtime.UI.TeleportSec:Dropdown({
        Title = "Map Location",
        Values = tpCats,
        Value = Config.TeleportCategory,
        Multi = false,
        Callback = function(v)
            Config.TeleportCategory = Runtime.pickSingleValue(v, "All Locations")
            Runtime.refreshTeleportUI(false)
            Runtime.saveConfig()
        end,
    }))

    Runtime.UI.TpDropdown = Runtime.registerDropdown(Runtime.UI.TeleportSec:Dropdown({
        Title = "Location",
        Values = tpLabels,
        Value = Config.TeleportTarget,
        Multi = false,
        Callback = function(v)
            Config.TeleportTarget = Runtime.pickSingleValue(v, Config.TeleportTarget)
            Runtime.saveConfig()
        end,
    }))

    Runtime.UI.TeleportSec:Button({
        Title = "Teleport Location",
        Icon = "map-pin",
        Callback = function()
            local pos = Runtime.Teleport.ByLabel[Config.TeleportTarget]
            if pos then
                Runtime.teleportToPosition(pos)
            end
        end,
    })

    Runtime.UI.TeleportSec:Button({
        Title = "Refresh",
        Icon = "refresh-cw",
        Callback = function()
            Runtime.refreshTeleportUI(true)
        end,
    })
end

Runtime.UI.MiscTab:Divider()

Runtime.UI.SystemSec = Runtime.UI.MiscTab:Section({ Title = "System", Opened = true })
Runtime.UI.SystemSec:Toggle({
    Title = "Anti-AFK",
    Value = Config.AntiAFK,
    Callback = function(v)
        Config.AntiAFK = v
        Runtime.saveConfig()
    end,
})
Runtime.UI.SystemSec:Keybind({
    Title = "Menu Toggle Keybind",
    Value = Enum.KeyCode[Config.MenuKey] or Enum.KeyCode.RightShift,
    Callback = function(key)
        pcall(function()
            if typeof(key) == "EnumItem" then
                Config.MenuKey = key.Name
                Window:SetToggleKey(key)
                Runtime.saveConfig()
            elseif type(key) == "string" and Enum.KeyCode[key] then
                Config.MenuKey = key
                Window:SetToggleKey(Enum.KeyCode[key])
                Runtime.saveConfig()
            end
        end)
    end,
})
Runtime.UI.SystemSec:Button({
    Title = "Rejoin Server",
    Icon = "rotate-ccw",
    Callback = function()
        pcall(Runtime.writeSettingsNow)
        pcall(function()
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        end)
    end,
})
Runtime.UI.SystemSec:Button({
    Title = "Unload ZeroSnow",
    Icon = "power",
    Callback = function()
        if UnloadFn then UnloadFn() end
    end,
})

Runtime.UI.GradeTab = Window:Tab({ Title = "Grade", Icon = "award" })
Runtime.UI.GradeSec = Runtime.UI.GradeTab:Section({ Title = "Grade", Opened = true })
Runtime.UI.SorcererGradeToggle = Runtime.UI.GradeSec:Toggle({
    Title = "Jujutsu Sorcerer",
    Value = Config.AutoGradeSorcerer,
    Callback = function(v)
        Config.AutoGradeSorcerer = v
        if v and Config.AutoGradeKiller then
            Config.AutoGradeKiller = false
            if Runtime.UI.KillerGradeToggle and Runtime.UI.KillerGradeToggle.Set then
                pcall(function() Runtime.UI.KillerGradeToggle:Set(false) end)
            end
        end
        syncChargeOnAutomationOff()
        Runtime.saveConfig()
    end,
})
Runtime.UI.KillerGradeToggle = Runtime.UI.GradeSec:Toggle({
    Title = "Killer Sorcerer",
    Value = Config.AutoGradeKiller,
    Callback = function(v)
        Config.AutoGradeKiller = v
        if v and Config.AutoGradeSorcerer then
            Config.AutoGradeSorcerer = false
            if Runtime.UI.SorcererGradeToggle and Runtime.UI.SorcererGradeToggle.Set then
                pcall(function() Runtime.UI.SorcererGradeToggle:Set(false) end)
            end
        end
        syncChargeOnAutomationOff()
        Runtime.saveConfig()
    end,
})

Runtime.UI.TenShadowTab = Window:Tab({ Title = "Ten Shadow", Icon = "moon" })
Runtime.UI.TenShadowSec = Runtime.UI.TenShadowTab:Section({ Title = "Ten Shadow", Opened = true })
Runtime.UI.TenShadowSec:Toggle({
    Title = "Ten Shadow",
    Value = Config.AutoTenShadow,
    Callback = function(v)
        Config.AutoTenShadow = v
        syncChargeOnAutomationOff()
        Runtime.saveConfig()
    end,
})
do
    local tsList = { "Auto Next", "Toad", "Rabbit Escape", "Nue", "Great Serpent", "Piercing Ox", "Round Deer", "Max Elephant", "Mahoraga" }
    Config.SelectedShikigami = Runtime.ensureValidOption(tsList, Config.SelectedShikigami, "Auto Next")
    Runtime.registerDropdown(Runtime.UI.TenShadowSec:Dropdown({
        Title = "Target Shikigami",
        Values = tsList,
        Value = Config.SelectedShikigami,
        Multi = false,
        Callback = function(v)
            Config.SelectedShikigami = Runtime.pickSingleValue(v, "Auto Next")
            Runtime.saveConfig()
        end,
    }))
end

Runtime.Settings.Ready = true
if Config.AutoParry then
    syncAllAnimHooks()
end
if Config.LowFXMode then
    toggleLowFX(true)
end
if Config.NoFog then
    Runtime.setNoFog(true)
end
pcall(function()
    if type(Config.MenuKey) == "string" and Enum.KeyCode[Config.MenuKey] then
        Window:SetToggleKey(Enum.KeyCode[Config.MenuKey])
    end
end)

UnloadFn = function()
    if not Running then return end
    Running = false
    pcall(Runtime.writeSettingsNow)

    for _, conn in ipairs(Connections) do
        pcall(function() conn:Disconnect() end)
    end
    table.clear(Connections)

    clearWatcherConns()
    resetParryState()
    if type(_env.ZeroSnowClashState) == "table" then
        _env.ZeroSnowClashState.Active = false
        table.clear(_env.ZeroSnowClashState.Pending)
        table.clear(_env.ZeroSnowClashState.Sent)
    end
    Runtime.Clash.BusyUntil = 0
    table.clear(Runtime.Clash.Pendings)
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
        Content = "ZeroSnow Loaded! Optimized For DeltaX & Calamity.",
        Icon = MENU_ICON,
        Duration = 3,
    })
end)
