-- Lightbound's option pages (/lb). LibBound builds the window, the widgets, and the shared Extras
-- (Well-Rested, Well Fed, Carrot on a Stick, explanations, minimap) and
-- Skin pages. Modules add their own pages through ns.optionPages; these come first. The sidebar
-- shows them in three groups (InstallOptions groups, by page title). Pages don't scroll: keep each
-- within 494 px (p.y; tests/options.scenario.lua checks every page).
local _, ns = ...
if not ns.isPaladin then return end -- not a paladin: load nothing (see Core.lua)
local Bound = LibStub("LibBound-1.0")

local UI = ns.UI
local Button, Toggle, DBToggle, Slider, Cycle, Section, NewPage, KeyButton =
	UI.Button, UI.Toggle, UI.DBToggle, UI.Slider, UI.Cycle, UI.Section, UI.NewPage, UI.KeyButton
local CONTENT_W = UI.CONTENT_W

local HALF = math.floor(CONTENT_W / 2)
local IND = 22 -- a setting that only matters while another is on sits under it, this far in

-- grey a row out while the setting `key` is off: Needs("key", DBToggle(...)) returns the row and height
local function Needs(key, row, h)
	row:SetDepends(function() return ns.db[key] end)
	return row, h
end

-- Righteous Fury, aura and seal: the three "is my own buff up" warnings on one page. Each
-- switch on its own line, the settings that need it indented under it. 462 of 494 px.
local function BuildSelf()
	local p = NewPage("Self buffs", "Warnings when Righteous Fury, your aura or your seal is missing.")
	local W = CONTENT_W
	p:Add(Section(p, p.y, "Righteous Fury") + 2)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "enabled", "Warn when it's missing")) + 2)
	-- three short ones in a row (uneven columns: the last label is the long one)
	Needs("enabled", DBToggle(p, IND, p.y, 150, "sound", "Warning sound"))
	Needs("enabled", DBToggle(p, IND + 150, p.y, 140, "raid", "Also in raids"))
	p:Add(select(2, Needs("enabled", DBToggle(p, IND + 290, p.y, W - IND - 290, "world", "Also outside instances"))) + 8)

	p:Add(Section(p, p.y, "Aura") + 2)
	-- two switches side by side; the two under them change both (Auras.lua: Applies, AuraNeeded)
	DBToggle(p, 0, p.y, HALF, "auraWarn", "Warn when no aura is up")
	p:Add(select(2, DBToggle(p, HALF, p.y, W - HALF, "pbAura", "Cast it with the buff key")) + 2)
	local function AuraOn() return ns.db.auraWarn or ns.db.pbAura end
	DBToggle(p, IND, p.y, HALF - IND, "auraOnlyGrouped", "Only when in a group"):SetDepends(AuraOn)
	local strict, h = DBToggle(p, HALF + IND, p.y, W - HALF - IND, "auraStrict", "Also when another is up")
	strict:SetDepends(AuraOn)
	p:Add(h + 6)
	p:Add(select(2, Cycle(p, p.y, "My aura", ns.AURAS,
		function() return ns.db.auraChoice end,
		function(v) ns.db.auraChoice = v end,
		function()
			local w = ns.WantedAura and ns.WantedAura()
			if not w then return "" end
			-- the Blessings window's aura wins in a raid with assignments (ns.WantedAura)
			local assigned = IsInRaid() and ns.HasAssignments and ns.HasAssignments()
				and ns.PP_AURA and ns.PP_AURA[ns.GetAuraAssign(ns.MyName())]
			if assigned and w == assigned and w ~= ns.db.auraChoice then return "using " .. w .. " (raid assignment)" end
			if w ~= ns.db.auraChoice then return "using " .. w end -- the choice isn't learned yet
			return "using " .. w .. "; raid assignments win"
		end)) + 6)

	p:Add(Section(p, p.y, "Seal timer") + 2)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "seal", "Show the seal timer")) + 2)
	p:Add(select(2, Needs("seal", DBToggle(p, IND, p.y, W - IND, "sealEmptyInCombat", "Empty bar in combat"))) + 8)
	p:Add(select(2, Slider(p, p.y, "Bar height", "sealHeight", 60, 600, 10, " px")) + 4)
	p:Add(select(2, Slider(p, p.y, "Bar width", "sealWidth", 10, 60, 1, " px")))
	p.selfBottom = p.y
end

