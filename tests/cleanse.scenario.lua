--@moods: cleanse purify ignore key quiet always
-- the Cleanse frame (LibBound Cleanse.lua, moved from Lightbound): a group member with a debuff the
-- paladin can remove gets a row that casts on them; Purify alone leaves Magic alone; /lb ignore;
-- the mouseover key. The stand-in client has no SecureGroupHeader, so the frame runs as the list.
local m = wb.mood
local s = wb.state
s.spells = { [20375] = "Seal of Command", [20271] = "Judgement", [1152] = "Purify", [4987] = "Cleanse" }
if m == "purify" then s.known[4987] = false end
wb.login({ saved = { LightboundDB = { skin = "lightbound" } } })
local G = wb.G
local bound = {}
G.SetOverrideBindingClick = function(owner, prio, key, button) bound[key] = button end
G.ClearOverrideBindings = function() bound = {} end
wb.join({ { unit = "party1", name = "Friend", classFile = "WARRIOR" } })
local debuff = m == "purify" and { name = "Frost Nova", spellId = 122, dispelName = "Magic", icon = 135848 }
	or { name = "Venom", spellId = 111, dispelName = "Poison", icon = 136016 }
s.auras.party1 = { debuff }
wb.fire("UNIT_AURA", "party1")
wb.advance(2)
local row = wb.frame("LightboundCleanseRow1")
wb.check(row ~= nil, "the cleanse rows exist")

if m == "cleanse" then
	wb.expect("the afflicted member's row casts on them", row:GetAttribute("unit"), "party1")
	wb.expect("with Cleanse on a left click", row:GetAttribute("lb-spell1"), "Cleanse")
	wb.expect("as a macro", row:GetAttribute("type1"), "macro")
	wb.expect("cast on the clicked member, not on you", row:GetAttribute("macrotext1"), "/cast [@" .. row:GetAttribute("unit") .. ",help,nodead] Cleanse")
	wb.check(row.data ~= nil, "and the row shows the debuff")
	wb.check(wb.shown("LightboundCleanseFrame"), "the frame is up")
	-- the options page and all its rows fit on the page
	wb.slash("/lb")
	local page
	for _, p in ipairs(wb.ns.optionsState.pages) do if p.title == "Cleanse" then page = p.frame end end
	wb.check(page ~= nil, "the Cleanse options page is there")
	wb.check(page and -page.cleanseBottom <= page:GetHeight(), "and fits the window: " .. tostring(page and page.cleanseBottom))
elseif m == "purify" then
	wb.expect("Purify is the spell", row:GetAttribute("lb-spell1"), "Purify")
	wb.check(row.data == nil, "and a Magic debuff is not something it can remove")
elseif m == "ignore" then
	wb.slash("/lb ignore Venom")
	wb.check(wb.saved("LightboundDB").clIgnore.venom, "/lb ignore keeps a debuff name")
	wb.fire("UNIT_AURA", "party1")
	wb.advance(2)
	wb.check(row.data == nil, "an ignored debuff gets no row")
	wb.slash("/lbignore Venom")
	wb.check(not wb.saved("LightboundDB").clIgnore.venom, "the space-free alias toggles it back")
elseif m == "quiet" or m == "always" then
	-- clQuiet (on by default): out of combat the frame hides once nobody needs a cleanse
	if m == "always" then wb.ns.db.clQuiet = false end
	-- the stand-in client doesn't run visibility drivers: record them (the real one hides the frame)
	local drivers = {}
	local reg, unreg = G.RegisterStateDriver, G.UnregisterStateDriver
	G.RegisterStateDriver = function(f, name, cond) reg(f, name, cond); if name == "visibility" then drivers[f] = cond end end
	G.UnregisterStateDriver = function(f, name) if name == "visibility" then drivers[f] = nil end return unreg(f, name) end
	local frame = wb.frame("LightboundCleanseFrame")
	s.auras.party1 = {}
	wb.fire("UNIT_AURA", "party1")
	wb.advance(2)
	if m == "quiet" then
		wb.expect("hidden out of combat with nothing to remove, shown in combat", drivers[frame], "[combat] show; hide")
		s.auras.party1 = { debuff }
		wb.fire("UNIT_AURA", "party1")
		wb.advance(2)
		wb.expect("back as soon as someone needs it", drivers[frame], nil)
		wb.expect("and shown", wb.shown("LightboundCleanseFrame"), true)
	else
		wb.expect("Only in combat off: no driver", drivers[frame], nil)
		wb.expect("and the frame stays up", wb.shown("LightboundCleanseFrame"), true)
	end
elseif m == "key" then
	wb.ns.db.clKey = "F"
	wb.ns.ApplyCleanseKey()
	wb.expect("the key clicks the cleanse button", bound.F, "LightboundCleanseKeyButton")
	local key = wb.frame("LightboundCleanseKeyButton")
	wb.expect("which casts on the mouseover, else the target", key:GetAttribute("macrotext"),
		"/cast [@mouseover,help,nodead][help,nodead] Cleanse")
end
