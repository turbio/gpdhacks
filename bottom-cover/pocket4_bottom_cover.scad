// GPD Pocket 4 (G1628-04) - removable bottom cover, v8
//
// Where the numbers come from:
//   MEASURED = read off 600 dpi flatbed scans of the device bottom in plan view, about
//              +/-0.2 mm (https://github.com/Streetlamp123/Unofficial-GPD-Pocket4-Resources)
//   PHOTO    = read off photos of the owner's real cover (pics/IMG_2166..2177). There is
//              no ruler in frame: scale comes from the known outline and heights from
//              parallax, so plan positions are about +/-0.5 mm and heights +/-0.5 mm
//   MATCH    = read off pics/more/DSC07700 (the inside from straight above) and, for
//              heights along the right edge, DSC07706 and 707 (low views from the
//              right), after solving each photo's camera against the outline, the
//              screws and the vent slots (tools/photo_match.py, tools/rib_profile.py;
//              README, "Photo match"). About +/-0.2 mm, +/-0.3 near the sides and the
//              rear edge
//   EST      = derived from side/rear scans or shading, about +/-0.3..0.5 mm
//   GUESS    = placeholder to tune after a test print
//   PRINT nn = set or confirmed by fitting test print nn (README, "Prints")
// Print 01 (v3) sat below the chassis rim and was too bendy. v4 added what the photos
// seemed to show the real (injection-moulded) cover has: a stepped edge with a lip
// (wrong, see v8), tall screw bosses, the rear lugs and the inside walls and ribs.
// Print 02 (the v4 coupon) fitted
// at the rear lugs, stood about a layer proud and rode over the chassis rim at the
// front corner. v5 corrects the front corner radius, takes the lugs as the datum and
// adds part = "matrix": a plate of trial pieces that brackets what is still uncertain.
// Print 03 (that matrix) settled the corner radius, the edge height and the lugs, and
// every piece sat loose in the opening. v6 widens the outline, puts the heights on
// the layer grid, tapers the rear edge, makes the screw seats printable and adds
// part = "perimeter": the whole edge as a frame, to test all nine screws together.
// v7 moves the inside walls and ribs to where the new photos have them (up to 1.8 mm,
// most of it in Y) and rounds the rear corner of the frame left of the fan. Nothing
// that a print has tested changed. Print 04 was built from v6 and never printed.
// v8 takes the lip off again: the real cover's rim is flat, at one height along both
// sides and the front. Above it stand only the screw bosses, four short tabs on the
// sides and two at the front, and the front wall, which is set back from the edge
// and much taller than v7 had it. The ribs that run out to the rim end flush with it.
//
// Coordinates: X = width, 0 on the centreline. Y = depth, 0 at the device's rear
// face, front edge at about 144. Z = 0 is the flat outer face, +Z points out of the
// device (the view from +Z with +Y up is the device seen from below, front edge up).
// "Depth" below means distance below the flat outer face, into the device.

/* [Export] */
part = "cover";            // [cover, perimeter, coupon, matrix, section, section_x, plan_outline, plan_open, plan_blind, plan_screws, plan_feet, plan_ribs]
// outer face down on the bed; also drops the raised foot rings so the face sits flat
flip_for_printing = false;
show_device_outline = false;
section_y = 71.9;          // part = "section": X-Z profile cut at this Y
section_x = 60;            // part = "section_x": Z-Y profile cut at this X
// part = "coupon": only these [x0, y0, x1, y1] pieces of the cover, for a quick fit
// test. Default: an L of the right edge (three screws, rim with its tabs, ribs) and
// the rear edge as far as the second lug.
coupon_boxes = [[80, -1, 104, 145], [-52, -1, 104, 14]];

/* [Perimeter: part = "perimeter", prints 04 and 05] */
// The whole edge of the cover as a frame with the middle cut out: the rim on three
// sides with its tabs, the front wall, the rear edge with both lugs, all seven screw
// cups and the ribs that fall inside the band.
perimeter_w = 15;          // band width, from the seam
perimeter_r = 6;           // corner radius of the cut-out
perimeter_tag = "v8";      // sunk into the outer face at the rear: print number, and a letter per variant. Print 05 has 05A and 05B

/* [Matrix of trial pieces: part = "matrix", print 03] */
// Small pieces of the cover on one plate, each built with one value changed, plus
// two long strips. The id is sunk into the outer face of each piece. The table is
// further down (matrix_pieces). Print 03 was built from v5 (with the lip) and is kept
// as prints/03_matrix.stl: whatever the table does not set now follows this version.
matrix_only = "";          // "" = the whole plate; an id such as "R3" = that piece alone, where it sits on the cover
matrix_tag = "03";         // print number, added to the id on the two strips
gauge_r = [5.2, 5.7, 6.2, 6.7];            // R1..R4: front corner radius
gauge_seam = [3.7, 3.5, 3.3, 3.1, 2.9];    // H1..H5: seam_depth, the rest of the height stack moves with it (H2 = print 02)
gauge_lug = [3.75, 3.55, 3.35, 3.15];      // L1..L4: lug_axis_depth (L1 = print 02)
label_depth = 0.4;         // two layers
label_font = "Liberation Sans:style=Bold";

/* [Prototype simplifications] */
blind_dimples = false;     // the 234 slots that are closed on the real cover, as dimples
ssd_vent = false;          // open slots over the SSD (rows 12..14, X <= 0)
feet = false;              // foot pockets and raised rings
ribs_on = true;            // inside walls and ribs
rib_scale = 1.0;           // scales the height of all inside walls and ribs

