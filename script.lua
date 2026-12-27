local env = (getgenv and getgenv()) or _G
if env._SakuraStandHub and type(env._SakuraStandHub.Cleanup) == "function" then
	pcall(env._SakuraStandHub.Cleanup)
end

local function safeService(name)
	local svc = game:GetService(name)
	if cloneref then
		local ok, ref = pcall(cloneref, svc)
		if ok and ref then
			return ref
		end
	end
	return svc
end

local Players = safeService("Players")
local Workspace = safeService("Workspace")
local ReplicatedStorage = safeService("ReplicatedStorage")
local RunService = safeService("RunService")
local CoreGui = safeService("CoreGui")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

local Capabilities = {
	FirePrompt = type(fireproximityprompt) == "function",
	FireClick = type(fireclickdetector) == "function",
	FireTouch = type(firetouchinterest) == "function",
	Drawing = (function()
		local ok = pcall(function()
			local l = Drawing.new("Line")
			l.Visible = false
			l:Remove()
		end)
		return ok
	end)(),
	GetHui = type(gethui) == "function",
}

local State = {
	Running = true,
	Connections = {},
	Drawings = {},
	EspGui = nil,
	BillboardFolder = nil,
	HighlightFolder = nil,
	HighlightPool = {},
	EspEntries = {},
	LootCooldowns = setmetatable({}, { __mode = "k" }),
	LootAttempts = setmetatable({}, { __mode = "k" }),
	Window = nil,
	NpcRecords = {},
	LocationRecords = {},
	QuestRecords = {},
	RefreshingNpc = false,
	RefreshingLocation = false,
	RefreshingQuest = false,
}

local Config = {
	AutoLoot = false,
	LootItems = true,
	LootMaterials = true,
	LootBoxes = false,
	LootDirtPatches = false,
	LootNichirinOres = false,
	LootEggs = false,
	LootNewLoca = false,
	LootFilterMode = "Categories Only",
	LootWhitelist = {},
	CustomFilterText = "",
	CustomKeywords = {},
	AutoReturn = true,
	LootDelay = 0.25,
	LootMaxRange = 0,
	SelectedNpc = nil,
	UseFastTravel = true,
	HideUnsafeLocations = true,
	SelectedLocation = nil,
	SelectedQuest = nil,
	AutoTeleportQuest = false,
	EspEnabled = false,
	EspPlayers = true,
	EspBosses = true,
	EspMobs = false,
	EspHideDummies = true,
	EspNpcs = false,
	EspItems = true,
	EspMaterials = false,
	EspNodes = false,
	EspWhitelistOnly = false,
	EspQuests = true,
	EspHighlights = true,
	EspTracers = false,
	EspMaxDistance = 5000,
	EspTextSize = 13,
	Colors = {
		Player = Color3.fromRGB(80, 200, 255),
		Boss = Color3.fromRGB(255, 70, 90),
		Mob = Color3.fromRGB(255, 165, 70),
		NPC = Color3.fromRGB(165, 255, 120),
		Item = Color3.fromRGB(90, 255, 180),
		Material = Color3.fromRGB(205, 145, 255),
		Node = Color3.fromRGB(255, 225, 95),
		Quest = Color3.fromRGB(255, 255, 90),
	},
}

local Catalog = {}

do
	local materials = {
		"Scarlet Crimson Iron Sand",
		"Scarlet Crimson Ore",
		"Soul Wood",
		"Magic Ore",
		"Magic Crystal",
		"Crystal Shard",
		"Smoldering Fragment",
		"Singularity Essence",
		"Busoshoku Essence",
		"Immersion Shard",
		"Hollow Ember",
		"Meteorite",
		"24-Carat Diamond",
		"Natural Raw Amethyst Geode",
		"Sugar Sapphire",
		"Metallic Gold Performance Paper",
		"10k-ton Alloy steel",
		"10k-ton Cement",
		"Alloy Steel",
		"Premium Grade Cement",
		"Amrita Drop",
		"Shattered Arrow",
		"Shattered Hollow Soul",
		"Cracked Mask",
		"Gillian's Nose",
		"Cursed Eye",
		"Christmas Ornament",
		"Half Human Soul",
		"Half Overwrite Soul",
		"Human & Overwrite Soul",
		"Soul Capsule",
		"Half Monster Soul",
		"Human & Monster Soul",
		"Soul of Acerola",
		"Soul of Winter Time",
		"Soul of Summer Time",
		"Soul of Astolfo",
		"Soul of an Arbiter",
		"Soul of Carrot",
		"Soul of Herrscher of Human Ego",
		"Soul of Herrscher of Flamescion",
		"Soul of Rainy Time",
		"Soul of Nokotan",
		"Soul of The Red Mist",
		"Fragment of Captain Rampage",
		"Fragment of D6",
		"Fragment of the Crimson Eclipse",
		"Fragment of [REDACTED]",
		"Fragment of The Force",
		"Fragment of Mita",
		"Undying Flame",
		"Azael Horn",
		"Frigid Prism",
		"Sukuna's Cursed Finger",
		"OA's Grace",
		"That guy's Hair",
		"Kujo's Hat",
		"Dio's Bone",
		"Cortex Support",
		"Tech Monitor",
		"Cyan Cyberdeck",
		"Crimson Cyberdeck",
		"Muzan's Blood",
		"Compass Needle Pin",
		"Chxmei's Grace",
		"One For All's Grace",
		"Death Painting",
		"Holy Nail of Helena",
		"Higanbana",
		"Hair Coupon",
		"Big Brother's Glasses",
		"Hair Product",
		"Salmon",
		"Tuna",
		"Cod",
		"Carrot",
		"Rib Eye",
		"Meat",
		"Delicious Meat",
		"Monosodium Glutamate",
		"Monosodium Glutamate Syrup (Pasteurized)",
		"Alternate Universe Honey",
		"Vampire User Meat",
		"The World User Meat",
		"Sukuna Meat",
		"Lesser Demon Meat",
		"Kokushibo User Meat",
		"Kaneki User Meat",
		"Dullahan User Meat",
		"Dracula User Meat",
		"Alucard User Meat",
		"Akaza User Meat",
	}

	local items = {
		"Arrow",
		"Requiem Arrow",
		"Evil Stand Arrow",
		"Lucky Arrow?",
		"Use",
		"Rokakaka",
		"Locacaca 6251",
		"Stone Mask",
		"Troll Mask",
		"Perception Blocking Mask",
		"Hamon Manual",
		"Spin Manual",
		"Saiba Manual",
		"Soryu Style Manual",
		"Dio's Diary",
		"Mochi Mochi Devil Fruit",
		"Bomu Bomu Devil Fruit",
		"Bari Bari Devil Fruit",
		"Mero Mero Devil Fruit",
		"Nikyu Nikyu Devil Fruit",
		"Hie Hie Devil Fruit",
		"Conqueror's Will",
		"Will of Fate",
		"Hollow Bait",
		"Green Elixir",
		"Red Elixir",
		"Blue Elixir",
		"Hogyoku Fragment",
		"Incomplete Hogyoku",
		"Complete Hogyoku",
		"True Hogyoku",
		"Cracked Hog",
		"Book of Vengeance (Ricardo)",
		"Bamboo Hat Kim's Blade",
		"Mysterious Camera",
		"Stop Sign",
		"Haunted Sword",
		"Edge of the Elegant Saber",
		"Chain of A Thousand Miles",
		"Split Soul Katana",
		"Inverted Spear of Heaven",
		"Axe and Mace",
		"Akimbo Pistols",
		"Combat Knife",
		"Dual Blades",
		"Abstract Greatsword",
		"Lance",
		"Silver Hammer",
		"Katana",
		"Umbral Blade",
		"Gloves of Black Silence",
		"Mimicry",
		"Tiantui Star's Blade",
		"Nichirin Katana",
		"ClassicOGSword",
		"Fishing Rod",
		"Killaura",
		"Old Staff",
		"Flamme\226\128\153s Grimoire",
		"Flamme\226\128\153s Grimoire (Fake)",
		"Meditate",
		"European Embroidery Scissors",
		"European Embroidery Scrissors",
		"Rusted Sword",
		"Hardblood Lance",
		"Excalibur",
		"Ancient Sealed Blade",
		"Building Tools",
		"Holly Wreath",
		"Santa's Hat",
		"E.G.O Solemn Lament",
		"E.G.O Gold Rush",
		"E.G.O Justitia",
		"E.G.O Paradise Lost",
		"E.G.O Twilight",
		"E.G.O Mimicry",
		"E.G.O Lamp",
		"E.G.O Da Capo",
		"E.G.O Magic Bullet",
		"E.G.O Smile",
		"Easter Egg",
		"Golden Egg",
		"Silver Egg",
		"Egg of Eight",
		"Egg of The Hunt",
		"Egg of the Sailor Paladin",
		"Egg of All-Consuming Darkness",
		"Chest Key",
		"Barrel",
		"Present",
		"Bag of Presents",
		"Arasaka Suitcase",
		"Pandora's Box",
		"Caja de Caballos",
		"Mr. President Guild Base",
		"Midknight's Invitation",
		"Library Invitation",
		"Blue Lock Invitation",
		"Gold Ship's Ticket",
		"Satono Diamond's Ticket",
		"Agnes Tachyon's Ticket",
		"Love Letter",
		"Death Certificate",
		"Epic of Gilgamesh",
		"Key of the King's Law",
		"Cooking Guide Book",
		"Wired Earphones",
		"Auddy Keychain",
		"{Item_ID}[047]",
		"Marshmallow",
		"Candy Cane",
		"Hot Chocolate",
		"SFC Bucket",
		"SFC Drumstick",
		"SFC Spooky Burger",
		"Gourmet Meal",
		"Sakura King Curry Set",
		"Dubai Chocolate",
		"Matcha Latte",
		"Ultra Premium BBQ Meat",
		"Ultra Secret Super Secret Premium BBQ Meat",
		"Super Premium BBQ Meat",
		"Secret Premium BBQ Meat",
		"Testing Burger",
	}

	local materialSet = {}
	for _, name in ipairs(materials) do
		materialSet[name] = true
		materialSet[name:lower()] = true
	end
	Catalog.MaterialSet = materialSet

	local allLootNames = {}
	local seen = {}
	local function addLootName(name)
		if name ~= "" and not seen[name] then
			seen[name] = true
			table.insert(allLootNames, name)
		end
	end

	for _, name in ipairs({ "Box", "DirtPatch", "NichirinOres", "Easter Egg", "New Locacaca" }) do
		addLootName(name)
	end
	for _, name in ipairs(items) do
		addLootName(name)
	end
	for _, name in ipairs(materials) do
		addLootName(name)
	end

	local itemNamesFolder = ReplicatedStorage:FindFirstChild("ItemNames")
	if itemNamesFolder then
		for _, child in ipairs(itemNamesFolder:GetChildren()) do
			local val = (child:IsA("StringValue") and child.Value ~= "" and child.Value) or child.Name
			addLootName(val)
		end
	end
	table.sort(allLootNames)
	Catalog.AllLootNames = allLootNames

	Catalog.MaterialPatterns = {
		"ore",
		"iron sand",
		"wood",
		"crystal",
		"fragment",
		"shard",
		"soul",
		"cement",
		"alloy steel",
		"essence",
		"user meat",
		"sukuna meat",
		"ember",
		"geode",
		"sapphire",
		"glutamate",
		"honey",
		"amrita",
		"nose",
		"cursed eye",
		"cracked mask",
		"shattered arrow",
	}

	Catalog.DummyExact = {
		TestProgress = true,
		MaxProg = true,
		CrashDummy = true,
	}

	Catalog.MobExact = {
		Bandit = true,
		Thug = true,
		["Weak Thug"] = true,
		Fishbone = true,
		Menos = true,
		MenosWeak = true,
		Adjuchas = true,
		["Frog Hollow"] = true,
		["Glutton Curse"] = true,
		["Mosquito Curse"] = true,
		["Spider Curse"] = true,
		["Space Curse"] = true,
		["Contorted Curse"] = true,
		Monkey = true,
		Dog = true,
		Cat = true,
		["Dog Stone"] = true,
		["Blade Lineage Swordsman"] = true,
	}

	Catalog.MobPrefixes = {
		"BanditPatch",
		"ThugPatch",
		"Paper Curse",
		"dogGear",
		"Zen'in Member",
	}

	local bossSet = {}
	local bossFolder = ReplicatedStorage:FindFirstChild("BossNames")
	if bossFolder then
		for _, child in ipairs(bossFolder:GetChildren()) do
			local val = (child:IsA("StringValue") and child.Value ~= "" and child.Value) or child.Name
			bossSet[val] = true
		end
	end
	Catalog.BossSet = bossSet

	local standNames = {}
	local okStand, modStand = pcall(function()
		return require(ReplicatedStorage.Shared.Framework.StandName)
	end)
	if okStand and type(modStand) == "table" then
		standNames = modStand
	end
	Catalog.StandNames = standNames

	Catalog.QuestNpcMap = {
		[1] = "Hikarishi_XL",
		[4] = "Blacko_Coffee",
		[5] = "Hikarishi_XL",
		[6] = "Kuzma",
		[7] = "Gojo",
		[16] = "NameClan",
		[22] = "Geto",
		[23] = "N4Animation",
		[24] = "N4Animation",
		[25] = "N4Animation",
		[28] = "Kisuke",
		[29] = "Olivier",
		[30] = "Harold",
		[31] = "AMM",
		[32] = "Olivier",
		[33] = "Eyegonis",
		[34] = "Aizen",
		[43] = "Aizen",
		[44] = "Carmen",
		[50] = "Kusakabe",
		[53] = "Turbo Granny",
		[55] = "Library Book",
		[56] = "Library Book",
		[58] = "Library Book",
		[61] = "buttersky20000",
		[65] = "Auddy",
		[66] = "KFCKuzma",
		[67] = "CragBlock",
		[69] = "King Bon",
		[70] = "Ego",
		[72] = "Isagi",
		[73] = "Isagi",
		[74] = "Silver Fang",
		[76] = "Syanyte",
		[79] = "Syanyte",
		[81] = "Dast",
		[86] = "Muzan",
		[88] = "Nok",
		[92] = "Kungmeksu123",
		[95] = "Aizen",
		[105] = "Kisuke",
		[106] = "Underworld Prince of Darkness",
		[109] = "Hika",
		[117] = "MaskedOwner",
		[123] = "evilfreehotdogeveryday",
		[128] = "Naobitoi Zen'in",
		[138] = "The Boss",
		[139] = "The Boss",
		[141] = "The Boss",
		[142] = "The Boss",
		[143] = "The Boss",
		[144] = "The Boss",
		[145] = "The Boss",
		[147] = "Job Board",
		[148] = "Job Board",
		[149] = "Job Board",
		[150] = "Job Board",
		[151] = "Job Board",
		[152] = "Mochi_Tanaphon",
		[154] = "Aizen",
		[157] = "Aizen",
		[159] = "Wandering Blade Seo",
		[162] = "AMM",
	}
