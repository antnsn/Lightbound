# Lightbound: code map

Made by LibBound's `tools/codemap.py`; don't edit. Refresh: `python3 ../LibBound/tools/codemap.py`. Functions other files can call, with their line; names built at run time are not in it.

## Files (load order)

### Core.lua (133 lines)

Lightbound's setup on LibBound-1.0 (the shared core of the Bound addons): saved settings and their migrations, the /lb command

- Core.lua:127 `ns.IsOwnSpell(spellID, nearSwing)`

### Skin.lua (210 lines)

Lightbound's skins on LibBound: the gold class skin and Lightbound's own Blizzard and Flat versions (kept as they were, so nothing changes for...

### Group.lua (727 lines)

Group blessing and aura assignments, shared with other paladins

- Group.lua:28 `ns.MyName()`
- Group.lua:40 `ns.MarkSeen(name)`
- Group.lua:65 `ns.GetAssign(name, cid)`
- Group.lua:72 `ns.GetNormalAssign(name, cid, target)`
- Group.lua:78 `ns.GetAuraAssign(name)`
- Group.lua:83 `ns.HasAssignments(name)`
- Group.lua:91 `ns.GroupPassive()`
- Group.lua:176 `ns.UnitForName(name)`
- Group.lua:187 `ns.IsGroupLeader(name)`
- Group.lua:194 `ns.CanControl(name)`
- Group.lua:238 `ns.OnLB(tag, handler)`
- Group.lua:239 `ns.SendLB(msg, target)`
- Group.lua:252 `ns.OnLBSync(fn)`
- Group.lua:254 `ns.SendSelf(target)`
- Group.lua:303 `ns.RequestSync()`
- Group.lua:316 `ns.SetAssign(name, cid, idx)`
- Group.lua:325 `ns.SetAllAssign(name, list)`
- Group.lua:338 `ns.SetNormalAssign(name, cid, target, idx)`
- Group.lua:348 `ns.GetNormalAssigns(name, cid)`
- Group.lua:353 `ns.SetAuraAssign(name, idx)`
- Group.lua:360 `ns.ClearAssignments()`
- Group.lua:383 `ns.GroupPaladins()`
- Events: CHAT_MSG_ADDON, GROUP_JOINED, GROUP_ROSTER_UPDATE, PLAYER_ENTERING_WORLD, PLAYER_LOGIN, SPELLS_CHANGED, UNIT_SPELLCAST_SUCCEEDED

### RighteousFury.lua (102 lines)

Warns when grouped without Righteous Fury: in dungeons/raids, and in the open world when db.world is on (not while resting in a city or inn)

- RighteousFury.lua:43 `ns.RFNeeded()`
- Events: GROUP_ROSTER_UPDATE, PLAYER_ALIVE, PLAYER_DEAD, PLAYER_ENTERING_WORLD, PLAYER_MOUNT_DISPLAY_CHANGED, PLAYER_REGEN_ENABLED, PLAYER_UNGHOST, PLAYER_UPDATE_RESTING, SPELLS_CHANGED, UNIT_AURA, UNIT_SPELLCAST_SUCCEEDED, ZONE_CHANGED_NEW_AREA

### SealTimer.lua (207 lines)

Vertical seal timeline: a bar that drains from top to bottom while your seal is up

- SealTimer.lua:73 `ns.ActiveSeal()`
- Events: PLAYER_DEAD, PLAYER_ENTERING_WORLD, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, UNIT_AURA, UNIT_SPELLCAST_SUCCEEDED

### TwistLogic.lua (138 lines)

Twist counting for Unsealed Wrath, no WoW API (tested in tests/test_twist.lua)

### Twist.lua (494 lines)

Twist bar for Unsealed Wrath (Retribution): stored seal stacks, a swing bar and the moment to swap. * Pips: copies of a seal stored by your swings

- Events: PLAYER_DEAD, PLAYER_ENTERING_WORLD, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, PLAYER_SWING, PLAYER_TALENT_UPDATE, SPELLS_CHANGED, SPELL_UPDATE_COOLDOWN, TRAIT_CONFIG_UPDATED, UNIT_AURA, UNIT_COMBAT, UNIT_SPELLCAST_SUCCEEDED
- Options pages: Twist (:477)

### Auras.lua (142 lines)

Paladin aura tracking: warns when no aura is up (or the wrong one, if asked), and tells the buff key which aura to cast

- Auras.lua:34 `ns.WantedAura()`
- Auras.lua:75 `ns.AuraNeeded()`
- Events: GROUP_ROSTER_UPDATE, PLAYER_ALIVE, PLAYER_DEAD, PLAYER_ENTERING_WORLD, PLAYER_MOUNT_DISPLAY_CHANGED, PLAYER_REGEN_ENABLED, PLAYER_UNGHOST, PLAYER_UPDATE_RESTING, SPELLS_CHANGED, UNIT_AURA, UNIT_SPELLCAST_SUCCEEDED

### Blessings.lua (144 lines)

Row of icons for the blessings the player wants on themself (chosen in /lb)

- Events: GROUP_ROSTER_UPDATE, PLAYER_ALIVE, PLAYER_DEAD, PLAYER_ENTERING_WORLD, PLAYER_REGEN_ENABLED, PLAYER_UNGHOST, PLAYER_UPDATE_RESTING, UNIT_AURA

### PartyBuff.lua (388 lines)

One key that buffs the group: each press (out of combat) casts the next needed buff

- PartyBuff.lua:132 `ns.PartyBuffSource()`
- PartyBuff.lua:238 `ns.ExplainPartyBuff()`
- PartyBuff.lua:298 `ns.ApplyPartyBuffKey()`
- Events: GROUP_ROSTER_UPDATE, PLAYER_ENTERING_WORLD, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, SPELLS_CHANGED, UNIT_AURA, UNIT_SPELLCAST_SUCCEEDED

### Overview.lua (252 lines)

Raid overview: one row per class in the group that you have a blessing for, with how many are missing it and the shortest time left

- Events: BAG_UPDATE_DELAYED, GROUP_ROSTER_UPDATE, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, UNIT_SPELLCAST_SUCCEEDED

### Reagents.lua (159 lines)

Reagents: tops up Symbol of Kings (Greater Blessings) and Symbol of Divinity (Divine Intervention) at any vendor that sells them, and warns when...

- Reagents.lua:143 `ns.ReagentCount()`
- Events: BAG_UPDATE_DELAYED, MERCHANT_SHOW, PLAYER_ENTERING_WORLD

### Combat.lua (396 lines)

Combat helpers: * Procs: big icon when Hammer of Wrath (target under 20%) or Exorcism (undead/demon target) can be cast

- Combat.lua:220 `ns.LastJudgement()`
- Events: PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, PLAYER_TARGET_CHANGED, SPELL_UPDATE_USABLE, UNIT_AURA, UNIT_SPELLCAST_SENT, UNIT_SPELLCAST_SUCCEEDED

### Cleanse.lua (14 lines)

Cleanse (LibBound Cleanse.lua): group members carrying a debuff you can remove, one click each, plus a mouseover cleanse key

### Weapon.lua (13 lines)

Weapon stone or oil card

- Options pages: Weapon & camp (:10)

### Trackers.lua (388 lines)

Trackers: a row of small combat helpers in one movable frame, each with its own toggle. * Reckoning: stack count of the Reckoning proc, gold at 4...

- Events: PLAYER_ENTERING_WORLD, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, PLAYER_TARGET_CHANGED, SPELLS_CHANGED, SPELL_UPDATE_COOLDOWN, UNIT_AURA, UNIT_POWER_UPDATE, UNIT_SPELLCAST_SUCCEEDED
- Options pages: Trackers (:366)

### Judgements.lua (315 lines)

Judgement assignments: who keeps which Judgement (Wisdom, Light, Crusader, Justice) on the boss

- Judgements.lua:39 `ns.JudgeTexture(choice)`
- Judgements.lua:51 `ns.GetJudgeAssign(name)`
- Judgements.lua:71 `ns.SetJudgeAssign(name, choice)`
- Events: GROUP_ROSTER_UPDATE, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, PLAYER_TARGET_CHANGED, UNIT_AURA
- Options pages: Raid (:298)

### Requests.lua (394 lines)

Blessing requests: someone whispers "kings pls" (or says it in party/raid/say when enabled) and a row with their name and the blessing appears

- Events: CHAT_MSG_PARTY, CHAT_MSG_PARTY_LEADER, CHAT_MSG_RAID, CHAT_MSG_RAID_LEADER, CHAT_MSG_SAY, CHAT_MSG_WHISPER, GROUP_ROSTER_UPDATE, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, UNIT_SPELLCAST_FAILED, UNIT_SPELLCAST_FAILED_QUIET, UNIT_SPELLCAST_INTERRUPTED, UNIT_SPELLCAST_SUCCEEDED
- Options pages: Requests & overview (:376)

### Cooldowns.lua (411 lines)

Paladin cooldowns: one row per paladin in the group with Blessing of Protection, Freedom and Sacrifice, Divine Shield and Divine Protection

- Cooldowns.lua:395 `ns.CooldownsSection(p, UI)`
- Events: GROUP_ROSTER_UPDATE, PLAYER_ENTERING_WORLD, PLAYER_REGEN_ENABLED, SPELLS_CHANGED, SPELL_UPDATE_COOLDOWN, UNIT_AURA, UNIT_SPELLCAST_SENT, UNIT_SPELLCAST_SUCCEEDED

### Announce.lua (364 lines)

Announce: * Divine Intervention picker: a short list of raid healers (pinned target first)

- Events: GROUP_ROSTER_UPDATE, PLAYER_ENTERING_WORLD, PLAYER_REGEN_ENABLED, SPELLS_CHANGED, UNIT_AURA, UNIT_SPELLCAST_FAILED, UNIT_SPELLCAST_INTERRUPTED, UNIT_SPELLCAST_SENT, UNIT_SPELLCAST_START, UNIT_SPELLCAST_SUCCEEDED
- Options pages: Announce (:340)

### Tanks.lua (342 lines)

Tanks: never Blessing of Salvation on a tank

- Tanks.lua:78 `ns.IsTank(unit)`
- Tanks.lua:86 `ns.IsTankName(name)`
- Tanks.lua:93 `ns.ClassHasTank(class)`
- Tanks.lua:96 `ns.TankAssignment(unit, class, key, greaterOK)`
- Tanks.lua:164 `ns.SetTank(name, on)`
- Tanks.lua:171 `ns.ClearTanks()`
- Tanks.lua:178 `ns.ToggleTank(arg)`
- Tanks.lua:205 `ns.TankBless(class)`
- Tanks.lua:206 `ns.StepTankBless(class, dir)`
- Events: GROUP_ROSTER_UPDATE, PARTY_LEADER_CHANGED, PLAYER_ROLES_ASSIGNED
- Options pages: Tanks (:303)

### Dots.lua (13 lines)

Your Judgement on your target, with the time left drawn by the game (LibBound DotWatch)

### Stats.lua (11 lines)

The stats a paladin gears for, per spec, for the panel beside the character sheet (LibBound Stats). tree: the talent tree in the game's order; the...

### Options.lua (159 lines)

Lightbound's option pages (/lb)

- Options.lua:126 `ns.OverviewSection(p)`
- Options pages: Self buffs (:27), My buffs (:67), Buff key (:87), Combat (:111), Reagents (:137)

### RaidWindow.lua (886 lines)

Blessings window (/lb blessings, also /lb raid): one row per paladin in the group, one column per class plus the aura and the Judgement...

- RaidWindow.lua:875 `ns.ToggleRaidWindow()`
- RaidWindow.lua:882 `ns.OpenRaidWindow()`

## Slash commands

- `/lb`, `/lightbound`, `/rfr`, with LibBound's sub-commands (its own code map) and these:
- `assign`: Core.lua:116
- `bless`: Core.lua:114
- `blessings`: Core.lua:113
- `empty`: Core.lua:105
- `fed`: Core.lua:112
- `height`: Core.lua:106
- `raid`: Core.lua:115
- `rested`: Core.lua:111
- `rfraid`: Core.lua:102
- `seal`: Core.lua:104
- `snap`: Core.lua:121
- `sound`: Core.lua:101
- `tank`: Core.lua:119
- `tanks`: Core.lua:120
- `toggle`: Core.lua:100
- `why`: Core.lua:118
- `world`: Core.lua:103

## Saved settings (LightboundDB)

Defaults: none.

Read or written without a default of its own: assign, auraAssign, auraChoice, auraStrict, auraWarn, blessEnabled, blessHideResting, blessOnlyProblems, blessTrack, blessWarnMinutes, cdEnabled, cdOnlyRaid, cdShowSelf, diAnnounce, diEnabled, diParty, diPinned, diRows, diWarning, drinkAnnounce, drinkInstanceOnly, enabled, freeAssign, jaEnabled, jaOnlyMine, jaSound, judgeAssign, judgeEnabled, judgeMissing, lastSeen, normalAssign, ovEnabled, ovOnlyRaid, own, pbAssign, pbAura, pbEnabled, pbGreater, pbKey, pbRF, pbRefreshMinutes, pbShowNext, pbSource, ppMigrated, procArt, procEnabled, procSound, raid, reagentBuy, reagentDivinity, reagentKings, reagentWarn, rezAnnounce, rezWhisper, rowFromClassList, rqChat, rqEnabled, rqGroupOnly, rqRows, rqSound, rqTTL, rwTab, seal, sealDur, sealEmptyInCombat, sealHeight, sealWidth, sound, tankBless, tankGuard, tankList, trConsecration, trEnabled, trHolyShock, trHolyShockSound, trMana, trManaPct, trManaSound, trReckoning, trReckoningSound, twist, twistBuild, twistBurst, twistCDs, twistKnown, twistSound, world.

## LibBound parts used

- Core.lua: `LibBound.NewAddon`, `ns.ApplyPoint`, `ns.CastOverlay`, `ns.InCombat`, `ns.IsSecret`, `ns.MEDIA`, `ns.MakeMovable`, `ns.Print`, `ns.ReadPlayerBuffs`, `ns.Refresh`, `ns.SpellName`, `ns.commands`, `ns.db`, `ns.disabled`, `ns.modules`, `ns.optionPages`, `ns.unlocked`
- Skin.lua: `LibBound.DeriveSkin`, `LibBound.InstallSkin`, `ns.UI`
- Card.lua: `ns.MakeCard`
- Options.lua: `LibBound.InstallOptions`, `ns.UI.Button`, `ns.UI.Cycle`, `ns.UI.DBToggle`, `ns.UI.KeyButton`, `ns.UI.NewPage`, `ns.UI.Section`, `ns.UI.Slider`, `ns.UI.Toggle`, `ns.optionsState`
- Reminders.lua: `ns.AddReminder`, `ns.ShowWhen`
- Minimap.lua: `LibBound.InstallMinimap`
- Cleanse.lua: `LibBound.InstallCleanse`
- WeaponStone.lua: `ns.WeaponStoneOptions`
- Camp.lua: `ns.CampOptions`
- DotWatch.lua: `LibBound.InstallDotWatch`
- Stats.lua: `ns.StatPresets`
- BuffTimer.lua: `LibBound.InstallBuffTimers`, `ns.BuffsAway`