/* [Fit - tune after test prints] */
// Gap between the printed outline and the seam. The seam is the edge of the real
// cover as it shows on the scan, and the opening in the chassis is wider than that:
// print 03 had 0.1 at the sides and 0.2 at the front, every piece sat loose with
// about 0.3 of gap at the front, and a strip with no gap at all was still loose.
// That puts the opening about 0.2 outside the seam at the sides and 0.1 at the
// front. Negative = the print is larger than the seam. The rear gets no gap: the
// two rear-face screws pull that edge against the chassis wall.
fit_gap = -0.10;           // PRINT 03  each side (expect about 0.1 of gap left)
fit_gap_front = 0;         // PRINT 03  front (the same)
fit_gap_rear = 0;          // PRINT 02
plate_t = 0.8;             // floor thickness; prints 01 and 02 confirmed this is about right
// The part is printed outer face down, so a level face inside it lands on a layer
// boundary. With 0.2 mm layers those are the even tenths: keep every depth below
// (and floor + rib height) on them. Print 03 had 3.3 and 3.1, half way between two
// boundaries, and the slicer printed 3.4 and 3.2. The first layer is 0.2 on the
// Bambu profiles, so 0.8, 2.0, 3.2 and 4.4 also fall on a boundary at 0.12 mm layers.

/* [Outline = seam between cover and chassis rim] */
cover_w = 204.6;           // MEASURED (device is 206.6 wide, rim about 1.0 per side)
y_rear = 0.6;              // MEASURED, faint seam, +/-0.3
y_front = 143.1;           // MEASURED, +/-0.2
// MEASURED front corner radius: 6.2 +/-0.4, fitted to the seam on the scan
// (tools/scan_corner.py). v4 had 3.7, and print 02 rode over the chassis rim there.
// PRINT 03: the piece with this value sat in the corner without play, the one with
// 6.7 looked slightly too round and the smaller ones rocked.
r_front = 6.2;
r_rear = 1.0;              // GUESS    rear corners are nearly square

/* [Flat field and chamfers (sides and front only, none at the rear)] */
field_w = 191.4;           // MEASURED crease to crease
field_y_front = 138.5;     // MEASURED front crease
r_field = 2.5;             // EST      crease corner radius
chamfer_rise = 2.0;        // EST      drop from flat field to cover edge (about 17 deg on the sides); 1.95 printed as 2.0

/* [Flat rim on the sides and the front] */
// Seen from outside inwards: the chamfer ends at the cover edge and a vertical seam
// wall goes on into the device. Its top is a flat rim, at one height along both sides
// and the front, and nothing runs along it: only the screw bosses and a few short
// tabs stand above it. (v4..v7 had a lip all the way round, a misreading of the first
// photos. The low views DSC07706, 707 and 710 show the flat rim, and the owner sees
// the same on the part.)
// The rim rests on a small ridge that runs round the inside of the chassis rim (seen
// on print 03), so the seam wall, seam_depth - chamfer_rise, decides whether the
// cover edge ends up level with the chassis.
// As printed with the lip, that resting face was at 3.6 on print 02 (about a layer
// proud) and on the print 03 gauges at 3.4 (level, or a little proud on the long
// strip), 3.2 (about right, perhaps a little low) and 3.0 (clearly low). The real
// cover sits a hair low.
edge_t = 1.3;              // GUESS  band thickness along Z at the edge (plate_t at the crease), at most the seam wall
seam_depth = 3.2;          // PRINT 03  rim top (photos: 3.2..3.5, chamfer_rise + a seam wall of 1.2..1.6)
rim_w = 1.2;               // MATCH  rim width from the printed outline; 1.0..1.3 on DSC07700, 706 and 707
// The photos cannot resolve the rim's outer top corner; its flat starts 0.2..0.35
// in from the seam. A 45 degree bevel of one layer stands in for that. 0 = square.
rim_bevel = 0.2;           // GUESS
// Tabs: thin walls standing on the rim with their outer face in the seam plane, two
// on each side and two at the front. They reach about as deep as the screw bosses
// and hold the cover sideways in the chassis, which must have a pocket for each
// (as it must for the bosses, which also run through the rim at full height): a tab
// that is off by more than that pocket's play keeps the cover from seating.
edge_tabs = true;          // false = bare rim, to tell a tab that binds from an edge that binds
tab_depth = 4.4;           // MATCH  +/-0.2  tab top (706, 707: 1.1..1.3 above the rim)
tab_t = 0.5;               // real 0.35..0.5; 0.5 is one print line of a 0.4 nozzle
side_tab_y = [[39.6, 46.2], [102.7, 108.6]];     // MATCH  +/-0.2  [from, to], the same on both sides
front_tab_x = [[-52.6, -45.0], [45.8, 53.2]];    // MATCH  +/-0.2  [from, to]; not mirror images

/* [Rear edge: plain low wall, no chamfer, no step] */
// PRINT 03: with the lugs at the height where the screws line up, the rear edge
// stood slightly proud, and the real cover's face slopes in a little to meet the
// chassis there. The outer face drops by rear_taper over the last rear_taper_run.
// One layer: face down it prints as a step half the run in from the edge, and that
// strip hangs one layer above the bed. It needs the support the chamfers need anyway
// (the slicer puts a single interface layer under it); without it the step fills in.
rear_taper = 0.2;          // GUESS  0 = none
rear_taper_run = 1.6;      // GUESS
rear_rim_depth = 2.0;      // PHOTO  +/-0.4 (real about 2.1)
rear_wall_t = 0.8;         // PHOTO
rear_inner_y = 3.3;        // PHOTO  centre of the second wall behind the rear edge
rear_ladder_x0 = 36.55;    // PHOTO  cross ribs between the two rear walls (+/-0.1 for X > 15)
rear_ladder_pitch = 9.3;   // PHOTO

/* [Screws: 7 from below] */
screw_pos = [              // MEASURED +/-0.3 (the rear pair's Y is the least certain)
    [-99.5, 3.25], [99.5, 3.25],
    [-100.05, 71.9], [100.05, 71.9],
    [-98.75, 139.45], [98.75, 139.45],
    [0, 140.8]];           // EST +/-0.4, hidden under the GPD seal sticker
