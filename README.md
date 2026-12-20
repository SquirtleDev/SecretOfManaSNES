# Secret of Mana SNES — iOS Port

A native iOS port of **Secret of Mana** (Super Nintendo, USA),
built on [snesrecomp](https://github.com/RetroPortingToolKit/snesrecomp), the
SNES static-recompilation framework. The game runs on iPhone in landscape,
with the original 4:3 picture untouched in the center and all touch controls
living in the sidebars — nothing is stretched and no gameplay is ever covered.

> **Bring your own ROM.** No ROM is included in this repository or in the
> IPA, and no ROM-derived generated code is committed. You must legally own
> a copy of the game and import your own dump on first launch.

- **Bundle ID:** `com.secretofmana.snes`
- **IPA name:** `SecretOfManaSNES.ipa` (unsigned — sign with your own method)
- **Platform:** iPhone, landscape only, iOS 15+

## Status

Early development. The port uses the same proven iOS shell as the Killer
Instinct and Contra III SNES ports: sidebar touch controls, settings,
cheat menu, controllers, local co-op and haptics. The USA ROM identity is
probe-verified (HiROM, 2 MiB, no coprocessor, 8 KiB battery SRAM, checksum
valid; reset $8004), and the Linux interpreter build boots through the
title, intro, file select and opening gameplay with correct English text
rendering — including the hi-res (Mode 5) menu/dialogue font, which needs
the sub-screen dots interleaved or every glyph garbles. Battery SRAM
flush/relaunch and the gold-logo app icon are verified. iOS device
performance and touch are unverified — see [Known limits](#known-limits).

## Features

### Display

- Exact **4:3 gameplay in the center**, nearest-neighbor, never stretched,
  cropped or covered by controls.
- The SNES shell sidebars fill the rest of the screen edge to edge — no
  black borders, no inset. Extra screen width goes to the sidebars.
- **Sidebar styles:** White (light-grey SNES shell), Dark (dark grey), or
  None (pure black bars, floating buttons only). Cycle with **SIDEBAR** in
  SET.
- Optional **CRT filter** (scanlines + aperture grille, center picture
  only) in SET.

### Touch controls

Real SNES shapes, smooth vector-drawn at display resolution — not pixels:

- **Left sidebar:** D-pad (charcoal cross in a circular dish, arrow
  markers, center pivot), **L** shoulder, angled **Select** pill, **CHEAT**
  button.
- **Right sidebar:** **X / Y / A / B** diamond, **R** shoulder, angled
  **Start** pill, **SET** button, **TOUCH P1/P2/P3** seat switch.
- **Pad styles:** **US** (concave lavender X/Y, convex purple A/B) or
  **PAL/Japan** (X blue, A red, Y green, B yellow) — same shapes, color
  only. Switch with **PAD STYLE** in SET; works in every sidebar style.
- **Button letters** in Noto Sans Display ExtraBold, centered on every
  button and menu item, auto-fitted so long labels never overflow.
- **Press animation:** buttons sink, darken and lose their shadow;
  CHEAT/SET/TOUCH flash purple. The **D-pad tilts** toward the pressed
  direction instead of just highlighting.
- **Swipe between buttons** (default **ON**): slide your finger across
  buttons and each one presses as you cross it — no need to lift and tap.
  Toggle with **SWIPE BTNS** in SET. A haptic tick fires on button change
  while swiping.
- Multi-touch: every finger is tracked separately, D-pad diagonals work.
  Ring menus need nothing special: **Y** opens the ring for the touch-seat
  character, hold a D-pad direction to spin it, **B** confirms, **A** runs,
  **X** opens the other character's ring, **L/R** switch the controlled
  character.
- **Button opacity** slider (20–100%) in SET, applies to all controls and
  menus in every sidebar style.
- **Edit layout** mode in SET: drag each control group (CHEAT, SET, L, R,
  D-pad, Select, Start, TOUCH, ABXY cluster) anywhere inside its sidebar —
  groups are clamped so they can never enter or cover the gameplay.
  **DONE** returns to settings, **RESET** restores default positions.
- All settings and layout positions persist between launches
  (`som_settings.ini`).

### Controllers and local 3P co-op

- Bluetooth / wired gamepads work through SDL (MFi, Xbox, PlayStation and
  more), three seats — **local 3-player co-op** on one phone, the way the
  original used a Super Multitap: Hero on controller port 1, Girl and
  Sprite on the multitap in port 2.
- **TOUCH P1/P2/P3** cycles which player the touch controls drive, so one
  player can use touch and the others controllers.

### Save files (battery SRAM)

- The cartridge's **8 KiB battery SRAM** works: save at an inn / save
  statue in-game and the file is stored in the app's save folder.
- SRAM is flushed **atomically** (temp file + rename, one `.bak` revision
  kept) whenever it changes, checked every ~5 seconds, and again on clean
  exit — so an in-game save survives the app being killed, not just a
  clean quit.

### Haptics

- **Button haptics:** light impact on every button press (and on swipe
  button changes).
- **Hit haptics:** heavy impact when a party member takes damage.
- Both toggle separately in SET (**BTN HAPTIC** / **HIT HAPTIC**).

### Settings (SET button)

| Setting | What it does |
|---|---|
| CRT FILTER | Scanlines + aperture grille over the gameplay |
| BTN HAPTIC | Haptic tick on button presses |
| HIT HAPTIC | Haptic thump when a hit lands |
| SIDEBAR | White / Dark / None sidebar style |
| PAD STYLE | US purple/lavender or PAL colorful buttons |
| OPACITY | Button opacity slider, 20–100% |
| SWIPE BTNS | Swipe-between-buttons on/off (default on) |
| EDIT LAYOUT | Drag control groups to custom positions |
| TOUCH P1-3 | Which player touch controls drive (cycles P1→P2→P3) |
| LOCAL 3P ON | Informational: all three co-op seats are always live |

**BACK** (top of either sidebar) closes the menu back to the controls.

### Cheats (CHEAT button)

Tap a cheat to toggle it — no button combos to memorize. **BACK** closes
the menu. These are USA-version RAM toggles from published Pro Action
Replay codes (character data at $7EE180 Hero / $7EE380 Girl / $7EE580
Sprite, GP at $7ECC6A):

- **INF HP HERO** / **INF HP GIRL** / **INF HP SPRITE** — HP refills every
  frame
- **INF MP GIRL** / **INF MP SPRITE** — 99 MP, never drains
- **MAX GP** — 9,999,999 GP
- **WEAPON % HERO** / **WEAPON % GIRL** / **WEAPON % SPRITE** — weapon
  charge meter never drops, always strike at full power
- **ONE-HIT ENEMIES** — enemies/bosses die in one hit
- **MAX STATS** — attack, hit %, evade %, defense and magic defense maxed
  for the whole party
- **MAX EXP** — experience maxed; level up on the next kill
- **MAX WEAPON LV** — every weapon skill at level 8 for the whole party
- **MAX MAGIC LV** — every elemental at level 8 for Girl and Sprite

Cheat state persists between launches. The Hero character struct was
verified live in the Linux harness (HP 50/50, stats 15/15/13/5/5 at game
start); Girl/Sprite use the identical published struct layout. INF HP/MP
refill current to max each frame. **ONE-HIT ENEMIES is inert for now**:
enemy HP slots were all zero in the verification dump, so its addresses
are not yet proven and are not claimed working sight-unseen.

## ROM import

No ROM ships in the IPA. On first launch the app shows a clear
**"No ROM imported"** screen (never a black screen) with an **Import ROM**
button:

1. Tap **Import ROM** and pick your own Secret of Mana dump in Files.
2. It is copied into the app's Documents directory as `SecretOfMana.sfc`.
   Later launches boot straight into the game.

You can also copy the ROM into **Files → On My iPhone → Secret of Mana**
before launching and it is auto-detected. A wrong-revision ROM gets an
on-screen message saying so, with another chance to import.

### Exact ROM required

Only one revision is supported — **Secret of Mana USA**:

| | |
|---|---|
| Mapping | HiROM |
| Region | USA |
| Coprocessor | none |
| SRAM | 8 KiB battery-backed |
| Size | 2 MB (2,097,152 bytes headerless) |
| CRC32 (headerless) | `d0176b24` |
| SHA-256 (headerless) | `4c15013131351e694e05f22e38bb1b3e4031dedac77ec75abecebe8520d82d5f` |

Both file types are accepted:

- **`.sfc`** — headerless dump, used as-is.
- **`.smc`** — headered dump (1,049,088 bytes); the 512-byte copier header
  is stripped automatically on import.

Anything else is refused with an on-screen message instead of booting wrong.

## How it runs: interpreter build

`src/gen/` (the recompiled C) is derived from the player's ROM, so it is
never committed and the release build never sees a ROM. The shipped IPA is
built with `-DSOM_INTERPRETER_ONLY=ON`: empty AOT dispatch tables and
no setup-host gate, so the imported ROM executes on snesrecomp's
interpreter tier.

A private build can link real AOT code instead: generate `src/gen/`
locally from your own ROM with `tools/regen.sh` and build with
`SOM_INTERPRETER_ONLY=OFF`. It is not required to play. Promoting more
code to AOT through `recomp/symbols.toml` is future performance work.

## Download

Once the GitHub repo and Build SNES IPA workflow are live, grab the
latest **`SecretOfManaSNES.ipa`** from Releases. Sign/install it with your own
method, launch, and import your ROM (see [ROM import](#rom-import)).

The IPA is unsigned, arm64, bundle ID `com.secretofmana.snes`, display
name "Secret of Mana", landscape only. No ROM is included.

## Building locally (development)

```sh
git submodule update --init --recursive   # or: sh scripts/fetch-deps.sh
# Interpreter-only shell (no ROM needed to build):
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DSOM_INTERPRETER_ONLY=ON
cmake --build build -j
./build/SecretOfManaSNESRecomp /path/to/SecretOfMana.sfc
# Private AOT build once the ROM is supplied:
bash tools/regen.sh --rom /path/to/SecretOfMana.sfc
```

`tools/regen.sh` verifies the ROM against the digests above, generates
`src/gen/*.c`, and re-syncs `recomp/funcs.h`. The ROM never has to live in
the repository; `.gitignore` blocks ROMs and `src/gen/` from ever being
committed. `SOM_SIDEBAR=1` enables the sidebar touch controls on
desktop for testing.

## Project layout

| Path | What lives there |
|---|---|
| `src/main.c` | Host entry, iOS `SDL_RunApp` routing, default config, 3 seats + SRAM path |
| `src/som_features.c` | Sidebar controls, menus, cheats, settings, layout editor, multitap seat, SRAM flush |
| `src/som_font.h` | Embedded ExtraBold letter atlas (no runtime font) |
| `ios/` | Info.plist, ROM import UI, haptics bridge, icon generator, present/platform stubs |
| `recomp/` | Analysis input: `bank*.cfg`, `symbols.toml`, `funcs.h` |
| `rom_identity.txt` | ROM digests read by build and regen |
| `scripts/fetch-deps.sh` | Clones pinned snesrecomp + recomp-ui (see `framework_pins.txt`) |
| `tools/regen.sh` | ROM → generated C pipeline (local only) |
| `src/gen/` | Generated C from your ROM. Never committed |

## Known limits

- **Early development.** Linux title/intro/file-select/gameplay verified headless;
  not yet device-verified on iPhone end to end.
- **App icon:** user-supplied gold logo on black, square whole, no crop/stretch.
- **Interpreter-only release build.** The IPA runs the interpreter tier;
  AOT promotion is future performance work.
- **Save states / rewind:** not offered, by design. Battery SRAM saves
  work and persist (see above); settings and layout persist too.
- **No online play.** Local 3P co-op only — no rollback netplay.
- **No widescreen.** The 4:3 picture is exact; sidebars use the extra
  width. No stretching, ever.
- **ONE-HIT ENEMIES** cheat is inert until enemy HP addresses are
  verified in-game. Other toggles use the verified Hero struct layout
  (Girl/Sprite identical published layout). Japanese title-screen codes
  do not work on the USA ROM and are not used.
- Very narrow screens scale sidebar controls down horizontally rather than
  covering gameplay.

## Credits

- [snesrecomp](https://github.com/RetroPortingToolKit/snesrecomp) — the
  SNES static-recompilation framework this port is built on (65816 → C
  translation, SNES hardware runtime, interpreter tier, SDL host).
- [recomp-ui](https://github.com/RetroPortingToolKit/recomp-ui) — desktop
  launcher used by local builds.
- SDL3 — windowing, input, controllers, Metal presentation on iOS.
- Secret of Mana is a trademark of its respective owners. This
  is an unofficial fan port; no game data is distributed.

## License

This project's own source is under the license in [`LICENSE`](LICENSE).
The framework carries its own terms — see `snesrecomp/LICENSE` and
`snesrecomp/THIRD_PARTY_ATTRIBUTION.md`. Neither covers the game data,
which is not distributed here.
