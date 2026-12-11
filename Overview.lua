-- Raid overview: one row per class in the group that you have a blessing for, with how many
-- are missing it and the shortest time left. Click a row (out of combat) to bless that class:
-- Greater Blessing in a raid when you can, otherwise the next member who needs it.
local _, ns = ...
if not ns.isPaladin then return end -- not a paladin: load nothing (see Core.lua)

local M = {}
ns.modules[#ns.modules + 1] = M

-- small-panel layout (Cooldowns, Requests, Cleanse): title at (8, -6), rows from TITLE_H down,
-- ROW_X from the edges; the icon (2 px into the row) lines up with the title
local ROW_W, ROW_H, TITLE_H, ROW_X = 230, 24, 24, 6
local frame, title, rows = nil, nil, {}
local pending -- { spell, key, class, guid, greater } of the last click
local isSecret = ns.IsSecret -- see Core.lua
local function Clean(v) if isSecret(v) or v == nil then return nil end return v end

local function Format(s)
	if s == math.huge then return "on" end
	if s >= 60 then return ("%d:%02d"):format(s / 60, s % 60) end
	return ("%ds"):format(s)
end

local function SymbolCount()
	return (C_Item and C_Item.GetItemCount and C_Item.GetItemCount(ns.PB.SYMBOL)) or (GetItemCount and GetItemCount(ns.PB.SYMBOL)) or 0
end

local function SpellTexture(name)
	local ok, tex = pcall(function()
		if C_Spell and C_Spell.GetSpellTexture then return C_Spell.GetSpellTexture(name) end
		return GetSpellTexture(name)
	end)
	return ok and tex or 135906
end

-- Per class: { class, key, total, missing, low, minLeft, unit, spell, greater }
local function Scan()
	local PB, db = ns.PB, ns.db
	local source, raid = ns.PartyBuffSource(), IsInRaid()
	local refresh, now = db.pbRefreshMinutes * 60, GetTime()
	local haveSymbol = SymbolCount() > 0
	local byClass, order = {}, {}
	for _, unit in ipairs(PB.Units()) do
		if UnitExists(unit) and UnitIsConnected(unit) and not UnitIsDeadOrGhost(unit) then
			local _, class = UnitClass(unit)
			local key, greaterOK, tankNote = nil, false, nil
			if class then key, greaterOK, tankNote = PB.Assignment(unit, class, source) end
			if key then
				local c = byClass[class]
				if not c then
					c = { class = class, key = key, total = 0, missing = 0, low = 0, minLeft = math.huge, greaterOK = true, sub = tankNote ~= nil }
					byClass[class] = c
					order[#order + 1] = c
				elseif c.sub and not tankNote then
					c.key, c.sub = key, false -- the row shows the class blessing, not a tank's substitute
				end
				if not greaterOK then c.greaterOK = false end -- someone has a per-player blessing
				c.total = c.total + 1
				local unitKey = key
				local left = PB.TimeLeft(unit, unitKey)
				local guid = Clean(UnitGUID(unit)) -- can be secret in combat; never a table key then
				if left == nil then
					-- same guess as PartyBuff's Plan: 15 min if a Greater is what gets cast here, else 5
					-- the cast's own duration is recorded; the guess is only for an older record
					local greater = db.pbGreater and raid and greaterOK and haveSymbol and PB.SpellKnown("Greater Blessing of " .. unitKey)
					left = PB.CastLeft(guid, unitKey, greater and PB.GREATER_DURATION or PB.DURATION, now) or 0
				end
				if left <= 0 then c.missing = c.missing + 1
				elseif left <= refresh then c.low = c.low + 1 end
				if left < c.minLeft then c.minLeft = math.max(left, 0) end
				if left <= refresh and not c.unit and UnitIsVisible(unit) then
					local spell = "Blessing of " .. unitKey
					if PB.SpellKnown(spell) and PB.InRange(spell, unit) then c.unit, c.unitKey = unit, unitKey end
				end
			end
		end
	end
	for _, c in ipairs(order) do
		local greater = "Greater Blessing of " .. c.key
		c.greater = db.pbGreater and raid and c.greaterOK and haveSymbol and PB.SpellKnown(greater) or false
		if c.unit then
			c.spell = c.greater and greater or ("Blessing of " .. c.unitKey)
		end
	end
	table.sort(order, function(a, b) return (ns.PP_CLASS[a.class] or 99) < (ns.PP_CLASS[b.class] or 99) end)
	return order
end

local function ShouldShow()
	local db = ns.db
	if ns.unlocked then return true end
	if not db.ovEnabled then return false end
	if db.ovOnlyRaid then return IsInRaid() end
	return IsInGroup()
end

local function Configure(row)
	if InCombatLockdown() then return end
	local c = row.data
	if c and c.unit and c.spell then
		row:SetAttribute("type", "macro")
		row:SetAttribute("macrotext", ("/cast [nocombat,@%s] %s"):format(c.unit, c.spell))
		-- single-target casts record the key actually cast on that unit (a tank's substitute differs from c.key)
		pending = { spell = c.spell, key = c.greater and c.key or (c.unitKey or c.key), class = c.class, guid = Clean(UnitGUID(c.unit)), greater = c.greater }
	else
		row:SetAttribute("type", nil)
		pending = nil
	end
end

local function Draw(list)
	local combat = InCombatLockdown()
	title:SetText(("Blessings  |cff999999%d symbols|r"):format(SymbolCount()))
	if SymbolCount() < (ns.db.reagentWarn or 0) then
		title:SetText(("Blessings  |cffff5555%d symbols|r"):format(SymbolCount()))
	end
	for i, row in ipairs(rows) do
		local c = list[i]
		row.data = c
		if c then
			local cc = RAID_CLASS_COLORS and RAID_CLASS_COLORS[c.class]
			local cname = (LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[c.class]) or c.class
			row.icon:SetTexture(SpellTexture((c.greater and "Greater Blessing of " or "Blessing of ") .. c.key))
			row.name:SetText(cname)
			if cc then row.name:SetTextColor(cc.r, cc.g, cc.b) end
			if c.missing > 0 then
				row.state:SetText(("|cffff5555%d/%d missing|r"):format(c.missing, c.total))
				row.bg:SetColorTexture(unpack(ns.UI.C.rowBad))
			elseif c.low > 0 then
				row.state:SetText("|cffffd100" .. Format(c.minLeft) .. "|r")
				row.bg:SetColorTexture(unpack(ns.UI.C.rowWarn))
			else
				row.state:SetText("|cff9fdf9f" .. Format(c.minLeft) .. "|r")
				row.bg:SetColorTexture(unpack(ns.UI.C.row))
			end
			row:SetAlpha(1)
			if not combat then row:Show() end
		elseif not combat then
			row:Hide()
		else
			-- secure button: can't be hidden in combat, so blank it (the macro is [nocombat])
			row.icon:SetTexture(nil); row.name:SetText(""); row.state:SetText("")
			row:SetAlpha(0)
		end
	end
	if not combat then
		frame:SetHeight(TITLE_H + math.max(#list, 1) * (ROW_H + 2) - 2 + ROW_X)
	end
end

function M:Update()
	if not frame then return end
	if InCombatLockdown() then
		if frame:IsShown() then Draw(Scan()) end
		return
	end
	if not ShouldShow() then frame:Hide() return end
	local list
	if ns.unlocked then
		list = {
			{ class = "WARRIOR", key = "Might", total = 5, missing = 2, low = 0, minLeft = 0 },
			{ class = "PRIEST", key = "Wisdom", total = 3, missing = 0, low = 1, minLeft = 45 },
			{ class = "MAGE", key = "Wisdom", total = 4, missing = 0, low = 0, minLeft = 812 },
		}
	else
		list = Scan()
		if #list == 0 then frame:Hide() return end
	end
	frame:Show()
	Draw(list)
end

function M:Init()
	frame = CreateFrame("Frame", "LightboundOverviewFrame", UIParent, "BackdropTemplate")
	frame:SetSize(ROW_W, 100)
	frame:SetFrameStrata("LOW")
	frame:Hide()
	ns.UI.Box(frame, 0.85)
	title = ns.UI.FrameTitle(frame, true)
	ns.MakeMovable(frame, "ovPoint")
	ns.ApplyPoint(frame, "ovPoint")

	for i = 1, 9 do
		local row = CreateFrame("Button", "LightboundOverviewRow" .. i, frame, "SecureActionButtonTemplate")
		LibStub("LibBound-1.0").RightClickDismiss(ns, row, frame) -- right-click hides the box (LibBound 77)
		row:SetSize(ROW_W - ROW_X * 2, ROW_H)
		row:SetPoint("TOPLEFT", ROW_X, -TITLE_H - (i - 1) * (ROW_H + 2))
		row:RegisterForClicks(GetCVarBool and GetCVarBool("ActionButtonUseKeyDown") and "AnyDown" or "AnyUp")
		row:SetAttribute("checkselfcast", false)
		row:SetAttribute("checkfocuscast", false)
		row.bg = row:CreateTexture(nil, "BACKGROUND"); row.bg:SetAllPoints()
		row.icon = row:CreateTexture(nil, "ARTWORK")
		row.icon:SetSize(ROW_H - 4, ROW_H - 4); row.icon:SetPoint("LEFT", 2, 0)
		row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		row.name = row:CreateFontString(nil, "OVERLAY")
		ns.UI.SetFont(row.name, "narrow", 13); row.name:SetPoint("LEFT", row.icon, "RIGHT", 6, 0)
		row.state = row:CreateFontString(nil, "OVERLAY")
		ns.UI.SetFont(row.state, "narrow", 13); row.state:SetPoint("RIGHT", -6, 0)
		ns.UI.Highlight(row)
		-- a right-click minimizes the frame (LibBound 77) and casts nothing: no bookkeeping for it
		row:SetScript("PreClick", function(self, button) if button ~= "RightButton" then Configure(self) end end)
		row:SetScript("OnEnter", function(self)
			local c = self.data
			if not c or ns.unlocked then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:AddLine((c.greater and "Greater Blessing of " or "Blessing of ") .. c.key)
			GameTooltip:AddLine(("%d of %d missing, %d running low"):format(c.missing, c.total, c.low), 1, 1, 1)
			if c.unit then
				GameTooltip:AddLine("Click: " .. (c.greater and "bless the whole class" or ("bless " .. (UnitName(c.unit) or "?"))), 0.6, 0.9, 0.6)
			else
				GameTooltip:AddLine("Nobody in range needs it", 0.6, 0.6, 0.6)
			end
			GameTooltip:Show()
		end)
		row:SetScript("OnLeave", function() GameTooltip:Hide() end)
		row:Hide()
		rows[i] = row
	end

	local ev = CreateFrame("Frame")
	ev:RegisterEvent("PLAYER_REGEN_DISABLED")
	ev:RegisterEvent("PLAYER_REGEN_ENABLED")
	ev:RegisterEvent("GROUP_ROSTER_UPDATE")
	ev:RegisterEvent("BAG_UPDATE_DELAYED")
	ev:RegisterUnitEvent("UNIT_SPELLCAST_SUCCEEDED", "player")
	ev:SetScript("OnEvent", function(_, event, _, _, spellID)
		if event == "PLAYER_REGEN_DISABLED" then
			if not InCombatLockdown() then
				for _, row in ipairs(rows) do row:SetAttribute("type", nil) end
			end
			return
		elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
			local name = ns.SpellName(spellID)
			if pending and name == pending.spell then
				local now, Remember = GetTime(), ns.PB.Remember
				if pending.greater then
					-- a Greater Blessing lands on everyone of that class
					for _, unit in ipairs(ns.PB.Units()) do
						local _, class = UnitClass(unit)
						local guid = Clean(UnitGUID(unit))
						if class == pending.class and guid then Remember(guid, pending.key, true, now) end
					end
				elseif pending.guid then
					Remember(pending.guid, pending.key, false, now)
				end
			end
			pending = nil
		end
		M:Update()
	end)
	C_Timer.NewTicker(1, function() M:Update() end)
end
