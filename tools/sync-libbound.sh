#!/usr/bin/env bash
# Copies ../LibBound into Libs/LibBound so the addon runs in game and in wowbench while LibBound
# is developed next to it. Libs/LibBound is not tracked: release zips embed LibBound through
# wowbench pack ([[pack.embed]] in wowbench.toml).
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
src="$here/../LibBound"
dst="$here/Libs/LibBound"
# the layout scenario needs LibBound 93 or later: say so before touching the copy here
if [ ! -f "$src/tests/layout.lua" ]; then echo "$src has no tests/layout.lua: update LibBound (93 or later)" >&2; exit 1; fi
# the stats presets (Stats.lua) and their scenario need LibBound 94 or later
if [ ! -f "$src/Stats.lua" ] || [ ! -f "$src/tests/stats.lua" ]; then echo "$src has no Stats.lua or tests/stats.lua: update LibBound (94 or later)" >&2; exit 1; fi
# "Show when" (Reminders.lua) and its scenario need LibBound 98 or later
if [ ! -f "$src/Reminders.lua" ] || [ ! -f "$src/tests/reminders.lua" ]; then echo "$src has no Reminders.lua or tests/reminders.lua: update LibBound (98 or later)" >&2; exit 1; fi
rm -rf "$dst"; mkdir -p "$dst"
cp "$src/LibBound.xml" "$src/LICENSE" "$src"/*.lua "$dst/" # every LibBound file, so a new one needs no change here
# the minimap button's libraries (LibBound.xml loads them)
for d in CallbackHandler-1.0 LibDataBroker-1.1 LibDBIcon-1.0; do
	mkdir -p "$dst/Libs/$d"; cp "$src/Libs/$d/"*.lua "$dst/Libs/$d/"
done
# the helpers the scenarios load (tests/layout.lua, tests/stats.lua; not in release zips)
mkdir -p "$dst/tests"; cp "$src/tests/layout.lua" "$src/tests/stats.lua" "$src/tests/reminders.lua" "$dst/tests/"
echo "LibBound synced into $dst"
