---
title: DoT timers
parent: Features
nav_order: 14
description: Your Judgement on your target with the time left, as bars or a timeline, drawn by the game.
---

# DoT timers
{: .no_toc }

{: .note }
The game draws these timers, so they keep running in dungeon fights, where Forever hides the target's debuffs from addons. The pulse near the end is the one guess: it counts from your own cast, so it can be a moment early or late after you switch targets.

In combat, with an enemy targeted, Lightbound shows your Judgement on that target with the time left. **Off by default**: the Judgement icon on the Combat page already shows your Judgement with its seconds left. Turn this on for the bar or timeline look. All Judgements share one slot, because they come from the same cast; the game draws the right icon on the bar.

## What it shows

- **Bars**: one bar per debuff, in a fixed order, with its icon, name and seconds. A debuff you haven't put on the target is a dim, empty slot: that is the reminder.
- **Timeline across**: one strip from now (left) to 30 seconds (right). Each icon sits at its time left and slides toward now. A debuff that lasts longer than 30 seconds shows as a small icon just past the right end until it comes within range. A debuff you haven't put on sits dim just before now.
- **Timeline up**: the same strip standing up, now at the bottom.
- In the last seconds (3 by default) a debuff pulses, so you can refresh it in time.
- Out of combat it stays hidden. `/lb unlock` shows it with sample bars so you can move it; right-click it to minimize it into the dock.

## Settings

On the **DoTs** page in `/lb`:

| Setting | Default | What it does |
|---|---|---|
| Show DoT timers | Off | The whole feature. |
| Look | Bars | Bars, Timeline across or Timeline up. |
| Pulse in the last | 3 s | When the pulse starts; 0 turns it off. |
| One switch per debuff | On | Leave out the ones you don't use. |

## If something looks wrong

`/lb dots` prints what the timers set up, for a bug report: for each debuff whether the game's slot was added, the filter, whether the game shows it on your target right now, and your last cast. The spell IDs are still being checked in game, so a debuff that never shows is worth reporting.
