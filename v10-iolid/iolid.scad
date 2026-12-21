// =====================================================================
//  UP Xtreme i11 (UPX-TGL01) — LOW-PROFILE HONEYCOMB remix  v8
//  This is v7n's enclosure.scad with FOUR changes and nothing else. Same
//  structure: same tub + snap lid, same edge-capture ledges, same corner
//  bosses, same slip legs, same latch, same port tables.
//    1. the board is FLIPPED (180 deg about Y): heatsink and fan point
//       DOWN, connectors stand UP. Ports keep their walls, X mirrors.
//    2. honeycomb everywhere there used to be a vent: all four walls and
//       the floor. No slot vents, no duct, no fan grille.
//    3. solid lid -- the fan is underneath now.
//    4. no SSD.
//  Plus the height that falls out of the flip: 71.2 against v7n's 89.8.
//
//  KNOWN, NOT FIXED (you asked for the v7 structure, so this is left as
//  it is): with the connectors standing up, they have to enter their
//  windows as the board goes into the pocket. v7 got away with closed
//  windows because its connectors hung down into open air. Expect the
//  board to need easing in, and the DC jack hole is still the loose one
//  that lets it past.
//
//  ORIGINAL v7 HEADER:
//  UP Xtreme i11 (UPX-TGL01) — screwless snap enclosure  v0.7
//  Mounting: EDGE-CAPTURE (no board holes needed) — board drops into a
//  pocket, rests on 4 corner ledges; snap lid presses it down.
//  I/O faces: generous OPEN windows positioned from measured drawing
//  data (Option B). Dimensions scaled from UPX-EDGE-TGL01 @300dpi.
//  Heatsink UP. 2.5" SSD bay under board. Countersunk corner feet.
// =====================================================================

/* [Board] */
bx = 122.5;          // board width (X), main I/O edge — official drawing 122.50
by = 120.35;         // board depth (Y) — official drawing 120.35
pcb_t = 1.6;
// FLIPPED. hs_below is v7's rv_hs_top: 24.6 from the PCB plane to the far
// face of the heatsink, anchored on the as-printed case (67.6 ceiling -
// 8.0 measured air gap - 35.0 PCB top). io_above is v7's deepest rear
// connector, the RJ45 shell at 25.5; its through-board legs (27.07) now
// point down into the heatsink zone and no longer set the ceiling.
hs_below  = 24.12;   // MEASURED on the board 2026-12-17: PCB face to the far
                     //   face of the heatsink/fan at its tallest. Replaces the
                     //   inferred 24.6 (v7's rv_hs_top, itself 67.6 ceiling -
                     //   8.0 air gap - 35.0 PCB top, never put to calipers).
intake    = 5.0;     // heatsink underside -> floor: the fan's plenum. STILL A
                     //   GUESS -- the one number in this stack nobody has
                     //   checked against what the fan actually needs.
io_above  = 27.40;   // MEASURED 2026-12-17: PCB face to the top of the RJ45
                     //   shell, the tallest thing on the up-facing side (user
                     //   confirmed nothing beats it). Was 25.5 from the AAEON
                     //   drawing's shell depth.
                     //   NOTE the 1.9 disagreement with that drawing figure,
                     //   which is also what the port WINDOW is cut from
                     //   (pcb_bot-25.5 .. pcb_bot-1, verified on a printed
                     //   coupon). The ceiling takes the larger, measured
                     //   number; the window keeps the verified one. If the
                     //   shell really does top out 27.40 above its mounting
                     //   face then the wall above the RJ45 window fouls it by
                     //   1.9 -- print part="iotest" and it is a one-line fix.
hs_height = io_above;// kept so the v7 expressions below still read
io_hang   = hs_below;

/* [Fit — tuned for Creality K1, 0.4mm nozzle] */
tol     = 0.20;      // FDM clearance offset (K1 ~0.15-0.25); raise if parts bind
efoot   = 0.30;      // elephant's-foot relief: chamfer on bottom edges
clear   = 0.9;       // X gap board<->pocket per side (FROZEN: X fits on hardware)
clear_y = 0.2;       // v7n: Y gap per side, was shared with clear at 0.9 and the board
                     //   rocked fore-and-aft in the pocket. 0.2 = the same tolerance
                     //   every other fit in this file uses. Board Y is the drawing's
                     //   by=120.35, so the pocket is 120.75 and out_d 128.55 -> 127.15.
wall    = 3.2;       // = 8 perimeters at 0.4mm line (strong, even wall count)
floor_t = 4.0;
top_clear = 1.5;     // v7f had 8.5 to lift the lid's fingers clear of the
                     //   heatsink. The heatsink is underneath now, so that
                     //   headroom is pure height and goes back.
                     //   v7f's reasoning, kept for the record: 3.0 -> 8.5. The lid's snap fingers hang 12mm below the
                     //   lid and sit in the last 2mm of the right wall, which is
                     //   inside the heatsink footprint; at the old height their tips
                     //   reached 4mm BELOW the top of the heatsink. Shortening them
                     //   doesn't work: under an 8mm drop the wall pocket breaks
                     //   through the top of the wall. So the lid goes up instead.
                     //   Case height 67.6 -> 73.1 (+5.5); finger tip now clears the
                     //   heatsink top by 1.5.

/* [Edge-capture ledges / standoffs] */
ledge_in = 7;        // v7: 9->7, shrunk 2mm — was fouling power button + a MOSFET
                     //   NOTE: 6mm leg socket now leaves ~0.5mm wall on the two
                     //   interior faces (shell backs the two corner faces).
// board sits HIGH: ledge must clear the downward I/O connectors + leave SSD room
ledge_h  = intake + hs_below;   // = 29.6: the board rides above the fan,
                                //   with intake of plenum under the heatsink
floor_gap = 2;       // connector-bottom to floor gap
io_post_clear = 24;  // REAR standoffs pulled this far off the I/O wall so they
                     // never sit behind a port or hit the hanging connectors

/* [I/O windows — connectors hang BELOW the PCB, so windows are LOW] */
rear_x0 = 12;  rear_x1 = 108;   // X span (LAN..DC jack), board-relative
front_x0 = 10; front_x1 = 112;  // COM/USB-C/antenna cluster
io_bars = false;                // let the slicer add supports on the open I/O faces

/* [2.5" SSD bay — flat on floor, UNDER the board, behind the I/O connectors] */
// v7f: ssd_l 113 -> 112.4. The drive wiggled: the opening was 101 against a
// nominal 100mm drive, so 1.0 of slop. Now 100.4 - 0.4 total, still a drop-in
// fit but no rattle. Width untouched; only the length was reported loose.
// ssd_l/ssd_w are the CRADLE outer size; the drive sits in the opening between
// the corner tabs = (ssd_l-12) x (ssd_w-12). v7: ssd_l 100.5->113 so a 100mm
// 2.5" drive actually fits (was only 88.5mm of space); ssd_x 10->8 so the four
// corner tabs land on solid floor instead of hanging over the floor vents.
ssd_en=false; ssd_l=112.4; ssd_w=70.25; ssd_t=7.5; ssd_x=3; ssd_y=34;  // v8: ssd_en off
/* [SSD lock — drop-in snap fingers at the drive's +X edge] */
ssd_lock_en = false;
ssd_h    = 9.5;    // ACTUAL drive thickness, NOT ssd_t (which is only the cradle's
                   //   bracket height). 9.5 = the Toshiba MQ01ABD075 in the photo.
                   //   A 7.0 drive will NOT latch: see the strain note below.
lk_t     = 1.2;    // blade thickness in X. 3 perimeters at 0.4.
lk_over  = 0.8;    // NET overlap onto the drive's top face. The hook protrudes
                   //   lk_clr+lk_over from the blade, so the deflection needed to
                   //   cam past on insertion is lk_over alone = 0.8.
lk_w     = 8;      // blade width in Y
lk_clr   = 0.3;    // gap from the drive's side face to the blade's inner face
lk_ramp  = 2.5;    // hook lead-in rise above the locking face
// Strain budget: the load lands AT THE HOOK, so the lever arm is root-to-hook,
//   = ssd_h = 9.5, not the blade's full height. eps = 3*t*d/(2*L^2) = 1.60% at
//   t=1.2, d=0.8 -- under PLA's ~2% yield. Thicker or deeper fails: 1.6/1.5 is
//   3.99%. At ssd_h=7.0 every printable combination fails, so a 7mm drive needs
//   a different mechanism, not a tweak to these numbers.

// v7f: ssd_w 70.4 -> 70.25, so the side-to-side slop matches the end-to-end:
//   0.55 -> 0.40 against a 69.85 drive.
// v7g: ssd_x 8 -> 3, i.e. the whole cradle moved 5mm in -X ("left"), to open up
//   the strip at the drive's +X end for the SATA connector and a lock. 3 is the
//   limit: at ssd_x=2 the right-hand corner tabs start to overhang the floor
//   vents (solid floor ends at X 112.5), which is the exact thing the note at the
//   top of this block warns about. Mid-edge gap from the drive's right face to
//   the inner wall goes 9.9 -> 14.9; the 6mm corner tabs only sit at the two Y
//   extremes, so the middle of that edge -- where the SATA connector is -- sees
//   the full 14.9.
// ssd_x/ssd_y are NOT centred and must not be: centring moved the cradle 8mm
//   toward the I/O wall, where it collides with the Ethernet ports. 8/34 is a
//   clearance position, not an oversight. Leave it.

/* [Legs / feet — raise body ~1 inch] */
/* [Slip-on legs] base prints FLAT (sockets only); legs are separate push-in parts */
foot_en=true;
leg_h   = 6.0;       // v8: 12.7 -> 6.0. Still the v7 slip-leg, just short:
                     //   the underside is a honeycomb now and only needs
                     //   enough standoff to breathe.
leg_sz  = 13;        // slip-leg body dia — must be <= 2*(wall+ledge_in/2)=13.4 so the
                     //   foot stays INSIDE the case footprint (16 bulged 1.3mm proud
                     //   once ledge_in went 9->7 and pulled the sockets inboard)
sock_d  = 6.0;       // socket hole dia in the base corner posts
sock_depth = 11;     // socket depth up into the post
peg_d   = sock_d-0.35;   // leg peg dia (slip/press fit)
peg_h   = sock_depth-1;  // leg peg length
pad_recess_d=9; pad_recess_h=1.5;    // stick-on rubber foot recess underside (kept
                                     //   2mm inside leg_sz so the leg wall stays solid)

/* [2.5" SSD, SIDE-mounted off the LID]
   SFF-8201 side pattern: two M3 holes per side face, 3.00 above the
   drive's BOTTOM face, 14.00 and 90.60 back from the connector face.
   Two rails hang off the lid underside, the drive goes between them and
   four M3 screws go in horizontally from outside each rail.
   The drive hangs bottom-face-UP, so the holes sit 3.00 below that face.
   Orientation, as asked: stand facing the power button and the SATA end
   points at the left-hand wall. The button sits at model X 16.94 (board
   109.66, mirrored by the flip), so facing it means looking along +Y,
   and left is -X -- the SATA end faces LOW X. */