end

local Runtime = {}

function Runtime.TrackConnection(conn)
	if conn then
		table.insert(State.Connections, conn)
	end
	return conn
end

function Runtime.IsPlayed()
	local data = LocalPlayer:FindFirstChild("Data")
	local played = data and data:FindFirstChild("Played")
	return played ~= nil and played.Value == true
end

function Runtime.GetCharacterParts()
	local char = LocalPlayer.Character
	if not char or not char:IsDescendantOf(Workspace) then
		return nil, nil, nil
	end
	local cdValues = char:FindFirstChild("CDValues")
	if cdValues and cdValues:FindFirstChild("InSanityRoom") then
		return nil, nil, nil
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
	if not hum or hum.Health <= 0 or not hrp or not hrp:IsA("BasePart") then
		return nil, nil, nil
	end
	return char, hrp, hum
end

function Runtime.IsPilotActive(char)
	local cdValues = char and char:FindFirstChild("CDValues")
	return cdValues ~= nil and cdValues:FindFirstChild("Pilot") ~= nil
end

function Runtime.GetTargetPositionAndCFrame(obj)
	if not obj or not obj:IsDescendantOf(Workspace) then
		return nil, nil
	end
	if obj:IsA("Attachment") then
		local pos = obj.WorldPosition
		return pos, CFrame.new(pos)
	end
	if obj:IsA("BasePart") then
		return obj.Position, obj.CFrame
	end
	if obj:IsA("Tool") then
		local part = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart", true)
		if part then
			return part.Position, part.CFrame
		end
	end
	if obj:IsA("Model") then
		local part = obj.PrimaryPart
			or obj:FindFirstChild("HumanoidRootPart")
			or obj:FindFirstChild("Head")
			or obj:FindFirstChildWhichIsA("BasePart", true)
		if part then
			return part.Position, part.CFrame
		end
		local ok, pivot = pcall(obj.GetPivot, obj)
		if ok and typeof(pivot) == "CFrame" then
			return pivot.Position, pivot
		end
	end
	local anyPart = obj:FindFirstChildWhichIsA("BasePart", true)
	if anyPart then
		return anyPart.Position, anyPart.CFrame
	end
	return nil, nil
end

function Runtime.SafeTeleportCFrame(targetCF, yOffset)
	if not Runtime.IsPlayed() then
		return false
	end
	local _, hrp, hum = Runtime.GetCharacterParts()
	if not hrp or not hum then
		return false
	end
	if hum.Sit then
		hum.Sit = false
		task.wait()
		if not hrp.Parent or not hrp:IsDescendantOf(Workspace) or hum.Health <= 0 then
			return false
		end
	end
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
	local dest = targetCF + Vector3.new(0, yOffset or 3, 0)
	hrp.CFrame = dest
	task.wait()
	if hrp.Parent then
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
	end
	return true
end

function Runtime.GetPlayerStandName(player)
	local data = player and player:FindFirstChild("Data")
	local standVal = data and data:FindFirstChild("Stand")
	if not standVal then
		return "None"
	end
	local raw = standVal.Value
	if type(raw) == "number" then
		return Catalog.StandNames[raw] or tostring(raw)
	end
	local num = tonumber(raw)
	if num and Catalog.StandNames[num] then
		return Catalog.StandNames[num]
	end
	return tostring(raw)
end

