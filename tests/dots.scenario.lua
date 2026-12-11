--@moods: default on
-- Your Judgement on the target (Dots.lua, LibBound DotWatch): off by default in Lightbound
local s = wb.state
s.spells = { [20375] = "Seal of Command", [20271] = "Judgement" }
s.target = { name = "Defias Thug", enemy = true, guid = "Creature-0-1-1-1-100-1" }
wb.login(wb.mood == "on" and { saved = { LightboundDB = { dots = true } } } or nil)
wb.advance(2)
local name = "LightboundDots"
local function visible() return wb.shown(name) and (wb.frame(name):GetAlpha() or 1) > 0 end
wb.combat(true); wb.advance(0.5)
if wb.mood == "default" then
	wb.expect("off by default (the Judgement icon shows it)", wb.ns.db.dots, false)
	wb.check(not visible(), "so not shown")
else
	wb.check(visible(), "switched on: shown in combat")
	local slots = wb.ns.DotSlots()
	wb.expect("one Judgement slot, known through the Judgement cast", #slots == 1 and slots[1].key, "judgement")
end