lid_ssd_en = true;
ssd_L   = 100.45;   // SFF-8201 drive length
ssd_W   = 69.85;    // drive width
ssd_H   = 15.0;     // the drive you are fitting -- PREVIEW AND CLEARANCE ONLY.
                    //   It no longer sets the rail depth; see rail_h.
                    //   One lid takes 7.0, 9.5 and 15.0. SFF-8201 dimensions
                    //   the side holes from the drive's BOTTOM face, and that
                    //   is the face held against the lid, so the hole height
                    //   is identical for all three -- the extra thickness is
                    //   added on the far side, away from the lid. Cutting the
                    //   rails for 15.0 therefore costs nothing but rail depth:
                    //   a 7.0 or 9.5 drive uses the same four screws and the
                    //   rails run past it.
ssd_hx  = 76.60;    // hole spacing along the length (14.00 .. 90.60)
ssd_h1  = 14.00;    // first hole, back from the SATA face
ssd_hz  = 3.00;     // hole centre above the drive's bottom face
ssd_bx  = 18;       // SATA face to the inner wall at low X: cable room
ssd_gap = 1.0;      // drive's upper face to the lid underside
ssd_clr = 0.4;      // per side, drive to rail inner face
rail_t  = 3.0;      // rail thickness
rail_lip= 3.2;      // rail material carried below the screw hole: 1.7 of hole
                    //   radius plus 1.5 of edge
// The rail stops just below the screw and nothing more. The hole height is
// the same for a 7.0, a 9.5 and a 15.0 drive -- only the body depth differs,
// and the body hangs below the rail where there is nothing to hit. Running
// the rail the full depth of the deepest drive bought no grip and 8mm of
// unnecessary wall, so it does not.
rail_h  = ssd_gap + ssd_hz + rail_lip;   // = 7.2
rail_d  = 3.4;      // M3 clearance hole through the rail (screw bites the
                    //   drive's own thread, so this one is NOT a pilot)

/* [Snap lid — INTERNAL snaps on left/right walls, nothing shows outside] */
lid_top_t=3.0;
lid_lip=4;         // shallow register lip around lid underside (locates lid)
boss_flare=12;     // UNUSED since v7f - the corner bosses are straight, not flared.
                   //   Kept so the old value is on record if the taper comes back.
snap_n=2;          // snaps per left/right wall
snap_w=36;         // snap width (along Y). v7f: 20 -> 36. The blade is anchored
                   //   at BOTH ends and the free span between them is the spring,
                   //   so width buys spring length directly.
// v7f: the snap was wrong in two ways at once.
//   1) Only 0.8 of the 2.8 bump landed in the pocket; the other 2.0 sat below it,
//      buried 1.1 deep in solid wall. The lid could not seat - the catch bottomed
//      out on the wall instead of dropping into the recess. The bump's height is
//      now DERIVED from snap_z (see bump_z below) so it centres in the pocket and
//      cannot drift again when anything else moves.
//   2) The finger tip hung to 1.5 above the heatsink. Trimmed to 3.0 clear.
//   Thinner finger + shallower tab keep the bending strain down now that the
//   spring is shorter: 2.0mm/1.3mm/12mm was 2.71% strain, over PLA's yield.
snap_tab=1.0;      // hook engagement depth
fing_t=1.2;        // blade thickness (3 perimeters)
fing_root=5;       // welded into the lid at EACH end; the span between bends
fing_free_gap=1.5; // clearance under the lid for the free part of the blade
fing_catch_w=12;   // catch width, at the FREE END of the blade
fing_gusset=2;     // 45 deg wedge easing the blade up to the lid at each root:
                   //   softens the stress riser, and gives the bridge a ramped
                   //   start instead of a square step.
// fing_drop is DERIVED below, from bump_z: the finger ends exactly at the bottom
//   of the catch. Any tail below it would hang into the heatsink.
fing_gap=tol;      // clearance between finger and wall inner face (K1 tol)
pocket_d=1.5;      // pocket depth cut into the wall (> snap_tab for clearance)
pocket_h=4+tol;    // pocket height cut into the wall
bump_h=pocket_h-0.2;  // v7f: the bump FILLS the pocket (0.1 play top and bottom)
                   //   so the catch is a hard stop, not a loose hook. Centred in
                   //   the pocket it left 1.4 of vertical slop and the lid could
                   //   lift; now it locks at the seated height and stays there.

/* [Honeycomb — replaces every vent in v7] */
hc_af    = 7.0;      // hex across-flats. 9.0 does not fit: whole-hex
                     //   clipping needs 10.4 of band per row and the
                     //   tallest band here is the Y wall's 28.0.
hc_rib   = 2.0;      // rib between hexes: 5 perimeters at 0.4
hc_m     = 3.0;      // solid frame kept around each panel
hc_m_bot = 1.6;      // v8: the frame at the BOTTOM of the wall only, cut from
                     //   3.0 to 1.6 (4 perimeters) to buy one more row of hexes
                     //   down at the heatsink. 3.0 left 55.0-of-band minus a
                     //   whisker: one pitch short of a 7th row, and the row it
                     //   bought is the one in the fan's plenum.
hc_floor = true;
hc_walls = true;

/* [Vent over heatsink] */
lid_slots=0;                         // 0 = solid lid; N = N vent slots over the heatsink
vent_m=12;                           // vent margin in from the pocket edge
vent_frac=0.55;                      // open fraction of each slot pitch

/* [Heatsink exhaust vent — +Y wall ("rear", the USB-C side, in the user's naming;
     the older comments in this file call that wall "front". User's naming wins here.)
   All figures below are the user's bench measurements of the 2nd print, converted
   from cm: 0.8 -> 8, 2.75 -> 27.5, 2.25 -> 22.5. Checked three ways before using
   them: 22.5 matches hs_height's "measured ~24" note, and 22.5 + 8 above pcb_bot
   lands at 65.5 against the model's own inner ceiling of 65.6. At face value
   (0.8/2.25 mm) the vent would be a 2 mm sliver, so the cm reading is the only one
   the part supports. */
rv_en      = false;  // v8: honeycomb instead   // cut the exhaust vent in the +Y wall
rv_x0      = 27.5;   // inner LEFT wall to the heatsink's left face (low board X)
rv_hs_top  = 24.6;   // pcb_bot to the top of the heatsink. NOT the 22.5 measured
                     //   directly: that disagrees by 2.1 with the 8mm top gap
                     //   measured on the as-printed case, whose ceiling is a hard
                     //   model datum at 67.6, so 67.6-8-35 = 24.6 is the better
                     //   anchor. It also matches hs_height's own "measured ~24".
                     //   Fixed in absolute Z - raising the lid must not move it.
rv_ribs    = 7;      // vertical ribs left in the opening (0 = one bare hole)
rv_rib_w   = 3.0;    // rib width

/* [Front (-Y, I/O side) intake vent + slip-in duct]
   Same opening as the rear, mirrored onto the I/O wall. It sits in the fin band
   (Z 36.6..59.6), entirely above the I/O windows, whose tops are at the PCB top. */
fv_en      = false;  // v8: honeycomb instead   // cut the matching vent in the -Y wall
// v7j: per-wall lists of slot indices to OMIT, indexed 0..7 from LOW X (the end
//   nearest the audio/USB-C side when looking down at the model).
//   Slot X spans, both walls:
//     0  30.70.. 40.17    4  80.60.. 90.07
//     1  43.17.. 52.65    5  93.08..102.55
//     2  55.65.. 65.12    6 105.55..115.02
//     3  68.12.. 77.60    7 118.03..127.50
//   Slot 7 on BOTH walls is ~74% blocked by a lid corner boss: the bosses occupy
//   X 120.5..127.5 over Z 37.6..74.1, which is the vent's entire height. Sealing
//   it costs no airflow. (The base's own corner posts top out at Z 36, below the
//   vent, and are NOT the obstruction -- checked and ruled out.)
// v7i sealed front 6 and 7; v7j put 6 back on instruction.
fv_omit    = [7];    // FRONT (-Y, I/O) wall
rv_omit    = [7];    // REAR  (+Y, USB-C) wall. Same slot as the front's: blocked by
                     //   the rear-right lid corner boss, so sealing it costs no flow.
fd_gap     = 17;     // inner face of the front wall -> heatsink front face (measured 1.7cm)
fd_wall    = 1.6;    // duct wall thickness (4 perimeters at 0.4)
fd_clr     = 0.4;    // shrink per side so the duct drops into the opening footprint
duct_on_lid = false; // v8: no duct, the lid is solid  // v7h: the duct is printed as PART OF THE LID, not slotted in
                     //   separately. front_duct() / part="duct" is kept only as the
                     //   standalone reference that was test-fitted and validated.

/* [Fan grille in the lid]
   A ring grille directly over the heatsink fan. fan_x/fan_y are ESTIMATES scaled
   off the top-down photo against the heatsink's known 96.8 width (fan centre sits
   at 0.47 across it), so treat them as +/-5 until measured off the board. */
fan_vent   = false;  // v8: solid lid, fan faces the floor
fan_d      = 55;     // grille outer diameter (user: 5.5cm)
fan_x      = 75.0;   // v7l: 78.0 -> 75.0. Measured on the printed part: 2.5cm from
                     //   the inner face of the side wall nearest the power button
                     //   (X 127.5) to the near fan edge -> 127.5-25-27.5 = 75.0.
                     //   face (127.5) to the fan's outer edge: 127.5-22-27.5.
fan_y      = wall+clear_y+71.6;   // v7l: 66.85 -> 75.7, an 8.85 correction. Measured on the
                     //   printed part: 4.5cm from the inner face of the PORT wall
                     //   (Y 3.2, the LAN/HDMI/USB face) to the near fan edge
                     //   -> 3.2+45+27.5 = 75.7.
                     //   The old value came from a photo whose orientation I had to
                     //   ASSUME was rotated 180 deg; that assumption was wrong, and
                     //   its two edge measurements appear to have been swapped
                     //   (2.2 belonged to the USB-C wall, not the side wall). Do not
                     //   re-derive fan position from that photo.
                     //   (USB-C) inner face (125.35): 125.35-31-27.5.
                     //   NB the user's top-down photo is rotated 180 from the model
                     //   (M.2 appears on the right), so their "left wall" is +X.
                     //   Cross-checked against that photo, scaled on the heatsink's
                     //   known 96.8 width: it puts the centre at X 80.0, Y 68.8,
                     //   both within ~2 of these.
fan_hub    = 6;      // solid disc left at the centre, over the fan hub
fan_rings  = 3;      // open rings; their width is auto-sized to fill fan_d exactly
fan_web    = 2.0;    // solid web between rings
fan_spokes = 4;      // radial bars tying the rings together
fan_spoke_w= 2.4;    // spoke width

/* [Render] */
part="both";   // base | lid | both | section
$fn=36; eps=0.01;

// ---- derived ----
cav_w=bx+2*clear; cav_d=by+2*clear_y;
in_h = ledge_h+pcb_t+hs_height+top_clear;
out_w=cav_w+2*wall; out_d=cav_d+2*wall; out_h=floor_t+in_h;
bX=wall+clear; bY=wall+clear_y;        // board front-left inside
ztop=floor_t+ledge_h+pcb_t;            // PCB top Z

