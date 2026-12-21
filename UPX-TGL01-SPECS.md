# UP Xtreme i11 (UPX-TGL01) — Hardware Specs Reference

Compiled from CNX-Software coverage (Aug 2021 launch, Dec 2021 teardown, Mar 2022 review).
Board ID confirmed via `inxi`: **AAEON UPX-TGL01 v1.0**, BIOS UXTGBM13 (2021-07-27).

## Physical / mechanical
- **Board dimensions: 122 x 120 mm** (only published figure)
- Cooling: metal enclosure used as heatsink, CPU contacts case via thermal pad; PWM fan block on top (4-wire PWM cable, bottom-left of board). Fan control via UpFanCtl ("UPX-TGL01 Fan Control Linux"): <50°C slow / 50–60°C med / >60°C full.
- Enclosure assembly: bottom cover = 8 screws (inner 4 hold the SATA SSD); rear panel = 4 screws + 4 standoffs + DC-jack nut.
- ⚠️ NOT published anywhere: enclosure mm dimensions, mounting-hole pattern, I/O port mm positions. **Must measure on board.**

## SoC options (Tiger Lake, up to 28W / cTDP 15W)
- i7-1185G7GRE 4C/8T @4.4GHz, Iris Xe 96EU
- i5-1145G7GRE 4C/8T @4.1GHz, Iris Xe 80EU
- i3-1115G4GRE 2C/4T @3.9GHz, UHD 48EU
- Celeron 6305E 2C @2.0GHz, UHD 48EU (15W)
- Power: 12V DC lockable connector (review PSU 12V/6A=72W); 32W typ. AT/ATX (default AT)

## Memory / storage
- 2x SO-DIMM DDR4-3200, up to 64GB (review: 2x8GB Transcend)
- 1x SATA 3.0 (review: Transcend TS128GSSD452K2, held by bottom-cover screws)
- 1x M.2 2280 M-key (NVMe / combo 2x PCIe x1)

## I/O layout (from teardown)
**Rear panel:** 40-pin GPIO terminal block · GbE (Intel i219-LM) · 2.5GbE (Intel i225) · HDMI 2.0b (4Kp60) · DisplayPort · 3x USB 3.2 Gen2 Type-A · 1x USB 2.0 · lockable DC jack · power button
**Front panel:** 2x DB9 serial (RS232/422/485, Fintek F81801/F81532) · 3.5mm audio in/out · 1x USB4 Type-C (DP Alt) · 2x 5G antenna openings
**Antennas:** 2 front + 4 side 5G openings (up to 6), 2 WiFi/BT openings

## Expansion / wireless
- M.2 2280 M-key (NVMe / AI accel) · M.2 2230 E-key (WiFi6/BT, Intel AC9260) · M.2 3052 B-key (4G/5G + onboard SIM) · PCIe x4 (adapter board accessory) · 40-pin GPIO
- FPGA Intel Max V for GPIO · Infineon TPM SLB9670 · RTC · watchdog · 4x YRGB LEDs

## Environmental
- Operating 0–60°C, storage -40–80°C, humidity 0–90% non-condensing, CE/FCC Class A, RoHS

## Option-B extracted dimensions (scaled from the UPX-EDGE-TGL01 drawing @300dpi)
Scale verified uniform: 0.2764 mm/px both axes (152mm=550px, 123.8mm=448px).
- **Chassis envelope:** 152 (W) × 123.8 (D) × 66.46 (H) mm
- **Board:** 122 × 120 mm (assumed centered in chassis → 15 mm margin each side)
- **Rear I/O ports** (X from LEFT of 152 face → and board-relative = X−15):
  | port | chassis X | board X |
  |------|-----------|---------|
  | LAN stack (GbE + 2.5GbE, RJ45 stacked) | 30–43 | 15–28 |
  | HDMI(top)/DP(bottom) | 52–65 | 37–50 |
  | USB3.2 pair (stacked) | 72–86 | 57–71 |
  | USB3.2/USB2.0 pair (stacked) | 89–103 | 74–88 |
  | DC jack 12V (round) | 108–117 | 93–102 |
  | power button (round) | ~120 | ~105 |
  | GPIO terminal block (upper row) | ~18–95 wide | 3–80 |
- **Front panel:** COM3(top)/COM4(bottom) DB9 at left, ANT-5G hole center, USB4-C + 3.5mm audio at right
- **Bottom mounting holes:** 4 counterbored holes in a ~78 × 62 mm rectangle + corner cover screws (chassis pattern, NOT confirmed as board hole pattern — model uses edge-capture instead)

## Sources
- https://www.cnx-software.com/2021/08/12/up-xtreme-i11-tiger-lake-sbc-and-mini-pc-to-ship-with-ubuntu-20-04/
- https://www.cnx-software.com/2021/12/21/up-xtreme-i11-edge-compute-enabling-kit-review-part-1-unboxing-and-teardown/
- https://www.cnx-software.com/2022/03/06/up-xtreme-i11-mini-pc-review-with-ubuntu-20-04-edge-insights-for-vision/