screw_head_d = 3.3;        // MEASURED counterbore is about 3.0; +0.3 print clearance
// GUESS  clearance; the real hole looks about 1.7. Print 03 had 2.2 and the pieces
// could shift around the screw.
screw_hole_d = 2.0;
// The real cover has a tall cup at each screw: boss top about 1.0 above the rim,
// counterbore nearly all the way down, head seat only about 1.1 above the boss top.
// The boss runs through the rim at its full height, its outer side cut off by the
// cover's outer face. (Up to v7 the part of it outside the lip stopped at the rim.)
// As printed, the print 03 gauge that sat about right had the boss top at 4.2 and
// the seat at 3.0.
screw_pad_d = 4.6;         // PHOTO  boss diameter 4.4..4.6
boss_depth = 4.2;          // PRINT 03  boss top; MATCH agrees (706, 707: 4.2 +/-0.2). Too deep: cover stands proud at the screws
screw_seat_depth = 3.0;    // PRINT 03  head seat; PHOTO said 3.3..3.6. Shallower: screws reach less far
// Face down, the head seat is a ceiling over the recess, and a plain ring around
// the hole would be printed on air (print 03: ragged holes). Instead the first
// seat_bridge of the seat leaves a slot as wide as the hole, so its lines bridge
// the recess from wall to wall, the next seat_bridge closes the slot to a square,
// and the round hole starts above that. Set to the layer height, or thicker; 0 = plain ring.
seat_bridge = 0.2;

/* [Rear lugs for the two rear-face screws] */
// A stub cylinder lying on the rear rim, axis along Y, with a threaded insert in its
// rear end. The rear-face screws pass through the chassis wall into it.
rear_lugs = true;
// PRINT 02: both screws went straight in. These two are the datum for everything else.
lug_x = [-44.7, 6.8];
// screw axis below the flat outer face, from the rear scan. PRINT 03: at 3.75 the
// screws line up with the cover resting on the chassis; at 3.55 the holes sat too
// low. The rear edge then stands slightly proud, which rear_taper takes off.
lug_axis_depth = 3.75;
lug_d = 3.4;               // PHOTO  3.1..3.5
lug_len = 3.0;             // PHOTO  along Y, from the rear edge
lug_flare = 0.8;           // GUESS  the print's lug widens by this per side at its foot
lug_base_w = 7.0;          // GUESS  solid block between the rear walls under each lug
// PRINT 02  pilot for the original screw to cut its own thread in the plastic (the
// thread looks like M1.2..M1.6). About 2.0 instead takes the original brass insert.
lug_hole_d = 1.3;

/* [Vent field: 15 staggered rows of 5.5 x 1.9 slots] */
vent_rows = 15;            // MEASURED
vent_y0 = 29.25;           // MEASURED row 0 (rearmost) centre
vent_row_pitch = 2.984;    // MEASURED
vent_pitch_x = 6.053;      // MEASURED 23 slots on even rows, 22 on odd rows
slot_l = 5.5;              // MEASURED
slot_w = 1.9;              // MEASURED
blind_depth = 0.2;         // EST      slots that are not open are shallow dimples
fan_c = [39.34, 50.14];    // MEASURED centre of the open disc over the fan
fan_open_r = 20;           // MEASURED slots with centre inside this radius are open
fan_hub_blind_r = 0;       // GUESS    >0 makes slots over the fan hub blind
front_open_row0 = 12;      // MEASURED rows 12..14 are open for X <= 0 (over the SSD)

/* [Feet: stadium pockets with a raised ring around them] */
foot_pos = [[-74.7, 14.35], [74.7, 14.35], [-74.7, 128.7], [74.7, 128.7]]; // MEASURED +/-0.3
foot_pocket = [15.6, 6.4]; // MEASURED pocket size (rubber pad is about 14.8 x 5.5)
foot_pocket_depth = 0.6;   // GUESS    below the flat field (3 layers at 0.2)
foot_ring_h = 0.3;         // EST      raised ring height
foot_ring_crest = 1.5;     // EST      crest distance outside the pocket edge
foot_ring_outer = 3.2;     // EST      ring fades into the field here

/* [Inside walls and ribs] */
// Each entry is [x1, y1, x2, y2, height above the inside floor]. The top is level,
// so a rib that runs out over a chamfer band fades out there.
// Positions are MATCH unless a line says otherwise: wall centres from DSC07700,
// sampled at the level of each wall's top (a wall read at the wrong level shifts by
// up to 0.45 mm per mm of height near the sides). v6 had them from an older photo:
// the walls along X were up to 1.1 too far forward and the front wall 1.6.
// Heights. Most of the real cover's walls end at ONE level, the rim's (rim_h): the
// ribs that run out to the rim on both sides and, on the right half, the walls
// beside and behind the battery, around the fan and its outlet and in the rear
// corner grid. Where a line says rim_h that is MATCH: in DSC07701, 706 and 707 those
// tops run into each other and into the rim without a step (on the left by eye, from
// DSC07708). Only the front wall, the tabs and the screw bosses stand above the rim.
// The other heights are PHOTO: read from the width of a wall's shadow in one photo
// and built at about 75 % of that estimate, because a rib that is too tall keeps the
// cover from seating. The estimates are poor: where v8 could check them against the
// rim they were about 20 % low for walls along X and 40..80 % high for walls along Y.
// Not every rib of the real cover is here.
rib_t = 0.8;               // two perimeters; the real ribs are 0.45..0.65
rim_h = seam_depth - plate_t;  // a rib of this height is flush with the rim
// Wall along the front edge, on the front crease: the tallest thing on the cover's
// front half, 1.2 prouder than the rim (MATCH at its right end: top at depth 4.4
// +/-0.2 in 706 and 707; the same by eye along the rest in DSC07701..705). Short
// dividers, flush with the rim, tie it to the front edge. Between the first two
// dividers on the left it is low, with a 45 degree ramp down at each end (DSC07702
// and 703 through their cameras, which agree to about 0.3 on where the ramps are).
// The real wall also carries a few hooks on its top; they are not modelled (TODO.md).
front_inner_y = 138.5;
front_inner_h = 3.6;       // MATCH  v7 had 2.0
front_low_x = [-92.9, -82.8];  // PHOTO  +/-0.3  the low section: the wall is at full height up to the first and from the second
front_low_h = 1.4;         // PHOTO  +/-0.3
front_ladder_x = [-93.5, -82.6, -71.9, -61.2, -50.4, -39.7, -28.9, -18.2, -7.5,
                  7.5, 18.3, 29.0, 39.7, 50.4, 61.1, 71.8, 82.5, 89.2];