// =====================================================================
module base(){
  difference(){
    union(){
      // shell, open top
      difference(){
        cube([out_w,out_d,out_h]);
        translate([wall,wall,floor_t]) cube([cav_w,cav_d,in_h+eps]);
      }
      for(mx=[0,1],my=[0,1])
        translate([mx?out_w-wall-ledge_in:wall, my?out_d-wall-ledge_in:wall, floor_t])
          corner_support();
      if(ssd_en) translate([wall+ssd_x,wall+ssd_y,floor_t]) ssd_cradle();
      ssd_lock();
    }
    io_windows();
    floor_hc();      // v8: honeycomb floor, was floor_vents()
    walls_hc();      // v8: honeycomb walls, was rear_vent()/front_vent()
    floor_vents();
    rear_vent();
    front_vent();
    snap_pockets();     // internal pockets in left/right walls (cut)
    if(foot_en) leg_sockets();   // slip-leg sockets in the corner posts
  }
}
// corner post centres (where the board ledge posts and leg sockets live)
leg_cx = [wall+ledge_in/2, out_w-wall-ledge_in/2];
leg_cy = [wall+ledge_in/2, out_d-wall-ledge_in/2];
module leg_sockets(){
  for(cx=leg_cx, cy=leg_cy)
    translate([cx,cy,-eps]) cylinder(h=sock_depth, d=sock_d, $fn=36);
}

module corner_support(){
  // simple ledge post — board rests on top; pocket walls locate it in XY
  cube([ledge_in,ledge_in,ledge_h]);
}

module ssd_cradle(){
  // 4 corner brackets + two full-length side rails. The drive sits in the
  // opening between the corner tabs: (ssd_l-2*tab) x (ssd_w-2*tab).
  tab=6; h=ssd_t; tw=2.5;
  for(cx=[0,ssd_l-tab],cy=[0,ssd_w-tab]) translate([cx,cy,0]) cube([tab,tab,h]);
  translate([0,-tw,0]) cube([ssd_l,tw,h]);
  translate([0,ssd_w,0]) cube([ssd_l,tw,h]);
}

// Drop-in snap fingers at the drive's +X (right) edge. The drive still goes in
// straight down: its top-right corner cams each hook outward on the way past,
// then the hook springs back over the top face. Two of them, placed just inboard
// of the corner tabs so the middle of the edge stays clear for the SATA plug.
module ssd_lock(){
  if(ssd_lock_en){
    dx  = wall + ssd_x + ssd_l - 6;       // drive's +X face (inboard of the tab)
    x0  = dx + lk_clr;                    // blade inner face
    zl  = floor_t + ssd_h;                // locking face = drive's top face
    // Y: inboard of each corner tab, leaving the span between them open
    tabA = wall + ssd_y + 6;              // inner edge of the -Y corner tab
    tabB = wall + ssd_y + ssd_w - 6;      // inner edge of the +Y corner tab
    for(y0 = [tabA, tabB - lk_w]){
      translate([x0, y0, floor_t]){
        // blade: floor up to the top of the hook ramp
        cube([lk_t, lk_w, (zl - floor_t) + lk_ramp]);
        // hook: flat locking face at zl, 45-ish lead-in ramp above it
        translate([0, 0, zl - floor_t])
          hull(){
            translate([-(lk_clr+lk_over), 0, 0]) cube([lk_clr+lk_over+eps, lk_w, eps]);
            translate([-eps,     0, lk_ramp]) cube([2*eps,      lk_w, eps]);
          }
      }
    }
  }
}

// standalone slip-on leg (print 4; peg points UP on the bed)
module slip_leg(){
  difference(){
    union(){
      cylinder(h=leg_h, d=leg_sz, $fn=48);                       // leg body
      translate([0,0,leg_h-eps]) cylinder(h=peg_h, d=peg_d, $fn=36); // push-in peg
    }
    translate([0,0,-eps]) cylinder(h=pad_recess_h, d=pad_recess_d, $fn=48); // rubber-foot recess
  }
}
module legs_assembled(){   // for preview: 4 legs pushed into the base sockets
  for(cx=leg_cx, cy=leg_cy) translate([cx,cy,-leg_h]) slip_leg();
}

// =====================================================================
// Exhaust vent through the +Y wall, facing the heatsink. The fan throws air
// radially off the fins into this wall, so the opening spans the fin band:
// bottom = PCB top, top = top of the heatsink (rv_hs_top above pcb_bot, which is
// also 8 below the inner ceiling). Width runs from rv_x0 to the inner right wall,
// exactly as measured. Ribs are mine, not the user's spec: a bare 96.8 x 20.9 hole
// leaves the wall's whole upper half carried by nothing. Set rv_ribs=0 for the
// literal single opening.
// y = outer face of the wall being cut
module vent_slots(y, omit=[]){
  n  = rv_ribs + 1;                          // slots
  sw = (vent_w - rv_ribs*rv_rib_w)/n;        // slot width
  for(i=[0:n-1])
    if(len(search(i, omit)) == 0)
      translate([vent_x0 + i*(sw+rv_rib_w), y-eps, vent_z0])
        cube([sw, wall+2*eps, vent_z1-vent_z0]);
}
module rear_vent(){  if(rv_en) vent_slots(out_d-wall, rv_omit); }  // +Y, USB-C side
module front_vent(){ if(fv_en) vent_slots(0, fv_omit); }     // -Y, I/O side

// Slip-in C-duct: bridges the gap between the heatsink's front face and the front
// wall opening so the fan's exhaust leaves the case instead of recirculating.
// Its BORE matches the vent opening exactly - the first version was sized to the
// opening on the outside, so its own top wall sat across the top 1.6 of every slot
// and blocked them. Walls now sit outside the opening and butt against the inside
// of the wall around it.
// Only two walls: a left wall and a top. The case's right wall closes the right end
// (the opening runs flush to it, so there is no room for a wall there) and the PCB
// top closes the bottom. Prints open-side-up, no supports, no bridging.
// v7h: the duct carried on the lid. Same section as front_duct(), but carried up
// to the lid's underside by two riser walls, and expressed in LID-LOCAL Z, where
// z=0 is the plate's underside: local_z = case_z - out_h.
//
// Print orientation (lid face-down on the bed) is why the risers are walls and not
// posts: plate -> riser walls rise vertically -> the duct's top wall BRIDGES the
// 13.8 between them -> the duct's left wall rises vertically off that. Nothing is
// printed into air, so the whole thing needs no support.
//
// The lid's front-right corner boss passes through the duct's right end
// (X 120.5..127.1, Y 3.2..10.2). As separate parts that was a hard collision; as
// one part they simply fuse. The boss still reaches the PCB corner, and it blocks
// a 6.6-wide column of the bore at the far right end -- which it would have done
// whatever way the duct was mounted.
module lid_duct(){
  if(duct_on_lid){
    x0  = vent_x0 - fd_wall;          // 29.1  left wall sits OUTSIDE the opening
    w   = vent_w + fd_wall - fd_clr;  // 98.0
    zb  = vent_z0 - out_h;            // -29.5 bore bottom (PCB top + vent_rise)
    zt  = vent_z1 - out_h;            // -13.5 bore top     (= heatsink top)
    ztw = zt + fd_wall;               // -11.9 top of the duct's top wall
    translate([x0, wall, zb])
      difference(){
        cube([w, fd_gap, ztw-zb]);
        translate([fd_wall, -eps, -eps])
          cube([w, fd_gap+2*eps, (ztw-zb)-fd_wall+eps]);   // bore: open right/bottom/ends
      }
    for(yy=[wall, wall+fd_gap-fd_wall])                    // the two riser walls
      translate([x0, yy, ztw]) cube([w, fd_wall, -ztw]);
  }
}

module front_duct(){
  w = vent_w + fd_wall - fd_clr;          // left wall + full bore, short of the right wall
  h = (vent_z1 - vent_z0) + fd_wall;      // full bore + top wall
  difference(){
    cube([w, fd_gap, h]);
    translate([fd_wall, -eps, -eps])      // bore: open at the right, bottom and both ends
      cube([w, fd_gap+2*eps, h-fd_wall+eps]);
  }
}

// v7g: band narrowed 94.3 -> 88.3 (right edge X 112.5 -> 106.5). The SSD lock
//   fingers root on the floor at X 112.9; at the old width they would have stood
//   0.4 from the edge of a vent slot. 6mm of solid floor under each root instead.
// v8: floor_vents() is gone, replaced by the honeycomb field below. The
// fan points at the floor now, so the floor IS the vent.
//
// Hexes are vertex-up in the plane they perforate, so in a wall each hex
// roofs itself at 60 deg and nothing bridges. Whole hexes only: a cell
// whose circumcircle crosses the panel edge is dropped, because a partial
// hex leaves slivers the slicer cannot print and looks like damage.
hc_px = hc_af + hc_rib;                 // pitch along the flats
hc_py = hc_px * sin(60);                // row pitch
hc_r  = hc_af/cos(30)/2;                // circumradius
module hex2d(){ rotate([0,0,30]) circle(d=hc_af/cos(30), $fn=6); }

// u across the panel, v up it; columns and rows both centred in the panel
module hex_field(u0,u1,v0,v1){
  uw = u1-u0;  nu = floor((uw - 2*hc_r)/hc_px);
  vh = v1-v0;  nv = floor((vh - 2*hc_r)/hc_py);
  u00 = u0 + (uw - nu*hc_px)/2;
  v00 = v0 + (vh - nv*hc_py)/2;
  for(j=[0:nv]) for(i=[0:nu]){
    cu = u00 + (i + (j%2 ? 0.5 : 0))*hc_px;
    cv = v00 + j*hc_py;
    if(cu-hc_r >= u0 && cu+hc_r <= u1 && cv-hc_r >= v0 && cv+hc_r <= v1)
      translate([cu,cv]) hex2d();
  }
}
module hc_panel(u0,u1,v0,v1){ linear_extrude(wall+2*eps) hex_field(u0,u1,v0,v1); }

// Wall bands.
//   The two Y walls stop at the PCB plane: above it they are solid port
//   wall, and that is where every window and the DC jack / power button
//   live. The two X walls carry no ports, so they run higher -- up to the
//   snap-pocket band, which has to stay solid wall for the latch.
hc_z0  = floor_t + hc_m_bot;
hc_z1y = out_h - hc_m;    // Y walls run the FULL height. They used to stop at
                          //   the PCB plane, which left the whole upper half of
                          //   the USB-C wall blank -- the rear wall hides that
                          //   band behind its port windows, the +Y wall does not.
                          //   The field is masked off the ports by io_mask().
hc_z1x = out_h - 6 - 4;   // = snap_z - 4, written out: snap_z is assigned
                          //   600 lines further down and OpenSCAD resolves
                          //   top-level assignments in FILE ORDER, so a
                          //   forward reference here would be silently undef.
