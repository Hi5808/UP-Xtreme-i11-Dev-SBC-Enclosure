# v10 — the I/O face is the lid

v8 low-profile, with one change: **the −Y face comes off**. The board slides
in through that opening and the I/O panel drops back on along the connector
axis, so each window only has to clear its own port in section — no sideways
slack, and the DC jack stops setting the fit for everything else.
`io_clr` 0.60 → **0.25**.

The v8 lid's four hold-down bosses live in the case now. They hang off the
fixed top wall and stop 0.15 above the PCB plane, so each one together with
the corner support beneath it forms a **slot**: the board slides in and is
locked in Z at all four corners. Same four positions, same `ledge_in` square
footprint on the PCB keep-out corners, nothing over the components. The two
corners at the open face get a 2.5 × 45° lead-in so the board finds the slot
instead of butting into it.

Everything else is v8 untouched: same 130.70 × 127.15 × 63.62 box, same
corner supports under the board, same snaps, same honeycomb, same numbers.
What used to be the +Z lid is a fixed wall and carries the lattice too.

The panel is the old I/O wall with a 3.0 register lip added — left, right and
bottom only, because the RJ45 reaches to within 0.2 of the top wall. The lip
is what sets port alignment now, at 0.25 per face.

The two I/O faces are split between the parts:

- **panel** (−Y): RJ45, HDMI/DP, 2× USB, DC jack, power button
- **tub** (+Y): aux jack and USB‑C, exactly where v8 had them

Parts: `base`, `panel`, plus `iotest` / `iotest_side` / `snaptest` coupons and
the `board` ghost. `stl-hyper-pc/` ×1.00765, `stl-hyper-pla/` nominal.

Print `iotest` before a whole case: 0.25 is tight by design.


## v10b — 2026-12-20 — clip-in SSD rails and the stand plate

Three things ported in from v11b, so v10 is no longer the poor relation:

- **The SSD rails are their own part** (`part="ssdrail"`). They used to grow
  off the top wall's inner face, so the tub printed with 100 mm of rail
  hanging off the ceiling of its cavity. Each rail is now a fin on a comb of
  hex teeth that plug into the top wall's own honeycomb, generated from the
  same `hex_field()` maths so they cannot drift out of register. Ten teeth a
  row, all at a uniform `rp_fit` 0.35 slip fit — **retention is CA glue, not
  a snap**: a straight hex prism in a straight hex hole has nothing to catch
  on, so the teeth are sized for a uniform bond line instead of a grip.
  `rail_part_en=false` brings the welded rails back.
- **Rail depth is `rail_h` = 7.2**, not `ssd_gap + ssd_H`. The old expression
  made a 16 mm fin here, because v10 previews a 15 mm drive. Part height 10.2.
- **The stand plate peg fix.** `peg_cells()` took `i=[0,nu]` on rows
  `j=[0,nv]` without applying `hex_field()`'s clip test. On an odd row every
  column shifts half a pitch, so the last column runs past `u1` and is never
  cut; the -X wall has 6 rows, so the top outer peg stood on solid wall. The
  two top pegs move inboard half a pitch, to u 23.075 / 104.075.
- `part="platefit"` and `part="ssdrailfit"` pose both parts in the case for
  the viewer and for interference checks.

Checked: rails vs tub, pegs vs wall, and both parts vs the board all render
**empty**. `UPX_v10_ssdrail.stl` is new in both STL sets; `base` and `plate`
regenerated. Note `base_nossd` is now identical to `base`, since the tub no
longer carries rails for `lid_ssd_en` to remove.

**Print state:** the v10 case itself — tub, I/O panel, board fit — is
**hardware-verified** (user, 2026-12-20). The three parts added in v10b
above (the clip-in rails, the stand plate, the peg fix) are new and are
render-verified only.

### Peg depth is the wall, nothing more (2026-12-20)

`pl_peg` was **8.0** against a `wall` of 3.2, so every peg stood 4.8 proud
*inside* the cavity. The board's nearest face is at **X 4.1**, so 3.9 mm of
each peg sat in the board's envelope. The interference test passed only
because the four field-corner cells happen to miss the PCB outline — any
component, cable or the drive in that space would have fouled.

`pl_peg = wall` now, tied to the variable so it cannot drift again: the peg
fills the depth of the honeycomb and stops flush with the inner face. Posts
are 3.2 tall. Re-checked: **no peg material past X 3.2 at all.** This is what
v9 documented in the first place.

## Lid revision (2026-12-19)

- The inner rim/lip frame is **gone** from the lid. The lid is a plain slab plus
  its two standoffs.
- The two **near standoff bosses now ride on the lid**, not the tub. The far
  pair (`my=1`) still hangs from the top wall.
