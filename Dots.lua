-- Your Judgement on your target, with the time left drawn by the game (LibBound DotWatch). Off by
-- default: the Judgement icon (Combat page) already shows it; this adds the bar or timeline look.
-- One slot for every Judgement: they all come from the same cast, so the addon can't tell which one
-- you put on; the game draws the right icon on the bar. IDs are Classic values, placeholders until
-- checked in game (bead).
local _, ns = ...
if not ns.isPaladin then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallDotWatch(ns, {
	{ key = "judgement", name = "Judgement", icon = 135959, duration = 10, castIDs = { 20271 },
		ids = { 20186, 20354, 20355, 20185, 20344, 20345, 20346, 21183, 20188, 20300, 20301, 20302, 20303, 20184 } },
}, { default = false })