// The corner posts stand right behind the ends of every wall, so the hexes
// there looked through the wall straight onto a post. Keep the field off
// them: one keep-out per post end, the post's own ledge_in footprint plus
// hc_post_m, taken out of the panel before the hexes are placed.
hc_post_m = 1.5;
function hc_u0(span) = wall + ledge_in + hc_post_m;   // first open u on a wall
function hc_u1(span) = span - wall - ledge_in - hc_post_m;
echo(str("hex rows: Y walls ", floor(((hc_z1y-hc_z0) - 2*hc_r)/hc_py)+1,
         ", X walls ", floor(((hc_z1x-hc_z0) - 2*hc_r)/hc_py)+1,
         "   band bottom Z=", hc_z0));
module walls_hc(){
  if(hc_walls){
    difference(){
      // the -Y wall is the LID now and carries its own field (panel_hc)
      translate([0, out_d+eps, 0]) rotate([90,0,0])
        hc_panel(hc_u0(out_w), hc_u1(out_w), hc_z0, hc_z1y);
      io_mask();
    }
    translate([-eps,           0, 0]) rotate([90,0,90])
      hc_panel(hc_u0(out_d), hc_u1(out_d), hc_z0, hc_z1x);
    translate([out_w-wall-eps, 0, 0]) rotate([90,0,90])
      hc_panel(hc_u0(out_d), hc_u1(out_d), hc_z0, hc_z1x);
  }
}
// Floor field, clipped to the pocket less hc_m, with solid pads kept
// under the four leg sockets so the legs still root in material.
module floor_hc(){
  if(hc_floor)
    difference(){
      translate([0,0,-eps]) linear_extrude(floor_t+2*eps)
        hex_field(wall+hc_m, out_w-wall-hc_m, wall+hc_m, out_d-wall-hc_m);
      for(cx=leg_cx, cy=leg_cy)
        translate([cx,cy,-1]) cylinder(h=floor_t+2, d=leg_sz+5, $fn=48);
    }
}
module floor_vents(){ }   // v7's slot vents: nothing left to cut

// I/O window spans the connector zone: floor-ish up to just under the PCB
io_z0 = floor_t + floor_gap;        // window bottom (above floor)
io_z1 = floor_t + ledge_h + pcb_t;  // window top (PCB top)
pcb_bot = floor_t + ledge_h;        // underside of PCB (connectors hang from here)

// v7k: vent bottom lifted 7.0 (0.7cm) off the PCB top plane, on instruction.
//   Was flush with the PCB top (37.6); now 44.6. Applies to BOTH walls, and the
//   duct's bore bottom follows it because lid_duct()/front_duct() derive from
//   vent_z0 -- so this also changes the already-printed lid.
//   Open height per slot: 23.0 -> 16.0.
vent_rise = 7.0;
vent_z0 = ztop + vent_rise;        // opening bottom, lifted off the PCB top
vent_z1 = pcb_bot + rv_hs_top;     // opening top    = top of the heatsink
vent_x0 = wall + rv_x0;
vent_x1 = out_w - wall;            // flush to the inner right wall
vent_w  = vent_x1 - vent_x0;

io_clr = 0.25;                      // v10: was 0.60. The I/O face is the lid
                                    //   now, so it comes down ALONG the
                                    //   connector axis -- a window only has to
                                    //   clear its own port in section, none of
                                    //   the sideways slack the old threaded
                                    //   assembly needed.

// THE FLIP. Every port number below is v7's, verbatim, in v7's own frame:
// X board-relative with the board upright, Z as a depth below pcb_bot.
// The board is now turned over about Y, so mirror X about the board's
// centreline and reflect Z about the PCB plane -- at the point of use, so
// the tables stay readable against CHANGELOG.md.
function flip_x(x) = bx - x;
function flip_z(z) = ztop + (pcb_bot - z);

// REAR face individual ports: [x0,x1,z0,z1]  (board-rel X, absolute Z)
// X from Option-B chassis scan; Z = hang below PCB (connectors ~0..27 deep)
// REAR (-Y) main I/O face
io_ports_rear = [                     // EXACT from STEP model (my_X = STEP_Y+6.97)
  // v7c: LAN + HDMI/DP to EXACT drawing geometry (AAEON UPX-TGL01_BOARD-3V,
  //   rear elevation, vector-scaled). Both were 27 deep and too wide, which
  //   opened a gap under each port and left only a 1.4mm divider between them.
  //   Divider is now 34.1-30.9 = 3.2 gross -> 2.6mm of wall after io_clr.
  [13.5, 30.9, pcb_bot-25.5, pcb_bot-1 ], // RJ45/LAN stack: shell 13.54..30.84,
                                          //   25.48 deep (legs go to 27.07, internal)
  [34.1, 54.9, pcb_bot-25.3, pcb_bot-1 ], // HDMI/DP shield plate: 34.10..54.92,
                                          //   25.23 deep; DP body 36.44..52.49
  [57, 72, pcb_bot-17, pcb_bot-1 ],   // USB (dual-stack ~16mm)
  [74, 89, pcb_bot-17, pcb_bot-1 ],   // USB incl blue USB3 (dual-stack ~16mm)
];
io_round_rear = [
  // v7f: nudged 1.0 (0.1cm) toward the USB ports, 98 -> 97. That also lands it
  //   0.71 from the 97.71 the AAEON drawing gives for the jack centre, where 98
  //   was 0.29 the other side of it. Diameter untouched: the slop in this hole is
  //   what lets the board slip past the wall on assembly.
  [ 97, pcb_bot-6, 11],               // DC barrel jack (+7mm up)
  [109.66, pcb_bot-4.3, 8.0],         // power button. X 109.66 from a circle fit on the
                                      //   AAEON drawing, confirmed at 109.5 by measuring
                                      //   the 2nd print. Body OD 7.34 (cap 4.42).
                                      //   Z: drawing fit says 3.60 down, the 2nd print
                                      //   measures 4.09 - take the real part. At 3.60 the
                                      //   8.6 cut reached 0.7 ABOVE pcb_bot and opened a
                                      //   slot beside the PCB edge. 4.3 puts the top of
                                      //   the cut exactly tangent to pcb_bot and still
                                      //   clears the 7.34 body by 0.42 all round.
];
// OPPOSITE (+Y) face — from the official drawing (right edge): USB-C ~25mm from
// corner, audio ~37mm (~12mm apart, USB-C nearer the corner), ~6mm below PCB.
io_ports_front = [];
io_round_front = [
  // v7d: measured off the AAEON drawing's +Y elevation. Barrel OD 5.32, bore 3.64
  //   (it's a 3.5mm jack, so the bore is the method checking itself), centre X 36.93,
  //   2.54 below pcb_bot -- the old 6.00 was 3.46 too low. Hole centre sits at 3.55 so
  //   the 7.1 cut is tangent to pcb_bot rather than breaching it; the barrel is itself
  //   tangent to the PCB plane, so its topmost 0.12 stays behind the wall.
  // v7e: moved up 0.2 (3.55 -> 3.35) per eyeball on the side render. This gives up
  //   the exact tangency: the 7.1 cut now tops out 0.20 ABOVE pcb_bot, i.e. it nicks
  //   the board plane over a ~2.4 wide chord. Watch that on the print.
  //   X also nudged +0.21 (36.93 -> 37.14): the 2nd print's photo measures the jack
  //   sitting 0.21 right of the hole centre (dark crescent bottom-left, 26.8 px/mm
  //   scaled off the Ø7.1 hole itself).
  // v7f: 3.35 -> 2.85, i.e. 0.50 up toward the PCB. Measured off a photo of the
  //   coupon printed at 3.35: scale 30.2 px/mm from the USB-C cut (11.1 known),
  //   cross-checked by the aux hole reading 7.28 against its nominal 7.10; the
  //   jack sits 0.50 above the hole centre. (A 2.0 move was tried first and
  //   reverted - it put the cut through the PCB and into vent slot 0.) At 2.85
  //   the cut tops out 0.70 above pcb_bot, still 0.90 under the PCB top face and
  //   clear of the vent, which starts at the PCB top.
  [37.14, pcb_bot-2.85, 6.5],         // audio jack
];
// USB-C: real opening 8.11 x 2.34 at X 25.29, 3.34 below pcb_bot (old 6.00 was 2.66
//   too low). Cut left generous at 9.5 x 3.4 so a plug's overmold can still seat.
// v7e: 2nd print wouldn't accept a plug. Opened up ~1.5mm all round on the real
//   opening (8.11 x 2.34): cut is now 11.1 x 5.35 (io_clr 0.6 is added by the module),
//   so there's 1.5 of clearance on every side for a plug's overmold. Z centre
//   unchanged at 3.34 down -- the taller cut still tops out 0.67 BELOW pcb_bot,
//   so it does not breach the board plane.
usbc_front = [25.29, pcb_bot-3.34, 10.5, 4.75];

/* [+Y PORT BAY — v10b] -------------------------------------------------
   The aux jack and the USB-C sat behind the full 3.2 wall, and behind
   clear_y = 0.2 of air on top of that, so a plug's overmold stopped 3.40
   short of the connector face: a USB-C plug got 3.1 of its ~6.5 shell in
   and an audio plug stood proud of its detent. Opening the cuts further
   does not help -- what stops the plug is the FACE of the wall, not the
   size of the hole -- so the wall itself is reshaped instead.

   ONE bay, milled into the OUTSIDE of the +Y wall and spanning both
   ports: the hull of each port's own opening grown by bay_m, which comes
   out as a single rounded trough rather than two pockets. It leaves
   bay_wall of material at the port lands, so the standoff goes 3.40 ->
   bay_wall + clear_y = 1.40 and a USB-C plug gets ~5.1 of shell in.
   The bay's sides flare out at 45 deg (the cutter is bay_d smaller at the
   floor than at the face), so there is no overhang whichever way up the
   tub is printed, and the flare is a lead-in for the plug as well.
   The port cuts themselves are UNCHANGED: same holes, same positions. */
bay_en   = true;
bay_wall = 1.2;     // material left at the two front ports: 3 perimeters at 0.4
bay_m    = 4.2;     // bay outline grown around each port opening -- room for a
                    //   USB-C overmold and for an audio plug's grip
bay_hcm  = 2.0;     // extra margin when the bay is kept off the honeycomb, so the
                    //   45 deg flare lands in solid wall and not on a hex rib
bay_d    = wall - bay_wall;        // 2.0 deep