battery_y = 84.1;          // long wall behind the battery, the main stiffener along X
wall_x = 83.55;            // wall beside the battery, the main stiffener along Y
outlet_y = 65.1;           // wall on the rear side of the fan outlet
spine_x = 8.3;             // wall left of the fan
spine_y = 16.7;            // its rear end
left_x = -95.3;            // wall on the left chamfer crease
// curved wall around the fan: radius about fan_c shrinks from 36.6 (up to 35 deg
// from +X) to 35.95 (66 deg and beyond)
duct_r0 = 36.6;
duct_r1 = 35.95;
// frame left of the fan: its left wall, and the arc that joins that wall to the
// rear end of the spine
box_x = -22.2;
box_y = 35.5;              // the left wall turns into the arc here
box_c = [6.2, 46.8];
box_r = 30.3;
box_a = [202, 266];        // the arc, in degrees from +X about box_c

ribs_right = [
    // wall beside the battery and its cross ribs to the rim. The wall is level with
    // them where they meet (706, 707; +/-0.25 along its length). v7 had it at 2.6
    // from a shadow estimate of 3.3..3.8
    [wall_x, outlet_y, wall_x, front_inner_y, rim_h],
    [wall_x, 125.5, 101.3, 125.5, rim_h],
    [wall_x, 111.65, 101.3, 111.65, rim_h],
    [wall_x, 97.8, 101.3, 97.8, rim_h],
    [wall_x, battery_y, 101.3, battery_y, rim_h],
    // walls around the fan outlet, level with the ribs and walls they end in (706)
    [65.6, 75.3, 65.6, battery_y, rim_h],
    [75.7, outlet_y, 75.7, battery_y, rim_h],
    [92.25, outlet_y, 92.25, 75.6, rim_h],
    [72.5, outlet_y, 101.3, outlet_y, rim_h],
    [wall_x, 75.6, 101.3, 75.6, rim_h],
    // grid in the right rear corner; the ribs along X run out to the rim. They are
    // level along their length in 707, but only their rim end can be measured: +/-0.4
    // further in. The wall at 93.5 crosses them without a step (706); the one at 78.7
    // reads the same height in 700 against 706 and 707
    [78.7, 26.2, 78.7, outlet_y, rim_h],
    [93.5, 13.35, 93.5, outlet_y, rim_h],
    [78.7, 52.7, 101.3, 52.7, rim_h],
    [78.7, 40.0, 101.3, 40.0, rim_h],
    [78.7, 26.2, 101.3, 26.2, rim_h],
    [82.7, 13.35, 101.3, 13.35, rim_h],
    [82.7, 7.65, 99, 7.65, 1.6],
    [82.7, rear_inner_y, 82.7, 26.2, 1.8],
    [90.65, rear_inner_y, 90.65, 13.35, 1.2]];

ribs_mid = [
    // behind the battery. Right of X 12.9 it is level with the walls that end in it
    // and with its own continuation to the rim (701, 706, 707); v7 had 1.4 there from
    // a shadow estimate of 1.85. At 12.4..13.3 it ramps down to a low stretch that runs
    // on to the left past the spine: 0.65..0.9 lower by the ramp and the shadows in
    // 701, so about 1.6 tall (PHOTO +/-0.2), built a layer lower; v7 had 1.0
    [12.9, battery_y, wall_x, battery_y, rim_h],
    [-83.9, battery_y, 12.9, battery_y, 1.4],
    [-96.6, battery_y, -83.9, battery_y, 0.8],
    // spine and the frame next to it; too close to the camera axis to read a height.
    // The spine's front end looks flush with the low stretch behind the battery (701;
    // a step of 0.4 would be 4 px there), so it is built like that stretch (v7 had
    // 2.0, a guess); the frame is kept no taller
    [spine_x, spine_y, spine_x, battery_y, 1.4],
    [box_x, 59.6, spine_x, 59.6, 1.4],
    [box_x, box_y, box_x, 59.6, 1.4],
    [box_x, 48.6, spine_x, 48.6, 1.2],
    [box_x, 37.7, spine_x, 37.7, 1.2],
    [box_c[0] - sqrt(pow(box_r, 2) - pow(26.9 - box_c[1], 2)), 26.9, spine_x, 26.9, 1.2]];

ribs_left = [
    // rear half: wall on the chamfer crease with short ribs out to the
    // rim (positions +/-0.3: their tops lie on the chamfer and are hard to tell from
    // the shadow). Wall and ribs are flush with the rim in DSC07708
    [left_x, rear_inner_y, left_x, battery_y, rim_h],
    [-101.3, 77.6, left_x, 77.6, rim_h],
    [-101.3, 68.75, left_x, 68.75, rim_h],
    [-101.3, 57.7, left_x, 57.7, rim_h],
    [-101.3, 46.8, left_x, 46.8, rim_h],
    [-101.3, 36.2, left_x, 36.2, rim_h],
    [-101.3, 25.7, left_x, 25.7, rim_h],
    [-101.3, 15.0, left_x, 15.0, rim_h],
    // front half: everything here is low on the real cover (estimate 1.0..1.4), and the ribs
    // along X die out on the chamfer before they reach the rim, as in DSC07708. The
    // walls along Y are +/-0.3 (the side photos DSC07708 and 709 put -87.0 and -96.6
    // at the same place, but their cameras are only good to about 0.5)
    [-83.9, battery_y, -83.9, front_inner_y, 1.0],
    [-87.0, 98.65, -87.0, front_inner_y, 1.0],
    [-101.3, 98.65, -87.0, 98.65, 0.8],
    [-96.6, battery_y, -96.6, 98.65, 0.8],
    [-101.3, 109.5, -87.0, 109.5, 0.8],
    [-101.3, 120.2, -87.0, 120.2, 0.8],
    [-101.3, 131.1, -87.0, 131.1, 0.8]];

