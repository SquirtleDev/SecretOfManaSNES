#!/bin/sh
# Fetch the pinned framework checkouts (snesrecomp + recomp-ui).
# The snapshot push cannot carry submodule gitlinks, so CI clones the
# exact pins from framework_pins.txt instead of `submodule update`.
set -eu
cd "$(dirname "$0")/.."
pin() { grep "^$1=" framework_pins.txt | cut -d= -f2; }
fetch() {
  dir="$1"; url="$2"; sha="$3"
  if [ -d "$dir/.git" ]; then echo "$dir already present"; return; fi
  rm -rf "$dir"
  git clone --filter=blob:none "$url" "$dir"
  git -C "$dir" checkout --detach "$sha"
  git -C "$dir" submodule update --init --recursive || true
}
fetch snesrecomp https://github.com/RetroPortingToolKit/snesrecomp.git "$(pin snesrecomp)"
fetch recomp-ui https://github.com/mstan/recomp-ui.git "$(pin recomp-ui)"

# Title patch: Mana's main loop lives in the raster IRQ handler and
# polls $4212 across many fields; interrupt runs must yield at the
# slice deadline or the interpreter step cap bails mid-handler and
# the guest derails into tile soup. Idempotent.
if git -C snesrecomp apply --check ../patches/snesrecomp-interrupt-deadline.patch 2>/dev/null; then
  git -C snesrecomp apply ../patches/snesrecomp-interrupt-deadline.patch
  echo "applied snesrecomp-interrupt-deadline.patch"
else
  echo "snesrecomp-interrupt-deadline.patch already applied or not applicable"
fi
