# Ky-Slive Engine

**Ky-Slive** is a Friday Night Funkin' engine focused on optimization and large charts. It is based on [My-Slice](https://github.com/veryneeby12-source/My-Slice), a fork of [H-Slice](https://github.com/HRK-EXEX/H-Slice) by **HRK.EXEX**, which builds on [P-Slice](https://github.com/Psych-Slice/P-Slice) and Psych Engine.

## Features

### Botplay
- **Normal**: hits every note
- **Natural**: plays like a person, hits early or late and sometimes misses
- **Skill Issue**: hits nothing, presses wrong keys, and gets roasted on screen

### Gameplay
- Play Modes: normal, opponent, or both sides
- Practice mode, scroll speed, playback rate, health multipliers
- Timing Graph after a song
- Split charts (`-part2`, `-part3`, ...)

### Performance
- Turbo Mode and Auto Note Limit
- Note limit, sorting, recycling and spawn optimizations
- Built for huge charts

### Extras
- Debug HUD and audio visualizer
- Song search in the classic Freeplay menu
- Note skins and mod support
- Game Renderer (desktop only, needs FFmpeg)
- Android builds through GitHub Actions

## Building
1. Install Git and Haxe.
2. Run the script for your platform in the `setup/` folder.
3. Run `lime test <platform>` (`windows`, `linux`, `mac` or `android`).

Android builds also need the Android SDK and NDK. You can also build from the **Actions** tab of this repository.

## Credits
- **HRK.EXEX**: H-Slice Engine
- **Psych-Slice team**: P-Slice Engine
- **Shadow Mario and the Psych Engine team**: Psych Engine
- **mcagabe19**: mobile port
- **The Funkin' Crew**: Friday Night Funkin'

The full credits list is in the in-game Credits menu. See [LICENSE](LICENSE) for license terms.