$fa = 4;
$fs = 0.3;
eps = 0.01;

// The matrix builds each piece with its own values of these (piece($r_front = 5.2),
// say); everywhere else they are the parameters above. $dz moves the whole height
// stack. $clip is a list of [x0, y0, x1, y1] boxes: features that cannot show in
// any of them are left out, which keeps the small pieces quick to build.
$r_front = r_front;
$gap_side = fit_gap;
$gap_front = fit_gap_front;
$dz = 0;
$lug_depth = lug_axis_depth;
$ribs = ribs_on;
$clip = undef;

function hw() = cover_w / 2 - $gap_side;     // half width of the printed outline
function yf() = y_front - $gap_front;
function ro() = $r_front - ($gap_side + $gap_front) / 2;
function sd() = seam_depth + $dz;
function td() = tab_depth + $dz;
function bd() = boss_depth + $dz;
function seat() = screw_seat_depth + $dz;
function et() = min(edge_t, sd() - chamfer_rise);
function in_clip(x0, y0, x1, y1) = is_undef($clip) ||
    len([for (b = $clip) if (x1 > b[0] && x0 < b[2] && y1 > b[1] && y0 < b[3]) 1]) > 0;
yr = y_rear + fit_gap_rear;
ring_h = flip_for_printing ? 0 : foot_ring_h;

// the seam between the cover and the chassis rim
module seam2d() {
    hull() for (sx = [-1, 1]) {
        translate([sx * (cover_w / 2 - $r_front), y_front - $r_front]) circle(r = $r_front);
        translate([sx * (cover_w / 2 - r_rear), y_rear + r_rear]) circle(r = r_rear);
    }
}

// the printed outline: the seam less the fit gaps
module outline2d() {
    hull() for (sx = [-1, 1]) {
        translate([sx * (hw() - ro()), yf() - ro()]) circle(r = ro());
        translate([sx * (hw() - r_rear), yr + r_rear]) circle(r = r_rear);
    }
}

// the printed outline moved in by d on the sides and the front (out for d < 0), run
// out past the rear edge
module inset2d(d) {
    offset(delta = -d) outline2d();
    translate([-(hw() - d), yr - 2]) square([2 * (hw() - d), r_rear + abs(d) + 3]);
}

module field2d() {
    hull() {
        for (sx = [-1, 1]) translate([sx * (field_w / 2 - r_field), field_y_front - r_field]) circle(r = r_field);
        translate([-field_w / 2, yr]) square([field_w, eps]);
    }
}

// solid whose top is the outer surface: flat field lofted down to the outline
module envelope(extra = 12, grow = 0) {
    hull() {
        translate([0, 0, -eps / 10]) linear_extrude(eps / 10) offset(delta = grow) field2d();
        translate([0, 0, -chamfer_rise - extra]) linear_extrude(extra) offset(delta = grow) outline2d();
    }
}

// floor plus chamfer bands; the bands thicken from plate_t at the crease to edge_t
module shell() {
    difference() {
        envelope();
        // grown a hair so its walls are not coplanar with the outer ones
        hull() {
            translate([0, 0, -plate_t - eps / 10]) linear_extrude(eps / 10) offset(delta = eps) field2d();
            translate([0, 0, -chamfer_rise - et() - 20]) linear_extrude(20) offset(delta = eps) outline2d();
        }
    }
}

module rim2d(w = rim_w) {
    difference() {
        outline2d();
        inset2d(w);
    }
}

// seam wall along the sides and the front; its top is the rim
module frame() {
    intersection() {
        envelope();
        translate([0, 0, -sd()]) linear_extrude(sd()) rim2d();
    }
}

// Everything inside the outline down to the rim top, less the bevel on the rim's
// outer top corner. Its walls are the envelope's own (the same polygon), so that the
// bevel starts on the corners the wall already has.
module rim_keep() {
    b = rim_bevel;
    hull() {
        translate([0, 0, -sd() + b]) linear_extrude(sd() - b + 1) inset2d(0);
        translate([0, 0, -sd()]) linear_extrude(eps) inset2d(b);
    }
}

module tabs2d() {
    intersection() {
        rim2d(tab_t);
        union() {
            for (sx = [-1, 1], y = side_tab_y) if (in_clip(sx * hw() - 1, y[0], sx * hw() + 1, y[1]))
                translate([sx * hw() - 1.5, y[0]]) square([3, y[1] - y[0]]);
            for (x = front_tab_x) if (in_clip(x[0], yf() - 1, x[1], yf() + 1))
                translate([x[0], yf() - 1.5]) square([x[1] - x[0], 3]);
        }
    }
}

// the tabs that stand on the rim
module tabs() {
    if (edge_tabs) intersection() {
        envelope();
        translate([0, 0, -td()]) linear_extrude(td()) tabs2d();
    }
}

module seg2d(a, b, t = rib_t) {
    d = b - a;
    translate(a) rotate(atan2(d[1], d[0])) translate([-t / 2, -t / 2]) square([norm(d) + t, t]);
}

// two low walls along the rear edge with cross ribs between them
module rear_frame() {
    h = rear_rim_depth;
    if (in_clip(-hw(), yr - 1, hw(), rear_inner_y + rib_t)) intersection() {
        envelope();
        translate([0, 0, -h]) linear_extrude(h - eps) {
            intersection() {
                outline2d();
                translate([-hw(), yr - 1]) square([2 * hw(), 1 + rear_wall_t]);
            }
            seg2d([-(hw() - 2.5), rear_inner_y], [hw() - 2.5, rear_inner_y]);
            for (k = [-16 : 8]) let(x = rear_ladder_x0 + k * rear_ladder_pitch)
                if (abs(x) < hw() - 4 && in_clip(x - rib_t, yr, x + rib_t, rear_inner_y))
                    seg2d([x, yr + rear_wall_t / 2], [x, rear_inner_y]);
            if (rear_lugs) for (x = lug_x) if (lug_shows(x))
                translate([x - lug_base_w / 2, yr]) square([lug_base_w, rear_inner_y + rib_t / 2 - yr]);
        }
    }
}

