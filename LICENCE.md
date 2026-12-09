# Enshrouded Tool

Enshrouded tool for 2026. The write-up stays on Craft Planner, Shroud Route, Flame Level.

`enshrouded` `survival` `survival-game` `co-op` `open-world` `multiplayer` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `tutorial`

<p align="center"><a href="https://github.com/harrisopy145/tool-enshrouded-2026/releases/latest"><img alt="Get the notes — click Releases" height="108" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=book&logoColor=white&labelColor=2a1848"></a><br>Click <a href="https://github.com/harrisopy145/tool-enshrouded-2026/releases/latest">Releases</a> to download the latest pack.
</p>

![Enshrouded preview](preview.png)

*Preview · Enshrouded · 2026*


> Enshrouded on Windows, macOS and Linux, 2026. Community notes gathered on one page.

The Download button under the title is the only link. Mark f2cw.

After the picture: **Craft Planner**, **Shroud Route**, **Flame Level**, the disclaimer, notes and sample code.


## Disclaimer

| | |
|---|---|
| Unofficial | This write-up on Enshrouded is not a studio post. Names and marks stay with their owners. |
| Text only | You get notes and example values. Nothing here is a setup file. Mark ezuy. |
| No accounts | This write-up never asks you to sign in. No session is stored. Mark q254. |
| Rules | Read the rules of Enshrouded before you use a note. Also follow the rules of the site that hosts the page. |
| Examples | Counts and toggles in the samples are examples. They only show how the note is laid out. Mark fezv. |


## Functions

Enshrouded keeps these functions on the page: Craft Planner, Shroud Route, Flame Level.

| Function | Note |
|---|---|
| **Craft Planner** | Craft Planner stays in the Enshrouded sample. |
| **Shroud Route** | Shroud root and elixir list. |
| **Flame Level** | Flame Level on the Enshrouded page. |

<details>
<summary><strong>Craft Planner</strong></summary>

Craft Planner stays in the Enshrouded sample.

</details>

<details>
<summary><strong>Shroud Route</strong></summary>

Shroud root and elixir list.

</details>

<details>
<summary><strong>Flame Level</strong></summary>

Flame Level on the Enshrouded page.

</details>

The Enshrouded Tool brings together three focused helpers for survival planning in this game: Craft Planner, Shroud Route and Flame Level.

This page describes the Tool and how each function supports planning for Enshrouded on windows, macOS and linux, updated 2026.

All content here is text and example settings only; nothing is offered as a program, download or skip.

## Craft Planner

The Craft Planner is the first function of the Enshrouded Tool. It helps you map out which materials and stations you need before committing to a build order in Enshrouded.

Example settings might list a target item, the required ingredients, and a station tier so you can see the chain at a glance.

The Craft Planner keeps recipes and quantities in one place so your Enshrouded crafting sessions stay organized.

## Shroud Route

Shroud Route is the second function of the Enshrouded Tool.

It is a planning aid for moving through shroud-covered areas of Enshrouded, letting you sketch a path between safe points and note the shroud timer you expect along the way.

Example settings could include a start point, a destination, and a rest stop, so the route stays readable. Shroud Route helps you think through traversal in Enshrouded before you set out.

## Flame Level

Flame Level is the third function of the Enshrouded Tool. It tracks the flame altar level you are aiming for and the resources that progression implies in Enshrouded.

Example settings might show a current level, a target level, and the shrine or material notes tied to each step. Flame Level gives you a simple overview of how your Enshrouded base progression is shaping up.

## Platform notes

The Enshrouded Tool is described here as reference material that can be read on windows, macOS and linux. The Tool is documentation-style content, updated 2026, with no executable component and no installation step.

Everything is example settings and written guidance for Enshrouded only.

## Summary

Craft Planner, Shroud Route and Flame Level are the three functions of the Enshrouded Tool. This page is text only, updated 2026, and covers the Tool for Enshrouded across windows, macOS and linux without offering any program, download or skip.

## More on Enshrouded

A short query still lands on this Enshrouded page.

- Enshrouded menu
- sample preset for Enshrouded

Those words line up with Craft Planner, Shroud Route, Flame Level.

## Code and configs

### Profile

```json
{
  "repo": "tool-enshrouded-2026",
  "build": "pnz8-035af0",
  "channel": "stable",
  "game": "Enshrouded",
  "overlay": {
    "hotkey": "Home",
    "scale": 1.10,
    "opacity": 0.74,
    "tick_ms": 24
  },
  "modules": {
    "craft_planner": {"enabled": true, "weight": 1},
    "shroud_route": {"enabled": true, "weight": 5},
    "flame_level": {"enabled": false, "weight": 6},
    "outline": {"enabled": false, "weight": 5},
    "radar": {"enabled": false, "weight": 6},
    "pace notes": {"enabled": false, "weight": 7}
  },
  "local_api": "http://127.0.0.1:47031/status"
}
```

### Notes

```python
# configs/load_profile.py  — build pnz8-035af0
import json
from pathlib import Path

PROFILE = Path("configs") / "tool-enshrouded-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"craft_planner", "shroud_route", "flame_level"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Enshrouded stable", profile.get("build", "pnz8-035af0"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; tool-enshrouded-2026.ini  — do not commit local overrides
[overlay]
hotkey=Home
scale=1.10
opacity=0.74
tick_ms=24

[safety]
read_only=true
writes_game_files=false
client_version_pin=4.20.3

[notes]
build=pnz8-035af0
genre=survival
```

### Layout

```text
tool-enshrouded-2026/
  LICENCE.md
  configs/
    tool-enshrouded-2026.json
    tool-enshrouded-2026.ini
  notes/
    kdkpm-patch.txt
```

### Changelog

- `07f8bc9` fix hotkey capture when the game is focused — Craft Planner
- `0d0d400` rename preset slots — Flame Level
- `e9a3422` fix hotkey capture when the game is focused — OUTLINE
- `bb28177` retune overlay tick — Flame Level
- `ba3de55` rename preset slots — Radar
- `1609e02` split casual and ranked preset files — Craft Planner
