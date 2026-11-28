-- Weapon stone or oil card: LibBound's WeaponStone.lua (from Ragebound). A paladin picks a stone
-- (Retribution), Wizard Oil or Mana Oil (Holy); its own options page.
local _, ns = ...
if ns.disabled then return end
LibStub("LibBound-1.0").InstallWeaponStone(ns, { oils = true })

ns.optionPages = ns.optionPages or {}
ns.optionPages[#ns.optionPages + 1] = function(UI)
	local p = UI.NewPage("Weapon", "A card when your main hand has no stone or oil. Click it to put your best one on.")
	ns.WeaponStoneOptions(p, UI)
end
