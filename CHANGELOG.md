# Lightbound changelog

## 5.8.0

- **Show when, per reminder** (new **Reminders** page): **Always** (default), **Only in a group** (party or raid) or **Hide in raid**. While it says no there is no card, no warning, and the buff key skips it. For Righteous Fury, Aura, My blessings (icons), Blessings (buff key), Weapon stone or oil, Well-Rested, Well Fed and Camp Benefits. From LibBound 98. It replaces **Also in raids** (Righteous Fury) and **Only when in a group** (aura, my blessings); your settings carry over. **Blessings (buff key)** is new: the key can leave blessings out alone or in a raid.
- **Fix: the Cleanse frame as a list, in a fight.** Its rows tried to change their clicks in a fight, which Forever blocks. They now leave that alone until the fight is over. From LibBound 100.

## 5.7.0

- **Stats beside the character sheet** (new **Stats** page): a panel on the right of the character sheet with the stats your spec gears for (Holy, Protection and Retribution each have their own). It picks the spec from your talent points; on the page you can pick another, and tick any row on or off. Hit reads `5.0% / 8%`: what you have and the cap, green once you reach it (the caps are settings). The first switch on the page, or `/lb stats`, turns the whole panel off. From LibBound 94.
- **The Raid page no longer draws "At most every 10 seconds." over My Judgement.** The row below the sound switch now leaves room for its note.
- **DoT timers** (**DoTs** page, off by default): your Judgement on the target as a bar with its seconds, drawn by the game so it keeps running in dungeon fights. The Judgement icon on the Combat page already shows it; turn this on for the bar. From LibBound 81.
- **Every mob you DoT, in a frame of its own.** Like DoTimer: a block per mob with a timer per DoT, your target framed, and a mob's raid mark and "focus" next to its name. Where Forever hides which mob is which (dungeons), it follows mobs by their nameplates: turn on enemy nameplates (V). `/lb dots` says for each DoT cast whether it was listed and why. Move it with the other frames; turn it off on the **DoTs** page. Off by default, like the DoT timers. From LibBound 92-93.
- **A right-click doesn't minimize the DoT frames** unless you turn on **Can be minimized** on the **DoTs** page (off by default). From LibBound 93.
- **A tidier DoTs page.** The switch per debuff sits two to a row, only for debuffs you know. From LibBound 93.
- **Options pages fit.** The Camp page's Enchanted Lute switch fits on one line. From LibBound 93.

## 5.6.0

