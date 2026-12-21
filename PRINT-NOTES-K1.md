# Creality K1 — Print Settings for the UP Xtreme Enclosure

Printer: Creality K1 · 0.4 mm nozzle · enclosed chamber · CoreXY.
Parts: `v6_base.stl`, `v6_lid.stl`. Tolerances baked into `enclosure.scad` (`tol=0.20`).

## Material (matters most for the snap lid)
- **Lid → PETG or ABS/ASA.** The snap fingers must flex without cracking. PLA is stiff/brittle and snap hooks snap off after a few cycles. The K1's enclosed chamber runs ABS/ASA well.
- **Base → any** (PLA fine), but matching the lid material avoids mixed finish. PETG for both is the easy choice.
- Dry PETG before printing (stringing). ABS/ASA: keep the door/top on, chamber warm.

## Slicer (Creality Print or OrcaSlicer)
| Setting | Value | Why |
|---|---|---|
| Layer height | 0.20 mm | good strength/speed balance; snap hook = 14 layers |
| Walls / perimeters | **4+** | wall is 3.2 mm = 8 lines; strong |
| Infill | **100%** | as requested; great for the legs & snaps |
| Top/bottom layers | 5 / 5 | |
| **Elephant's-foot compensation** | **0.15–0.25 mm** | K1 squishes layer 1; keeps leg pads & lid seating flat |
| Seam position | Rear (I/O wall) | hides the seam |
| Brim | 5 mm if ABS/ASA | corner adhesion / warp control |
| Speed | stock K1 profile OK | features are short & chunky, no ringing risk |

## Orientation & supports
- **Lid:** print **top-plate-down** (flat face on bed). Fingers & press-walls point up → print clean, **no supports**.
- **Base:** print **upside-down (open rim on the bed).** Legs then print upward as solid towers (strongest). Enable **supports** for:
  - the two **I/O windows** (top edge bridges a wide span) — easy to remove from the open faces
  - the small internal **ledges, SSD cradle rails, snap pockets** (minor; tree/organic supports, ~10–15% density)
- If you'd rather print **support-free**, I can add 45° self-supporting chamfers to the window tops and ledges — ask.

## Fit tolerances already in the model (`tol = 0.20 mm`)
- Board pocket: 0.9 mm gap per side
- Snap finger ↔ wall: 0.20 mm clearance; pocket widened by 2×tol
- Snap engagement (hook): 1.3 mm — relies on material flex
- Leg bolt holes: Ø5.0 (M5 clearance); will print ~Ø4.8 → tap/ream or bump to 5.2 if tight

## Before the full ~3 h print: PRINT A TEST COUPON
Snap tightness is the #1 unknown on any FDM printer. Print a single corner (one leg + one ledge + one snap pocket) plus the matching lid finger, test the click, then adjust `tol` / `snap_tab` up or down 0.1 mm. Cheap insurance.

## Dimensions
- Base/lid footprint ~130 × 128 mm, body height 47.6 mm, ½″ (12.7 mm) legs.
- Fits the K1's 220 × 220 × 250 mm bed with room to spare.
