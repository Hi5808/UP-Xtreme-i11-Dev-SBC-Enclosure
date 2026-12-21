# UP Xtreme i11 Dev SBC Enclosure — v10

[![licence: CC BY-NC-ND 4.0](assets/license-badge.svg)](LICENSE)
&nbsp;© 2026 Hi5808 — all rights reserved

A parametric OpenSCAD 3D-printed enclosure for the AAEON **UP Xtreme i11**
developer SBC (UPX-TGL01). Printed and fitted on a **Creality K1**.

**130.70 × 127.15 × 63.62 mm**, and the **−Y I/O face comes off as the lid**.
The board slides in through that opening and the panel drops back on along
the connector axis, so every window only has to clear its own port in
section — no sideways slack, and the DC jack stops setting the fit for
everything else. `io_clr` is **0.25**.

The case holds the board at all four corners in a slot: hold-down bosses
hang off the fixed top wall and stop 0.15 above the PCB plane, each one
pairing with the corner support beneath it. They land only on the PCB's
keep-out corners — nothing sits over components. The two corners at the open
face get a 2.5 × 45° lead-in so the board finds the slot instead of butting
into it.

Every dimension comes from either the official AAEON drawing or a caliper
measurement of the real board. `v10-iolid/README.md` carries the provenance
of each number, and the things that were tried and reverted.

## Print state

The **case is verified on hardware** — tub, I/O panel and board fit.

The three newest parts — the clip-in SSD rails, the stand plate, and the
stand-plate peg fix — are **render-verified only**: checked by interference
test (`intersection(...)` renders empty), not yet printed. Test-fit those
before committing a whole case to the bed.

## Printing

Read **`PRINT-NOTES-K1.md`** first.

**Two STL sets. Do not mix them.**

| set | scale | for |
|---|---|---|
| `stl-hyper-pla/` | nominal | Creality Hyper PLA, or any filament with no measurable shrink on this geometry |
| `stl-hyper-pc/` | ×1.00765 | Creality **Hyper PC**, which pulls in ~1 mm across this case |

The PC set is that shrinkage run backwards — it is a *scale*, not a flat
offset, so ports, bores, snap gaps and board clearance all land on nominal
as printed.

**Print the coupons before a whole case.** A coupon is an hour; a case is not.

- `iotest` — the −Y port wall
- `iotest_side` — the +Y port bay (aux jack + USB-C). 0.25 is tight by
  design: try both plugs in it.
- `snaptest` — one snap pocket, cut out of the real base so it cannot drift
  from it

## Parts

| part | what |
|---|---|
| `base` | the tub |
| `panel` | the I/O panel — the lid |
| `plate` | the stand |
| `ssdrail` | the two 2.5" SSD rails, flat, teeth down, no supports |
| `board` | ghost PCB, for checking fit only — not a part |

### The SSD rails are glued, not snapped

Each rail is a fin standing on a comb of hex teeth that plug into the top
wall's own honeycomb, generated from the same `hex_field()` maths that cuts
that wall, so they cannot drift out of register. Printed teeth-down the
teeth are the bed contact and nothing overhangs anything.

They **do not lock, and cannot**: a straight hex prism in a straight hex
hole has nothing to catch on. So all ten teeth per row take the same 0.35
slip fit — a uniform bond line, seating with no force — and they are fixed
with **CA glue**. (An earlier revision made three teeth tight and relieved
the other seven by 1.20, which is 0.6 of air per side: far more than CA
bridges, so those seven bonded to nothing.)

The drive mounts with four M3 screws horizontally from outside the rails,
at X 35.2 / 111.8. A 7.0, 9.5 or 15.0 mm drive all fit.

## Rebuilding the STLs

Needs OpenSCAD on `PATH`:

```sh
./regen-stls.sh              # both sets, pc_k from the .scad
./regen-stls.sh 1.0095       # override pc_k after recalibrating
```

Parts are selected with `-D part="…"`. Two extra poses exist for checking
rather than printing: `platefit` and `ssdrailfit` place the clip-in parts
inside the case, which is how the interference tests are run.

`*.stl` and `*.b64.txt` are gitignored — geometry ships as **release
assets**, not in the tree.

## Viewer

`v10-iolid/viewer.html` is a three.js page with explode sliders, a rail
pull-out and part toggles. It fetches the meshes as `.b64.txt` side files,
so serve it over a local web server rather than opening it as `file://`,
and run `./regen-stls.sh` plus the base64 step to generate those files.

## Licence

Copyright (c) 2026 **Hi5808**. All rights reserved.

Licensed under **CC BY-NC-ND 4.0** — full legal code in [`LICENSE`](LICENSE),
and what it means for this project in plain words in [`NOTICE`](NOTICE).

Print it for yourself, with credit. **No commercial use** — including selling
printed cases or offering them through a printing service — and **no
publishing modified or derived versions**, without written permission. Ask
first by opening an issue; commercial licensing is available.

---

Board specs and the keep-out map: `UPX-TGL01-SPECS.md`.