// the bay outline, in the wall plane, grown by m around each opening.
// Drawn in (X, -Z) because it is extruded along +Y by rotate([-90,0,0]).
module bay2d(m){
  uL = usbc_front[2] + io_clr;  uh = usbc_front[3] + io_clr;
  ux = bX + flip_x(usbc_front[0]);  uz = flip_z(usbc_front[1]);
  hull(){
    for(sg=[-1,1]) translate([ux + sg*(uL-uh)/2, -uz]) circle(d=uh+2*m, $fn=56);
    for(r=io_round_front) translate([bX+flip_x(r[0]), -flip_z(r[1])])
      circle(d=r[2]+io_clr+2*m, $fn=56);
  }
}
// the bay itself: a 45 deg flared trough, bay_d deep, cut from the outside
module front_bay(){
  if(bay_en)
    translate([0, out_d-bay_d, 0]) rotate([-90,0,0])
      hull(){
        linear_extrude(eps) bay2d(bay_m - bay_d);
        translate([0,0,bay_d]) linear_extrude(eps) bay2d(bay_m);
      }
}
// footprint of the bay through the whole wall, used ONLY to keep the
// honeycomb off it: a hex half-swallowed by the bay would leave a 1.2
// crescent of wall instead of a rib.
module front_bay_mask(){
  if(bay_en)
    translate([0, out_d-wall-eps, 0]) rotate([-90,0,0])
      linear_extrude(wall+2*eps) bay2d(bay_m + bay_hcm);
}
io_ports_side = [];
io_round_side = [];
// front flag: false = rear (-Y) wall, true = front (+Y) wall
module rect_port(x0,x1,z0,z1,front=false,g=0){
  y = front ? out_d-wall-eps : -eps;  c = io_clr+2*g;
  translate([bX+flip_x(x1)-c/2, y, flip_z(z1)-c/2])
    cube([x1-x0+c, wall+2*eps, z1-z0+c]);
}
module round_port(xc,zc,d,front=false,g=0){
  y  = front ? out_d-wall-eps : wall+eps;
  rx = front ? -90 : 90;
  translate([bX+flip_x(xc), y, flip_z(zc)]) rotate([rx,0,0])
    cylinder(h=wall+2*eps, d=d+io_clr+2*g, $fn=48);
}
// SIDE (+X) wall cuts: opening in the YZ plane at x=out_w, positioned by Y
module rect_port_side(y0,y1,z0,z1){
  translate([out_w-wall-eps, bY+y0-io_clr/2, z0-io_clr/2])
    cube([wall+2*eps, y1-y0+io_clr, z1-z0+io_clr]);
}
module round_port_side(yc,zc,d){
  translate([out_w-wall-eps, bY+yc, zc]) rotate([0,90,0])
    cylinder(h=wall+2*eps, d=d+io_clr, $fn=48);
}
// USB-C: rounded horizontal slot (long axis along X) through the +Y (front) wall
module usbc_slot_front(xc,zc,L,ht,g=0){
  r=(ht+io_clr+2*g)/2;
  translate([bX+flip_x(xc), out_d-wall-eps, flip_z(zc)])
    hull() for(s=[-1,1])
      translate([s*((L+io_clr+2*g)/2 - r), 0, 0])
        rotate([-90,0,0]) cylinder(h=wall+2*eps, d=ht+io_clr+2*g, $fn=40);
}
// every window grown by hc_port_m, used ONLY to mask the honeycomb so no
// hex is left half-swallowed by a port land
hc_port_m = 2.6;
module io_mask(){
  for(p=io_ports_rear)  rect_port(p[0],p[1],p[2],p[3],false,hc_port_m);
  for(r=io_round_rear)  round_port(r[0],r[1],r[2],false,hc_port_m);
  for(r=io_round_front) round_port(r[0],r[1],r[2],true,hc_port_m);
  if(len(usbc_front)>0)
    usbc_slot_front(usbc_front[0],usbc_front[1],usbc_front[2],usbc_front[3],hc_port_m);
  front_bay_mask();
}
// v10: split, because the two faces now live on different parts.
//   REAR (-Y): RJ45, HDMI/DP, 2x USB, DC jack, power button -> the PANEL
//   FRONT (+Y): aux jack, USB-C                              -> the TUB
module io_windows_rear(){
  for(p=io_ports_rear)  rect_port(p[0],p[1],p[2],p[3],false);
  for(r=io_round_rear)  round_port(r[0],r[1],r[2],false);
}
module io_windows_front(){
  for(r=io_round_front) round_port(r[0],r[1],r[2],true);
  if(len(usbc_front)>0) usbc_slot_front(usbc_front[0], usbc_front[1], usbc_front[2], usbc_front[3]);
}
module io_windows(){ io_windows_rear(); io_windows_front(); }
module io_bars_solid(){
  if(io_bars) for(front=[0,1]){
    x0=front?front_x0:rear_x0; x1=front?front_x1:rear_x1;
    y=front?out_d-wall-0.5:wall-0.1;
    translate([bX+x0, y, (io_z0+io_z1)/2]) cube([x1-x0, 0.6, 0.5]);
  }
}

// ---- INTERNAL snaps (left/right walls, high up, clear of board + I/O) ----
// v7f: back to out_h-6. Dropping it to out_h-9.6 bought spring length by moving
//   the catch toward the heatsink, which is exactly what must not happen. The
//   spring is now horizontal instead (see finger()), so vertical room no longer
//   sets the strain and the catch sits as high as the pocket allows.
snap_z = out_h - 6;   // pocket centre height (seated)
// bump bottom in LID-LOCAL z (lid underside = 0). The bump fills the pocket, so
// once the lid is down the catch bears on the pocket top and the lid is locked at
// exactly the seated height.
bump_z = (snap_z - 2 + 0.1) - out_h;   // 0.1 off the pocket floor
fing_drop = -bump_z;   // finger STOPS at the bottom of the catch: no tail below it
                       //   to foul the heatsink, and a tail adds nothing to the
                       //   spring anyway since the load lands at the catch.
module snap_pockets(){
  // blind recesses cut into the LEFT and RIGHT inner wall faces
  for(i=[1:snap_n]){
    sy = out_d*i/(snap_n+1) - (snap_w+2*tol)/2;
    translate([wall-pocket_d, sy, snap_z-2])  cube([pocket_d+eps, snap_w+2*tol, pocket_h]); // left
    translate([out_w-wall-eps, sy, snap_z-2]) cube([pocket_d+eps, snap_w+2*tol, pocket_h]); // right
  }
}
// hook wedge: vertical back on the finger, flat catch on top, ramp underneath.
// dir=-1 protrudes -x (left wall), dir=+1 protrudes +x (right wall)
module snap_bump(dir, w=snap_w){
  hull(){
    cube([0.1, w, 0.1]);                                      // base bottom
    translate([0,0,bump_h-0.1]) cube([0.1, w, 0.1]);          // base top
    translate([dir*snap_tab,0,bump_h-0.1]) cube([0.1, w, 0.1]); // catch tip
  }
}
// v7f: the spring runs ALONG Y, not down Z.
//   A finger hanging straight down can only be as long as the gap between the lid
//   and the catch, and that gap is small because the catch must stay clear of the
//   heatsink - 5.9mm of spring, 6.9% strain, snaps on first close. The only way to
//   lengthen it downward is to move the catch toward the heatsink, which is not
//   available. So the blade is anchored at ONE END in Y and hangs free for the
//   rest: the spring length becomes snap_w - fing_root = 14, strain 0.92%, and the
//   catch height is free to sit wherever the pocket is.
module finger(dir){
  // Anchored at BOTH ends, catch in the middle.
  //   One-end anchoring was unprintable: with the lid printed face-down and the
  //   tabs pointing up, the blade's underside began 1.5mm in mid-air and was held
  //   at one end only - a 22mm cantilever into space, which droops. Tied at both
  //   ends that same underside is a true bridge, and the beam is fixed-fixed, so
  //   it is four times stiffer for the same travel and has no free corner to snap.
  for(e=[0,1])                                            // the two roots
    translate([0, e ? snap_w-fing_root : 0, -fing_drop])
      cube([fing_t, fing_root, fing_drop + lid_top_t]);
  translate([0, fing_root, -fing_drop])                   // the spring itself
    cube([fing_t, snap_w - 2*fing_root, fing_drop - fing_free_gap]);
  for(e=[0,1])                                            // 45 deg ramp at each root
    hull(){
      y0 = e ? snap_w-fing_root+eps : fing_root-eps;
      g  = e ? -fing_gusset : fing_gusset;
      translate([0, y0,   -fing_free_gap]) cube([fing_t, eps, fing_free_gap]);
      translate([0, y0+g, -eps])           cube([fing_t, eps, eps]);
    }
  bx0 = dir<0 ? 0 : fing_t;
  translate([bx0, (snap_w-fing_catch_w)/2, bump_z]) snap_bump(dir, fing_catch_w);
}
module lid_fingers(){
  for(i=[1:snap_n]){
    sy = out_d*i/(snap_n+1) - snap_w/2;
    translate([wall+fing_gap, sy, 0]) finger(-1);               // left
    translate([out_w-wall-fing_gap-fing_t, sy, 0]) finger(+1);  // right
  }
}

// corner hold-down boss: ledge_in square on the PCB, flaring to boss_flare at
// the lid root. Flares INWARD only — the outer faces stay flush to the wall.
module lid_boss(mx,my){
  zrib = in_h - ledge_h - pcb_t;
  x0  = mx ? out_w-wall-ledge_in  : wall;
  y0  = my ? out_d-wall-ledge_in  : wall;
  // v7f: NOT tapered any more. The flare grew inward to boss_flare at the lid
  //   root, and in one corner that inward growth fouled the heatsink on the way
  //   down - the lid wouldn't go past it. Straight ledge_in square the whole way,
  //   so the post's footprint is the PCB keep-out corner and nothing else.
  //   Costs stiffness: these are now 7 x 7 x 36.5 columns, ~(12/7)^3 = 5x more
  //   flexible in bending at the root than the flared version.
  translate([x0, y0, -zrib]) cube([ledge_in, ledge_in, zrib]);
}

// =====================================================================
// Ring grille over the heatsink fan, cut through the lid plate. Concentric open
// rings tied by radial spokes, with a solid disc over the hub (no air moves there
// anyway). Every ring is bridged by the spokes, so nothing prints unsupported.
module fan_grille(){
  if(fan_vent){
    n  = fan_rings;
    ow = ((fan_d/2 - fan_hub) - (n-1)*fan_web)/n;   // ring width, fills to fan_d
    translate([fan_x, fan_y, -eps])
      difference(){
        union()
          for(i=[0:n-1]){
            ri = fan_hub + i*(ow + fan_web);
            difference(){
              cylinder(h=lid_top_t+2*eps, r=ri+ow, $fn=160);
              translate([0,0,-eps]) cylinder(h=lid_top_t+4*eps, r=ri, $fn=160);
            }
          }
        for(k=[0:fan_spokes-1])
          rotate([0,0,k*360/fan_spokes])
            translate([-fan_spoke_w/2, -fan_d/2-1, -eps])
              cube([fan_spoke_w, fan_d+2, lid_top_t+4*eps]);
      }
  }
}

// ---- SSD mount on the lid underside ---------------------------------
// Lid-local Z: 0 is the plate's underside, so everything here is negative.
ssd_x0 = wall + ssd_bx;                        // SATA face (low X)
ssd_y0 = wall + (cav_d - ssd_W)/2;             // centred in Y, which is what
                                               //   keeps it clear of the port
                                               //   connectors on both Y walls
