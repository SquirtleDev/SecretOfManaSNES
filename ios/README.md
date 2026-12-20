# Secret of Mana iOS

Landscape app, bundle ID `com.secretofmana.snes`. Gameplay stays exact 4:3 in
the center; smooth SNES sidebar touch controls and the settings menu live
in the sidebars (`src/som_features.c`, auto-enabled on iOS, `SOM_SIDEBAR=1`
elsewhere). No widescreen/stretch, no covered gameplay, no pixelated
mode, no Liquid Glass.

- Touch: D-pad + L/Select/CHEAT (left sidebar), ABXY + R/Start/SET/
  TOUCH P1/P2/P3 (right sidebar). Sidebar style White/Dark/None, US/PAL pad
  colors, opacity slider, drag-to-position layout editor, swipe between
  buttons (default on), ExtraBold centered letters, press sink/darken,
  D-pad tilt. BACK on either sidebar closes settings.
- Controllers: all three seats live for local 3P co-op (multitap on port 2); TOUCH P1/P2/P3 cycles which player the sidebar drives.
- Settings: CRT filter, button haptics, sidebar/pad style, opacity,
  swipe, edit layout, touch seat. Persisted in `som_settings.ini`.
- ROM import: first launch shows a clear no-ROM screen with an Import
  ROM button (document picker, `.sfc`/`.smc`). The pick is copied to
  Documents/`SecretOfMana.sfc`; a 512-byte copier header is stripped before
  the host verifies CRC32 `d0176b24` / SHA-256
  `4c15013131351e694e05f22e38bb1b3e4031dedac77ec75abecebe8520d82d5f`
  (USA, headerless 2,097,152 bytes, HiROM). Wrong revision gets an
  on-screen message and re-import, never a black screen. A ROM dropped
  into Files > On My iPhone > Secret of Mana is auto-detected.
- CI: `-DSOM_INTERPRETER_ONLY=ON` links empty dispatch tables
  (`ios/interpreter_dispatch.c`) so the imported ROM runs on the
  interpreter tier; no ROM and no `src/gen/` in CI. The Build SNES IPA
  workflow packages the unsigned `SecretOfManaSNES.ipa` and publishes it to
  GitHub Releases. Placeholder icon from `ios/make_icon.py` until cover
  art is supplied.
- Status: USA ROM probe-verified; Linux interpreter build boots title,
  intro, file select and opening gameplay with correct hi-res menu font;
  SRAM flush/relaunch verified. iOS device/touch performance unverified.
