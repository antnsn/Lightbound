--@moods: default stone wizard mana nooil staff
-- the weapon stone/oil card (LibBound WeaponStone.lua): off by default; a stone that fits the
-- weapon, or the oil you picked, on a click
local m = wb.mood
local s = wb.state
local b = s.bags
b[3239] = 2; b[2862] = 1        -- rough weighted and sharpening stones
if m ~= "nooil" then b[20746] = 1; b[20750] = 3; b[20747] = 2 end -- lesser wizard, wizard, lesser mana oil
s.items[1000] = { name = "Mace", type = "Weapon", classID = 2, subclassID = 4 }
s.items[1001] = { name = "Staff", type = "Weapon", classID = 2, subclassID = 10 }
s.slots[16] = m == "staff" and 1001 or 1000
local kind = ({ wizard = "Wizard Oil", mana = "Mana Oil", nooil = "Wizard Oil", staff = "Stone" })[m] or "Stone"
wb.login({ saved = { LightboundDB = { skin = "lightbound", stone = m ~= "default", stKind = kind } } })
wb.advance(3)
local function Macro(text)
	for _, f in ipairs(wb.frames()) do
		local mt = f:GetAttribute("macrotext")
		if mt and f.__shown and mt:find(text, 1, true) then return f end
	end
end
local card = wb.frame("LightboundStoneFrame")
local status = card.statusText:GetText() or ""
if m == "default" then
	wb.expect("off by default", wb.shown("LightboundStoneFrame"), false)
	wb.slash("/lb")
	local found
	for _, p in ipairs(wb.ns.optionsState.pages) do if p.title == "Weapon & camp" then found = p end end
	wb.check(found ~= nil, "the Weapon & camp options page is there")
elseif m == "nooil" then
	wb.expect("card shows", wb.shown("LightboundStoneFrame"), true)
	wb.expect("says no oil", status, "No wizard oil in your bags")
else
	local id = ({ stone = 3239, staff = 3239, wizard = 20750, mana = 20747 })[m]
	wb.expect("card shows", wb.shown("LightboundStoneFrame"), true)
	wb.check(Macro(("/use item:%d\n/use 16"):format(id)), "a click uses item " .. id .. " on the main hand")
	wb.expect("titled for the kind", card.titleText:GetText(), (m == "wizard" or m == "mana") and "Weapon oil" or "Weapon stone")
	wb.setWeaponEnchant(1800, 1)
	wb.advance(2)
	wb.expect("gone once it's on", wb.shown("LightboundStoneFrame"), false)
end