function ssd_hole_x(i) = ssd_x0 + (i ? ssd_h1 + ssd_hx : ssd_h1);
module lid_ssd_rails(){
  if(lid_ssd_en)
    for(sy=[ssd_y0 - ssd_clr - rail_t, ssd_y0 + ssd_W + ssd_clr])
      difference(){
        translate([ssd_x0, sy, -rail_h])
          cube([ssd_L, rail_t, rail_h]);
        for(i=[0,1])
          translate([ssd_hole_x(i), sy-eps, -(ssd_gap+ssd_hz)])
            rotate([-90,0,0]) cylinder(h=rail_t+2*eps, d=rail_d, $fn=32);
      }
}
module ssd_mock(){                             // preview only
  translate([ssd_x0, ssd_y0, -ssd_gap-ssd_H]) cube([ssd_L, ssd_W, ssd_H]);
}

module lid(){
  difference(){
    union(){
      cube([out_w,out_d,lid_top_t]);   // flat top plate, rests on the wall tops
      lid_fingers();                   // internal snap fingers (hidden inside)
      // 4 corner hold-down bosses: they land ONLY on the PCB corners
      // (keep-out zones, clear of components) directly above the base ledge
      // posts, sandwiching the board. Nothing touches the component area.
      // Tapered: ledge_in square where it presses the PCB corner, flaring to
      // boss_flare at the lid root. ~(boss_flare/ledge_in)^3 stiffer in bending
      // at the root, and prints as a wide base narrowing upward (lid face-down).
      for(mx=[0,1],my=[0,1]) lid_boss(mx,my);
      lid_ssd_rails();                 // v8: 2.5" SSD hangs between these
    }
    fan_grille();
    // vent grille: exactly lid_slots evenly-spaced slots over the heatsink,
    // inset so they never reach the snap-finger region near the walls.
    if(lid_slots>0){
      vx=bX+vent_m; vy=bY+vent_m; vw=bx-2*vent_m; vd=by-2*vent_m;
      pitch=vw/lid_slots; sw=pitch*vent_frac;
      for(i=[0:lid_slots-1])
        translate([vx+(i+0.5)*pitch-sw/2, vy, -eps]) cube([sw, vd, lid_top_t+2*eps]);
    }
  }
}


// =====================================================================
// v10 -- THE I/O FACE IS THE LID
//
// Nothing else changes. Same box, same board supports, same snaps, same
// numbers. The -Y face simply comes off: the board slides in through it and
// the I/O panel then drops back on along the connector axis. What used to be
// the +Z lid is a fixed wall now.
// =====================================================================
top_t = lid_top_t;                 // the old lid plane, now solid wall

module top_hc(){                   // carry the lattice onto that wall
  if(hc_walls)
    translate([0,0,out_h-top_t-eps]) linear_extrude(top_t+2*eps)
      hex_field(wall+hc_m, out_w-wall-hc_m, wall+hc_m, out_d-wall-hc_m);
}

// The four hold-down bosses the v8 lid used to carry. There is no lid to
// carry them now, so they hang off the fixed top wall and stop just above
// the PCB plane: each one, with the corner support under it, is a SLOT the
// board slides into. Same four positions, same ledge_in square footprint,
// same PCB keep-out corners -- nothing touches the component area.
slot_clr = 0.15;                       // over the PCB top face
slot_lead = 2.5;                       // 45 deg lead-in at the open face
module pcb_slots(){
  // the FAR (bottom, in use) retainers stay on the case's top wall.
  z0 = ztop + slot_clr;
  z1 = out_h - top_t;
  for(mx=[0,1]){
    x0 = mx ? out_w-wall-ledge_in : wall;
    y0 = out_d-wall-ledge_in;
    translate([x0, y0, z0]) cube([ledge_in, ledge_in, z1-z0+eps]);
    translate([x0, y0, z0])
      rotate([0,90,0]) linear_extrude(ledge_in)
        polygon([[0,0],[0,slot_lead],[-slot_lead,0]]);
  }
}

// ---- the SSD, exactly as v9 had it ------------------------------------
// Same rails, same place, same screws. They used to hang off the removable
// side panel; that panel is a fixed wall now, so they hang off its inside
// face at the very same height the seated lid put them at.
module ssd_rails_top(){
  if(lid_ssd_en)
    translate([0, 0, out_h - top_t]){
      lid_ssd_rails();
      // the rails used to END at the lid's underside; against a wall that
      // is a coincident face and will not fuse, so carry each one 0.6 into
      // the wall. Plain blocks: no screw hole up here to fill.
      for(sy=[ssd_y0 - ssd_clr - rail_t, ssd_y0 + ssd_W + ssd_clr])
        translate([ssd_x0, sy, -0.4]) cube([ssd_L, rail_t, 1.0]);
    }
}

// ---- v10b: the rails are their own CLIP-IN part (ported from v11b) ----------------------
// The two rails used to grow out of the top wall's inner face, so the tub
// printed with 100 mm of 8-deep rail hanging off its ceiling: supports
// through the whole cavity, or a scarred rail. They are a separate part
// now. Each rail is a plain fin standing on a COMB of hex teeth that plug
// into the top wall's own honeycomb -- the same field top_hc() cuts, so
// the teeth are generated from the same maths and cannot drift out of
// register (the stand plate does exactly this on the -X wall).
//
// Why a comb and not three pegs: printed tooth-side DOWN the teeth are the
// bed contact and the fin sits on top of them, so the fin only ever bridges
// the 2.0 mm rib between two adjacent hexes. Nothing in the part overhangs
// anything, in either part or tub.
//
// RETENTION IS GLUE (2026-12-20, user's call). The teeth do not snap and
// never did -- a straight hex prism in a straight hex hole has nothing to
// catch on. So the part is not trying to grip: EVERY tooth is cut to the
// same slip fit and the bond line is uniform all round all of them.
// Previously three teeth took rp_fit 0.35 and the other seven were relieved
// to 1.20, which is 0.6 of air per side: far more than CA can bridge, so
// those seven bonded to nothing, and the three tight ones would hold the
// fin cocked while the glue set. One fit, every tooth, is the fix.
// rp_fit 0.35 off the across-flats is the same slip fit the stand plate's
// pegs already use on this lattice: it drops in with no force, which is
// what you want when the glue gives you one attempt at seating it.
rail_part_en = true;   // false brings back v10's welded-on rails
rp_peg   = top_t;      // tooth length = wall thickness, so the teeth come
                       //   flush with the OUTSIDE face: no nubs showing
rp_lead  = 0.6;        // lead-in taper on the tooth tip
rp_fit   = 0.35;       // off the across-flats, all round -- the slip fit the
                       //   stand plate already uses on this same lattice.
                       //   EVERY tooth gets it: see the note above.
rp_gap   = 8.0;        // gap between the two rails in the print layout

// The TOP wall's hex field, re-derived exactly as hex_field() lays it out
// (u = X, v = Y over the pocket, inset hc_m from the walls).
tf_u0 = wall+hc_m;  tf_u1 = out_w-wall-hc_m;
tf_v0 = wall+hc_m;  tf_v1 = out_d-wall-hc_m;
tf_nu = floor(((tf_u1-tf_u0) - 2*hc_r)/hc_px);
tf_nv = floor(((tf_v1-tf_v0) - 2*hc_r)/hc_py);
tf_u00 = tf_u0 + ((tf_u1-tf_u0) - tf_nu*hc_px)/2;
tf_v00 = tf_v0 + ((tf_v1-tf_v0) - tf_nv*hc_py)/2;
function tf_row(j)   = tf_v00 + j*hc_py;
function tf_col(i,j) = tf_u00 + (i + (j%2 ? 0.5 : 0))*hc_px;
function tf_near(v)  = max(0, min(tf_nv, round((v - tf_v00)/hc_py)));

// one rail: sy = its low-Y face, and the hex row its comb sits on
function rp_sy(s)  = s ? ssd_y0 + ssd_W + ssd_clr : ssd_y0 - ssd_clr - rail_t;
function rp_j(s)   = tf_near(rp_sy(s) + rail_t/2);
// the columns of that row that fall wholly inside the rail's length
function rp_cols(s) = let(j = rp_j(s))
  [ for(i=[0:tf_nu]) if(tf_col(i,j)-hc_r >= ssd_x0 && tf_col(i,j)+hc_r <= ssd_x0+ssd_L) i ];

module rp_tooth2d(fit){ rotate(30) circle(r = hc_r - fit/cos(30), $fn=6); }
// rp_root of extra length at the base, so the tooth welds into the fin
// instead of meeting it on a coincident face, and still stands rp_peg proud.
rp_root = 0.6;
module rp_tooth(fit){
  translate([0,0,-rp_root]) linear_extrude(rp_root + rp_peg - rp_lead) rp_tooth2d(fit);
  translate([0,0,rp_peg-rp_lead]) linear_extrude(rp_lead, scale=0.70) rp_tooth2d(fit);
}

// Built in the same lid-local frame lid_ssd_rails() uses: z=0 is the top
// wall's INNER face, the rail hangs to -z, the teeth go +z into the wall.
module ssd_rail_solid(s){
  sy = rp_sy(s);  j = rp_j(s);  c = rp_cols(s);  n = len(c);
  union(){
    difference(){
      // RAIL DEPTH IS rail_h, NOT ssd_gap+ssd_H. ssd_H is preview and
      // clearance only (see its own comment) -- driving the fin from it
      // made the part track the drive you happened to be previewing: 8.0
      // deep at ssd_H 7, 16.0 at ssd_H 15, against the 7.2 the welded rail
      // has always been. The rail stops just below the screw on purpose.
      translate([ssd_x0, sy, -rail_h]) cube([ssd_L, rail_t, rail_h]);
      for(i=[0,1])
        translate([ssd_hole_x(i), sy-eps, -(ssd_gap+ssd_hz)])
          rotate([-90,0,0]) cylinder(h=rail_t+2*eps, d=rail_d, $fn=32);
    }
    for(k=[0:n-1])
      translate([tf_col(c[k],j), tf_row(j), 0])
        rp_tooth(rp_fit);                  // one fit, every tooth: glued, not snapped
  }
}
// the pair, seated in the tub (preview / assembly check)
module ssd_rails_fitted(){
  if(rail_part_en)
    translate([0,0,out_h-top_t]) for(s=[0,1]) ssd_rail_solid(s);
}
// print layout: teeth DOWN on the bed, fin standing above them, the two
// rails side by side. rotate([180,0,0]) only turns the part over -- the
// teeth were the +z features, so they become the first layers.
module ssd_rail_print(){
  for(s=[0,1])
    translate([-ssd_x0, s*(rail_t + hc_r*2 + rp_gap), rp_peg])
      rotate([180,0,0]) translate([0, -rp_sy(s), 0]) ssd_rail_solid(s);
}
echo(str("SSD rail part: comb rows Y ", tf_row(rp_j(0)), "/", tf_row(rp_j(1)),
         ", teeth ", len(rp_cols(0)), "/", len(rp_cols(1)),
         ", tooth ", rp_peg, " long at a uniform ", rp_fit, " fit",
         ", part height ", rp_peg+rail_h));