- The **snap-lock sits on the standoff**: a catch at the free end of each lid
  boss drops into a pocket in the side wall, so the standoff itself is the
  spring. Catch is rooted 0.5 mm inside the boss so it fuses to it.
- Both parts render `Simple: yes, Volumes: 2`.

## v10a — everything at the top end rides on the lid (2026-12-19)

- The lid's inner rim is gone.
- **All four standoffs at the top (lid) end are on the lid**: the two
  retainers that come down onto the board, and the two corner ledges the
  board rests on. The far (bottom) end keeps its own pair of each, on the
  case.
- Standoff, ledge and snap are all tied to `ledge_in` — 7 mm square, so they
  match the case's existing ledges and stay clear of the power button and the
  MOSFET that forced `ledge_in` 9 -> 7.
- The **snap is standoff-sized and capped at the standoff**: 7 mm along the
  length, 7 mm tall, centred, `snap_tab` 1.0 mm engagement, wall pocket
  `pocket_d` deep with `tol` clearance. The standoff is the spring.
- **Feet unchanged** — four identical blind sockets, one `leg` part. The two
  lid-end sockets no longer have a case standoff above them, so each lid
  corner ledge is **bored `sock_d` 6 mm, 7 mm deep** to take the peg that
  comes up through the 4 mm floor.

Both parts render `Simple: yes, Volumes: 2`. Both filament STL sets rebuilt.

---

## v10b — 2026-12-20 — the +Y port wall is reshaped so the plugs seat

**The problem.** The aux jack and the USB-C sit behind the full `wall` =
3.20 of material, and `clear_y` = 0.20 of air behind that, so a plug's
overmold stopped **3.40 short of the connector face**: a USB-C plug got
about 3.1 of its ~6.5 shell in, and an audio plug stood off its detent.
Opening the cuts again would not have helped — what stops the plug is the
*face* of the wall, not the size of the hole — so the wall itself is
reshaped.

**The shape.** One **bay** milled into the OUTSIDE of the +Y wall, spanning
both ports: the hull of each port's own opening grown by `bay_m` = 4.2, so
it comes out as a single rounded trough (about 29 × 15.5) rather than two
pockets. It is `bay_d` = 2.0 deep, leaving `bay_wall` = **1.2** of material
at the port lands — three perimeters at 0.4.

The bay's sides **flare out at 45°**: the cutter is `bay_d` smaller at the
floor than at the face. So there is no overhang whichever way up the tub is
printed, no supports are needed for it, and the flare doubles as a lead-in
for the plug. The honeycomb is kept off the bay's footprint plus `bay_hcm`
= 2.0, so the flare lands in solid wall and never on a hex rib.

| | before | after |
|---|---|---|
| wall at the two ports | 3.20 | **1.20** |
| plug standoff (wall + `clear_y`) | 3.40 | **1.40** |
| USB-C shell engaged (~6.5 plug) | ~3.1 | **~5.1** |
| wall everywhere else | 3.20 | 3.20, unchanged |

**The port cuts themselves are unchanged** — same holes, same positions,
same `io_clr`. `bay_en=false` returns the wall to v10a.

The **+Y test coupon is now the full wall thickness** (`side_test_t`),
not `iotest_t` = 1.6. At 1.6 it was thinner than the real wall and would
pass a plug the real wall would not; the point of this coupon now is the
seat, not just the hole positions, so it carries the real 3.2 of material
with the real bay milled into it.

v10's fixed SSD rails and everything else in the model are untouched.

### Checked — CAD only, nothing printed

Material measured by intersecting `base_io()` with a 0.4 probe column:

- USB-C land above the slot: **1.2**; below the slot: **1.2**
- aux land above the hole: **1.2**
- plain wall on the coupon, away from the bay: **3.2**
- same 1.2 on `io_test_side()`, so the coupon matches the tub
- the SSD rails still read at Y 25.25–28.25 and 98.90–101.90, as before
- `base_io()` renders Simple / 2 volumes: still one manifold solid

The +Y port-bay coupon: **print the coupon first** and try both plugs in it
before committing to the tub. (Superseded for the case as a whole -- v10 is
verified on hardware as of 2026-12-20; this note stands for the port bay.)

### Files

Print from `stl-hyper-pla/` (nominal) or `stl-hyper-pc/` (scaled by
`pc_k` = 1.00765); don't mix sets.

- `UPX_v10_iotest_side.stl` — the +Y coupon. **Print this first.**
- `UPX_v10_base.stl` — the tub
- `UPX_v10_panel.stl`, `UPX_v10_plate.stl` — unchanged by this edit

The pre-change STLs are saved under `stl-v10a-thick-front/{pc,pla}/`.