function duct_r(a) = duct_r0 + (duct_r1 - duct_r0) * min(1, max(0, (a - 35) / 31));
function duct_pt(a) = fan_c + duct_r(a) * [cos(a), sin(a)];
// from the outlet wall round to the battery wall
duct_a0 = asin((outlet_y - fan_c[1]) / duct_r0);
duct_a1 = asin((battery_y - fan_c[1]) / duct_r1);
duct_n = 12;
ribs_duct = [for (i = [0 : duct_n - 1])
    let(a = duct_pt(duct_a0 + (duct_a1 - duct_a0) * i / duct_n),
        b = duct_pt(duct_a0 + (duct_a1 - duct_a0) * (i + 1) / duct_n))
    [a[0], a[1], b[0], b[1], rim_h]];
box_n = 10;
box_pts = concat(
    [[box_x, box_y]],
    [for (i = [1 : box_n]) let(a = box_a[0] + (box_a[1] - box_a[0]) * i / box_n) box_c + box_r * [cos(a), sin(a)]],
    [[spine_x, spine_y]]);
ribs_box = [for (i = [0 : box_n]) [box_pts[i][0], box_pts[i][1], box_pts[i + 1][0], box_pts[i + 1][1], 1.4]];
// the front wall in three stretches, then the dividers. The tall stretches stop
// rib_t / 2 short of the low section: front_ramp() makes their ends. The low stretch
// starts under them.
ribs_front = concat(
    [[-96.8, front_inner_y, front_low_x[0] - rib_t, front_inner_y, front_inner_h],
     [front_low_x[0] - 1.5 * rib_t, front_inner_y, front_low_x[1] + 1.5 * rib_t, front_inner_y, front_low_h],
     [front_low_x[1] + rib_t, front_inner_y, 96.8, front_inner_y, front_inner_h]],
    [for (x = front_ladder_x) [x, front_inner_y, x, y_front - rim_w / 2, rim_h]]);
all_ribs = concat(ribs_right, ribs_duct, ribs_mid, ribs_box, ribs_left, ribs_front);

module ribs2d() {
    for (p = all_ribs) seg2d([p[0], p[1]], [p[2], p[3]]);
}

function rib_shows(p) = in_clip(min(p[0], p[2]) - rib_t, min(p[1], p[3]) - rib_t,
                                max(p[0], p[2]) + rib_t, max(p[1], p[3]) + rib_t);

// Where the front wall comes down to its low section: 45 degrees, from x towards
// s (1 = +X, -1 = -X). It laps over the end of the tall stretch, so that the two do
// not have to meet at one X, and is built from the same seg2d, which puts its sides
// in the wall's sides.
module front_ramp(x, s) {
    hi = front_inner_h * rib_scale;
    lo = front_low_h * rib_scale;
    // seg2d adds rib_t / 2 at each end
    back = x - s * 2 * rib_t;
    top = x - s * rib_t / 2;
    foot = x + s * (hi - lo - rib_t / 2);
    if (hi > lo && rib_shows([min(back, foot), front_inner_y, max(back, foot), front_inner_y])) hull() {
        translate([0, 0, -plate_t - hi]) linear_extrude(eps)
            seg2d([min(back, top), front_inner_y], [max(back, top), front_inner_y]);
        translate([0, 0, -plate_t - lo]) linear_extrude(0.2)
            seg2d([min(back, foot), front_inner_y], [max(back, foot), front_inner_y]);
    }
}

module ribs() {
    if ($ribs && rib_scale > 0) intersection() {
        envelope();
        union() {
            for (p = all_ribs) if (rib_shows(p)) translate([0, 0, -plate_t - p[4] * rib_scale])
                linear_extrude(plate_t + p[4] * rib_scale - eps) seg2d([p[0], p[1]], [p[2], p[3]]);
            front_ramp(front_low_x[0], 1);
            front_ramp(front_low_x[1], -1);
        }
    }
}

function screw_shows(p) = in_clip(p[0] - screw_pad_d, p[1] - screw_pad_d, p[0] + screw_pad_d, p[1] + screw_pad_d);

module screw_bosses() {
    intersection() {
        envelope();
        for (p = screw_pos) if (screw_shows(p))
            translate([p[0], p[1], -bd()]) cylinder(d = screw_pad_d, h = bd() + 1);
    }
}

// The outward direction at the nearest stretch of the seam along the sides and the
// front. In a front corner it follows the arc.
function seam_c(p) = [sign(p[0]) * (cover_w / 2 - $r_front), y_front - $r_front];
function in_corner(p) = abs(p[0]) > cover_w / 2 - $r_front && p[1] > y_front - $r_front;
function seam_dir(p) =
    in_corner(p) ? ([p[0], p[1]] - seam_c(p)) / norm([p[0], p[1]] - seam_c(p))
                 : (cover_w / 2 - abs(p[0]) < y_front - p[1] ? [sign(p[0]), 0] : [0, 1]);

module screw_cuts() {
    for (p = screw_pos) if (screw_shows(p)) translate([p[0], p[1], 0]) {
        translate([0, 0, -20]) cylinder(d = screw_hole_d, h = 40);
        translate([0, 0, -seat()]) cylinder(d = screw_head_d, h = 10);
        // bridged head seat: a slot pointing at the seam, then a square (see seat_bridge).
        // Recess, slot, square and hole are nested a hair inside one another, so that
        // no two of their walls nearly coincide.
        if (seat_bridge > 0) rotate(atan2(seam_dir(p)[1], seam_dir(p)[0])) {
            translate([0, 0, -seat() - seat_bridge]) linear_extrude(seat_bridge + eps) intersection() {
                circle(d = screw_head_d - 4 * eps);
                square([screw_head_d, screw_hole_d + 4 * eps], center = true);
            }
            translate([0, 0, -seat() - 2 * seat_bridge]) linear_extrude(seat_bridge + eps)
                square(screw_hole_d + 2 * eps, center = true);
        }
    }
}

