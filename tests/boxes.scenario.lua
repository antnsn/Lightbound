-- Every box (LibBound 77): a right-click minimizes a movable frame that isn't a card into the dock,
-- one bar shared by all Bound addons; a click on its name brings it back. Saved per frame. A
-- protected box in combat fades and hides when the fight is over. A secure button inside a box
-- minimizes the box on a right-click.
wb.login({ saved = { LightboundDB = {} } })
wb.advance(7)
local G, ns = wb.G, wb.ns
local lib = G.LibStub("LibBound-1.0")
local box = G.CreateFrame("Frame", "LightboundTestBox", G.UIParent)
ns.MakeMovable(box, "testPoint")
box:Show()
wb.check(box.isDismissable, "a movable frame becomes a box")
box.__scripts.OnMouseUp(box, "RightButton")
wb.check(not box:IsShown(), "right-click: the box goes")
local dock = lib.dock.frame
wb.check(dock ~= nil and dock:IsShown(), "and the dock shows")
wb.check(dock.text:GetText():find("Minimized (1)", 1, true) ~= nil, "counting it: " .. tostring(dock and dock.text:GetText()))
wb.expect("saved", ns.db.minimized and ns.db.minimized.testPoint, true)
box:Show()
wb.check(not box:IsShown(), "the module showing it keeps it minimized")
dock.__scripts.OnClick(dock, "LeftButton")
local row1 = dock.rows[1]
wb.check(row1 and row1:IsShown() and row1.text:GetText():find("TestBox", 1, true), "a click opens the list with its name")
row1.__scripts.OnClick(row1, "LeftButton")
wb.check(box:IsShown(), "a click on the name brings it back")
wb.check(not dock:IsShown(), "nothing minimized: no dock")
wb.expect("no longer saved", ns.db.minimized.testPoint, nil)

local row = G.CreateFrame("Button", "LightboundTestRow", box, "SecureActionButtonTemplate")
lib.RightClickDismiss(ns, row, box)
wb.expect("right button does nothing on the row", row:GetAttribute("type2"), "none")
row.__scripts.OnMouseUp(row, "RightButton")
wb.check(not box:IsShown() and dock:IsShown(), "right-click on the row minimizes the box")

local locked = G.CreateFrame("Frame", "LightboundTestLocked", G.UIParent)
ns.MakeMovable(locked, "testPoint2")
locked:Show()
locked.IsProtected = function() return true end
wb.combat(true)
locked:Dismiss()
wb.check(locked:IsShown(), "protected in combat: still there")
wb.expect("but faded", string.format("%.2f", locked:GetAlpha()), "0.15")
for _ = 1, 5 do locked:Show() end -- modules keep calling Show
wb.combat(false)
wb.check(not locked:IsShown(), "hidden once the fight is over")
wb.check(dock.text:GetText():find("Minimized (2)", 1, true) ~= nil, "both in the dock")
wb.expect("alpha restored", string.format("%.2f", locked:GetAlpha()), "1.00")

local own = G.CreateFrame("Frame", "LightboundTestOwn", G.UIParent)
ns.MakeMovable(own, "testPoint3", true)
wb.check(not own.isDismissable, "LibBound's own frames opt out")

-- unlocked: the dock shows too, so it can be placed (LibBound 78)
box:Restore(); locked:Restore()
wb.check(not lib.dock.frame:IsShown(), "nothing minimized: no dock")
ns.ToggleMove()
wb.check(lib.dock.frame:IsShown(), "unlocked: the dock shows to be placed")
ns.ToggleMove()
wb.check(not lib.dock.frame:IsShown(), "locked again with nothing minimized: gone")

-- grow direction (LibBound 80): a right-click on the dock switches it, saved
box:Dismiss()
local d = lib.dock.frame
d.__scripts.OnClick(d, "RightButton")
wb.expect("right-click: it grows up", lib.dock.grow, "Up")
wb.expect("saved", ns.db.dockGrow, "Up")
lib.dock.open = false -- closed after the earlier checks
d.__scripts.OnClick(d, "LeftButton")
wb.check(d.rows[1]:IsShown(), "the list opens")
wb.expect("upward: the row sits above the bar", (d.rows[1]:GetPoint(1)), "BOTTOMLEFT")
d.__scripts.OnClick(d, "RightButton")
wb.expect("right-click again: down", lib.dock.grow, "Down")
wb.expect("downward: the row hangs below", (d.rows[1]:GetPoint(1)), "TOPLEFT")
