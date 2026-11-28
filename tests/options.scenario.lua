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
wb.check(list:find("^Self buffs, Combat, My buffs, Buff key, Reagents, "),
	"Lightbound's own pages first: " .. list)
wb.check(list:find("Extras, Skin$"), "the shared Extras and Skin last")
wb.expect("15 pages after the merges (Self buffs, Raid, Requests & overview)", #titles, 15)
-- every merged page fits the window (494 px)
for _, p in ipairs(wb.ns.optionsState.pages) do
	if p.title == "Self buffs" or p.title == "Raid" or p.title == "Requests & overview" then
		wb.check(-p.frame.y <= 470, p.title .. " fits: " .. -p.frame.y .. " of 494 px")
	end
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