function lug_shows(x) = in_clip(x - lug_base_w / 2 - 1, yr - 1, x + lug_base_w / 2 + 1, yr + lug_len + 1);

module lugs() {
    if (rear_lugs) for (x = lug_x) if (lug_shows(x)) translate([x, yr, 0]) hull() {
        translate([0, 0, -$lug_depth]) rotate([-90, 0, 0]) cylinder(d = lug_d, h = lug_len);
        translate([-lug_d / 2 - lug_flare, 0, -rear_rim_depth - eps]) cube([lug_d + 2 * lug_flare, lug_len, eps]);
    }
}

module lug_cuts() {
    if (rear_lugs) for (x = lug_x) if (lug_shows(x)) translate([x, yr - 1, -$lug_depth]) rotate([-90, 0, 0])
        cylinder(d = lug_hole_d, h = lug_len + 2, $fn = 16);
}

// wedge off the outer face along the rear edge (profile in Y-Z, extruded along X)
module rear_taper_cut() {
    if (rear_taper > 0 && in_clip(-hw(), yr - 1, hw(), yr + rear_taper_run))
        translate([-hw() - 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(2 * hw() + 2) polygon([
            [yr + rear_taper_run, 0], [yr - 1, -rear_taper * (1 + 1 / rear_taper_run)],
            [yr - 1, 1], [yr + rear_taper_run, 1]]);
}

function slot_n(r) = (r % 2 == 0) ? 23 : 22;
function slot_x(r, j) = (j - (slot_n(r) - 1) / 2) * vent_pitch_x;
function slot_y(r) = vent_y0 + r * vent_row_pitch;
function slot_open(r, j) =
    let(d = norm([slot_x(r, j), slot_y(r)] - fan_c))
    (d <= fan_open_r && d >= fan_hub_blind_r) || (ssd_vent && r >= front_open_row0 && slot_x(r, j) <= eps);

module slot2d() {
    hull() for (s = [-1, 1]) translate([s * (slot_l - slot_w) / 2, 0]) circle(d = slot_w, $fn = 16);
}

module slots2d(open) {
    for (r = [0 : vent_rows - 1], j = [0 : slot_n(r) - 1])
        if (slot_open(r, j) == open && in_clip(slot_x(r, j) - slot_l, slot_y(r) - slot_w, slot_x(r, j) + slot_l, slot_y(r) + slot_w))
            translate([slot_x(r, j), slot_y(r)]) slot2d();
}

module stadium2d(size, grow = 0) {
    r = size[1] / 2 + grow;
    hull() for (s = [-1, 1]) translate([s * (size[0] - size[1]) / 2, 0]) circle(r = r);
}

module foot_rings() {
    if (feet && ring_h > 0) for (p = foot_pos) translate([p[0], p[1], 0]) hull() {
        translate([0, 0, -eps]) linear_extrude(eps) stadium2d(foot_pocket, foot_ring_outer);
        translate([0, 0, ring_h - eps]) linear_extrude(eps) stadium2d(foot_pocket, foot_ring_crest);
    }
}

// the pocket is embossed in the real part: keep full plate thickness under it
module foot_bosses() {
    if (feet) for (p = foot_pos) translate([p[0], p[1], -foot_pocket_depth - plate_t])
        linear_extrude(foot_pocket_depth + plate_t - eps) stadium2d(foot_pocket, plate_t);
}

module foot_cuts() {
    if (feet) for (p = foot_pos) translate([p[0], p[1], 0]) {
        translate([0, 0, -foot_pocket_depth]) linear_extrude(foot_pocket_depth + ring_h + 1) stadium2d(foot_pocket);
        // inner flank of the raised ring
        if (ring_h > 0) hull() {
            linear_extrude(eps) stadium2d(foot_pocket);
            translate([0, 0, ring_h]) linear_extrude(eps) stadium2d(foot_pocket, foot_ring_crest - 0.3);
        }
    }
}

module cover() {
    assert(sd() >= chamfer_rise + 0.6, "seam_depth: under 0.6 of seam wall left below the chamfer");
    assert(rim_bevel >= 0 && rim_bevel < min(rim_w, sd() - chamfer_rise), "rim_bevel: larger than the rim");
    assert(!edge_tabs || sd() + 0.4 <= td(), "tab_depth: the tabs have no height above the rim");
    assert(seat() + 2 * seat_bridge + 0.6 <= bd(), "screw_seat_depth: no material left under the screw heads");
    difference() {
        union() {
            // bosses and tabs run through the rim's bevel
            if (rim_bevel > 0) intersection() {
                union() {
                    shell();
                    frame();
                }
                rim_keep();
            } else {
                shell();
                frame();
            }
            rear_frame();
            ribs();
            screw_bosses();
            lugs();
            tabs();
            foot_rings();
            foot_bosses();
        }
        screw_cuts();
        lug_cuts();
        rear_taper_cut();
        foot_cuts();
        translate([0, 0, -plate_t - 1]) linear_extrude(plate_t + 2) slots2d(true);
        if (blind_dimples) translate([0, 0, -blind_depth]) linear_extrude(blind_depth + 1) slots2d(false);
    }
}

// label = [x, y, angle, size, text], sunk into the outer face
module label_cut(label) {
    translate([label[0], label[1], -label_depth]) linear_extrude(label_depth + 1)
        rotate(label[2]) text(label[4], size = label[3], font = label_font, halign = "center", valign = "center");
}

// the part of the cover inside the boxes, with an optional label
module piece(boxes, label = undef) {
    $clip = boxes;
    difference() {
        intersection() {
            cover();
            for (b = boxes) translate([b[0], b[1], -20]) cube([b[2] - b[0], b[3] - b[1], 40]);
        }
        if (!is_undef(label)) label_cut(label);
    }
}

module coupon() {
    piece(coupon_boxes);
}

// Prints 04 and 05: a band perimeter_w wide all the way round, the middle cut out
module perimeter() {
    x0 = cover_w / 2 - perimeter_w;
    y0 = y_rear + perimeter_w;
    y1 = y_front - perimeter_w;
    $clip = [[-cover_w / 2 - 2, y_rear - 2, -x0, y_front + 2], [x0, y_rear - 2, cover_w / 2 + 2, y_front + 2],
             [-x0, y_rear - 2, x0, y0], [-x0, y1, x0, y_front + 2]];
    difference() {
        cover();
        translate([0, 0, -20]) linear_extrude(40) offset(r = perimeter_r)
            translate([-x0 + perimeter_r, y0 + perimeter_r]) square([2 * (x0 - perimeter_r), y1 - y0 - 2 * perimeter_r]);
        label_cut([-19, 9.4, 0, 6, perimeter_tag]);
    }
}

// Print 03. One row per piece: id, boxes, where its rear left corner goes on the
// plate, label [x, y, angle, size] on the cover, then the values it is built with.
// Anything not given is the default, so a gauge differs from the defaults in one
// value only. The gauges have no ribs: they test the edge alone, the strips test
// it with everything inside.
function row(id, boxes, at, label, text = undef, r = r_front, gap_side = fit_gap, gap_front = fit_gap_front,
             seam = seam_depth, lug = lug_axis_depth, ribs = ribs_on) =
    [id, boxes, at, concat(label, [is_undef(text) ? id : text]), r, gap_side, gap_front, seam - seam_depth, lug, ribs];
matrix_pieces = concat(
    // A: right edge and rear edge as in print 02, at the defaults
    // B: the mirror image on the left, with the full correction: no gap, another 0.2 lower
    [row("A", [[80, -1, 104, 145], [-52, -1, 104, 14]], [0, 0], [89.6, 105.7, 90, 6], text = str("A ", matrix_tag)),
     row("B", [[-104, -1, -84, 145], [-104, -1, 14, 14]], [0, 17.4], [-89.9, 105.7, 90, 6], text = str("B ", matrix_tag),
         gap_side = 0, gap_front = 0, seam = 3.1, lug = 3.35)],
    // rear edge with both lugs
    [for (i = [0 : len(gauge_lug) - 1])
        row(str("L", i + 1), [[-52, -1, 14, 15]], [24, 35 + 18 * i], [-19, 9.4, 0, 6], lug = gauge_lug[i])],
    // front centre screw
    [row("F1", [[-10, 128, 10, 145]], [97, 35], [0, 133.3, 0, 5], ribs = false)],
    // front right corner
    [for (i = [0 : len(gauge_r) - 1])
        row(str("R", i + 1), [[84.5, 123, 104, 145]], [24 + 22.8 * i, 108], [90.1, 130.8, 0, 5], r = gauge_r[i], ribs = false)],
    // right edge at the middle screw
    [for (i = [0 : len(gauge_seam) - 1])
        row(str("H", i + 1), [[86, 61, 104, 83]], [24 + 21.3 * i, 134], [90.9, 72, 90, 5], seam = gauge_seam[i], ribs = false)]);

// rear left corner of a piece, on the cover
function piece_min(boxes) = [max(min([for (b = boxes) b[0]]), -cover_w / 2), max(min([for (b = boxes) b[1]]), y_rear)];

module matrix() {
    for (m = matrix_pieces) if (matrix_only == "" || matrix_only == m[0])
        translate(matrix_only == "" ? m[2] - piece_min(m[1]) : [0, 0])
            piece(m[1], m[3], $r_front = m[4], $gap_side = m[5], $gap_front = m[6], $dz = m[7], $lug_depth = m[8], $ribs = m[9]);
}

// chassis rim around the cover, preview only
module device_outline() {
    %translate([0, 0, -chamfer_rise - 1]) linear_extrude(1) difference() {
        hull() for (sx = [-1, 1]) {
            translate([sx * (102.3 - r_front), 143.1 - r_front]) circle(r = r_front + 1);
            translate([sx * 102.8, 0.4]) circle(r = 0.5);
        }
        seam2d();
    }
}

module oriented() {
    if (flip_for_printing) rotate([180, 0, 0]) children();
    else children();
}

if (part == "cover") {
    oriented() cover();
    if (show_device_outline && !flip_for_printing) device_outline();
} else if (part == "perimeter") {
    oriented() perimeter();
} else if (part == "coupon") {
    oriented() coupon();
} else if (part == "matrix") {
    oriented() matrix();
} else if (part == "section") {
    projection(cut = true) rotate([-90, 0, 0]) translate([0, -section_y, 0]) cover();
} else if (part == "section_x") {
    projection(cut = true) rotate([0, 90, 0]) translate([-section_x, 0, 0]) cover();
} else if (part == "plan_outline") {
    // the plan views show the real cover: the seam, not the printed outline
    difference() { seam2d(); field2d(); }
} else if (part == "plan_open") {
    slots2d(true);
} else if (part == "plan_blind") {
    slots2d(false);
} else if (part == "plan_screws") {
    for (p = screw_pos) translate([p[0], p[1]]) circle(d = screw_head_d);
} else if (part == "plan_feet") {
    for (p = foot_pos) translate([p[0], p[1]]) difference() {
        stadium2d(foot_pocket, foot_ring_outer);
        stadium2d(foot_pocket);
    }
} else if (part == "plan_ribs") {
    // inside structure in plan, to lay over a photo of the real cover's inside
    ribs2d();
    for (p = screw_pos) translate([p[0], p[1]]) circle(d = screw_pad_d);
    rim2d();
    if (edge_tabs) offset(delta = 0.3) tabs2d();    // drawn fatter than they are, to stand out from the rim
    seg2d([-(hw() - 2.5), rear_inner_y], [hw() - 2.5, rear_inner_y]);
    if (rear_lugs) for (x = lug_x) translate([x - lug_d / 2, yr]) square([lug_d, lug_len]);
}