module base_io(){
  difference(){
    union(){
      difference(){
        cube([out_w,out_d,out_h]);
        // cavity breaks OUT through -Y and stops under the top wall
        translate([wall, -eps, floor_t])
          cube([cav_w, cav_d+wall+eps, out_h-floor_t-top_t+eps]);
        // and the WHOLE -Y face goes: that slab is the lid, not the tub.
        // Without this the tub keeps a picture frame there and the lid
        // tries to occupy the same 3.2 mm. (merged from v11)
        translate([-eps, -eps, -eps]) cube([out_w+2*eps, wall+eps, out_h+2*eps]);
      }
      // only the FAR pair: the near (top, in use) ledges ride in on the lid
      for(mx=[0,1])
        translate([mx?out_w-wall-ledge_in:wall, out_d-wall-ledge_in, floor_t])
          corner_support();
      pcb_slots();
      if(!rail_part_en) ssd_rails_top();   // v10b: welded rails only when the
                                          //   clip-in part is switched off
    }
    io_windows_front();   // aux jack + USB-C stay in the +Y wall of the tub
    front_bay();          // v10b: and the wall around them is thinned
    floor_hc();
    walls_hc();
    top_hc();
    panel_boss_pockets();   // v10: the lid locks on its standoffs now
    if(foot_en) leg_sockets();
  }
}

// THE I/O PANEL. The old wall, freed. No rim: the two standoffs it carries
// are what locate it, and the snap-lock sits ON those standoffs, so the
// parts that hold the board and the parts that hold the panel are the same
// parts.
pnl_clr   = 0.25;    // standoff to cavity wall, per face
boss_sz   = ledge_in;  // 7 mm square, same as every other ledge in the case
boss_len  = boss_sz;    // the standoff keeps its dimensions
bump_t    = snap_tab;   // 1.0, the proven v7 hook engagement
// the catch is STANDOFF-SIZED: it spans the whole side face of the standoff,
// full height and the standoff's own ledge_in footprint along Y.
bump_back = 3.0;        // catch length (along Y), at the standoff's
                        //   far end, so the pocket keeps a shoulder
                        //   of wall in front of it to lock against.
module panel_boss(mx){
  z0 = ztop + slot_clr;
  z1 = out_h - top_t;
  x0 = mx ? out_w-wall-boss_sz-pnl_clr : wall+pnl_clr;
  dir = mx ? 1 : -1;
  translate([x0, wall-0.5, z0]){
    cube([boss_sz, boss_len+0.5, z1-z0]);          // the standoff
    // THE SNAP. The lid goes in along +Y, so the catch ramps up over its
    // LEADING (+Y) end and ends in a square face at the trailing end. The
    // ramp cams the standoff aside going in; the square face has nothing to
    // cam against coming out, so it locks instead of sliding. The standoff
    // is the spring. Rooted 0.5 inside the standoff so it welds to it.
    translate([0, 0, (z1-z0-boss_sz)/2])
      hull(){
        // trailing end: full engagement, square
        translate([mx ? boss_sz-0.5 : 0.5-eps, boss_len-bump_back, 0])
          cube([eps, eps, boss_sz]);
        translate([mx ? boss_sz+bump_t-0.4 : -bump_t, boss_len-bump_back, 0])
          cube([0.4, eps, boss_sz]);
        // leading end: flush with the standoff, so it is all ramp
        translate([mx ? boss_sz-0.5 : 0.5-eps, boss_len+0.5-eps, 0])
          cube([eps, eps, boss_sz]);
      }
  }

  // the near corner LEDGE, also on the lid: the board rests on it. Bored to
  // take the leg peg, which comes up through the floor at this corner.
  difference(){
    translate([x0, wall-0.5, floor_t])
      cube([boss_sz, boss_sz+0.5, ledge_h]);
    translate([leg_cx[mx], leg_cy[0], floor_t-eps])
      cylinder(h=peg_h-floor_t+1, d=sock_d, $fn=36);
  }

  // lead-in under the standoff so the board's corner finds the slot
  translate([x0, wall-0.5, z0])
    rotate([0,90,0]) linear_extrude(boss_sz)
      polygon([[0,0],[0,slot_lead],[-slot_lead,0]]);

}
module panel_boss_pockets(){        // cut into the side walls, for the catches
  z0 = ztop + slot_clr; z1 = out_h - top_t;
  for(mx=[0,1])
    translate([mx ? out_w-wall-eps : wall-pocket_d,
               wall-0.5 + boss_len - bump_back - tol,
               z0 + (z1-z0-boss_sz)/2 - tol])
      cube([pocket_d+eps, bump_back+2*tol, boss_sz+2*tol]);
}
// the lid carries the same lattice the -Y wall used to, masked off the ports
module panel_hc(){
  if(hc_walls)
    difference(){
      translate([0, wall+eps, 0]) rotate([90,0,0])
        hc_panel(hc_u0(out_w), hc_u1(out_w), hc_z0, hc_z1y);
      io_mask();
    }
}
module io_panel(){
  difference(){
    union(){
      cube([out_w, wall, out_h]);
      for(mx=[0,1]) panel_boss(mx);
    }
    io_windows_rear();    // the main I/O face travels with the panel
    panel_hc();
  }
}

// =====================================================================
module base_full(){ union(){ base(); io_bars_solid(); } }

// TEST FACEPLATE: just the main-I/O wall with its port cutouts, to check port
// alignment against the real board. Full case width; top edge = PCB-top plane.
// v8: two changes to this coupon.
//   The slab is iotest_t thick, not the full wall: it is a go/no-go for
//   where the holes are, and at 1.6 it prints in a fraction of the time
//   and plastic. The port cuts are unchanged -- they are cut to depth
//   `wall`, which simply passes clean through a 1.6 slab.
//   Its HEIGHT had to change with the flip. io_z1 is v7's window top, the
//   PCB plane, and the windows now sit ABOVE that plane, so the old slab
//   (io_z1+2) stopped short of every one of them and came out blank. It
//   now runs the real wall height.
//   Note the 1.6 slab cannot show whether the RJ45 shell fouls the wall
//   above its window -- that is a depth question and this is a thin
//   coupon. It answers hole positions only.
iotest_t = 1.6;
module io_test(){
  union(){
    difference(){
      cube([out_w, iotest_t, out_h]);               // wall slab, full height
      for(p=io_ports_rear) rect_port(p[0],p[1],p[2],p[3],false);
      for(r=io_round_rear) round_port(r[0],r[1],r[2],false);
      // notch marking the board's LEFT corner (reference) on the top edge
      translate([bX, -eps, out_h-3] ) cube([1.2, iotest_t+2*eps, 3+eps]);
    }
    // the two REAR corner stand-offs, on the inside face, at their real XY/Z --
    // so the button-hole-to-post gap can be checked against the actual board,
    // and so a 1.6 slab has something bracing it
    for(mx=[0,1])
      translate([mx?out_w-wall-ledge_in:wall, iotest_t, floor_t]) corner_support();
  }
}
// TEST FACEPLATE for the SIDE (+Y) face: USB-C + audio jack
// v10b: this coupon is the FULL wall thickness, not iotest_t. It used to
// answer hole positions only, and a 1.6 slab cannot answer the question
// this face now has -- whether a plug seats -- because it is thinner than
// the real wall and would pass a plug a thin wall would not. At `wall` it
// carries the real 3.2 of material and the real bay milled into it, so a
// plug pushed into the printed coupon behaves as it will in the case.
// The board still sits clear_y behind the slab's inner face, so hold the
// coupon against the board's edge to judge the seat, not against air.
side_test_t = bay_en ? wall : iotest_t;
module io_test_side(){
  union(){
    difference(){
      translate([0, out_d-side_test_t, 0]) cube([out_w, side_test_t, out_h]);
      for(r=io_round_front) round_port(r[0],r[1],r[2],true);
      if(len(usbc_front)>0) usbc_slot_front(usbc_front[0],usbc_front[1],usbc_front[2],usbc_front[3]);
      front_bay();                                                       // v10b
      translate([bX, out_d-side_test_t-eps, out_h-3]) cube([1.2, side_test_t+2*eps, 3+eps]); // corner ref notch
    }
    // the two +Y corner stand-offs, on the inside face at their real XY/Z
    for(mx=[0,1])
      translate([mx?out_w-wall-ledge_in:wall, out_d-side_test_t-ledge_in, floor_t]) corner_support();
  }
}
// Latch coupon: a slice of the REAL base's right wall around one snap pocket,
// taken by intersecting base_full() so it cannot drift from the actual base.
// Prints in a few minutes; press the printed lid's finger into it to test the
// click without printing a whole base.
module snap_test(){
  sy = out_d*1/(snap_n+1) - (snap_w+2*tol)/2;
  intersection(){
    base_full();
    translate([out_w-wall-8, sy-14, out_h-28])
      cube([wall+8, snap_w+28, 28]);
  }
}

// ---- PC SHRINK COMPENSATION ------------------------------------------
// Polycarbonate pulls in as it cools and the first PC print came out about
// 1 mm small across the case. Every emitted part is scaled by pc_k, so the
// part AS PRINTED lands on the nominal numbers -- windows, bores, snap gaps
// and clearances all grow with it, which is shrinkage run backwards.
// Set pc_k = 1 for PLA.
pc_k = (out_w + 1)/out_w;   // +1 mm on the long side
echo(str("PC shrink: x", pc_k, " -> outer ", out_w*pc_k, " x ", out_d*pc_k,
         " x ", out_h*pc_k, " (nominal ", out_w, " x ", out_d, " x ", out_h, ")"));

// ---- stand plate (v9) -------------------------------------------------
// A flat base plate with 2 in of deck on every side of the case, and hex
// PEGS on top that plug into the case's own -X wall honeycomb -- the wall it
// stands on. The pegs are generated from the SAME hex_field() call that cuts
// that wall, so they cannot drift out of register.
pl_marg = 0;             // along the case's width the plate stops at the case
pl_margd= 25.4;          // 1 in, FRONT TO BACK
pl_t    = 5.0;           // plate thickness
pl_peg  = wall;          // = 3.2. THE PEG IS EXACTLY THE WALL, no deeper: it
                         //   fills the depth of the honeycomb and comes flush
                         //   with the wall's inner face, and stops there.
                         //   2026-12-20: this was 8.0, so every peg stood 4.8
                         //   proud INSIDE the cavity. The board's nearest face
                         //   is X 4.1, so 3.9 of each peg was in the board's
                         //   envelope -- it cleared the PCB outline only
                         //   because the four field-corner cells happen to
                         //   miss it, and anything else in there (components,
                         //   a cable, the drive) would foul. Tie it to wall
                         //   and it cannot drift again.
pl_fit  = 0.35;          // taken off the across-flats, all round, to slip in
pl_rr   = 6.0;           // plate corner radius
pl_lead = 0.8;           // lead-in taper on the peg tops
pl_round= 2.0;           // quarter-round on the plate's top lip
pl_steps= 7;             // facets in that round-over

