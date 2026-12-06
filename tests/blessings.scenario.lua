-- The Blessings window (/lb blessings): Classes and Players are tabs, and solo it shows your own
-- row with a "Not in a group" block under it instead of a footnote.
wb.login({ saved = { LightboundDB = { skin = "lightbound" } } })
wb.advance(7)
wb.slash("/lb blessings")
wb.check(wb.shown("LightboundRaidFrame"), "/lb blessings opens the window")
local win = wb.frame("LightboundRaidFrame")
wb.expect("the Classes tab is selected", win.tabs.classes.selected, true)
wb.expect("the Players tab is not", win.tabs.players.selected, false)
wb.check(win.empty:IsShown(), "solo: the Not in a group block shows")
wb.expect("and the footnote is empty", win.status:GetText(), "")
