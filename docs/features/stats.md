---
title: Stats
parent: Features
nav_order: 15
description: The stats your spec gears for, in a panel beside the character sheet.
---

# Stats

Open your character sheet and a small panel hangs on its right side, with the stats a paladin gears for. It picks the rows from your talents, so it shows something useful the first time you open it.

## What it shows

| Spec | Rows, top to bottom |
| --- | --- |
| Holy | Healing, Intellect, Spell crit, Spirit, Mana per 5 s while casting |
| Protection | Stamina, Armor, Defense, Hit, Spell power |
| Retribution | Hit, Strength, Crit, Attack power, Spell power, Intellect |

Your spec is the talent tree with the most points in it. Before your first talent point you get the Retribution rows.

- **Hit reads `5.0% / 8%`**: what you have, then the cap. The number turns green once you reach the cap.
- **The caps are settings.** They start at 8% for melee and ranged and 17% for spells. Sources disagree, so you can pick 9% and 16% instead.
- **One rating for everything.** On Forever hit and crit are single ratings that count for melee, ranged and spells: 10 hit rating is 1%, 14 crit rating is 1%.
- **Defense reads `312 / 440`**, your skill and the number to reach.

## How to use it

1. Open your character sheet. The panel shows beside it, and goes away with it.
2. Type `/lb` and open the **Stats** page to tick rows on or off, or to pick a spec yourself.
3. To move the panel, unlock the frames (`/lb unlock`) and drag it. **Reset positions** hangs it back on the character sheet.

## Settings

In `/lb`, page **Stats**:

| Setting | Default | What it does |
| --- | --- | --- |
| Show the stats panel beside the character sheet | On | The whole panel. Off: nothing is added to the character sheet and nothing is read. `/lb stats` does the same. |
| Hit cap, melee and ranged | 8% | The cap shown after your hit: 8% or 9%. |
| Hit cap, spells | 17% | The cap shown after your spell hit: 16% or 17%. |
| Spec, and its rows | Auto | Auto follows your talent points. Pick a spec to see its rows instead. |
| One switch per row | Your spec's | Which stats the panel lists. Rows you add come after your spec's own. Each spec keeps its own ticks. |

## Good to know

**Every stat can be ticked.** The page lists them all: the five attributes, attack power, hit, crit, expertise, spell power for each school, healing, mana per 5 seconds while casting, Spell Piercing, armor, defense, dodge, parry and block.

**The numbers update twice a second** while the character sheet is open. Nothing runs while it is closed.

**A `?` instead of a number.** The game hid that value from addons (it can in combat). The panel keeps the last number it could read, and shows `?` only when it never got one.

**No weapon skill and no haste.** The game gives addons no simple way to read weapon skill, and haste is almost absent on Forever's gear.