- **Right-click minimizes a frame** that isn't a card (Cooldowns, Trackers, Blessings, Overview, Requests, the twist bar and the others) into a small dock shared by all Bound addons: click the dock for the list, click a name to bring the frame back, drag it to move it, right-click it to open upward or downward. In Overview, Requests and the Divine Intervention list a right-click on a row now minimizes instead of casting. From LibBound 77-80.
- **The cleanse frame's background and border can be turned off** (option **Background and border**). The class outlines are thicker and the cells sit further apart. From LibBound 76.
- **Class colours in the grid.** Each cell has an outline in the player's class colour, as in Decursive; yours is thicker. From LibBound 75.
- **A click removes the debuff from the player you click.** It used to land on you. From LibBound 74.
- **Players out of range are clearer.** Their cell is nearly gone, and out of combat a click on it does nothing (in combat the game doesn't let addons change that). From LibBound 74.
- **Grid rows line up.** The rows no longer step down like a staircase. From LibBound 73.
- **Grid ordered like Decursive.** In a raid your own group comes first, then the next groups; cells sit a little further apart. From LibBound 72.
- **The grid's box grows with it.** When people join in combat, the new rows stay inside the box. From LibBound 71.
- **Debuffs show in battlegrounds.** There the game hides debuffs from addons even out of combat; the frame used to see nobody and hide itself. Now the grid stays up and shows them. From LibBound 70.
- **The grid fits a raid.** Cells per row widens in a big group so the grid stays at most five rows high: a 40-player battleground is four rows of ten, not fourteen rows of three. From LibBound 69.
- `/lb cleanse` prints what the frame sees (spells, each cell's unit and click, every debuff in the group) and saves it, for bug reports. From LibBound 68.
- **No reminders while you're dead.** Cards stay hidden while you're dead or running back as a spirit, and come back once you're alive. From LibBound 67.

## 5.5.0

- The minimap button no longer takes the place of EllesmereUI's minimap button collector. From LibBound 65.
- **Options: grouped sidebar, segmented choices and dropdowns, dependent settings grey out.** The pages sit in three groups (You, Group, General). A choice with a few short values shows them all side by side; a longer list opens as a dropdown. A setting that only matters while another is on sits indented under it and greys out while that one is off. Long notes under the settings moved into their descriptions. The header now reads "Paladin helper". From LibBound 63.
- Renamed to fit: **Warning sound** and **Also outside instances** (Righteous Fury), **Also when another is up** (aura), **Also party, raid and say** (requests), **Whisper the target** (Redemption), and the Trackers page lists each icon by name with its sound under it.
- **Cards that need a click stand out; timers are quieter.** From LibBound 63.
- **Blessings window: tabs and an empty state.** Classes and Players are tabs instead of buttons. Not in a group, the window shows your own row and a **Not in a group** note under it instead of a line at the bottom.
- Icon labels no longer run into each other: under a narrow icon, a long one is shortened (**RECKON**, **CONSEC**, **EXORC**).
- The seal timer's name above the bar is readable on any background (the skin's text colour, outlined); unlocked, the bar shows a seal icon to place it by.
- Paladin cooldowns, Blessing requests, Blessings overview and Divine Intervention frames: the title and the rows line up with the Cleanse frame (same spot, same margins).

## 5.4.4

- **Right-click a card to dismiss it** until it is fixed: it stays away through a fight or a ride, and comes back the next time it is needed. A right-click never casts. From LibBound 62.

## 5.4.3

- **Blessings last an hour on Forever** (normal and Greater): the time left Lightbound remembers after a cast was still 5 and 15 minutes.
- Option descriptions that wrap to a third line no longer run into the switch below. From LibBound.

## 5.4.2

- **Hide buff cards while mounted** and **in cities and inns** (Skin page, General; both off by default): the buff cards and their warnings wait until you get off or leave town. From LibBound.

## 5.4.1

- **Painted Exorcism**: the Exorcism alert shows as a painted skull in holy fire that burns, its eyes and mouth blazing, instead of the game's icon. **Painted Exorcism** on the Combat page switches back.

## 5.4.1 beta 1

- **Unlock frames** in the options window steps the window aside so you can drag the frames; locking them brings it back. From LibBound.

## 5.4.0

- **The Cleanse frame stays out of the way**: it only shows in combat, or when someone has a debuff you can remove (not in town while nobody needs it). Untick **Only in combat or when someone needs it** on the Cleanse page to keep it up.
- The Camp Benefits card starts above Well-Rested instead of on top of the Righteous Fury card. If yours already sits there, drag it (`/lb move`).
- **Camp Benefits** (Forever's campfire buff, on the Weapon page, now **Weapon & camp**): a warning before it runs out, and a chat line naming the camp features you ticked that the campfire lacks (Camp Chair, First Aid Kit, Mana Well, ...). From LibBound, the same in every Bound addon.
- **Fewer option pages (19 to 15)**: Righteous Fury, Aura and Seal timer are one page, **Self buffs**; Judgements and Cooldowns are **Raid**; Raid overview sits on the Requests page (**Requests & overview**). The settings are the same, with shorter labels so the toggles fit two to a row.

## 5.3.0

- **Weapon stone or oil** (new Weapon page, off by default): a card when your main hand has no temporary enchant. Click it to put on your best sharpening stone or weighted stone (it picks the one that fits your weapon), or the Wizard Oil or Mana Oil you choose. Says so when you have none in your bags. Out of combat only. From LibBound, the same card Ragebound has.
- The Cleanse frame now comes from LibBound, so the other Bound addons can have it too (Spiritbound has it as Dispel). Your settings, your key and `/lb ignore` stay as they are. The Show and Layout sections on the Cleanse page are one now, so the page fits the window.
- A player who joins the group in combat gets a ready cell in the Cleanse grid: the spare cells are now really made at login.

## 5.2.0

- **Buff key: the right rank for lower-level players**: someone more than 10 levels below a rank of their blessing gets the best rank they can take (a level 22 gets Might rank 4); someone too low for any rank is skipped, and `/lb why` says why.
- Carrot on a Stick now comes from LibBound, so every Bound addon has it. Your settings stay as they are.
- The Extras page is tidier: the Well-Rested and Well Fed switches sit in one row each.

## 5.1.1

- **The Cooldown Manager page is gone.** Lightbound no longer restyles Blizzard's Cooldown Manager: its icons were only a look, and it fought EllesmereUI's Cooldown Manager. To track buffs in combat, use the Cooldown Manager itself (`/cdm`, or `/eui` with EllesmereUI). If you picked Lightbound there, turn **EllesmereUI Cooldown Manager** back on in the AddOns list.

## 5.1.0

- **Cooldown Manager in the Lightbound look**: Blizzard's Cooldown Manager counts your buffs (Seals, Holy Shield, Righteous Fury, Blessings and more) with stacks and time left, also in combat, where addons can't read them on Forever. Lightbound gives its icons the gold edge and font, and a new **Cooldown Manager** page opens Blizzard's settings and suggests what to track. In the Blizzard skin the icons keep the game's look.
- **Built on LibBound**, the shared core of the Bound addons (Chronobound, Stormbound, Packbound, Spiritbound, Felbound, Dreambound). Your settings, pages, skins, buff key and commands stay the same.
- **Travel panel**: press Escape, and your Hearthstone, with the inn it's set to, sits beside the game menu. Click it to use it.
- **Explanations in tooltips** can be turned off: Skin page, or `/lb explain`.
- **Commands without a space**: `/lbrested`, `/lbmove`, `/lbgrid` and so on work next to `/lb rested`.
- **Minimap button** through LibDBIcon, so minimap addons (EllesmereUI, SexyMap, ElvUI, MinimapButtonBag) can collect it. Its place is kept.

## 5.0.1

- The Twist page and the drinking setting say they are a best effort, with why.
- An error in one part of Lightbound no longer stops the parts loaded after it (the twist bar,
  Carrot on a Stick and others could silently never start). The error is now printed in chat
  once, with the file and line.
- Twist bar: shows in the first fight after a relog too. The client can't always look up the
  Unsealed Wrath talent by name at login, and its Echo buff is only readable out of combat, so
  the bar used to stay away until the second fight. Once seen, the talent is remembered per
  character until a respec.
- Twist bar: the Judgement and Holy Strike icons no longer stay question marks when the client
  had no picture for them at login; they are fetched again until they have one.

## 5.0

The first release out of beta.

- Twist bar (new page Twist): for Retribution with Unsealed Wrath. Three pips that show your real Echo stacks (drawn by the game, in combat too), a swing bar, and a pulsing TWIST above it as soon as three copies are stored, and again when it is time to go back. Judgement and Holy Strike icons alongside. A swing your target dodges, parries or that misses isn't counted.
- Seal timer: a Seal of Command proc no longer restarts the 30 second timer.
- Announce: "Say when you drink" posts "Drinking" in party chat when you start drinking in a group, by default only in dungeons and raids. Off by default, under Announce.
- Blessings window: a new **Players** tab with one line per player. Set a blessing for one player only (grey follows the class, gold is that player's own), and mark tanks right there. A player with their own blessing no longer counts as missing the class blessing.
- Carrot on a Stick (page Extras, off by default): worn while you're mounted, in the trinket slot you pick, and your own trinket goes back on when you get off. Not in instances; waits until combat is over.
- Cleanse page: "Show when solo" and "Names in grid cells" share a row, so the ignore list at the bottom fits.
- Lightbound.toc loads new files, so update with the game closed.

## 4.5

- Skins: pick how Lightbound looks on the new Skin page in `/lb`. Lightbound (the gold look, default), Blizzard (the game's own grey and silver frames) or Flat (thin black edges on dark grey, to sit next to EllesmereUI or ElvUI). A new skin applies after a reload. Colours that mean something (missing, debuff types, class colours) stay the same in every skin.
- Lightbound only loads on paladins. On any other class it does nothing, and it unticks itself for that character in the AddOns list.
- Lightbound.toc loads a new file, so update with the game closed.

## 4.4

- New look for the reminders: aura, Righteous Fury, Well-Rested and Well Fed are cards built on the Lightbound emblem. The icon is a round medallion in a gold ring with the emblem's sunburst turning slowly behind it, on a dark panel with a double gilt rule. When a buff is gone the light fades and the icon greys.
- Exorcism and Hammer of Wrath use the game's own proc glow.
- Casting an aura in combat clears the aura card, even when combat hides the aura from addons.
- The Redemption announcement and whisper go out when you start casting, not after the resurrection lands.
- The cards stack above the proc and Judgement icons by default; frames you placed yourself stay put.
- Cleanse grid: the game draws each cell's debuff (type colour, icon, stacks), so it keeps showing in combat when addons can't read auras. Slightly roomier frame.
- Changing the cleanse ignore list with `/lb` updates the cleanse frame right away.

## 4.3.1

Fixes
- Request rows no longer cause "Interface action failed" when combat starts, and a row can't change your target mid-fight.
- Blessing requests only count short asks ("kings pls", "might?", "buff pls", "can i get kings"); "I might be late" is no longer a request.
- Tank lists: only the group leader shares the list, and an empty list no longer wipes everyone else's.
- Another paladin's aura on you no longer counts as yours, so the aura warning and the buff key work in groups with several paladins.
- No more false "WISDOM" low-mana reminder right after judging Wisdom; the trackers use the same per-mob Judgement tracking as the rest.
- Judgement: hidden ("restricted") debuff names and debuffs left out in combat fall back to your last Judgement instead of showing it as missing.
- Exorcism and Hammer of Wrath alerts go dark while the spell is on cooldown in combat.
- "NO SEAL" shows right at the pull, not seconds into the fight.
- No more false "Well Fed is gone" after a loading screen.
- The class overview uses the right blessing duration in combat and drops rows for players who died.
- `/lb why` no longer errors in combat.
- The buff key keeps working when you change "cast on key down", without a reload.
- The PallyPower import runs once per paladin instead of once per account.
- "Open blessings" always opens the window; closing the options only relocks frames it unlocked itself.
- The shift-click blessing popup has a close button and closes on Escape and when the roster changes.
- Reagent auto-buy keeps a little gold (1g or 10%, whichever is smaller) and checks bag space.
- Option notes no longer run into their labels.

Changes
- Divine Intervention and resurrection announcements are shown on your own screen when chat is locked for addons, instead of being lost.
- Sync messages wait while addon messages are locked (boss fights) instead of being dropped.
- Saved rows for paladins you haven't seen in 30 days are forgotten. Your own characters are kept.
- Tank lists from older versions are only accepted from the group leader. Paladins still on 4.3 may see a tank called "-" when the leader clears the list.

## 4.3

Blessings
- The Blessings window (`/lb blessings`, `/lb raid` still works) is the only place that decides who gets what, solo, in a party and in a raid. The Assignments setting and the Class blessings page are gone; your old class list is copied into your row once per paladin.
- Tank replacements for Salvation are set on a line under your row.
- Blessings you haven't learned show red in your row, and the buff key says when it skips one.

Frames
- Drag frames with live grid snapping (Shift places freely); a bar on the grid sets the size, toggles snapping and locks. `/lb grid [size]`.
- HUD frames no longer cover other windows.
- Well-Rested and Well Fed show as cards with a glow, and can keep following a buff after it's gone with a rebuff warning.

Judgements
- Which Judgement went out comes from the seal timer, so it works while combat hides your buffs.
- Tracked per mob and refreshed by your harmful spells on that target.

Fixes
- Seal timer: an expired seal could freeze the game for 1-2 seconds.

## 4.2

- Buff key Auto: saved group assignments only apply in raids; solo and in a party your own choices apply.

## 4.1

- Righteous Fury, aura and blessing icons cast their spell on click (out of combat).
- Mouse wheel resizes frames while unlocked; `/lb reset` clears sizes.
- Shift- or middle-click on the minimap button unlocks the frames.
- The cleanse grid shows when solo (option, on by default).

## 4.0

- New: cleanse grid and list, tank guard, Judgement assignments, paladin cooldowns, Divine Intervention picker, blessing requests, trackers (Reckoning, Consecration, Holy Shock, low-mana Wisdom reminder).

## 3.11

- The Exorcism alert works when the creature type is hidden.

## 3.10

- Fixed the Judgement fallback erroring in combat.

## 3.9

- Solid window backgrounds, fallback combat icons, screenshots.

## 3.8

- First release: one-key party and raid buffing with PallyPower-compatible assignments, warnings and trackers.
