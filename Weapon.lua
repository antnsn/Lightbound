-- Weapon stone or oil card: LibBound's WeaponStone.lua (from Ragebound). A paladin picks a stone
-- (Retribution), Wizard Oil or Mana Oil (Holy). Its options page also holds Camp Benefits
-- (LibBound Camp.lua; campPage = false in Core.lua).
local _, ns = ...
if ns.disabled then return end
LibStub("LibBound-1.0").InstallWeaponStone(ns, { oils = true })

ns.optionPages = ns.optionPages or {}
ns.optionPages[#ns.optionPages + 1] = function(UI)
	local p = UI.NewPage("Weapon & camp", "A stone or oil on your weapon, and Camp Benefits from a campfire.")
	ns.WeaponStoneOptions(p, UI)
	if ns.CampOptions then ns.CampOptions(p, UI) end
end