-- 366 of 494 px
local function BuildBlessings()
	local p = NewPage("My buffs", "Icons with time left for the blessings you want on yourself.")
	local W = CONTENT_W
	p:Add(select(2, DBToggle(p, 0, p.y, W, "blessEnabled", "Show my blessings")) + 6)
	p:Add(Section(p, p.y - 4, "Track") + 6)
	local colW = math.floor((W - IND) / 3)
	for i, b in ipairs(ns.BLESSINGS) do
		local col, rowI = (i - 1) % 3, math.floor((i - 1) / 3)
		Needs("blessEnabled", Toggle(p, IND + col * colW, p.y - rowI * 30, colW - 10, b.key, nil,
			function() return ns.db.blessTrack[b.key] end,
			function(v) ns.db.blessTrack[b.key] = v end))
	end
	p:Add(math.ceil(#ns.BLESSINGS / 3) * 30 + 8)
	p:Add(Section(p, p.y, "When") + 6)
	p:Add(select(2, Needs("blessEnabled", DBToggle(p, IND, p.y, W - IND, "blessOnlyProblems", "Only show missing or nearly expired blessings"))) + 4)
	p:Add(select(2, Needs("blessEnabled", DBToggle(p, IND, p.y, W - IND, "blessOnlyGrouped", "Only when in a group"))) + 4)
	p:Add(select(2, Needs("blessEnabled", DBToggle(p, IND, p.y, W - IND, "blessHideResting", "Hide in cities and inns"))) + 12)
	Slider(p, p.y, "Nearly expired at", "blessWarnMinutes", 1, 10, 1, " min")
end

-- 370 of 494 px
local function BuildKey()
	local p = NewPage("Buff key", "One key, out of combat: Righteous Fury, then your aura, then the blessings in your row of the Blessings window.")
	local W = CONTENT_W
	-- who gets what lives in the Blessings window only; this page is about the key itself
	local rb = Button(p, "Open blessings", 150, 26, true)
	rb:SetPoint("TOPLEFT", 0, p.y)
	rb:SetScript("OnClick", function()
		if ns.optionsState.win then ns.optionsState.win:Hide() end
		if ns.OpenRaidWindow then ns.OpenRaidWindow() elseif ns.ToggleRaidWindow then ns.ToggleRaidWindow() end
	end)
	p:Add(40)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "pbEnabled", "Buff the group with one key", nil,
		function() ns.ApplyPartyBuffKey() end)) + 6)
	p:Add(select(2, KeyButton(p, p.y, "Key", "pbKey", function() ns.ApplyPartyBuffKey() end, "buff key")) + 6)
	p:Add(select(2, Needs("pbEnabled", DBToggle(p, IND, p.y, W - IND, "pbShowNext", "Show what the next press will cast"))) + 2)
	p:Add(select(2, Needs("pbEnabled", DBToggle(p, IND, p.y, W - IND, "pbRF", "Cast Righteous Fury first if it's missing"))) + 10)

	-- these two also steer the raid overview's clicks (Overview.lua): not greyed with the key
	p:Add(Section(p, p.y, "How it casts") + 6)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "pbGreater", "Greater Blessings in raid", "Needs the spell and Symbol of Kings in your bags.")) + 12)
	Slider(p, p.y, "Rebuff with time left", "pbRefreshMinutes", 0, 4, 1, " min")
end

-- about 341 of 494 px (the first description wraps to two lines)
local function BuildCombat()
	local p = NewPage("Combat", "Shows when Hammer of Wrath or Exorcism can be cast, and your Judgement on the target.")
	local W = CONTENT_W
	p:Add(Section(p, p.y - 4, "Procs") + 2)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "procEnabled", "Hammer of Wrath and Exorcism alert",
		"Hammer of Wrath when the target is under 20%, Exorcism on undead and demons. Only when off cooldown.")) + 2)
	p:Add(select(2, Needs("procEnabled", DBToggle(p, IND, p.y, W - IND, "procSound", "Play a sound when it shows"))) + 2)
	p:Add(select(2, Needs("procEnabled", DBToggle(p, IND, p.y, W - IND, "procArt", "Painted Exorcism",
		"A burning skull in holy fire instead of the game's icon.", function() ns.Refresh() end))) + 14)
	p:Add(Section(p, p.y, "Judgement") + 2)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "judgeEnabled", "Show your Judgement on the target", "Icon with seconds left.")) + 2)
	p:Add(select(2, Needs("judgeEnabled", DBToggle(p, IND, p.y, W - IND, "judgeMissing", "Remind me when it's missing",
		"A dim icon in combat when your target has no Judgement from you."))) + 4)
end

-- the raid overview's settings, as a section on the Requests page (Requests.lua)
function ns.OverviewSection(p)
	local W = CONTENT_W
	p:Add(Section(p, p.y, "Raid overview") + 2)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "ovEnabled", "Show the overview",
		"A row per class you bless: how many miss it and the shortest time left (red: someone misses it, gold: running low). "
		.. "A click blesses the class out of combat; in a raid with the Greater Blessing (needs Symbol of Kings).")) + 2)
	p:Add(select(2, Needs("ovEnabled", DBToggle(p, IND, p.y, W - IND, "ovOnlyRaid", "Only in raids"))))
end

-- about 281 of 494 px (the description wraps to two lines)
local function BuildReagents()
	local p = NewPage("Reagents", "Buys reagents at any vendor that sells them, and warns when you run low.")
	p:Add(select(2, DBToggle(p, 0, p.y, CONTENT_W, "reagentBuy", "Buy reagents at vendors automatically",
		"Symbol of Kings once you know a Greater Blessing, Symbol of Divinity once you know Divine Intervention. "
		.. "A count of 0 buys none.")) + 10)
	p:Add(select(2, Slider(p, p.y, "Keep Symbol of Kings", "reagentKings", 0, 200, 10, "")) + 6)
	p:Add(select(2, Slider(p, p.y, "Keep Symbol of Divinity", "reagentDivinity", 0, 20, 1, "")) + 6)
	p:Add(select(2, Slider(p, p.y, "Warn below (Symbol of Kings)", "reagentWarn", 0, 100, 5, "")) + 6)
end

-- before the pages other modules added
local mine = { BuildSelf, BuildCombat, BuildBlessings, BuildKey, BuildReagents }
for i, build in ipairs(mine) do table.insert(ns.optionPages, i, build) end

Bound.InstallOptions(ns, {
	header = "Paladin helper",
	launcher = "Paladin buffing and self-buff helper.",
	-- the sidebar in groups, by page title (LibBound's own: Extras, Skin; Camp sits on Weapon & camp)
	groups = {
		{ "You", { "Self buffs", "Combat", "My buffs", "Reagents", "Weapon & camp", "Twist", "DoTs" } },
		{ "Group", { "Buff key", "Cleanse", "Raid", "Requests & overview", "Announce", "Tanks" } },
		{ "General", { "Trackers", "Stats", "Extras", "Skin" } },
	},
})
