# Fast Unified Japan & Sengoku Jidai

A mod for **Europa Universalis V 1.4** that adds two actions to the Japanese Shogunate.

**[Subscribe on the Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3847746110)**

![Annex all Daimyō](workshop/screenshots/2_annex_tooltip.jpg)

## What it does

Both buttons appear under *Main Actions* on the Japanese Shogunate screen. Any member of the shogunate can use them. The AI never does.

### Bring about the Sengoku Jidai

Starts the Sengoku Jidai situation without waiting for the start year or other conditions. From then on it proceeds like a regular Sengoku Jidai.

### Annex all Daimyō

Annexes the members of the shogunate and unifies Japan.

- A non-imperial country keeps one Imperial Court, becomes the Shōgun, and chooses in the vanilla ending event whether to keep or dissolve the shogunate.
- An Imperial Court annexes everyone, including the other court.
- During the Nanbokuchō Jidai, its vanilla ending comes first and the annexation follows.
- Living characters of annexed countries join you.
- An event lets you keep, partly keep or tear down the defensive buildings gained by the annexation.

The [Workshop description](workshop/spec/english.bbcode) has the full behaviour and its caveats.

## Compatibility

- Game version 1.4.* (tested on 1.4.9). Multiplayer is not tested.
- No vanilla file is overwritten and no UI file is changed.
- Do not enable the two original mods together with this one.

## Languages

English, French, German, Spanish, Polish, Russian, Brazilian Portuguese, Turkish, Japanese, Korean and Simplified Chinese. Terms follow the game's official localization where possible; the translations have not been reviewed by native speakers.

## Credits

- Based on [fast unified japan](https://steamcommunity.com/sharedfiles/filedetails/?id=3601932088) and [Early Sengoku Jidai](https://steamcommunity.com/sharedfiles/filedetails/?id=3600651486) by yositako.
- The choice about defensive buildings was inspired by the stockade cleanup event in [fast unified japan](https://steamcommunity.com/sharedfiles/filedetails/?id=3735286705), Rizia's update for 1.2.

## Repository layout

| Path | Contents |
|---|---|
| `in_game/` | Actions, scripted effects and triggers, events |
| `main_menu/` | Localization |
| `.metadata/` | Mod metadata and thumbnail |
| `workshop/` | Workshop descriptions, screenshots and their generators |
| `docs/` | Specification and test records (in Japanese) |
| `tools/` | Release build and checks |

## Development

To play from the source, link or copy this folder into the game's `mod` folder.

To build the folder that is uploaded to the Workshop (only `.metadata`, `in_game` and `main_menu`):

```sh
sh tools/build-release.sh
```

The output is written to `../_release/fast_unified_japan`.
