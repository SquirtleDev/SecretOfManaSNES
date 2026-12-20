# recomp/

Analysis input for Secret of Mana. `tools/regen.sh` reads this directory and
writes `src/gen/` (ROM-derived, git-ignored, never committed).

| File | Owner | Notes |
|---|---|---|
| `bank*.cfg` | you, plus generated blocks | Created by regen once the ROM is probed; none exist in the skeleton |
| `symbols.toml` | you | Progressive name map; empty until the ROM is verified |
| `funcs.h` | generated | Re-synced by `tools/regen.sh` — do not hand-edit |

Expected ROM: Secret of Mana USA, headerless 2,097,152 bytes, HiROM, 8 KiB battery SRAM, no special chip, CRC32 `d0176b24`, SHA-256
`4c15013131351e694e05f22e38bb1b3e4031dedac77ec75abecebe8520d82d5f`
(see `rom_identity.txt`). A headered `.smc` copy (512-byte copier header)
verifies after stripping.

Nothing here is copied from any other Secret of Mana recompilation project;
analysis starts from the supplied ROM with snesrecomp.
