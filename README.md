# gb_disableambientsounds

A FiveM resource that disables ambient sounds, static audio emitters, and unwanted world scenarios for a cleaner roleplay experience.

## Features

- **Audio Scene Management** - Activates audio scenes that mute ambient noise
- **Static Emitter Control** - Disables location-based audio (e.g., Vanilla Unicorn music)
- **Police Scanner Disabled** - Removes police radio chatter
- **Flight Music Disabled** - Removes ambient music when flying
- **World Scenario Suppression** - Disables unwanted NPC vehicle scenarios:
  - Street races
  - Police patrols
  - Military planes
  - Random mechanic/businessman vehicles
- **Player Settings** - Disables cover system, random events, and deep ocean waves

## Installation

1. Download or clone this repository
2. Place the `gb_disableambientsounds` folder in your server's `resources` directory
3. Add `ensure gb_disableambientsounds` to your `server.cfg`

## Configuration

All options are enabled by default. Edit `config.lua` to toggle features:

```lua
Config.DisableAudioScenes = true          -- Mute ambient noise scenes
Config.DisableStaticEmitters = true       -- Disable location-based audio (e.g., Vanilla Unicorn)
Config.DisablePoliceScannerAudio = true   -- Disable police radio chatter
Config.DisableFlightMusic = true          -- Disable music when flying
Config.DisableWorldScenarios = true       -- Disable NPC vehicle scenarios
Config.DisablePlayerCover = true          -- Disable cover system
Config.DisableRandomEvents = true         -- Disable random world events
Config.DisableDeepOceanWaves = true       -- Disable deep ocean wave intensity
```

Set any option to `false` to keep that feature enabled.

## License

This project is licensed under the GNU Lesser General Public License v3.0 - See [LICENSE.md](LICENSE.md) for details.

## Authors

- **xciphertv**

---

*Made with care for the FiveM community*
