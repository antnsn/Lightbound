-- Lightbound's option pages (/lb). LibBound builds the window, the widgets, and the shared Extras
-- (Well-Rested, Well Fed, Carrot on a Stick, explanations, minimap) and
-- Skin pages. Modules add their own pages through ns.optionPages; these come first.
local _, ns = ...
if not ns.isPaladin then return end -- not a paladin: load nothing (see Core.lua)
local Bound = LibStub("LibBound-1.0")

local UI = ns.UI
local C = UI.C
local Font = UI.Font
local Button, Toggle, DBToggle, Slider, Cycle, Section, NewPage, KeyButton =
	UI.Button, UI.Toggle, UI.DBToggle, UI.Slider, UI.Cycle, UI.Section, UI.NewPage, UI.KeyButton
local CONTENT_W = UI.CONTENT_W

local HALF = math.floor(CONTENT_W / 2)

-- Righteous Fury, aura and seal: the three "is my own buff up" warnings on one page, toggles in
-- two columns so it fits the window
local function BuildSelf()
	local p = NewPage("Self buffs", "Warnings when Righteous Fury, your aura or your seal is missing.")
	local W = CONTENT_W
	p:Add(Section(p, p.y, "Righteous Fury") + 2)
	DBToggle(p, 0, p.y, HALF, "enabled", "Warn when it's missing")
	p:Add(select(2, DBToggle(p, HALF, p.y, W - HALF, "sound", "Play a warning sound")) + 6)
	DBToggle(p, 0, p.y, HALF, "world", "Also in party outside instances")
	p:Add(select(2, DBToggle(p, HALF, p.y, W - HALF, "raid", "Also in raids")) + 10)

	p:Add(Section(p, p.y, "Aura") + 2)
	DBToggle(p, 0, p.y, HALF, "auraWarn", "Warn when no aura is up")
	p:Add(select(2, DBToggle(p, HALF, p.y, W - HALF, "auraOnlyGrouped", "Only when in a group")) + 6)
	DBToggle(p, 0, p.y, HALF, "auraStrict", "Also when it's not the assigned one")
	p:Add(select(2, DBToggle(p, HALF, p.y, W - HALF, "pbAura", "Cast it with the buff key")) + 8)
	p:Add(select(2, Cycle(p, p.y, "My aura", ns.AURAS,
		function() return ns.db.auraChoice end,
		function(v) ns.db.auraChoice = v end,
		function() local w = ns.WantedAura and ns.WantedAura(); return w and ("using " .. w) or "" end)))
	p:Add(UI.Note(p, p.y, "When the buff key uses group assignments, the aura the group assigned you wins.") + 6)

	p:Add(Section(p, p.y, "Seal timer") + 2)
	DBToggle(p, 0, p.y, HALF, "seal", "Show the seal timer")
	p:Add(select(2, DBToggle(p, HALF, p.y, W - HALF, "sealEmptyInCombat", "Empty bar in combat")) + 8)
	p:Add(select(2, Slider(p, p.y, "Bar height", "sealHeight", 60, 600, 10, " px")) + 4)
	p:Add(select(2, Slider(p, p.y, "Bar width", "sealWidth", 10, 60, 1, " px")))
	p.selfBottom = p.y
end

local function BuildBlessings()
	local p = NewPage("My buffs", "Icons with time left for the blessings you want on yourself.")
	local W = CONTENT_W
	p:Add(select(2, DBToggle(p, 0, p.y, W, "blessEnabled", "Show my blessings")) + 6)
	p:Add(Section(p, p.y - 4, "Track") + 6)
	local colW = math.floor(W / 3)
	for i, b in ipairs(ns.BLESSINGS) do
		local col, rowI = (i - 1) % 3, math.floor((i - 1) / 3)
		Toggle(p, col * colW, p.y - rowI * 30, colW - 10, b.key, nil,
			function() return ns.db.blessTrack[b.key] end,
			function(v) ns.db.blessTrack[b.key] = v end)
	end
	p:Add(math.ceil(#ns.BLESSINGS / 3) * 30 + 8)
	p:Add(Section(p, p.y, "When") + 6)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "blessOnlyProblems", "Only show missing or nearly expired blessings")) + 4)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "blessOnlyGrouped", "Only when in a group")) + 4)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "blessHideResting", "Hide in cities and inns")) + 12)
	Slider(p, p.y, "Nearly expired at", "blessWarnMinutes", 1, 10, 1, " min")
