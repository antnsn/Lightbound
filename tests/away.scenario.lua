--@moods: mounted mountedoff
-- the aura card waits while mounted with LibBound's quietMounted on (Hide buff cards while mounted)
local m = wb.mood
local s = wb.state
s.spells[465] = "Devotion Aura"
wb.login({ saved = { LightboundDB = { quietMounted = m == "mounted" } } })
wb.advance(3)
local name = "LightboundAuraFrame"
wb.expect("no aura up: the card", wb.shown(name), true)
wb.mount(true); wb.advance(1)
wb.expect(m == "mounted" and "riding with the switch on: gone" or "switch off: still there", wb.shown(name), m ~= "mounted")
wb.mount(false); wb.advance(1)
wb.expect("off the mount: back", wb.shown(name), true)