function Runtime.ClassifyEntity(model)
	if not model or not model:IsA("Model") then
		return nil
	end
	local plr = Players:GetPlayerFromCharacter(model)
	if plr then
		return "Player"
	end
	local name = model.Name
	local lower = name:lower()
	if Catalog.DummyExact[name] or lower:find("dummy", 1, true) then
		return "Dummy"
	end
	if Catalog.MobExact[name] then
		return "Mob"
	end
	for _, prefix in ipairs(Catalog.MobPrefixes) do
		if name:sub(1, #prefix) == prefix then
			return "Mob"
		end
	end
	local hum = model:FindFirstChildOfClass("Humanoid")
	if hum and hum.MaxHealth >= 3000 then
		return "Boss"
	end
	if Catalog.BossSet[name] then
		return "Boss"
	end
	return "Mob"
end

function Runtime.IsMaterialName(name)
	if not name or name == "" then
		return false
	end
	if Catalog.MaterialSet[name] or Catalog.MaterialSet[name:lower()] then
		return true
	end
	local lower = name:lower()
	for _, pat in ipairs(Catalog.MaterialPatterns) do
		if lower:find(pat, 1, true) then
			return true
		end
	end
	return false
end

function Runtime.MatchesCustomFilter(itemName)
	local lowerName = itemName:lower()
	if Config.LootWhitelist[itemName] or Config.LootWhitelist[lowerName] then
		return true
	end
	for _, kw in ipairs(Config.CustomKeywords) do
		if kw ~= "" and (lowerName == kw or lowerName:find(kw, 1, true)) then
			return true
		end
	end
	return false
end

local Loot = {}

do
	local function isExcludedPrompt(prompt, obj)
		if not prompt then
			return false
		end
		if prompt.ActionText == "Trash Can" or prompt.ObjectText == "Clean Inventory" then
			return true
		end
		local mapFolder = Workspace:FindFirstChild("Map")
		local newSakura = mapFolder and mapFolder:FindFirstChild("NewSakura")
		local theMap = newSakura and newSakura:FindFirstChild("TheMap")
		if theMap then
			local bins = theMap:FindFirstChild("All bins")
			local props = theMap:FindFirstChild("All Props")
			if (bins and prompt:IsDescendantOf(bins)) or (props and prompt:IsDescendantOf(props)) then
				return true
			end
		end
		local nothingThere = mapFolder and mapFolder:FindFirstChild("NothingThere")
		local sword = nothingThere and nothingThere:FindFirstChild("Sword")
		if sword and (obj == sword or prompt:IsDescendantOf(sword)) then
			return true
		end
		return false
	end

	local genericNames = {
		Part = true,
		Model = true,
		MeshPart = true,
		UnionOperation = true,
		Egg = true,
		NewLoca = true,
	}

	function Loot.ResolveTarget(obj, forceKind)
		if not obj or not obj:IsDescendantOf(Workspace) then
			return nil
		end
		local prompt = obj:IsA("ProximityPrompt") and obj or obj:FindFirstChildWhichIsA("ProximityPrompt", true)
		local clickDetector = obj:FindFirstChildWhichIsA("ClickDetector", true)
		local touchPart = nil
		if obj:IsA("Tool") then
			touchPart = obj:FindFirstChild("Handle") or obj:FindFirstChildWhichIsA("BasePart", true)
		else
			local touchTrans = obj:FindFirstChildWhichIsA("TouchTransmitter", true)
			if touchTrans and touchTrans.Parent and touchTrans.Parent:IsA("BasePart") then
				touchPart = touchTrans.Parent
			end
		end

		if not prompt and not clickDetector and not touchPart then
			return nil
		end
		if isExcludedPrompt(prompt, obj) then
			return nil
		end

		local objName = obj.Name
		local promptObjText = prompt and prompt.ObjectText or ""
		local kind = forceKind
		local displayName = objName

		if not kind then
			if objName == "Box" or promptObjText == "Box" then
				kind = "NodeBox"
				displayName = "Box"
			elseif objName == "DirtPatch" or promptObjText == "Treasure Spot" then
				kind = "NodeDirt"
				displayName = "DirtPatch"
			elseif objName == "NichirinOres" then
				kind = "NodeOre"
				displayName = "NichirinOres"
			elseif objName == "NewLoca" or promptObjText == "New Locacaca" then
				kind = "NodeNewLoca"
				displayName = "New Locacaca"
			elseif objName == "Egg" or promptObjText == "Easter Egg" then
				kind = "NodeEgg"
				displayName = "Easter Egg"
			else
				if genericNames[objName] and promptObjText ~= "" then
					displayName = promptObjText
				end
				kind = Runtime.IsMaterialName(displayName) and "Material" or "Item"
			end
		elseif kind == "NodeEgg" then
			displayName = "Easter Egg"
		elseif kind == "NodeNewLoca" then
			displayName = "New Locacaca"
		end

		local pos, cf
		if prompt and prompt.Parent and prompt.Parent:IsA("Attachment") then
			pos, cf = Runtime.GetTargetPositionAndCFrame(prompt.Parent)
		end
		if not pos then
			pos, cf = Runtime.GetTargetPositionAndCFrame(obj)
		end
		if not pos or not cf then
			return nil
		end

		return {
			Object = obj,
			Name = displayName,
			Kind = kind,
			Prompt = prompt,
			ClickDetector = clickDetector,
			TouchPart = touchPart,
			Position = pos,
			CFrame = cf,
		}
	end

	function Loot.ShouldCollect(info)
		if info.Prompt and (not info.Prompt.Parent or not info.Prompt.Enabled) then
			return false
		end
		local mode = Config.LootFilterMode
		local matched = Runtime.MatchesCustomFilter(info.Name)
		if mode == "Whitelist Only" then
			return matched
		end
		local categoryAllowed = false
		if info.Kind == "Item" then
			categoryAllowed = Config.LootItems
		elseif info.Kind == "Material" then
			categoryAllowed = Config.LootMaterials
		elseif info.Kind == "NodeBox" then
			categoryAllowed = Config.LootBoxes
		elseif info.Kind == "NodeDirt" then
			categoryAllowed = Config.LootDirtPatches
		elseif info.Kind == "NodeOre" then
			categoryAllowed = Config.LootNichirinOres
		elseif info.Kind == "NodeEgg" then
			categoryAllowed = Config.LootEggs
		elseif info.Kind == "NodeNewLoca" then
			categoryAllowed = Config.LootNewLoca
		end
		if not categoryAllowed then
			return false
		end
		if mode == "Categories (Exclude Blacklist)" then
			return not matched
		end
		return true
	end

	function Loot.GatherCandidates(filterForEsp)
		local list = {}
		local now = os.clock()
		local _, hrp = Runtime.GetCharacterParts()
		local rootPos = hrp and hrp.Position

		local function tryAdd(obj, forceKind)
			if not obj or not obj:IsDescendantOf(Workspace) then
				return
			end
			if not filterForEsp then
				local cd = State.LootCooldowns[obj]
				if cd and now < cd then
					return
				end
			end
			local info = Loot.ResolveTarget(obj, forceKind)
			if not info then
				return
			end
			if not filterForEsp then
				if not Loot.ShouldCollect(info) then
					return
				end
				if Config.LootMaxRange > 0 and rootPos then
					if (info.Position - rootPos).Magnitude > Config.LootMaxRange then
						return
					end
				end
			end
			table.insert(list, info)
		end

		for _, folderName in ipairs({ "Item", "Item2" }) do
			local folder = Workspace:FindFirstChild(folderName)
			if folder then
				for _, child in ipairs(folder:GetChildren()) do
					tryAdd(child)
				end
			end
		end

		local mapFolder = Workspace:FindFirstChild("Map")
		if mapFolder then
			local eggLoc = mapFolder:FindFirstChild("EggLocation")
			if eggLoc then
				for _, area in ipairs(eggLoc:GetChildren()) do
					for _, child in ipairs(area:GetChildren()) do
						if child.Name == "Egg" then
							tryAdd(child, "NodeEgg")
						end
					end
				end
			end
			local rokaLab = mapFolder:FindFirstChild("RokaLab")
			if rokaLab then
				for _, child in ipairs(rokaLab:GetChildren()) do
					if child.Name == "NewLoca" then
						tryAdd(child, "NodeNewLoca")
					end
				end
			end
		end

		if rootPos then
			table.sort(list, function(a, b)
				return (a.Position - rootPos).Magnitude < (b.Position - rootPos).Magnitude
			end)
		end
		return list
	end

	local function triggerPrompt(prompt)
		if not prompt or not prompt.Parent or not prompt.Enabled then
			return
		end
		if Capabilities.FirePrompt then
			local ok = pcall(fireproximityprompt, prompt)
			if ok then
				task.wait(0.06)
			end
		end
		if prompt.Parent and prompt.Enabled then
			local okHold, origHold = pcall(function()
				return prompt.HoldDuration
			end)
			local okLos, origLos = pcall(function()
				return prompt.RequiresLineOfSight
			end)
			pcall(function()
				prompt.HoldDuration = 0
				prompt.RequiresLineOfSight = false
				prompt:InputHoldBegin()
			end)
			task.wait(0.06)
			pcall(function()
				prompt:InputHoldEnd()
				if okHold then
					prompt.HoldDuration = origHold
				end
				if okLos then
					prompt.RequiresLineOfSight = origLos
				end
			end)
		end
	end

	function Loot.CollectOne(info)
		local obj = info.Object
		if not obj or not obj:IsDescendantOf(Workspace) then
			return false
		end
		local char, hrp = Runtime.GetCharacterParts()
		if not char or not hrp then
			return false
		end
		if info.Prompt and Runtime.IsPilotActive(char) then
			return false
		end
		local livePos = Runtime.GetTargetPositionAndCFrame(
			(info.Prompt and info.Prompt.Parent and info.Prompt.Parent:IsA("Attachment")) and info.Prompt.Parent or obj
		) or info.Position
		if not Runtime.SafeTeleportCFrame(CFrame.new(livePos), 3) then
			return false
		end
		task.wait(0.07)
		if not obj:IsDescendantOf(Workspace) then
			return true
		end
		if info.Prompt and info.Prompt.Parent and info.Prompt.Enabled then
			triggerPrompt(info.Prompt)
		end
		if info.ClickDetector and info.ClickDetector.Parent and Capabilities.FireClick then
			pcall(fireclickdetector, info.ClickDetector)
		end
		if info.TouchPart and info.TouchPart.Parent and hrp.Parent then
			if Capabilities.FireTouch then
				pcall(function()
					firetouchinterest(hrp, info.TouchPart, 0)
					task.wait(0.03)
					firetouchinterest(hrp, info.TouchPart, 1)
				end)
			else
				pcall(function()
					hrp.CFrame = info.TouchPart.CFrame + Vector3.new(0, 1, 0)
				end)
			end
		end

		local stillActive = obj:IsDescendantOf(Workspace) and (not info.Prompt or (info.Prompt.Parent ~= nil and info.Prompt.Enabled))
		if stillActive then
			local attempts = (State.LootAttempts[obj] or 0) + 1
			State.LootAttempts[obj] = attempts
			State.LootCooldowns[obj] = os.clock() + (attempts >= 3 and 10 or 1.5)
		else
			State.LootAttempts[obj] = nil
			State.LootCooldowns[obj] = nil
		end
		return true
	end

	function Loot.SweepOnce()
		if not Runtime.IsPlayed() then
			return 0
		end
		local _, startHrp = Runtime.GetCharacterParts()
		if not startHrp then
			return 0
		end
		local originCF = startHrp.CFrame
		local moved = false
		local picked = 0
		local targets = Loot.GatherCandidates(false)
		for _, info in ipairs(targets) do
			if not State.Running then
				break
			end
			if Loot.CollectOne(info) then
				moved = true
				picked += 1
				task.wait(math.max(0.08, Config.LootDelay))
			end
		end
		if moved and Config.AutoReturn then
			Runtime.SafeTeleportCFrame(originCF, 0)
		end
		return picked
	end
end

local Teleport = {}

do
	local santiNet = nil
	pcall(function()
		local util = require(ReplicatedStorage.Shared.Framework.Utility)
		if util and util.Modules and util.Modules.Network and util.Modules.Network.Client then
			santiNet = util.Modules.Network.Client("SantiSaelee")
		end
	end)

	function Teleport.BuildNpcList()
		local records = {}
		local labels = {}
		local seenLabels = {}

		local function addNpc(inst, prefix)
			if not inst or not inst:IsDescendantOf(Workspace) then
				return
			end
			local pos = Runtime.GetTargetPositionAndCFrame(inst)
			if not pos then
				return
			end
			local baseLabel = prefix and (prefix .. inst.Name) or inst.Name
			local label = baseLabel
			local idx = 2
			while seenLabels[label] do
				label = baseLabel .. " (" .. idx .. ")"
				idx += 1
			end
			seenLabels[label] = true
			records[label] = inst
			table.insert(labels, label)
		end

		local mapFolder = Workspace:FindFirstChild("Map")
		if mapFolder then
			local npcs = mapFolder:FindFirstChild("NPCs")
			if npcs then
				for _, child in ipairs(npcs:GetChildren()) do
					addNpc(child, nil)
				end
			end
			local decor = mapFolder:FindFirstChild("Decor")
			if decor then
				for _, name in ipairs({ "Mambo", "ChxmeiPast" }) do
					addNpc(decor:FindFirstChild(name), "[Decor] ")
				end
			end
			local taxi = mapFolder:FindFirstChild("Taxi")
			if taxi then
				for _, child in ipairs(taxi:GetChildren()) do
					if child.Name:sub(1, 5) == "Santi" then
						addNpc(child, "[Taxi] ")
					end
				end
			end
			local newSakura = mapFolder:FindFirstChild("NewSakura")
			local mirrorRoom = newSakura and newSakura:FindFirstChild("MirrorRoom")
			if mirrorRoom then
				addNpc(mirrorRoom:FindFirstChild("Mirror"), "[MirrorRoom] ")
			end
		end

		local espadaPlace = Workspace:FindFirstChild("EspadaPlace")
		local espadaFolder = espadaPlace and espadaPlace:FindFirstChild("Espada")
		if espadaFolder then
			for _, child in ipairs(espadaFolder:GetChildren()) do
				addNpc(child, "[Espada] ")
			end
		end

		table.sort(labels)
		State.NpcRecords = records
		return labels
	end

	function Teleport.FindNpcInstance(npcName)
		if not npcName or npcName == "" then
			return nil
		end
		if State.NpcRecords[npcName] and State.NpcRecords[npcName]:IsDescendantOf(Workspace) then
			return State.NpcRecords[npcName]
		end
		local mapFolder = Workspace:FindFirstChild("Map")
		local npcs = mapFolder and mapFolder:FindFirstChild("NPCs")
		if npcs then
			local direct = npcs:FindFirstChild(npcName)
			if direct then
				return direct
			end
		end
		local espadaPlace = Workspace:FindFirstChild("EspadaPlace")
		local espadaFolder = espadaPlace and espadaPlace:FindFirstChild("Espada")
		if espadaFolder then
			local esp = espadaFolder:FindFirstChild(npcName)
			if esp then
				return esp
			end
		end
		local locs = Workspace:FindFirstChild("Locations")
		if npcName == "Aizen" and locs then
			return locs:FindFirstChild("Hueco") or locs:FindFirstChild("LasNoches")
		end
		if npcName == "Underworld Prince of Darkness" then
			local living = Workspace:FindFirstChild("Living")
			local upod = living and living:FindFirstChild(npcName)
			if upod then
				return upod
			end
			if locs then
				return locs:FindFirstChild("UPODRoom")
			end
		end
		if npcName == "Hika" and locs then
			return locs:FindFirstChild("MenosForest")
		end
		return nil
	end

	function Teleport.ToInstance(inst, yOffset)
		local pos, cf = Runtime.GetTargetPositionAndCFrame(inst)
		if not pos or not cf then
			return false
		end
		return Runtime.SafeTeleportCFrame(CFrame.new(pos), yOffset or 3.5)
	end

	function Teleport.BuildLocationList()
		local records = {}
		local labels = {}
		local seenLabels = {}

		local function addLoc(rawName, tag, inst, gateKey)
			if not inst then
				return
			end
			local pos = nil
			if inst:IsA("Model") then
				local ok, pivot = pcall(inst.GetPivot, inst)
				if ok and typeof(pivot) == "CFrame" then
					pos = pivot.Position
				end
			elseif inst:IsA("BasePart") then
				pos = inst.Position
			end
			if not pos then
				return
			end
			local lower = rawName:lower()
			local isUnsafe = pos.Y >= 100000 or lower == "brazil"
			if Config.HideUnsafeLocations and isUnsafe then
				return
			end
			local suffix = isUnsafe and " [Unsafe]" or (" [" .. tag .. "]")
			local label = rawName .. suffix
			local idx = 2
			while seenLabels[label] do
				label = rawName .. suffix .. " (" .. idx .. ")"
				idx += 1
			end
			seenLabels[label] = true
			records[label] = {
				Name = rawName,
				Instance = inst,
				GateKey = gateKey,
			}
			table.insert(labels, label)
		end

		local gateLocs = ReplicatedStorage:FindFirstChild("GateLocations")
		local tpLocs = ReplicatedStorage:FindFirstChild("TeleportLoc")
		if gateLocs then
			for _, child in ipairs(gateLocs:GetChildren()) do
				local part = tpLocs and tpLocs:FindFirstChild(child.Name)
				if part then
					addLoc(child.Name, "Gate", part, child.Name)
				end
			end
		elseif tpLocs then
			for _, child in ipairs(tpLocs:GetChildren()) do
				addLoc(child.Name, "Gate", child, child.Name)
			end
		end

		local wsLocs = Workspace:FindFirstChild("Locations")
		if wsLocs then
			for _, child in ipairs(wsLocs:GetChildren()) do
				addLoc(child.Name, "Map", child, nil)
			end
		end

		local whitelist = ReplicatedStorage:FindFirstChild("TeleportWhitelist")
		if whitelist then
			for _, child in ipairs(whitelist:GetChildren()) do
				addLoc(child.Name, "Whitelist", child, nil)
			end
		end

		local shared = ReplicatedStorage:FindFirstChild("Shared")
		local fw = shared and shared:FindFirstChild("Framework")
		local taxiLoc = fw and fw:FindFirstChild("TaxiTPLoc")
		if taxiLoc then
			for _, child in ipairs(taxiLoc:GetChildren()) do
				addLoc(child.Name, "Taxi", child, nil)
			end
		end

		table.sort(labels)
		State.LocationRecords = records
		return labels
	end

	function Teleport.ToLocationRecord(record)
		if not record or not Runtime.IsPlayed() then
			return false
		end
		local _, hrp = Runtime.GetCharacterParts()
		if not hrp then
			return false
		end
		if record.GateKey and Config.UseFastTravel and santiNet then
			local startPos = hrp.Position
			pcall(function()
				santiNet:Fire(true, record.GateKey)
			end)
			task.wait(0.45)
			local _, newHrp = Runtime.GetCharacterParts()
			if newHrp and (newHrp.Position - startPos).Magnitude > 25 then
				return true
			end
		end
		local inst = record.Instance
		if inst then
			local cf = inst:IsA("Model") and inst:GetPivot() or inst.CFrame
			return Runtime.SafeTeleportCFrame(CFrame.new(cf.Position), 5)
		end
		return false
	end

	function Teleport.IsQuestComplete(questObj)
		local children = questObj:GetChildren()
		if #children == 0 then
			return false
		end
		for _, child in ipairs(children) do
			if child:IsA("ValueBase") then
				local req = child:GetAttribute("REQUIRED") or child:GetAttribute("Required") or 0
				if (tonumber(child.Value) or 0) < (tonumber(req) or 0) then
					return false
				end
			end
		end
		return true
	end

	function Teleport.FindObjectiveTarget(objName)
		local lowerQuery = objName:lower()
		local allowDummy = lowerQuery:find("dummy", 1, true) ~= nil
		local _, hrp = Runtime.GetCharacterParts()
		local rootPos = hrp and hrp.Position

		local bestLiving = nil
		local bestLivingScore = -1
		local bestLivingDist = math.huge
		local living = Workspace:FindFirstChild("Living")
		if living then
			for _, model in ipairs(living:GetChildren()) do
				if model:IsA("Model") and not Players:GetPlayerFromCharacter(model) then
					local hum = model:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 and (allowDummy or Runtime.ClassifyEntity(model) ~= "Dummy") then
						local mLower = model.Name:lower()
						local score = 0
						if mLower == lowerQuery then
							score = 2
						elseif mLower:find(lowerQuery, 1, true) then
							score = 1
						end
						if score > 0 then
							local pos = Runtime.GetTargetPositionAndCFrame(model)
							if pos then
								local dist = rootPos and (pos - rootPos).Magnitude or 0
								if score > bestLivingScore or (score == bestLivingScore and dist < bestLivingDist) then
									bestLiving = model
									bestLivingScore = score
									bestLivingDist = dist
								end
							end
						end
					end
				end
			end
		end
		if bestLiving then
			return bestLiving
		end

		for _, folderName in ipairs({ "Item", "Item2" }) do
			local folder = Workspace:FindFirstChild(folderName)
			if folder then
				for _, child in ipairs(folder:GetChildren()) do
					local cLower = child.Name:lower()
					if cLower == lowerQuery or cLower:find(lowerQuery, 1, true) then
						return child
					end
				end
			end
		end
		return nil
	end

	function Teleport.ResolveJobTarget(questId)
		local jobFolder = LocalPlayer:FindFirstChild("JobFolder")
		if not jobFolder then
			return nil, nil
		end
		if questId == 147 then
			local targetVal = jobFolder:FindFirstChild("TargetPlayer")
			local targetName = targetVal and targetVal.Value
			if targetName and targetName ~= "" then
				local plr = Players:FindFirstChild(targetName)
				if plr and plr ~= LocalPlayer and plr.Character and plr.Character:IsDescendantOf(Workspace) then
					local hum = plr.Character:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						return plr.Character, "Job Player: " .. targetName
					end
				end
			end
		elseif questId == 148 then
			local foodVal = jobFolder:FindFirstChild("TargetFood")
			local foodName = foodVal and foodVal.Value
			local uma = Workspace:FindFirstChild("UmaSeries")
			if uma and foodName and foodName ~= "" then
				local part = uma:FindFirstChild(foodName)
				if part then
					return part, "Job Delivery: " .. foodName
				end
			end
		elseif questId == 150 then
			local specId = jobFolder:GetAttribute("TargetSpecId")
			if specId ~= nil then
				for _, plr in ipairs(Players:GetPlayers()) do
					if plr ~= LocalPlayer and plr.Character and plr.Character:IsDescendantOf(Workspace) then
						local hum = plr.Character:FindFirstChildOfClass("Humanoid")
						local data = plr:FindFirstChild("Data")
						local stand = data and data:FindFirstChild("Stand")
						if hum and hum.Health > 0 and stand and stand.Value == specId then
							return plr.Character, "Job Spec: " .. plr.Name
						end
					end
				end
			end
		end
		return nil, nil
	end

	function Teleport.BuildQuestList()
		local records = {}
		local labels = {}
		local qFolder = LocalPlayer:FindFirstChild("QuestFolder")
		if not qFolder then
			State.QuestRecords = records
			return labels
		end

		for _, qObj in ipairs(qFolder:GetChildren()) do
			local qId = tonumber(qObj.Name)
			local giver = (qId and Catalog.QuestNpcMap[qId]) or "Unknown"
			local curTotal = 0
			local reqTotal = 0
			for _, child in ipairs(qObj:GetChildren()) do
				if child:IsA("ValueBase") then
					curTotal += (tonumber(child.Value) or 0)
					reqTotal += (tonumber(child:GetAttribute("REQUIRED") or child:GetAttribute("Required") or 0) or 0)
				end
			end
			local complete = Teleport.IsQuestComplete(qObj)
			local statusTag = complete and "COMPLETE" or "IN PROGRESS"
			local label = string.format("[%s] %s (%d/%d | %s)", qObj.Name, giver, curTotal, reqTotal, statusTag)
			records[label] = {
				Id = qId,
				IdStr = qObj.Name,
				Giver = giver,
				Object = qObj,
				Complete = complete,
			}
			table.insert(labels, label)
		end

		table.sort(labels)
		State.QuestRecords = records
		return labels
	end

	function Teleport.ResolveQuestTarget(record)
		if not record or not record.Object or not record.Object.Parent then
			return nil, nil
		end
		if record.Complete then
			local npc = Teleport.FindNpcInstance(record.Giver)
			if npc then
				return npc, record.Giver
			end
			return nil, nil
		end
		local qId = record.Id
		if qId == 147 or qId == 148 or qId == 150 then
			local jobTarget, jobLabel = Teleport.ResolveJobTarget(qId)
			if jobTarget then
				return jobTarget, jobLabel
			end
		end
		for _, child in ipairs(record.Object:GetChildren()) do
			if child:IsA("ValueBase") then
				local req = tonumber(child:GetAttribute("REQUIRED") or child:GetAttribute("Required") or 0) or 0
				if (tonumber(child.Value) or 0) < req then
					local objTarget = Teleport.FindObjectiveTarget(child.Name)
					if objTarget then
						return objTarget, child.Name
					end
				end
			end
		end
		local fallbackNpc = Teleport.FindNpcInstance(record.Giver)
		return fallbackNpc, record.Giver
	end

	function Teleport.ToQuestTarget(record, minDist)
		local target, label = Teleport.ResolveQuestTarget(record)
		if not target then
			return false, nil
		end
		if minDist and minDist > 0 then
			local _, hrp = Runtime.GetCharacterParts()
			local tPos = Runtime.GetTargetPositionAndCFrame(target)
			if hrp and tPos and (tPos - hrp.Position).Magnitude <= minDist then
				return true, label
			end
		end
		return Teleport.ToInstance(target, 3.5), label
	end
end

local ESP = {}

do
	local MAX_HIGHLIGHTS = 20

	local function getSafeUiParent()
		if Capabilities.GetHui then
			local ok, hui = pcall(gethui)
			if ok and hui then
				return hui
			end
		end
		local okCore = pcall(function()
			return CoreGui.Name
		end)
		if okCore then
			return CoreGui
		end
		return LocalPlayer:WaitForChild("PlayerGui")
	end

	function ESP.InitContainer()
		if State.EspGui and State.EspGui.Parent then
			return
		end
		local parent = getSafeUiParent()
		local gui = Instance.new("ScreenGui")
		gui.Name = "SS_Overlay_" .. tostring(math.random(10000, 99999))
		gui.ResetOnSpawn = false
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 10
		gui.Parent = parent

		local bbFolder = Instance.new("Folder")
		bbFolder.Name = "Labels"
		bbFolder.Parent = gui

		local hlFolder = Instance.new("Folder")
		hlFolder.Name = "Highlights"
		hlFolder.Parent = gui

		State.EspGui = gui
		State.BillboardFolder = bbFolder
		State.HighlightFolder = hlFolder

		local pool = {}
		for i = 1, MAX_HIGHLIGHTS do
			local hl = Instance.new("Highlight")
			hl.Name = "H" .. tostring(i)
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			hl.FillTransparency = 0.65
			hl.OutlineTransparency = 0
			hl.Enabled = false
			hl.Adornee = nil
			hl.Parent = hlFolder
			pool[i] = hl
		end
		State.HighlightPool = pool
	end

	function ESP.ClearAllHighlights()
		for _, hl in ipairs(State.HighlightPool) do
			pcall(function()
				hl.Enabled = false
				hl.Adornee = nil
			end)
		end
	end

	function ESP.RemoveEntry(target)
		local entry = State.EspEntries[target]
		if not entry then
			return
		end
		State.EspEntries[target] = nil
		for _, hl in ipairs(State.HighlightPool) do
			pcall(function()
				if hl.Adornee == target or (entry.Part and hl.Adornee == entry.Part) then
					hl.Enabled = false
					hl.Adornee = nil
				end
			end)
		end
		for _, conn in ipairs(entry.Conns) do
			pcall(function()
				conn:Disconnect()
			end)
		end
		if entry.Billboard then
			pcall(function()
				entry.Billboard:Destroy()
			end)
		end
		if entry.Tracer then
			pcall(function()
				entry.Tracer.Visible = false
				entry.Tracer:Remove()
			end)
		end
	end

	function ESP.ClearAllEntries()
		local keys = {}
		for k in pairs(State.EspEntries) do
			table.insert(keys, k)
		end
		for _, k in ipairs(keys) do
			ESP.RemoveEntry(k)
		end
		ESP.ClearAllHighlights()
	end

	function ESP.DestroyContainer()
		ESP.ClearAllEntries()
		if State.EspGui then
			pcall(function()
				State.EspGui:Destroy()
			end)
			State.EspGui = nil
		end
		State.BillboardFolder = nil
		State.HighlightFolder = nil
		State.HighlightPool = {}
	end

	local function resolveAdorneePart(target)
		if not target or not target:IsDescendantOf(Workspace) then
			return nil
		end
		if target:IsA("BasePart") then
			return target
		end
		if target:IsA("Tool") then
			return target:FindFirstChild("Handle") or target:FindFirstChildWhichIsA("BasePart", true)
		end
		if target:IsA("Model") then
			return target:FindFirstChild("Head")
				or target:FindFirstChild("HumanoidRootPart")
				or target.PrimaryPart
				or target:FindFirstChildWhichIsA("BasePart", true)
		end
		return target:FindFirstChildWhichIsA("BasePart", true)
	end

	local function createEntry(target, meta)
		if State.EspEntries[target] or not State.BillboardFolder then
			return
		end
		local adorneePart = resolveAdorneePart(target)
		if not adorneePart then
			return
		end

		local bb = Instance.new("BillboardGui")
		bb.Name = "E"
		bb.AlwaysOnTop = true
		bb.ResetOnSpawn = false
		bb.Size = UDim2.fromOffset(260, 62)
		bb.StudsOffsetWorldSpace = meta.Offset or Vector3.new(0, 3, 0)
		bb.Adornee = adorneePart
		bb.Enabled = false
		bb.Parent = State.BillboardFolder

		local lbl = Instance.new("TextLabel")
		lbl.BackgroundTransparency = 1
		lbl.Size = UDim2.fromScale(1, 1)
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = Config.EspTextSize
		lbl.TextColor3 = meta.Color
		lbl.TextStrokeTransparency = 0.25
		lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
		lbl.RichText = false
		lbl.Text = ""
		lbl.Parent = bb

		local tracer = nil
		if Capabilities.Drawing then
			local ok, line = pcall(function()
				local l = Drawing.new("Line")
				l.Thickness = 1.4
				l.Transparency = 0.8
				l.Visible = false
				return l
			end)
			if ok then
				tracer = line
			end
		end

		local entry = {
			Target = target,
			Part = adorneePart,
			Category = meta.Category,
			Tier = meta.Tier,
			Color = meta.Color,
			Label = lbl,
			Billboard = bb,
			Tracer = tracer,
			Player = meta.Player,
			Humanoid = meta.Humanoid,
			LootInfo = meta.LootInfo,
			IsQuest = meta.IsQuest or false,
			QuestTag = meta.QuestTag,
			Conns = {},
			Distance = 0,
			Visible = false,
		}
		State.EspEntries[target] = entry

		table.insert(entry.Conns, target.AncestryChanged:Connect(function(_, parent)
			if not parent or not target:IsDescendantOf(Workspace) then
				ESP.RemoveEntry(target)
			end
		end))
		if meta.Humanoid then
			table.insert(entry.Conns, meta.Humanoid.Died:Connect(function()
				ESP.RemoveEntry(target)
			end))
		end
	end

	local function buildQuestHighlightMap()
		local questTargets = {}
		if not Config.EspQuests then
			return questTargets
		end
		local qFolder = LocalPlayer:FindFirstChild("QuestFolder")
		if not qFolder then
			return questTargets
		end

		local living = Workspace:FindFirstChild("Living")
		local itemFolders = { Workspace:FindFirstChild("Item"), Workspace:FindFirstChild("Item2") }

		for _, qObj in ipairs(qFolder:GetChildren()) do
			local qId = tonumber(qObj.Name)
			if Teleport.IsQuestComplete(qObj) then
				local giverName = qId and Catalog.QuestNpcMap[qId]
				local npc = Teleport.FindNpcInstance(giverName)
				if npc then
					questTargets[npc] = "[QUEST TURN-IN]"
				end
			else
				if qId == 147 or qId == 148 or qId == 150 then
					local jt, jLbl = Teleport.ResolveJobTarget(qId)
					if jt then
						questTargets[jt] = jLbl or "[JOB]"
					end
				end
				for _, child in ipairs(qObj:GetChildren()) do
					if child:IsA("ValueBase") then
						local req = tonumber(child:GetAttribute("REQUIRED") or child:GetAttribute("Required") or 0) or 0
						if (tonumber(child.Value) or 0) < req then
							local qLower = child.Name:lower()
							local allowDummy = qLower:find("dummy", 1, true) ~= nil
							if living then
								for _, m in ipairs(living:GetChildren()) do
									if m:IsA("Model") and not Players:GetPlayerFromCharacter(m) then
										local hum = m:FindFirstChildOfClass("Humanoid")
										if hum and hum.Health > 0 and (allowDummy or Runtime.ClassifyEntity(m) ~= "Dummy") and m.Name:lower():find(qLower, 1, true) then
											questTargets[m] = "[QUEST] " .. child.Name
										end
									end
								end
							end
							for _, f in ipairs(itemFolders) do
								if f then
									for _, it in ipairs(f:GetChildren()) do
										if it.Name:lower():find(qLower, 1, true) then
											questTargets[it] = "[QUEST] " .. child.Name
										end
									end
								end
							end
						end
					end
				end
			end
		end
		return questTargets
	end

	function ESP.SyncTargets()
		if not Config.EspEnabled or not State.Running then
			if next(State.EspEntries) ~= nil then
				ESP.ClearAllEntries()
			end
			return
		end
		ESP.InitContainer()

		local questTargets = buildQuestHighlightMap()
		local wanted = {}

		if Config.EspPlayers then
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= LocalPlayer and plr.Character and plr.Character:IsDescendantOf(Workspace) then
					local hum = plr.Character:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						wanted[plr.Character] = {
							Category = "Player",
							Tier = 2,
							Color = Config.Colors.Player,
							Player = plr,
							Humanoid = hum,
							Offset = Vector3.new(0, 3.2, 0),
						}
					end
				end
			end
		end

		local living = Workspace:FindFirstChild("Living")
		if living and (Config.EspBosses or Config.EspMobs) then
			for _, model in ipairs(living:GetChildren()) do
				if model:IsA("Model") and not Players:GetPlayerFromCharacter(model) then
					local hum = model:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local cls = Runtime.ClassifyEntity(model)
						if cls == "Boss" and Config.EspBosses then
							wanted[model] = {
								Category = "Boss",
								Tier = 2,
								Color = Config.Colors.Boss,
								Humanoid = hum,
								Offset = Vector3.new(0, 3.5, 0),
							}
						elseif cls == "Dummy" and not Config.EspHideDummies and Config.EspMobs then
							wanted[model] = {
								Category = "Mob",
								Tier = 4,
								Color = Config.Colors.Mob,
								Humanoid = hum,
								Offset = Vector3.new(0, 3.2, 0),
							}
						elseif cls == "Mob" and Config.EspMobs then
							wanted[model] = {
								Category = "Mob",
								Tier = 4,
								Color = Config.Colors.Mob,
								Humanoid = hum,
								Offset = Vector3.new(0, 3.2, 0),
							}
						end
					end
				end
			end
		end

		if Config.EspNpcs then
			for _, npc in pairs(State.NpcRecords) do
				if npc and npc:IsDescendantOf(Workspace) and not wanted[npc] then
					wanted[npc] = {
						Category = "NPC",
						Tier = 4,
						Color = Config.Colors.NPC,
						Offset = Vector3.new(0, 3.2, 0),
					}
				end
			end
		end

		if Config.EspItems or Config.EspMaterials or Config.EspNodes then
			for _, info in ipairs(Loot.GatherCandidates(true)) do
				local allow = false
				local color = Config.Colors.Item
				local tier = 3
				if info.Prompt == nil or (info.Prompt.Parent ~= nil and info.Prompt.Enabled) then
					if info.Kind == "Item" and Config.EspItems then
						allow = true
						color = Config.Colors.Item
					elseif info.Kind == "Material" and Config.EspMaterials then
						allow = true
						color = Config.Colors.Material
					elseif info.Kind:sub(1, 4) == "Node" and Config.EspNodes then
						allow = true
						color = Config.Colors.Node
						tier = 4
					end
					if allow and Config.EspWhitelistOnly then
						allow = Runtime.MatchesCustomFilter(info.Name)
					end
				end
				if allow and not wanted[info.Object] then
					wanted[info.Object] = {
						Category = info.Kind,
						Tier = tier,
						Color = color,
						LootInfo = info,
						Offset = Vector3.new(0, 2, 0),
					}
				end
			end
		end

		for target, qTag in pairs(questTargets) do
			if target and target:IsDescendantOf(Workspace) then
				local existing = wanted[target]
				if existing then
					existing.IsQuest = true
					existing.QuestTag = qTag
					existing.Tier = 1
					existing.Color = Config.Colors.Quest
				else
					local hum = target:IsA("Model") and target:FindFirstChildOfClass("Humanoid") or nil
					local plr = target:IsA("Model") and Players:GetPlayerFromCharacter(target) or nil
					wanted[target] = {
						Category = "Quest",
						Tier = 1,
						Color = Config.Colors.Quest,
						IsQuest = true,
						QuestTag = qTag,
						Humanoid = hum,
						Player = plr,
						Offset = Vector3.new(0, 3.4, 0),
					}
				end
			end
		end

		for target, entry in pairs(State.EspEntries) do
			local meta = wanted[target]
			if not meta then
				ESP.RemoveEntry(target)
			else
				entry.Category = meta.Category
				entry.Tier = meta.Tier
				entry.Color = meta.Color
				entry.IsQuest = meta.IsQuest or false
				entry.QuestTag = meta.QuestTag
				entry.LootInfo = meta.LootInfo
				entry.Humanoid = meta.Humanoid
				entry.Player = meta.Player
				if entry.Billboard and meta.Offset then
					entry.Billboard.StudsOffsetWorldSpace = meta.Offset
				end
			end
		end

		for target, meta in pairs(wanted) do
			if not State.EspEntries[target] then
				createEntry(target, meta)
			end
		end
	end

	function ESP.UpdateVisuals()
		if not Config.EspEnabled then
			return
		end
		local cam = Workspace.CurrentCamera
		if not cam then
			return
		end
		local camPos = cam.CFrame.Position
		local vpSize = cam.ViewportSize
		local bottomCenter = Vector2.new(vpSize.X * 0.5, vpSize.Y)
		local _, hrp = Runtime.GetCharacterParts()
		local distOrigin = hrp and hrp.Position or camPos

		local highlightCandidates = {}

		for target, entry in pairs(State.EspEntries) do
			if not target:IsDescendantOf(Workspace) then
				ESP.RemoveEntry(target)
			elseif entry.Humanoid and entry.Humanoid.Health <= 0 then
				ESP.RemoveEntry(target)
			else
				if not entry.Part or not entry.Part:IsDescendantOf(Workspace) then
					entry.Part = resolveAdorneePart(target)
					if entry.Billboard then
						entry.Billboard.Adornee = entry.Part
					end
				end

				if not entry.Part then
					if entry.Billboard then
						entry.Billboard.Enabled = false
					end
					if entry.Tracer then
						entry.Tracer.Visible = false
					end
				else
					local pos = entry.Part.Position
					local dist = (pos - distOrigin).Magnitude
					entry.Distance = dist
					local inRange = Config.EspMaxDistance <= 0 or dist <= Config.EspMaxDistance

					if entry.LootInfo and entry.LootInfo.Prompt and (not entry.LootInfo.Prompt.Parent or not entry.LootInfo.Prompt.Enabled) then
						inRange = false
					end

					entry.Visible = inRange
					if entry.Billboard then
						entry.Billboard.Enabled = inRange
					end

					if inRange then
						local text
						local distStr = string.format("[%dm]", math.floor(dist + 0.5))
						if entry.Player then
							local stand = Runtime.GetPlayerStandName(entry.Player)
							local hp = entry.Humanoid and math.floor(entry.Humanoid.Health + 0.5) or 0
							local maxHp = entry.Humanoid and math.floor(entry.Humanoid.MaxHealth + 0.5) or 0
							text = string.format("%s [%s]\n%d/%d HP %s", entry.Player.Name, stand, hp, maxHp, distStr)
						elseif entry.Humanoid then
							local hp = math.floor(entry.Humanoid.Health + 0.5)
							local maxHp = math.floor(entry.Humanoid.MaxHealth + 0.5)
							text = string.format("%s\n%d/%d HP %s", target.Name, hp, maxHp, distStr)
						elseif entry.LootInfo then
							text = string.format("%s %s", entry.LootInfo.Name, distStr)
						else
							text = string.format("%s %s", target.Name, distStr)
						end
						if entry.IsQuest and entry.QuestTag then
							text = entry.QuestTag .. "\n" .. text
						end
						if entry.Label then
							entry.Label.Text = text
							entry.Label.TextColor3 = entry.Color
							entry.Label.TextSize = Config.EspTextSize
						end
						if Config.EspHighlights then
							table.insert(highlightCandidates, entry)
						end
					end

					if entry.Tracer then
						if inRange and Config.EspTracers then
							local screenPos, onScreen = cam:WorldToViewportPoint(pos)
							if onScreen and screenPos.Z > 0 then
								entry.Tracer.From = bottomCenter
								entry.Tracer.To = Vector2.new(screenPos.X, screenPos.Y)
								entry.Tracer.Color = entry.Color
								entry.Tracer.Visible = true
							else
								entry.Tracer.Visible = false
							end
						else
							entry.Tracer.Visible = false
						end
					end
				end
			end
		end

		if Config.EspHighlights then
			table.sort(highlightCandidates, function(a, b)
				if a.Tier ~= b.Tier then
					return a.Tier < b.Tier
				end
				return a.Distance < b.Distance
			end)
			for i = 1, MAX_HIGHLIGHTS do
				local hl = State.HighlightPool[i]
				local cand = highlightCandidates[i]
				if hl then
					if cand and cand.Target:IsDescendantOf(Workspace) then
						local adornee = (cand.Target:IsA("Model") or cand.Target:IsA("BasePart")) and cand.Target or cand.Part
						if adornee and adornee:IsDescendantOf(Workspace) then
							hl.Adornee = adornee
							hl.FillColor = cand.Color
							hl.OutlineColor = cand.Color
							hl.Enabled = true
						else
							hl.Enabled = false
							hl.Adornee = nil
						end
					else
						hl.Enabled = false
						hl.Adornee = nil
					end
				end
			end
		else
			ESP.ClearAllHighlights()
		end
	end
end

local function fullCleanup()
	if not State.Running then
		return
	end
	State.Running = false
	Config.AutoLoot = false
	Config.AutoTeleportQuest = false
	Config.EspEnabled = false

	for _, conn in ipairs(State.Connections) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	State.Connections = {}

	ESP.DestroyContainer()

	if State.Window then
		local win = State.Window
		State.Window = nil
		pcall(function()
			win:Destroy()
		end)
	end

	if env._SakuraStandHub and env._SakuraStandHub.Cleanup == fullCleanup then
		env._SakuraStandHub = nil
	end
end

env._SakuraStandHub = {
	Cleanup = fullCleanup,
}

local okUi, WindUI = pcall(function()
	return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
end)
if not okUi or not WindUI then
	local okPin, pinnedUi = pcall(function()
		return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/1.6.66/main.lua"))()
	end)
	if okPin and pinnedUi then
		WindUI = pinnedUi
	else
		fullCleanup()
		return
	end
end

pcall(function()
	WindUI:SetNotificationLower(true)
end)

local Window = WindUI:CreateWindow({
	Title = "Sakura Stand",
	Icon = "sparkles",
	Author = "Hub",
	Folder = "SakuraStandHub",
	Size = UDim2.fromOffset(560, 420),
	MinSize = Vector2.new(480, 320),
	MaxSize = Vector2.new(850, 560),
	Transparent = true,
	Theme = "Dark",
	Resizable = true,
	SideBarWidth = 175,
	HideSearchBar = false,
	ScrollBarEnabled = false,
	NewElements = true,
	AutoScale = true,
	ToggleKey = Enum.KeyCode.RightShift,
	Topbar = {
		Height = 44,
		ButtonsType = "Default",
	},
	OpenButton = {
		Title = "Sakura Stand",
		CornerRadius = UDim.new(1, 0),
		StrokeThickness = 2,
		Enabled = true,
		Draggable = true,
		OnlyMobile = false,
		Scale = 0.5,
	},
})

State.Window = Window
Window:OnDestroy(fullCleanup)

local LootTab = Window:Tab({ Title = "Auto Loot", Icon = "package" })
local TeleportTab = Window:Tab({ Title = "Teleport", Icon = "compass" })
local EspTab = Window:Tab({ Title = "ESP", Icon = "eye" })
local SettingsTab = Window:Tab({ Title = "Settings", Icon = "settings" })

LootTab:Select()

local LootTargetsSec = LootTab:Section({ Title = "Loot Targets", Icon = "box", Box = true, BoxBorder = true, Opened = true })
LootTargetsSec:Toggle({
	Title = "Auto Loot",
	Desc = "Continuously collects enabled loot",
	Value = Config.AutoLoot,
	Flag = "auto_loot",
	Callback = function(v)
		Config.AutoLoot = v
	end,
})
LootTargetsSec:Button({
	Title = "Sweep Loot Once",
	Icon = "play",
	Callback = function()
		local count = Loot.SweepOnce()
		WindUI:Notify({
			Title = "Auto Loot",
			Content = string.format("Collected %d target(s)", count),
			Icon = "package",
			Duration = 3,
		})
	end,
})
LootTargetsSec:Toggle({
	Title = "Loot Items",
	Desc = "Arrows, Fruits, Weapons, Manuals, Eggs",
	Value = Config.LootItems,
	Flag = "loot_items",
	Callback = function(v)
		Config.LootItems = v
	end,
})
LootTargetsSec:Toggle({
	Title = "Loot Materials",
	Desc = "Ores, Souls, Fragments, Relics, Meat",
	Value = Config.LootMaterials,
	Flag = "loot_materials",
	Callback = function(v)
		Config.LootMaterials = v
	end,
})
LootTargetsSec:Toggle({
	Title = "Open Boxes",
	Value = Config.LootBoxes,
	Flag = "loot_boxes",
	Callback = function(v)
		Config.LootBoxes = v
	end,
})
LootTargetsSec:Toggle({
	Title = "Dig DirtPatches",
	Value = Config.LootDirtPatches,
	Flag = "loot_dirt",
	Callback = function(v)
		Config.LootDirtPatches = v
	end,
})
LootTargetsSec:Toggle({
	Title = "Mine NichirinOres",
	Value = Config.LootNichirinOres,
	Flag = "loot_ores",
	Callback = function(v)
		Config.LootNichirinOres = v
	end,
})
LootTargetsSec:Toggle({
	Title = "Collect Easter Eggs",
	Value = Config.LootEggs,
	Flag = "loot_eggs",
	Callback = function(v)
		Config.LootEggs = v
	end,
})
LootTargetsSec:Toggle({
	Title = "Take New Locacaca",
	Value = Config.LootNewLoca,
	Flag = "loot_newloca",
	Callback = function(v)
		Config.LootNewLoca = v
	end,
})

local LootFilterSec = LootTab:Section({ Title = "Item Whitelist & Filters", Icon = "list-filter", Box = true, BoxBorder = true, Opened = true })
LootFilterSec:Dropdown({
	Title = "Filter Mode",
	Values = { "Categories Only", "Whitelist Only", "Categories (Exclude Blacklist)" },
	Value = Config.LootFilterMode,
	Flag = "loot_filter_mode",
	Callback = function(val)
		Config.LootFilterMode = val or "Categories Only"
	end,
})
local WhitelistDropdown = LootFilterSec:Dropdown({
	Title = "Item Whitelist",
	Desc = "Select items, materials, or nodes",
	Values = Catalog.AllLootNames,
	Value = {},
	Multi = true,
	AllowNone = true,
	SearchBarEnabled = true,
	Flag = "loot_whitelist",
	Callback = function(selectedList)
		local set = {}
		for _, item in ipairs(selectedList or {}) do
			set[item] = true
			set[item:lower()] = true
		end
		Config.LootWhitelist = set
	end,
})
local CustomFilterInput = LootFilterSec:Input({
	Title = "Custom Item Filter",
	Desc = "Comma-separated names",
	InputIcon = "search",
	Placeholder = "Arrow, Dio's Diary, Box...",
	Value = "",
	ClearTextOnFocus = false,
	Flag = "loot_custom_filter",
	Callback = function(text)
		Config.CustomFilterText = text or ""
		local parsed = {}
		for token in string.gmatch(Config.CustomFilterText, "[^,]+") do
			local trimmed = token:match("^%s*(.-)%s*$"):lower()
			if trimmed ~= "" then
				table.insert(parsed, trimmed)
			end
		end
		Config.CustomKeywords = parsed
	end,
})
LootFilterSec:Button({
	Title = "Clear Whitelist & Custom Filter",
	Icon = "trash-2",
	Callback = function()
		Config.LootWhitelist = {}
		Config.CustomFilterText = ""
		Config.CustomKeywords = {}
		WhitelistDropdown:Select({})
		CustomFilterInput:Set("")
	end,
})

local LootSettingsSec = LootTab:Section({ Title = "Loot Settings", Icon = "sliders-horizontal", Box = true, BoxBorder = true, Opened = true })
LootSettingsSec:Toggle({
	Title = "Auto Return",
	Desc = "Return to original position after sweep",
	Value = Config.AutoReturn,
	Flag = "loot_auto_return",
	Callback = function(v)
		Config.AutoReturn = v
	end,
})
LootSettingsSec:Slider({
	Title = "Loot Delay (s)",
	Value = { Min = 0.08, Max = 2, Default = Config.LootDelay },
	Step = 0.02,
	IsTextbox = true,
	Flag = "loot_delay",
	Callback = function(v)
		Config.LootDelay = v
	end,
})
LootSettingsSec:Slider({
	Title = "Max Range (0 = Unlimited)",
	Value = { Min = 0, Max = 20000, Default = Config.LootMaxRange },
	Step = 100,
	IsTextbox = true,
	Flag = "loot_max_range",
	Callback = function(v)
		Config.LootMaxRange = v
	end,
})

local NpcSec = TeleportTab:Section({ Title = "NPC Teleport", Icon = "map-pin", Box = true, BoxBorder = true, Opened = true })
local initialNpcs = Teleport.BuildNpcList()
Config.SelectedNpc = initialNpcs[1]
local NpcDropdown = NpcSec:Dropdown({
	Title = "Select NPC",
	Values = initialNpcs,
	Value = Config.SelectedNpc,
	SearchBarEnabled = true,
	Flag = "tp_selected_npc",
	Callback = function(val)
		Config.SelectedNpc = val
	end,
})

local function refreshNpcDropdown()
	if State.RefreshingNpc then
		return
	end
	State.RefreshingNpc = true
	local list = Teleport.BuildNpcList()
	local nextSel = (Config.SelectedNpc and State.NpcRecords[Config.SelectedNpc]) and Config.SelectedNpc or list[1]
	Config.SelectedNpc = nextSel
	NpcDropdown:Refresh(list)
	pcall(function()
		NpcDropdown:Select(nextSel)
	end)
	State.RefreshingNpc = false
end

NpcSec:Button({
	Title = "Teleport to NPC",
	Icon = "locate-fixed",
	Callback = function()
		local target = Config.SelectedNpc and State.NpcRecords[Config.SelectedNpc]
		if target and Teleport.ToInstance(target, 3.5) then
			WindUI:Notify({ Title = "Teleport", Content = "Teleported to " .. Config.SelectedNpc, Icon = "map-pin", Duration = 3 })
		else
			WindUI:Notify({ Title = "Teleport", Content = "NPC unavailable or character not loaded", Icon = "x", Duration = 3 })
		end
	end,
})
NpcSec:Button({
	Title = "Refresh NPC List",
	Icon = "refresh-cw",
	Callback = refreshNpcDropdown,
})

local LocSec = TeleportTab:Section({ Title = "Location Teleport", Icon = "compass", Box = true, BoxBorder = true, Opened = true })
local initialLocs = Teleport.BuildLocationList()
Config.SelectedLocation = initialLocs[1]
local LocDropdown = LocSec:Dropdown({
	Title = "Select Location",
	Values = initialLocs,
	Value = Config.SelectedLocation,
	SearchBarEnabled = true,
	Flag = "tp_selected_location",
	Callback = function(val)
		Config.SelectedLocation = val
	end,
})

local function refreshLocationDropdown()
	if State.RefreshingLocation then
		return
	end
	State.RefreshingLocation = true
	local list = Teleport.BuildLocationList()
	local nextSel = (Config.SelectedLocation and State.LocationRecords[Config.SelectedLocation]) and Config.SelectedLocation or list[1]
	Config.SelectedLocation = nextSel
	LocDropdown:Refresh(list)
	pcall(function()
		LocDropdown:Select(nextSel)
	end)
	State.RefreshingLocation = false
end

LocSec:Toggle({
	Title = "Use Fast Travel (GateLocations)",
	Desc = "Uses SantiSaelee fast travel when available",
	Value = Config.UseFastTravel,
	Flag = "tp_fast_travel",
	Callback = function(v)
		Config.UseFastTravel = v
	end,
})
LocSec:Toggle({
	Title = "Hide Void / Unsafe Locations",
	Value = Config.HideUnsafeLocations,
	Flag = "tp_hide_unsafe",
	Callback = function(v)
		Config.HideUnsafeLocations = v
		refreshLocationDropdown()
	end,
})
LocSec:Button({
	Title = "Teleport to Location",
	Icon = "map-pin",
	Callback = function()
		local rec = Config.SelectedLocation and State.LocationRecords[Config.SelectedLocation]
		if rec and Teleport.ToLocationRecord(rec) then
			WindUI:Notify({ Title = "Teleport", Content = "Arrived at " .. Config.SelectedLocation, Icon = "compass", Duration = 3 })
		else
			WindUI:Notify({ Title = "Teleport", Content = "Location unavailable or character not loaded", Icon = "x", Duration = 3 })
		end
	end,
})

local QuestSec = TeleportTab:Section({ Title = "Quest Teleport", Icon = "scroll-text", Box = true, BoxBorder = true, Opened = true })
local QuestStatusParagraph = QuestSec:Paragraph({
	Title = "Active Quests",
	Desc = "No active quests",
	Image = "scroll-text",
})
local initialQuests = Teleport.BuildQuestList()
Config.SelectedQuest = initialQuests[1]
local QuestDropdown = QuestSec:Dropdown({
	Title = "Select Active Quest",
	Values = initialQuests,
	Value = Config.SelectedQuest,
	SearchBarEnabled = true,
	Callback = function(val)
		Config.SelectedQuest = val
	end,
})

local function refreshQuestUi()
	if State.RefreshingQuest then
		return
	end
	State.RefreshingQuest = true
	local list = Teleport.BuildQuestList()
	local nextSel = (Config.SelectedQuest and State.QuestRecords[Config.SelectedQuest]) and Config.SelectedQuest or list[1]
	Config.SelectedQuest = nextSel
	QuestDropdown:Refresh(list)
	pcall(function()
		QuestDropdown:Select(nextSel)
	end)
	if #list == 0 then
		QuestStatusParagraph:SetDesc("No active quests")
	else
		QuestStatusParagraph:SetDesc(table.concat(list, "\n"))
	end
	State.RefreshingQuest = false
end

QuestSec:Button({
	Title = "Teleport to Quest Target",
	Icon = "crosshair",
	Callback = function()
		local rec = Config.SelectedQuest and State.QuestRecords[Config.SelectedQuest]
		if not rec then
			local firstKey = next(State.QuestRecords)
			rec = firstKey and State.QuestRecords[firstKey]
		end
		if rec then
			local ok, label = Teleport.ToQuestTarget(rec, 0)
			if ok then
				WindUI:Notify({ Title = "Quest Teleport", Content = "Teleported to " .. (label or "target"), Icon = "crosshair", Duration = 3 })
				return
			end
		end
		WindUI:Notify({ Title = "Quest Teleport", Content = "No active quest target found", Icon = "x", Duration = 3 })
	end,
})
QuestSec:Button({
	Title = "Teleport to Quest Giver NPC",
	Icon = "map-pin",
	Callback = function()
		local rec = Config.SelectedQuest and State.QuestRecords[Config.SelectedQuest]
		local npc = rec and Teleport.FindNpcInstance(rec.Giver)
		if npc and Teleport.ToInstance(npc, 3.5) then
			WindUI:Notify({ Title = "Quest Teleport", Content = "Teleported to " .. rec.Giver, Icon = "map-pin", Duration = 3 })
		else
			WindUI:Notify({ Title = "Quest Teleport", Content = "Quest Giver NPC not found", Icon = "x", Duration = 3 })
		end
	end,
})
QuestSec:Toggle({
	Title = "Auto Teleport Quest Target",
	Desc = "Follows active quest objective or turn-in NPC",
	Value = Config.AutoTeleportQuest,
	Flag = "tp_auto_quest",
	Callback = function(v)
		Config.AutoTeleportQuest = v
	end,
})
QuestSec:Button({
	Title = "Claim Completed Quest",
	Icon = "check",
	Callback = function()
		local rec = Config.SelectedQuest and State.QuestRecords[Config.SelectedQuest]
		if rec and rec.Complete and rec.Id then
			local ok = pcall(function()
				ReplicatedStorage.Shared.Network.QuestRemotes.ClaimQuest:FireServer(rec.Id)
			end)
			if ok then
				WindUI:Notify({ Title = "Quest", Content = "Claimed quest " .. rec.IdStr, Icon = "check", Duration = 3 })
				return
			end
		end
		WindUI:Notify({ Title = "Quest", Content = "Selected quest is not complete", Icon = "x", Duration = 3 })
	end,
})

local EspCatSec = EspTab:Section({ Title = "ESP Categories", Icon = "eye", Box = true, BoxBorder = true, Opened = true })
EspCatSec:Toggle({
	Title = "Master ESP",
	Value = Config.EspEnabled,
	Flag = "esp_master",
	Callback = function(v)
		Config.EspEnabled = v
		if not v then
			ESP.ClearAllEntries()
		else
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "Players ESP",
	Value = Config.EspPlayers,
	Flag = "esp_players",
	Callback = function(v)
		Config.EspPlayers = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "Bosses ESP",
	Value = Config.EspBosses,
	Flag = "esp_bosses",
	Callback = function(v)
		Config.EspBosses = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "Mobs ESP",
	Value = Config.EspMobs,
	Flag = "esp_mobs",
	Callback = function(v)
		Config.EspMobs = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "Hide Dummies",
	Value = Config.EspHideDummies,
	Flag = "esp_hide_dummies",
	Callback = function(v)
		Config.EspHideDummies = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "NPCs ESP",
	Value = Config.EspNpcs,
	Flag = "esp_npcs",
	Callback = function(v)
		Config.EspNpcs = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "Items ESP",
	Value = Config.EspItems,
	Flag = "esp_items",
	Callback = function(v)
		Config.EspItems = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "Materials ESP",
	Value = Config.EspMaterials,
	Flag = "esp_materials",
	Callback = function(v)
		Config.EspMaterials = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "Nodes ESP (Box / Dirt / Ore / Egg)",
	Value = Config.EspNodes,
	Flag = "esp_nodes",
	Callback = function(v)
		Config.EspNodes = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "Only ESP Whitelisted Loot",
	Value = Config.EspWhitelistOnly,
	Flag = "esp_whitelist_only",
	Callback = function(v)
		Config.EspWhitelistOnly = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})
EspCatSec:Toggle({
	Title = "Active Quest & Job Targets ESP",
	Value = Config.EspQuests,
	Flag = "esp_quests",
	Callback = function(v)
		Config.EspQuests = v
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
	end,
})

local EspDispSec = EspTab:Section({ Title = "ESP Display & Colors", Icon = "sliders-horizontal", Box = true, BoxBorder = true, Opened = true })
EspDispSec:Toggle({
	Title = "Highlights (20-Slot Pool)",
	Value = Config.EspHighlights,
	Flag = "esp_highlights",
	Callback = function(v)
		Config.EspHighlights = v
		if not v then
			ESP.ClearAllHighlights()
		end
	end,
})
EspDispSec:Toggle({
	Title = "Tracers (Drawing)",
	Value = Config.EspTracers,
	Locked = not Capabilities.Drawing,
	Flag = "esp_tracers",
	Callback = function(v)
		Config.EspTracers = v
		if not v then
			for _, entry in pairs(State.EspEntries) do
				if entry.Tracer then
					pcall(function()
						entry.Tracer.Visible = false
					end)
				end
			end
		end
	end,
})
EspDispSec:Slider({
	Title = "Max ESP Distance (0 = Unlimited)",
	Value = { Min = 0, Max = 20000, Default = Config.EspMaxDistance },
	Step = 100,
	IsTextbox = true,
	Flag = "esp_max_dist",
	Callback = function(v)
		Config.EspMaxDistance = v
	end,
})
EspDispSec:Slider({
	Title = "Label Text Size",
	Value = { Min = 10, Max = 18, Default = Config.EspTextSize },
	Step = 1,
	IsTextbox = true,
	Flag = "esp_text_size",
	Callback = function(v)
		Config.EspTextSize = v
	end,
})

local colorEntries = {
	{ Title = "Player Color", Key = "Player", Flag = "esp_col_player" },
	{ Title = "Boss Color", Key = "Boss", Flag = "esp_col_boss" },
	{ Title = "Mob Color", Key = "Mob", Flag = "esp_col_mob" },
	{ Title = "NPC Color", Key = "NPC", Flag = "esp_col_npc" },
	{ Title = "Item Color", Key = "Item", Flag = "esp_col_item" },
	{ Title = "Material Color", Key = "Material", Flag = "esp_col_mat" },
	{ Title = "Node Color", Key = "Node", Flag = "esp_col_node" },
	{ Title = "Quest Color", Key = "Quest", Flag = "esp_col_quest" },
}
for _, cInfo in ipairs(colorEntries) do
	EspDispSec:Colorpicker({
		Title = cInfo.Title,
		Default = Config.Colors[cInfo.Key],
		Flag = cInfo.Flag,
		Callback = function(col)
			Config.Colors[cInfo.Key] = col
			if Config.EspEnabled then
				ESP.SyncTargets()
			end
		end,
	})
end

local SettingsSec = SettingsTab:Section({ Title = "Menu & Config", Icon = "settings", Box = true, BoxBorder = true, Opened = true })
SettingsSec:Keybind({
	Title = "Toggle UI Key",
	Value = "RightShift",
	CanChange = true,
	Flag = "ui_toggle_key",
	Callback = function(keyName)
		local okKc, kc = pcall(function()
			return Enum.KeyCode[keyName]
		end)
		if okKc and kc then
			Window:SetToggleKey(kc)
		end
	end,
})
SettingsSec:Dropdown({
	Title = "Theme",
	Values = {
		"Dark",
		"Light",
		"Rose",
		"Plant",
		"Red",
		"Indigo",
		"Sky",
		"Violet",
		"Amber",
		"Emerald",
		"Midnight",
		"Crimson",
		"Monokai Pro",
		"Cotton Candy",
		"Mellowsi",
		"Rainbow",
	},
	Value = "Dark",
	Flag = "ui_theme",
	Callback = function(themeName)
		if themeName then
			pcall(function()
				WindUI:SetTheme(themeName)
			end)
		end
	end,
})
SettingsSec:Paragraph({
	Title = "Executor Capabilities",
	Desc = string.format(
		"gethui: %s | fireprompt: %s | fireclick: %s | firetouch: %s | Drawing: %s",
		tostring(Capabilities.GetHui),
		tostring(Capabilities.FirePrompt),
		tostring(Capabilities.FireClick),
		tostring(Capabilities.FireTouch),
		tostring(Capabilities.Drawing)
	),
	Image = "shield",
})

local ConfigManager = Window.ConfigManager
if ConfigManager then
	local okCfg, DefaultConfig = pcall(function()
		return ConfigManager:CreateConfig("default")
	end)
	if okCfg and DefaultConfig then
		SettingsSec:Button({
			Title = "Save Config",
			Icon = "check",
			Callback = function()
				local ok = pcall(function()
					DefaultConfig:Save()
				end)
				WindUI:Notify({
					Title = "Config",
					Content = ok and "Saved default config" or "Failed to save config",
					Icon = "settings",
					Duration = 3,
				})
			end,
		})
		SettingsSec:Button({
			Title = "Load Config",
			Icon = "refresh-cw",
			Callback = function()
				local ok = pcall(function()
					DefaultConfig:Load()
				end)
				WindUI:Notify({
					Title = "Config",
					Content = ok and "Loaded default config" or "No saved config found",
					Icon = "settings",
					Duration = 3,
				})
			end,
		})
	end
end

SettingsSec:Divider()
SettingsSec:Button({
	Title = "Unload Script",
	Icon = "power",
	Color = Color3.fromRGB(190, 55, 65),
	Callback = fullCleanup,
})

local npcRefreshQueued = false
local function queueNpcRefresh()
	if npcRefreshQueued or not State.Running then
		return
	end
	npcRefreshQueued = true
	task.delay(0.25, function()
		npcRefreshQueued = false
		if State.Running then
			refreshNpcDropdown()
			if Config.EspEnabled and Config.EspNpcs then
				ESP.SyncTargets()
			end
		end
	end)
end

local questRefreshQueued = false
local function queueQuestRefresh()
	if questRefreshQueued or not State.Running then
		return
	end
	questRefreshQueued = true
	task.delay(0.15, function()
		questRefreshQueued = false
		if State.Running then
			refreshQuestUi()
			if Config.EspEnabled and Config.EspQuests then
				ESP.SyncTargets()
			end
		end
	end)
end

local espSyncQueued = false
local function queueEspSync()
	if espSyncQueued or not State.Running or not Config.EspEnabled then
		return
	end
	espSyncQueued = true
	task.delay(0.1, function()
		espSyncQueued = false
		if State.Running and Config.EspEnabled then
			ESP.SyncTargets()
		end
	end)
end

do
	local hookedObjects = setmetatable({}, { __mode = "k" })

	local function hookNpcFolder(npcsFolder)
		if not npcsFolder or hookedObjects[npcsFolder] then
			return
		end
		hookedObjects[npcsFolder] = true
		Runtime.TrackConnection(npcsFolder.ChildAdded:Connect(queueNpcRefresh))
		Runtime.TrackConnection(npcsFolder.ChildRemoved:Connect(queueNpcRefresh))
		queueNpcRefresh()
	end

	local function hookMapFolder(mapFolder)
		if not mapFolder or hookedObjects[mapFolder] then
			return
		end
		hookedObjects[mapFolder] = true
		local npcs = mapFolder:FindFirstChild("NPCs")
		if npcs then
			hookNpcFolder(npcs)
		end
		Runtime.TrackConnection(mapFolder.ChildAdded:Connect(function(child)
			if child.Name == "NPCs" then
				hookNpcFolder(child)
			end
		end))
	end

	local function hookEspFolder(folder)
		if not folder or hookedObjects[folder] then
			return
		end
		hookedObjects[folder] = true
		Runtime.TrackConnection(folder.ChildAdded:Connect(queueEspSync))
		Runtime.TrackConnection(folder.ChildRemoved:Connect(function(child)
			ESP.RemoveEntry(child)
		end))
	end

	local function hookQuestFolder(qFolder)
		if not qFolder or hookedObjects[qFolder] then
			return
		end
		hookedObjects[qFolder] = true
		local function watchQuestObj(qObj)
			if hookedObjects[qObj] then
				return
			end
			hookedObjects[qObj] = true
			Runtime.TrackConnection(qObj.ChildAdded:Connect(queueQuestRefresh))
			Runtime.TrackConnection(qObj.ChildRemoved:Connect(queueQuestRefresh))
			for _, child in ipairs(qObj:GetChildren()) do
				if child:IsA("ValueBase") then
					Runtime.TrackConnection(child.Changed:Connect(queueQuestRefresh))
				end
			end
		end
		for _, qObj in ipairs(qFolder:GetChildren()) do
			watchQuestObj(qObj)
		end
		Runtime.TrackConnection(qFolder.ChildAdded:Connect(function(qObj)
			watchQuestObj(qObj)
			queueQuestRefresh()
		end))
		Runtime.TrackConnection(qFolder.ChildRemoved:Connect(queueQuestRefresh))
		queueQuestRefresh()
	end

	local function hookJobFolder(jobFolder)
		if not jobFolder or hookedObjects[jobFolder] then
			return
		end
		hookedObjects[jobFolder] = true
		for _, child in ipairs(jobFolder:GetChildren()) do
			if child:IsA("ValueBase") then
				Runtime.TrackConnection(child.Changed:Connect(queueQuestRefresh))
			end
		end
		Runtime.TrackConnection(jobFolder.ChildAdded:Connect(function(child)
			if child:IsA("ValueBase") then
				Runtime.TrackConnection(child.Changed:Connect(queueQuestRefresh))
			end
			queueQuestRefresh()
		end))
		Runtime.TrackConnection(jobFolder.AttributeChanged:Connect(queueQuestRefresh))
	end

	hookMapFolder(Workspace:FindFirstChild("Map"))
	for _, folderName in ipairs({ "Living", "Item", "Item2" }) do
		hookEspFolder(Workspace:FindFirstChild(folderName))
	end
	Runtime.TrackConnection(Workspace.ChildAdded:Connect(function(child)
		if child.Name == "Map" then
			hookMapFolder(child)
		elseif child.Name == "Living" or child.Name == "Item" or child.Name == "Item2" then
			hookEspFolder(child)
		end
	end))

	hookQuestFolder(LocalPlayer:FindFirstChild("QuestFolder"))
	hookJobFolder(LocalPlayer:FindFirstChild("JobFolder"))
	Runtime.TrackConnection(LocalPlayer.ChildAdded:Connect(function(child)
		if child.Name == "QuestFolder" then
			hookQuestFolder(child)
		elseif child.Name == "JobFolder" then
			hookJobFolder(child)
		end
	end))

	local function hookPlayerEsp(plr)
		if plr == LocalPlayer then
			return
		end
		Runtime.TrackConnection(plr.CharacterAdded:Connect(queueEspSync))
		Runtime.TrackConnection(plr.CharacterRemoving:Connect(function(char)
			ESP.RemoveEntry(char)
		end))
	end
	for _, plr in ipairs(Players:GetPlayers()) do
		hookPlayerEsp(plr)
	end
	Runtime.TrackConnection(Players.PlayerAdded:Connect(hookPlayerEsp))
	Runtime.TrackConnection(Players.PlayerRemoving:Connect(function(plr)
		if plr.Character then
			ESP.RemoveEntry(plr.Character)
		end
	end))

	local lastEspUpdate = 0
	Runtime.TrackConnection(RunService.RenderStepped:Connect(function()
		if not State.Running or not Config.EspEnabled then
			return
		end
		local now = os.clock()
		if Config.EspTracers or (now - lastEspUpdate) >= 0.1 then
			lastEspUpdate = now
			ESP.UpdateVisuals()
		end
	end))
end

refreshQuestUi()

task.spawn(function()
	while State.Running do
		if Config.AutoLoot and Runtime.IsPlayed() then
			local startChar, startHrp = Runtime.GetCharacterParts()
			if startChar and startHrp then
				local originCF = startHrp.CFrame
				local moved = false
				local targets = Loot.GatherCandidates(false)
				for _, info in ipairs(targets) do
					if not State.Running or not Config.AutoLoot then
						break
					end
					if Loot.CollectOne(info) then
						moved = true
						task.wait(math.max(0.08, Config.LootDelay))
					end
				end
				if moved and Config.AutoReturn and State.Running then
					local curChar, curHrp = Runtime.GetCharacterParts()
					if curChar == startChar and curHrp == startHrp then
						Runtime.SafeTeleportCFrame(originCF, 0)
					end
				end
			end
		end
		task.wait(0.25)
	end
end)

task.spawn(function()
	while State.Running do
		if Config.AutoTeleportQuest and Runtime.IsPlayed() then
			local rec = Config.SelectedQuest and State.QuestRecords[Config.SelectedQuest]
			if not rec then
				local firstKey = next(State.QuestRecords)
				rec = firstKey and State.QuestRecords[firstKey]
			end
			if rec then
				Teleport.ToQuestTarget(rec, 12)
			end
		end
		task.wait(0.8)
	end
end)

task.spawn(function()
	while State.Running do
		if Config.EspEnabled then
			ESP.SyncTargets()
		end
		task.wait(0.5)
	end
end)