end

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
		function() ns.ApplyPartyBuffKey() end)) + 10)

	p:Add(select(2, KeyButton(p, p.y, "Key", "pbKey", function() ns.ApplyPartyBuffKey() end, "buff key")) + 6)

	p:Add(Section(p, p.y, "How it casts") + 6)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "pbShowNext", "Show what the next press will cast")) + 4)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "pbRF", "Cast Righteous Fury first if it's missing")) + 4)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "pbGreater", "Greater Blessings in raid", "Needs the spell and Symbol of Kings in your bags.")) + 12)
	Slider(p, p.y, "Rebuff with time left", "pbRefreshMinutes", 0, 4, 1, " min")
end

local function BuildCombat()
	local p = NewPage("Combat", "Shows when Hammer of Wrath or Exorcism can be cast, and your Judgement on the target.")
	local W = CONTENT_W
	p:Add(Section(p, p.y - 4, "Procs") + 2)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "procEnabled", "Hammer of Wrath and Exorcism alert",
		"Hammer of Wrath when the target is under 20%, Exorcism on undead and demons. Only when off cooldown.")) + 4)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "procSound", "Play a sound when it shows")) + 4)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "procArt", "Painted Exorcism",
		"A painted skull in holy fire, burning, instead of the game's icon. Untick for the plain icon.", function() ns.Refresh() end)) + 14)
	p:Add(Section(p, p.y, "Judgement") + 2)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "judgeEnabled", "Show your Judgement on the target", "Icon with seconds left.")) + 4)
	p:Add(select(2, DBToggle(p, 0, p.y, W, "judgeMissing", "Remind me when it's missing", "A dim icon in combat when your target has no Judgement from you.")) + 4)
end

-- the raid overview's settings, as a section on the Requests page (Requests.lua)
function ns.OverviewSection(p)
	local W = CONTENT_W
	p:Add(Section(p, p.y, "Raid overview") + 2)
	DBToggle(p, 0, p.y, HALF, "ovEnabled", "Show the overview")
	p:Add(select(2, DBToggle(p, HALF, p.y, W - HALF, "ovOnlyRaid", "Only in raids")) + 6)
	p:Add(UI.Note(p, p.y, "Each class you bless: how many miss it and the shortest time left. Red = someone is missing it, gold = running low. A click blesses the class (in a raid the Greater Blessing, needs Symbol of Kings), out of combat. Unlock frames to move it."))
end

local function BuildReagents()
	local p = NewPage("Reagents", "Buys reagents at any vendor that sells them, and warns when you run low.")
	local W = CONTENT_W
	p:Add(select(2, DBToggle(p, 0, p.y, W, "reagentBuy", "Buy reagents at vendors automatically")) + 10)
	p:Add(select(2, Slider(p, p.y, "Keep Symbol of Kings", "reagentKings", 0, 200, 10, "")) + 6)
	p:Add(select(2, Slider(p, p.y, "Keep Symbol of Divinity", "reagentDivinity", 0, 20, 1, "")) + 6)
	p:Add(select(2, Slider(p, p.y, "Warn below (Symbol of Kings)", "reagentWarn", 0, 100, 5, "")) + 6)
	local n = Font(p, 12, C.dim)
	n:SetPoint("TOPLEFT", 0, p.y); n:SetPoint("RIGHT", p, "RIGHT")
	n:SetText("Symbol of Kings is bought once you know a Greater Blessing, Symbol of Divinity once you know Divine Intervention. 0 turns one off.")
end

-- before the pages other modules added
local mine = { BuildSelf, BuildCombat, BuildBlessings, BuildKey, BuildReagents }
for i, build in ipairs(mine) do table.insert(ns.optionPages, i, build) end

Bound.InstallOptions(ns, {
	header = "Paladin buffs",
	launcher = "Paladin buffing and self-buff helper.",
})