// the deck outline, shrunk by d
module plate_2d(d){
  translate([-pl_marg + d, -pl_margd + d])
    offset(r=pl_rr) offset(delta=-pl_rr)
      square([out_d + 2*pl_marg - 2*d, out_h + 2*pl_margd - 2*d]);
}
// one ring of the round-over, as a wafer at its own height
module plate_slice(i){
  a = 90*i/pl_steps;
  z = pl_t - pl_round + pl_round*sin(a);
  d = pl_round - pl_round*cos(a);
  translate([0,0,z-eps]) linear_extrude(2*eps) plate_2d(d);
}
module peg2d(){ rotate(30) circle(r = hc_r - pl_fit/cos(30), $fn=6); }
// the -X wall's field, reduced to its four corner cells
// 2026-12-20: this took i=[0,nu] on rows j=[0,nv] and trusted all four to
// exist. hex_field() places a hex ONLY if it passes a clip test against the
// panel bounds, and on an ODD row every column shifts half a pitch, so the
// last column of an odd row runs past u1 and is never cut. The -X wall has
// 6 rows, so the top row is odd and the top outer peg stood on solid wall.
// Apply hex_field()'s own test and take the outermost column that survives.
function pc_cu(i,j,u00) = u00 + (i + (j%2 ? 0.5 : 0))*hc_px;
function pc_open(i,j,u0,u1,v0,v1,u00,v00) =
  let(cu = pc_cu(i,j,u00), cv = v00 + j*hc_py)
  cu-hc_r >= u0 && cu+hc_r <= u1 && cv-hc_r >= v0 && cv+hc_r <= v1;
function peg_cells() =
  let(u0 = hc_u0(out_d), u1 = hc_u1(out_d), v0 = hc_z0, v1 = hc_z1x,
      uw = u1-u0, nu = floor((uw - 2*hc_r)/hc_px),
      vh = v1-v0, nv = floor((vh - 2*hc_r)/hc_py),
      u00 = u0 + (uw - nu*hc_px)/2,
      v00 = v0 + (vh - nv*hc_py)/2)
  [ for(j=[0,nv])
      let(open = [ for(i=[0:nu]) if(pc_open(i,j,u0,u1,v0,v1,u00,v00)) i ])
      for(i = [ open[0], open[len(open)-1] ])
        [ pc_cu(i,j,u00), v00 + j*hc_py ] ];

module stand_plate(){
  union(){
    // deck: case footprint in the standing pose (its Y x its Z) + 2in all round
    // deck, with a quarter-round rolled onto the top lip
    for(i=[0:pl_steps-1])
      hull(){
        plate_slice(i);
        plate_slice(i+1);
      }
    linear_extrude(pl_t - pl_round) plate_2d(0);
    // FOUR posts only, not the whole field: the four corner cells of the
    // -X wall's lattice. Same hex_field() maths, so they still land dead in
    // register with the holes.
    for(c = peg_cells())
      translate([c[0], c[1], pl_t-eps]){
        linear_extrude(pl_peg - pl_lead + eps) peg2d();
        translate([0,0,pl_peg-pl_lead]) linear_extrude(pl_lead, scale=0.72) peg2d();
      }
  }
}

// The plate posed where it sits on the case: deck top on the -X wall's outer
// face, pegs running +X into that wall's honeycomb. stand_plate() is modelled
// in its own frame (deck over the case's Y x Z, pegs along +z), so the two
// rotations cycle (u,v,zp) -> (zp,u,v). Viewer/assembly only.
module plate_fitted(){
  translate([-pl_t,0,0]) rotate([0,0,90]) rotate([90,0,0]) stand_plate();
}

scale(pc_k){

if(part=="snaptest") snap_test();
else if(part=="iotest") io_test();
else if(part=="iotest_side") io_test_side();
else if(part=="base") base_io();
else if(part=="panel") io_panel();
else if(part=="plate") stand_plate();   // merged from v11: the vertical stand
else if(part=="ssdmock") translate([0,0,out_h-top_t]) ssd_mock();  // the drive, posed
else if(part=="platefit") plate_fitted();        // the stand, seated on the -X wall
else if(part=="ssdrail") ssd_rail_print();       // v10b: the clip-in SSD rails, flat
else if(part=="ssdrailfit") ssd_rails_fitted();  // same part, seated in the tub
else if(part=="leg")  slip_leg();        // single leg for printing (x4)
else if(part=="legs") legs_assembled();  // 4 legs in place, for the viewer
else if(part=="lid") lid();
else if(part=="both"){ base_full(); translate([0,out_d+18,0]) lid(); }
else if(part=="section"){
  difference(){
    union(){ base_full(); translate([0,0,in_h+floor_t+6]) lid(); }
    translate([out_w/2,-10,-10]) cube([out_w,out_d+40,out_h*3]);
  }
}
}

// ghost hardware for visualization
// Dimensionally-accurate board template (from the official drawing) so the
// case can be checked/fixed against it. Board 122.5(X) x 120.35(Y), R3 corners,
// mounting holes 113(X) x 111.35(Y) spacing.
mh_dx = 113;      mh_dy = 111.35;          // hole spacing
mh_ix = (bx-mh_dx)/2;  mh_iy = (by-mh_dy)/2;  // inset from edges
module mock_board(){
  z0 = ztop - pcb_t;   // PCB underside
  difference(){
    translate([bX+3,bY+3,z0]) linear_extrude(pcb_t) offset(r=3) square([bx-6,by-6]); // PCB, rounded
    for(hx=[mh_ix, mh_ix+mh_dx], hy=[mh_iy, mh_iy+mh_dy])
      translate([bX+hx, bY+hy, z0-1]) cylinder(h=pcb_t+2, d=3.2, $fn=24);  // M3 mount holes
  }
  // v8: the heatsink and fan hang BELOW the PCB now
  translate([bX+vent_m,bY+vent_m,pcb_bot-hs_below]) cube([bx-2*vent_m,by-2*vent_m,hs_below]);
  // individual connectors matching each port, poking out the correct face
  for(p=io_ports_rear)                                    // rear rect connectors
    translate([bX+flip_x(p[1]), bY, flip_z(p[3])]) cube([p[1]-p[0], 18, p[3]-p[2]]);
  for(r=io_round_rear)                                    // DC jack / power button (round)
    translate([bX+flip_x(r[0]), bY+12, flip_z(r[1])]) rotate([90,0,0]) cylinder(h=12, d=r[2], $fn=24);
  for(r=io_round_front)                                   // audio jack (+Y)
    translate([bX+flip_x(r[0]), bY+by-12, flip_z(r[1])]) rotate([-90,0,0]) cylinder(h=12, d=r[2], $fn=24);
  if(len(usbc_front)>0)                                   // USB-C (+Y)
    translate([bX+flip_x(usbc_front[0])-usbc_front[2]/2, bY+by-10, flip_z(usbc_front[1])-usbc_front[3]/2])
      cube([usbc_front[2], 10, usbc_front[3]]);
  if(ssd_en) translate([wall+ssd_x,wall+ssd_y,floor_t+0.5]) cube([ssd_l-1,ssd_w-1,ssd_t-1]); // 2.5" SSD
}
module seated_lid(){ translate([0,0,out_h]) lid(); }
// v8 diagnostic: the open RJ45 question, in section. The window top comes
// from the AAEON drawing's 25.48 shell depth (verified on a coupon); the
// shell is drawn at the 27.40 measured on the board. The red block is the
// 1.9 of wall that both of them want.
module rj_check(){
  x0 = bX + flip_x(30.9); x1 = bX + flip_x(13.5);
  wtop = flip_z(io_ports_rear[0][2]);     // read the LIVE table, so this view
                                          //   tracks the model instead of a
                                          //   number frozen into the diagnostic
  over = (ztop+27.40) - wtop;             // <=0 once the window covers the port
  color("silver") intersection(){
    base(); translate([x0+1, -1, -1]) cube([x1-x0-2, wall+2, out_h+2]);
  }
  color("#2b8c42") translate([x0-3, bY, pcb_bot]) cube([x1-x0+6, 26, pcb_t]);
  color("#b08030") translate([x0, bY+1, ztop]) cube([x1-x0, 22, 27.40]);
  if(over > 0.01)
    color("#d0202a") translate([x0-0.2, -0.3, wtop]) cube([x1-x0+0.4, wall+0.6, over]);
  echo(str("RJ45: window top ",wtop,", port top ",ztop+27.40,", overlap ",over));
}
scale(pc_k){
if(part=="rjcheck"){ rj_check(); }
else if(part=="duct"){ front_duct(); }
else if(part=="feet"){ base_full(); if(foot_en) legs_assembled(); }   // base + legs, for inspection
else if(part=="cradle"){       // cradle alone + translucent drive, for inspection
  translate([wall+ssd_x,wall+ssd_y,floor_t]) ssd_cradle();
  ssd_lock();
  color("red",0.35) translate([wall+ssd_x+6,wall+ssd_y,floor_t]) cube([ssd_l-12,ssd_w,ssd_h]);
}
else if(part=="cradle_bare"){ translate([wall+ssd_x,wall+ssd_y,floor_t]) ssd_cradle(); ssd_lock(); }
else if(part=="ssdcheck"){ base();
  color("red",0.6) translate([wall+ssd_x,wall+ssd_y,floor_t]) cube([ssd_l,ssd_w,ssd_t]); }
else if(part=="board") mock_board();
else if(part=="ssd") { lid(); color("#b02a33",0.55) ssd_mock(); }
else if(part=="demo"){ base_full(); if(foot_en) legs_assembled(); mock_board(); seated_lid();
  if(lid_ssd_en) color("#b02a33",0.6) translate([0,0,out_h]) ssd_mock(); }
else if(part=="xsec"){
  difference(){
    union(){ base_full(); mock_board(); seated_lid(); }
    translate([bX+bx*0.62,-20,-leg_h-5]) cube([out_w,out_d+40,out_h+leg_h+40]); // cut at a port column
  }
}

}

echo(str("Outer(no feet): ",out_w," x ",out_d," x ",out_h," mm"));
echo(str("Pocket: ",cav_w," x ",cav_d,"  PCB top Z=",ztop,"  inner H=",in_h));
// what the SSD costs in headroom, measured off the PCB top plane
ssd_face  = out_h - ssd_gap - ssd_H;        // the drive's lower face, absolute Z
echo(str("SSD: ",ssd_L,"x",ssd_W,"x",ssd_H," side-mounted, SATA end at X ",ssd_x0,
         " facing low X; drive Y ",ssd_y0,"..",ssd_y0+ssd_W,
         "; rails outside that, ",rail_t," thick x ",rail_h," deep"));
echo(str("Side screws: M3 at X ",ssd_hole_x(0)," and ",ssd_hole_x(1),
         ", centre Z ",out_h-ssd_gap-ssd_hz));
for(h=[7.0, 9.5, 15.0])
  echo(str("  drive ",h,": underside Z=",out_h-ssd_gap-h,
           ", clear above the PCB top = ",out_h-ssd_gap-h-ztop,
           h==ssd_H ? "   <- the one previewed; rails fit all three" : ""));
echo(str("SSD lower face Z=",ssd_face,"  -> clear height above the PCB top (",
         ztop,") = ",ssd_face-ztop));
echo(str("SSD to the Y walls: ",ssd_y0-wall," and ",out_d-wall-(ssd_y0+ssd_W),
         " (port connectors reach ~22 in from each)"));
echo(str("Leg height (ground clearance): ",leg_h," mm; total height w/ legs+lid ~",out_h+leg_h+lid_top_t));
