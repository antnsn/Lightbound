---
title: Reminders
parent: Features
nav_order: 16
description: Per buff, when its reminder may show (always, only in a group, not in a raid).
---

# Reminders

Some buffs you only care about in a group, others not in a raid, where someone else gives them. The page **Reminders** in `/lb` has one row per reminder that says when it may show.

## Show when

| Choice | Alone | In a party | In a raid |
| --- | --- | --- | --- |
| Always (default) | Yes | Yes | Yes |
| Only in a group | No | Yes | Yes |
| Hide in raid | Yes | Yes | No |

The rows: **Righteous Fury**, **Aura**, **My blessings (icons)**, **Blessings (buff key)**, **Weapon stone or oil**, **Well-Rested**, **Well Fed**, **Camp Benefits**.

While a reminder may not show, it is quiet: no card, no warning, and the [buff key](buff-key.html) doesn't cast it, in a fight neither. It comes back the moment you join or leave a group, or the party becomes a raid.

Three rows work a little differently:

- **Righteous Fury** only ever warns in a group, so its choices are **Only in a group** (default) and **Hide in raid**. This was the switch **Also in raids**; `/lb rfraid` still sets it.
- **My blessings (icons)** is the row of icons with your own blessings. It doesn't change what the buff key casts.
- **Blessings (buff key)** is the key's casts from your row in the [Blessings window](blessings-window.html), on you and on the group. The class rows of the raid overview are not affected.

The two switches **Only when in a group** (Aura, My blessings) became **Only in a group** here. If you had one on, it is set for you.

## Good to know

**I joined a raid in the middle of a fight and the buff key still casts the buff.**
The game locks the key's button in a fight. The new choice counts from the next one.
