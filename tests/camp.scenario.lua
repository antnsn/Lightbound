--@moods: missing full off grouped upgrade page
-- Camp Benefits (LibBound Camp.lua): the campfire buff's tooltip lists a line per camp feature;
-- chat names the ticked ones it lacks (paladin defaults: tent, chair, first aid, fish, mana, incense)
local m = wb.mood
wb.login({ saved = { LightboundDB = { skin = "lightbound", campMissing = m ~= "off", campWhen = m == "grouped" and "group" or nil } } })
local G = wb.G
local lines
if m == "full" then
	lines = { "Camp Benefits", "Camp Tent: rested experience", "Camp Chair: +2% critical strike", "First Aid Kit: +56 Stamina",
		"Fish Bowl: +8% all stats", "Mana Well: +29 mana every 5 sec", "Incense Candle: +25 Intellect" }
elseif m == "upgrade" then -- an upgraded feature counts as the basic one
	lines = { "Camp Benefits", "Tanning Rack: rested experience", "Field Guide: +2% crit", "Toxin Study: +56 Stamina",
		"Fishing Hut: +8%", "Fermenter: +29 mana", "Greenhouse: +25 Intellect" }
else
	lines = { "Camp Benefits", "Camp Chair: +2% critical strike", "First Aid Kit: +56 Stamina" }
end
local tip = { lines = {} }
for i, t in ipairs(lines) do tip.lines[i] = { leftText = t } end
G.C_UnitAuras.GetUnitAuraBySpellID = function(unit, id)
	if unit == "player" and id == 1229741 then return { auraInstanceID = 77, expirationTime = 9999, spellId = id } end
end
rawset(G, "C_TooltipInfo", { GetUnitAuraByAuraInstanceID = function(_, id) return id == 77 and tip or nil end })
wb.fire("UNIT_AURA", "player")
wb.advance(2)
if m == "missing" then
	wb.check(wb.printed("Camp Benefits without: Camp Tent, Fish Bowl, Incense Candle, Mana Well"), "chat names the missing ticked features")
	wb.fire("UNIT_AURA", "player")
	wb.advance(2)
	local n = 0
	for _, line in ipairs(wb.log) do
		local text = type(line) == "table" and (line.text or line.msg or line[1]) or line
		if tostring(text):find("Camp Benefits without", 1, true) then n = n + 1 end
	end
	wb.expect("only once per campfire buff", n, 1)
elseif m == "full" or m == "upgrade" then
	wb.check(not wb.printed("Camp Benefits without"), "nothing to say when all ticked features are there (" .. m .. ")")
elseif m == "off" then
	wb.check(not wb.printed("Camp Benefits without"), "quiet with the chat line off")
elseif m == "grouped" then
	wb.check(not wb.printed("Camp Benefits without"), "Show when: Only in a group (LibBound 98), alone: quiet")
	wb.join({ { name = "Uther", classFile = "PALADIN" } })
	wb.fire("UNIT_AURA", "player"); wb.advance(2)
	wb.check(wb.printed("Camp Benefits without"), "in a party: said")
elseif m == "page" then
	wb.slash("/lb")
	local page
	for _, p in ipairs(wb.ns.optionsState.pages) do if p.title == "Weapon & camp" then page = p.frame end end
	wb.check(page and -page.campBottom <= 470, "Weapon & camp fits: " .. tostring(page and -page.campBottom))
	wb.check(wb.frame("LightboundCampFrame") ~= nil, "the Camp Benefits timer card exists")
end
