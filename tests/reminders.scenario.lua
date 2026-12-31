--@moods: aura bless rf key stone migrate page
-- "Show when" per reminder (LibBound 98): Always, Only in a group, Hide in raid. It gates the card, its
-- warning and what the buff key casts; the Reminders page has a row per reminder.
local R = dofile(wb.dir .. "/Libs/LibBound/tests/reminders.lua")
local m = wb.mood
local s = wb.state
s.spells[465] = "Devotion Aura"
s.spells[19740], s.spells[20217] = "Blessing of Might", "Blessing of Kings"
s.spells[25780] = "Righteous Fury"
local db = { skin = "lightbound", pbRF = false }
if m == "stone" then
	db.stone = true
	s.bags[2862] = 1
	s.items[1000] = { name = "Sword", type = "Weapon", classID = 2, subclassID = 7 }
	s.slots[16] = 1000
elseif m == "migrate" then db.auraOnlyGrouped, db.blessOnlyGrouped = true, true
elseif m == "key" then db.pbAura = false
end
wb.login({ saved = { LightboundDB = db } })
local ns = wb.ns
local btn = wb.frame("LightboundPartyBuffButton")
local function Press() return btn:GetAttribute("macrotext") or "" end
wb.advance(7)
if m == "aura" then
	ns.GetAssign = function() return nil end
	R.Card(ns, "aura", "LightboundAuraFrame")
	for _, c in ipairs({ { "group", "alone", false }, { "group", "party", true }, { "noraid", "raid", false }, { "noraid", "party", true } }) do
		ns.db.auraWhen = c[1]
		R.Go(c[2]); wb.advance(2)
		wb.expect(("%s, %s: the buff key casts the aura"):format(c[1], c[2]), Press():find("Devotion Aura", 1, true) ~= nil, c[3])
	end
elseif m == "bless" then
	R.Card(ns, "bless", "LightboundBlessingFrame")
elseif m == "stone" then
	R.Card(ns, "stone", "LightboundStoneFrame")
elseif m == "rf" then
	-- the warning only comes in a group; the row is the old "Also in raids" switch
	R.Go("raid")
	wb.expect("in a raid, by default: the card", wb.shown("LightboundRighteousFuryFrame"), true)
	ns.db.raid = false
	R.Go("raid"); ns.Refresh()
	wb.expect("Hide in raid: gone", wb.shown("LightboundRighteousFuryFrame"), false)
	R.Go("party")
	wb.expect("in a party: there", wb.shown("LightboundRighteousFuryFrame"), true)
	wb.slash("/lb")
	for _, c in ipairs(ns.optionsState.controls) do
		if c.labelText == "Righteous Fury" and c.values then
			wb.expect("the row shows it", c.GetValueText(), "Hide in raid")
			c:GetScript("OnMouseWheel")(c, 1)
			wb.expect("the row sets it", ns.db.raid, true)
		end
	end
elseif m == "key" then
	ns.GetNormalAssign = function() return nil end
	ns.GetAssign = function() return 2 end -- Might
	wb.expect("Always by default", ns.db.pbWhen, "always")
	for _, c in ipairs({ { "always", "alone", true }, { "always", "raid", true }, { "group", "alone", false }, { "group", "party", true },
		{ "group", "raid", true }, { "noraid", "alone", true }, { "noraid", "party", true }, { "noraid", "raid", false } }) do
		ns.db.pbWhen = c[1]
		R.Go(c[2]); wb.advance(2)
		wb.expect(("%s, %s: the key casts blessings"):format(c[1], c[2]), Press():find("Blessing of Might", 1, true) ~= nil, c[3])
	end
	ns.ExplainPartyBuff()
	wb.check(wb.printed("no blessings here"), "/lb why says why not")
elseif m == "migrate" then
	wb.expect("the aura's Only when in a group", ns.db.auraWhen, "group")
	wb.expect("the blessings' too", ns.db.blessWhen, "group")
	local saved = wb.saved("LightboundDB")
	wb.expect("the old settings are gone", saved.auraOnlyGrouped == nil and saved.blessOnlyGrouped == nil, true)
	wb.expect("alone: no aura card", wb.shown("LightboundAuraFrame"), false)
	R.Go("party")
	wb.expect("in a party: the card", wb.shown("LightboundAuraFrame"), true)
elseif m == "page" then
	R.Rows(ns, { "Righteous Fury", "Aura", "My blessings (icons)", "Blessings (buff key)", "Weapon stone or oil", "Well-Rested", "Well Fed", "Camp Benefits" })
end
