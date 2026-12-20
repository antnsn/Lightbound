--@moods: presets off
-- the stats panel beside the character sheet (LibBound Stats, tests/stats.lua): each spec shows
-- its rows in order and is never empty, rows are switched on the Stats page, hit reads "x% / cap",
-- the master switch turns it all off, and the text stays inside the box
local st = wb.state
st.spells = { [20375] = "Seal of Command", [20271] = "Judgement" }
st.bags[6948] = 1
if wb.mood == "off" then
	wb.login({ saved = { LightboundDB = { stats = false } } })
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Off(wb.ns)
else
	wb.login()
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Fake()
	S.Run(wb.ns, {
		{ trees = { 0, 0, 0 }, name = "Retribution", rows = { "hit", "str", "crit", "ap", "sp", "int" } }, -- no talent point yet
		{ trees = { 31, 0, 20 }, name = "Holy", rows = { "heal", "int", "scrit", "spi", "mp5" } },
		{ trees = { 0, 31, 20 }, name = "Protection", rows = { "sta", "armor", "def", "hit", "sp" } },
		{ trees = { 5, 10, 36 }, name = "Retribution", rows = { "hit", "str", "crit", "ap", "sp", "int" } },
	})
end
