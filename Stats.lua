-- The stats a paladin gears for, per spec, for the panel beside the character sheet (LibBound Stats).
-- tree: the talent tree in the game's order; the tree with the most points picks the preset, the
-- Stats options page can pick another and tick rows on or off. Row ids: lib.STAT_ROWS in LibBound.
local _, ns = ...
if ns.disabled then return end

ns.StatPresets({
	{ key = "holy", name = "Holy", tree = 1, rows = { "heal", "int", "scrit", "spi", "mp5" } },
	{ key = "prot", name = "Protection", tree = 2, rows = { "sta", "armor", "def", "hit", "sp" } },
	{ key = "ret", name = "Retribution", tree = 3, default = true, rows = { "hit", "str", "crit", "ap", "sp", "int" } }, -- before any talent point
})
