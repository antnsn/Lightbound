-- Lightbound on LibBound: the options window and its pages, /lb commands, the travel panel with
-- the Hearthstone (every Bound addon has it), the minimap button.
local s = wb.state
s.spells = { [20375] = "Seal of Command", [20271] = "Judgement" }
s.bags[6948] = 1
wb.login({ saved = { LightboundDB = { skin = "lightbound" } } })
wb.advance(7)
wb.slash("/lb")
wb.check(wb.shown("LightboundOptions"), "/lb opens the options")
local titles = {}
for _, p in ipairs(wb.ns.optionsState.pages) do titles[#titles + 1] = p.title end
local list = table.concat(titles, ", ")
-- the sidebar in three groups (You, Group, General), in the order Options.lua lists them
wb.expect("pages in sidebar order", list, "Self buffs, Combat, My buffs, Reminders, Reagents, Weapon & camp, Twist, DoTs, "
	.. "Buff key, Cleanse, Raid, Requests & overview, Announce, Tanks, Trackers, Stats, Extras, Skin")
wb.check(list:find("Extras, Skin$"), "the shared Extras and Skin last")
wb.expect("18 pages: 15 after the merges (Self buffs, Raid, Requests & overview), plus DoTs, Stats and Reminders", #titles, 18)
-- every page fits the window (494 px; pages don't scroll)
for _, p in ipairs(wb.ns.optionsState.pages) do
	if p.frame.y then
		wb.check(-p.frame.y <= 470, p.title .. " fits: " .. -p.frame.y .. " of 494 px")
	end
end
-- a setting that needs another greys out while that one is off
local db = wb.saved("LightboundDB")
local function RowOf(page, label)
	for _, c in ipairs(wb.ns.optionsState.controls) do
		if c.depends ~= nil and c:GetParent() == page then
			for _, r in ipairs({ c:GetRegions() }) do
				if r.GetText and r:GetText() == label then return c end
			end
		end
	end
end
local selfPage
for _, p in ipairs(wb.ns.optionsState.pages) do if p.title == "Self buffs" then selfPage = p.frame end end
local soundRow = RowOf(selfPage, "Warning sound")
wb.check(soundRow and soundRow.depends, "Warning sound depends on the Righteous Fury warning")
if soundRow then
	db.enabled = false; soundRow.Sync()
	wb.expect("greyed out while the warning is off", soundRow.off, true)
	local before = db.sound
	soundRow:GetScript("OnClick")(soundRow)
	wb.expect("and a click changes nothing", db.sound, before)
	db.enabled = true; soundRow.Sync()
	wb.expect("back when the warning is on", soundRow.off, false)
end
wb.slash("/lb rested")
wb.expect("/lb rested toggles Well-Rested", wb.saved("LightboundDB").wellRested, false)
wb.slash("/lbrested")
wb.expect("and the space-free alias", wb.saved("LightboundDB").wellRested, true)
wb.slash("/rfr toggle")
wb.expect("/rfr still works", wb.saved("LightboundDB").enabled, false)
wb.slash("/lb ignore Curse of Tongues")
wb.check(wb.saved("LightboundDB").clIgnore["curse of tongues"], "/lb ignore keeps its behaviour")
wb.check(wb.frame("LibDBIcon10_Lightbound"), "minimap button (LibDBIcon, so minimap addons collect it)")
wb.openGameMenu()
wb.expect("the travel panel with the Hearthstone", wb.shown("LightboundTravel"), true)
wb.closeGameMenu()
wb.slash("/lb unlock")
wb.check(wb.shown("LightboundWellRestedFrame"), "unlocked: the Well-Rested card shows to be placed")
wb.slash("/lb lock")
-- Lightbound keeps its own buff key (blessings, Greater Blessings): no shared LibBound one beside it
wb.expect("no LibBound buff key button", wb.frame("LightboundBuffKey"), nil)
wb.expect("and no shared buff key setting", wb.ns.BindBuffKey, nil)
