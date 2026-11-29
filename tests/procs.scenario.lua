--@moods: painted plain nottarget
-- the proc icons (Combat.lua): Exorcism on an undead target, as the painting (procArt, on by
-- default) or the game's icon
local m = wb.mood
local s = wb.state
s.spells[879] = "Exorcism"
s.known["Hammer of Wrath"] = false -- not learned: only Exorcism can show
s.target = { name = "Skeleton", enemy = true, health = 100, healthMax = 100 }
wb.login({ saved = { LightboundDB = { skin = "lightbound", procArt = m ~= "plain" } } })
rawset(wb.G, "UnitCreatureType", function(unit) if unit == "target" and m ~= "nottarget" then return "Undead" end return "Beast" end)
wb.fire("PLAYER_TARGET_CHANGED")
wb.advance(1)
local f = wb.frame("LightboundProcFrame")
local icon
for _, c in ipairs({ f:GetChildren() }) do if c.paint and c:IsShown() then icon = c end end
if m == "nottarget" then
	wb.check(not wb.shown("LightboundProcFrame"), "a beast: no Exorcism")
	return
end
wb.check(wb.shown("LightboundProcFrame") and icon, "an undead target: the Exorcism icon shows")
if m == "painted" then
	wb.check(icon.paint:IsShown() and not icon.tex:IsShown(), "painted by default: the painting, not the game's icon")
	wb.check(icon.paint.loop and icon.paint.loop:IsPlaying(), "its loop plays")
	wb.expect("the sheet", icon.paint.tex:GetTexture(), "Interface\\AddOns\\Lightbound\\Media\\ExorcismLoop")
else
	wb.check(icon.tex:IsShown() and not icon.paint:IsShown(), "Painted Exorcism off: the game's icon")
end
