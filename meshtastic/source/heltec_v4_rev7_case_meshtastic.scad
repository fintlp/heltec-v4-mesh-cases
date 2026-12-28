// =====================================================================
//  Upright desk / shelf case for Heltec WiFi LoRa 32 V4.3 + L76K GPS
//  Version 3: screwless, sturdier, detachable base
//  Rev 4: window 1.2 mm left, USB-C opening 0.7 mm lower and wider,
//         snap fingers at the left board corners behind PRG / RST
//  Rev 5: bigger finger noses reaching toward the buttons, rigid end stops
//         at both right board corners (USB plug can no longer push the board),
//         SMA jack moved right next to the GPS bay so a 9 cm pigtail reaches
//  Rev 6: labels in Inter, P / R next to the keys;
//         buttons are separate plunger keys (no pins, no spring arms), rear
//         frame without top bar and with only 1.4 mm overhang (no supports),
//         bigger bold label, base printed on its front face
//  Rev 7: P key 1.5 mm proud, R key flush; tighter lid groove (0.55 mm)
//         and bigger lid detents; shallower GPS shelf; base click notch
//         moved clear of the lid groove; P / R 4.5 mm; white letter inlay
//         part for multi-colour printing; chamfered key holes
//  Rev 8: technical markings "MT 868" / "MC 868" instead of project names;
//         optional base as wide as the case, with a shadow gap at the joint;
//         stiffer snap fingers behind P and R (they take the key force)
//
//  - USB-C power from the left side, no battery
//  - SMA bulkhead on top (left) for the straight kit antenna
//  - GPS module lies flat in the top bay (right, above the GNSS socket),
//    patch antenna facing up; frame shelf with an opening underneath
//  - Board clicks in: four flexing beams with ramped lips hold it
//  - Back lid slides down into side grooves, two click detents, pull tab
//  - Base plate slides on from the front (dovetail) and clicks in;
//    groove and latch are hidden under the case when mounted
//
//  Coordinates (seen from the front):
//    X = left -> right, Y = front -> back (0 = inside of front wall),
//    Z = bottom -> top (0 = inside of bottom wall)
//
//  part  = "body" | "inlay" | "lid" | "base" | "key_prg" | "key_rst" | "assembly"
//  label = "MT 868" | "MC 868" (or any short text)
//  Font: Inter Bold must be installed for the labels.
//  Print: body face down (front on the bed), lid flat (outside down),
//         base standing on its front face, keys upright. No supports.
//         PETG, 0.2 mm, 4 walls. See README for the full settings.
// =====================================================================

part  = "assembly";
label = "MT 868";           // technical marking, any short text (e.g. "MT 915", "NODE 1")
label_size = 4;
label_font = "Inter:style=Bold";     // rev 6: Inter
key_label_size = 4.5;                // "P" and "R" next to the keys

// ---------- values to check with calipers ----------
pcb_l        = 51.7;   // board length (USB end to antenna end)
pcb_w        = 25.4;   // board width
pcb_t        = 1.56;   // PCB thickness (Heltec STEP model; the click beams depend on this)
front_stack  = 4.8;    // PCB top face -> front of OLED bracket / screw heads
back_stack   = 5.0;    // PCB bottom face -> tallest part on the back side
btn_h        = 2.5;    // PCB top face -> top of the PRG / RST buttons (STEP model)
usb_h        = 3.2;    // USB-C receptacle height above PCB top face
usb_y        = 12.7;   // USB-C centre from the PRG-side edge (Heltec STEP model: centred)
oled_cx      = 31.2;   // OLED active area centre from USB end
oled_cy      = 11.6;   //   ... and from PRG-side edge
win_w        = 24;
win_h        = 13;
btn_prg      = [3.43, 4.79];   // from USB end / PRG-side edge (Heltec STEP model)
btn_rst      = [3.43, 20.61];

// ---------- GPS bay and antenna ----------
gps_bay_w    = 36;
gps_bay_h    = 11;
gps_shelf_d  = 15;   // rev 7: was 21 (int_d - 3); shorter path for the GPS cable
sma_d        = 7.3;    // rev 6: 6.6 came out tight and oval

// ---------- general ----------
tol     = 0.3;
wall    = 3.0;     // side walls
wall_tb = 3.0;     // top wall
wall_b  = 5.6;     // bottom wall (holds the dovetail groove)
wf      = 2.6;     // front wall
tongue_t = 1.4;    // flexure button thickness
r_out   = 2.0;

// lid
lid_t   = 2.4;
lid_gap = 0.55;    // groove clearance in Y (rev 5: 0.4 too tight, rev 6: 0.8 rattled)
gd      = 1.4;     // groove depth into the walls
rf      = 2.0;     // rear frame thickness behind the lid
tab_h   = 2.5;     // pull tab above the top

// dovetail base
rail_top = 34;     // rail width where it meets the body
rail_h   = 3.0;
rail_ang = 40;     // flank angle from vertical (<= 45 prints without support)
base_t   = 7.0;
base_side = 0;     // rev 8: as wide as the case (was 6)
gap_h    = 1.0;    // rev 8: shadow gap round the foot's top edge, height
gap_d    = 1.5;    //        and depth, so the joint shows from the front
base_back = 22;
dv_clr   = 0.25;

// ---------- derived layout ----------
gap_l  = 3;  gap_r = 9;  gap_b = 3;
bx0 = gap_l;  bz0 = gap_b;
y_pcb_top  = front_stack + 0.4;
y_pcb_back = y_pcb_top + pcb_t;
int_w  = gap_l + pcb_l + gap_r;
int_d  = 24;
shelf_t  = 2.0;
shelf_z0 = bz0 + pcb_w + 3.0;
int_h  = shelf_z0 + shelf_t + gps_bay_h;
gps_x0  = int_w - gps_bay_w;
sma_pos = [bx0 + oled_cx - win_w/2, int_d/2];     // antenna axis on the window's left edge
y_back  = int_d + lid_t + lid_gap + rf;          // outer back face of the body
rail_bot = rail_top + 2 * rail_h * tan(rail_ang);

function bxz(p) = [bx0 + p[0], bz0 + pcb_w - p[1]];

pad_x = [[14, 20], [40, 46]];
end_clr = 0.15;          // clearance at the board ends (X)
pcb_shoulder = 47.88;    // full-width length of the board (STEP model)
pad_w = 2.2;

$fn = 48;

// ---------------------------------------------------------------------
module rbox(x0, x1, z0, z1, y0, y1, r) {
    hull() for (x = [x0 + r, x1 - r], z = [z0 + r, z1 - r])
        translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(r = r, h = y1 - y0);
}

module outer_shell() { rbox(-wall, int_w + wall, -wall_b, int_h + wall_tb, -wf, y_back, r_out); }

// ---------- front details ----------
// Round button: a 6 mm disc freed by a full ring slot, carried by a hidden
// spring arm behind the front wall (anchored 9 mm to the right).
btn_d = 6;  btn_slot = 0.7;  arm_l = 9;  arm_t = 1.0;  arm_gap = 0.3;
module button_cut(p) {
    c = bxz(p);
    translate([c[0], 0.01, c[1]]) rotate([90, 0, 0])
        difference() { cylinder(d = btn_d + 2*btn_slot, h = wf + 0.02); translate([0,0,-1]) cylinder(d = btn_d, h = wf + 2); }
}
rst_sink = 0.0;     // rev 7: reset key flush with the front (was 0.6 below)
// ---- Plunger keys (rev 6) ----
// A key is a separate part: a 5 mm round shaft through a 5.4 mm hole in the
// front wall, a flange behind the wall that stops it from falling out, and a
// 45 degree cone down to a 3 mm stem that rests 0.2 mm above the switch.
// Printed standing on the stem, so there are no small pins or holes anywhere.
// PRG: convex dome (ET 66), 1.0 mm proud. RST: flat, 0.6 mm below the surface.
key_d = 5.0;  key_hole_d = 5.4;  key_flange_d = 6.7;  key_stem_d = 3.0;
key_flange_t = 0.65;  key_gap = 0.2;
key_dome = 0.6;  key_proud = 0.9;            // rev 7: PRG cylinder 0.9 proud + 0.6 dome = 1.5
function key_y_contact() = y_pcb_top - btn_h - key_gap;   // stem end (case Y)
module key_hole(p) {
    c = bxz(p);
    translate([c[0], -wf - 0.01, c[1]]) rotate([-90, 0, 0]) cylinder(d = key_hole_d, h = wf + 0.02, $fn = 64);
    // rev 7: 0.3 mm chamfer at the front, so the hole stays open without
    // elephant foot compensation (needed off for the letter inlay)
    translate([c[0], -wf - 0.01, c[1]]) rotate([-90, 0, 0]) cylinder(d1 = key_hole_d + 0.6, d2 = key_hole_d, h = 0.31, $fn = 64);
}
// key in its own print coordinates: z = 0 at the stem end, +z toward the user
module key_part(prg = true) {
    yc = key_y_contact();
    cone_h = (key_flange_d - key_stem_d) / 2;          // 45 degrees
    z_wall = yc;                                       // inner face of the front wall (case Y = 0)
    z_top  = yc + wf + (prg ? key_proud : -rst_sink);
    R = ((key_d/2)*(key_d/2) + key_dome*key_dome) / (2*key_dome);
    union() {
        cylinder(d1 = key_stem_d, d2 = key_flange_d, h = cone_h, $fn = 64);
        translate([0, 0, cone_h - 0.01]) cylinder(d = key_flange_d, h = z_wall - cone_h + 0.01, $fn = 64);
        translate([0, 0, z_wall - 0.01]) cylinder(d = key_d, h = z_top - z_wall + 0.01, $fn = 64);
        if (prg) translate([0, 0, z_top - 0.01]) intersection() {
            cylinder(d = key_d, h = key_dome + 0.01, $fn = 96);
            translate([0, 0, key_dome - R]) sphere(r = R, $fn = 160);
        }
    }
}
module key_installed(p, prg) {
    c = bxz(p);
    translate([c[0], key_y_contact(), c[1]]) rotate([90, 0, 0]) key_part(prg);
}
// PRG: separate convex cap (ET 66 style), printed dome up, pressed onto a pin
cap_seat = 1.0;     // recess depth in the disc = flat base of the cap
cap_dome = 0.6;     // dome height above the front face
cap_pin  = 1.8;     // pin on the disc
cap_d    = btn_d - 0.2;
module button_disc_seated(p) {
    c = bxz(p);
    translate([c[0], 0, c[1]]) rotate([90, 0, 0]) cylinder(d = btn_d, h = wf - cap_seat);
}
module prg_cap_part() {             // modelled standing on z = 0, dome up
    R = ((cap_d/2)*(cap_d/2) + cap_dome*cap_dome) / (2*cap_dome);
    difference() {
        union() {
            // one solid: cylinder up to the dome, intersected with the dome sphere
            intersection() {
                cylinder(d = cap_d, h = cap_seat - 0.05 + cap_dome, $fn = 96);
                translate([0, 0, cap_seat - 0.05 + cap_dome - R]) sphere(r = R, $fn = 160);
            }
        }
        translate([0, 0, -0.01]) cylinder(d = cap_pin + 0.25, h = cap_seat + 0.1, $fn = 32);
    }
}
module prg_cap_installed() {
    c = bxz(btn_prg);
    translate([c[0], -wf + cap_seat, c[1]]) rotate([90, 0, 0]) translate([0, 0, 0.05]) prg_cap_part();
}
module button_disc(p) {
    c = bxz(p);
    sink = (p == btn_rst) ? rst_sink : 0;
    translate([c[0], 0, c[1]]) rotate([90, 0, 0]) cylinder(d = btn_d, h = wf - sink);
}
module button_nub(p) {
    c = bxz(p);
    // stem from the disc to the arm, the arm, its anchor, and the nub
    translate([c[0], -0.01, c[1]]) rotate([-90, 0, 0]) cylinder(d = 3, h = arm_gap + 0.02);
    translate([c[0] - 1.5, arm_gap, c[1] - 1.5]) cube([arm_l + 1.5, arm_t, 3]);
    translate([c[0] + arm_l - 2, -0.01, c[1] - 1.5]) cube([2, arm_gap + arm_t + 0.01, 3]);
    translate([c[0], arm_gap + arm_t - 0.01, c[1]]) rotate([-90, 0, 0])
        cylinder(d = 3, h = (y_pcb_top - btn_h - 0.3) - (arm_gap + arm_t) + 0.01);
}
module window_cut() {
    c = bxz([oled_cx, oled_cy]);
    translate([c[0] - win_w/2, -wf - 0.5, c[1] - win_h/2]) cube([win_w, wf + 1, win_h]);
    hull() {                                   // 1 mm chamfer on the outer edge
        translate([c[0] - win_w/2, -wf + 1, c[1] - win_h/2]) cube([win_w, 0.01, win_h]);
        translate([c[0] - win_w/2 - 1, -wf - 0.01, c[1] - win_h/2 - 1]) cube([win_w + 2, 0.01, win_h + 2]);
    }
}
module usb_cut() {
    zc = bz0 + pcb_w - usb_y;  yc = y_pcb_top - usb_h/2;
    w = 14.0; h = 8.5; r = 2;
    hull() for (dz = [-w/2 + r, w/2 - r], dy = [-h/2 + r, h/2 - r])
        translate([-wall - 1, yc + dy, zc + dz]) rotate([0, 90, 0])
            cylinder(r = r, h = wall + gap_l + 1 - 0.5);
}
// teardrop: round hole with a 45 degree point toward the back (= up when the
// case prints face down), so the horizontal hole prints without sagging
module teardrop_z(d, h) {
    hull() {
        cylinder(d = d, h = h, $fn = 64);
        translate([0, d/2 * sqrt(2), 0]) cylinder(d = 0.01, h = h);
    }
}
module sma_cut() {
    translate([sma_pos[0], sma_pos[1], int_h - 1]) teardrop_z(sma_d, wall_tb + 2);
    // thinner wall around the jack so enough thread sticks out for the antenna
    translate([sma_pos[0], sma_pos[1], int_h - 0.01]) teardrop_z(12, wall_tb - 2.0 + 0.01);
}
module key_label_cut() {
    // "P" and "R" right of the keys, vertically centred on them, 0.6 mm deep
    for (k = [[btn_prg, "P"], [btn_rst, "R"]]) {
        c = bxz(k[0]);
        translate([c[0] + key_hole_d/2 + 1.6, -wf, c[1]])
            rotate([90, 0, 0]) linear_extrude(1.2, center = true)
                text(k[1], size = key_label_size, font = label_font, halign = "left", valign = "center");
    }
}
module label_cut() {
    // top left, like the BRAUN lettering on the ET 66: left edge on the button
    // column, same distance from the top edge as the buttons from the side edge
    side_m = bxz(btn_prg)[0] - btn_d/2 + wall;
    translate([bxz(btn_prg)[0] - btn_d/2, -wf, int_h + wall_tb - side_m])
        rotate([90, 0, 0]) linear_extrude(1.2, center = true)        // 0.6 mm deep
            text(label, size = label_size, font = label_font,
                 halign = "left", valign = "top");
}

// ---------- board seat ----------
module board_supports() {
    for (px = pad_x, e = [0, 1]) {                    // front pads
        z0 = e == 0 ? bz0 : bz0 + pcb_w - pad_w;
        translate([bx0 + px[0], -0.01, z0]) cube([px[1] - px[0], y_pcb_top + 0.01, pad_w]);
    }
    ledge_x = [24, 30];                               // edge stops
    for (z = [[bz0 - 2, bz0 - tol], [bz0 + pcb_w + tol, bz0 + pcb_w + 2]])
        translate([bx0 + ledge_x[0], -0.01, z[0]])
            cube([ledge_x[1] - ledge_x[0], y_pcb_top + 0.6, z[1] - z[0]]);
    // right end stops at both corners (antenna / GPS end). They stay clear of the
    // IPEX socket (front side, middle) and the GPS cable (back side), and stop at
    // y_pcb_top + 0.6 so they do not fuse with the click beams behind the board.
    // STEP model: the board is full width only up to 47.88 mm, then a central
    // tab (with the LoRa IPEX) runs to 51.69 mm. The stops sit on the two
    // shoulders at 47.88 mm, 0.3 to 3.5 mm in from each long edge.
    for (z = [[0, bz0 + 3.5], [bz0 + pcb_w - 3.5, bz0 + pcb_w + 0.1]])
        translate([bx0 + pcb_shoulder + end_clr, -0.01, z[0]])
            cube([3, y_pcb_top + 0.6 + 0.01, z[1] - z[0]]);
}

// Click beams: a bar bridging two posts behind the PCB edge, with a ramped
// lip in the middle. Pushing the board in bends the bar outward (Z), then the
// lip snaps over the back of the PCB edge. Bars print as short bridges.
beam_y0 = y_pcb_back - 0.05;     // 0.05 mm snug fit on the board's back face
beam_d  = 3.0;           // beam depth in Y
beam_t  = 1.6;           // beam thickness in Z (bending direction)
lip_ov  = 0.7;           // lip overlap onto the PCB edge
beams = [ // [x0 post, x1 post, side]  side -1 = bottom edge, +1 = top edge
    [1, 37, -1], [38, int_w, -1],
    [1, 37,  1], [38, int_w,  1] ];

module click_beam(b) {
    x0 = b[0]; x1 = b[1]; s = b[2];
    zb = s < 0 ? bz0 - 0.1 - beam_t : bz0 + pcb_w + 0.1;      // beam Z start
    ze = s < 0 ? bz0 : bz0 + pcb_w;                            // PCB edge
    post_w = 3;
    // posts from the front wall (outside the PCB outline)
    for (px = [x0, x1 - post_w])
        translate([px, -0.01, zb]) cube([post_w, beam_y0 + beam_d + 0.01, beam_t]);
    // the bar
    translate([x0, beam_y0, zb]) cube([x1 - x0, beam_d, beam_t]);
    // ramped lip in the middle
    xm = (x0 + x1) / 2;
    // front face vertical (holds the board), back face ramped (lets it in)
    hull() {
        if (s < 0) {
            translate([xm - 3, beam_y0, ze - 0.15]) cube([6, 0.01, lip_ov + 0.15]);
            translate([xm - 3, beam_y0 + beam_d - 0.01, ze - 0.15]) cube([6, 0.01, 0.15]);
        } else {
            translate([xm - 3, beam_y0, ze - lip_ov]) cube([6, 0.01, lip_ov + 0.15]);
            translate([xm - 3, beam_y0 + beam_d - 0.01, ze]) cube([6, 0.01, 0.15]);
        }
    }
}
// free space under/over the bars so they can bend
module beam_relief(b) {
    x0 = b[0]; x1 = b[1]; s = b[2];
    zb = s < 0 ? bz0 - 0.1 - beam_t : bz0 + pcb_w + 0.1;
    if (s < 0) translate([x0 + 3, beam_y0 - 0.2, zb - 1.2]) cube([x1 - x0 - 6, beam_d + 0.4, 1.2]);
}

// Snap fingers at the left board corners (behind PRG and RST). They rise from
// the front wall next to the board's left edge, bend toward the side wall when
// the board is pushed in, and hook 0.6 mm over the back of the board.
fing_t  = 1.3;     // thickness in X (bending direction); rev 8: 1.0 -> 1.3, 2.2x stiffer
fing_ov = 1.1;     // hook overlap onto the board; rev 8: 0.9 -> 1.1
fing_root = 1.6;   // finger root sunk into the front wall (longer = softer)
// band measured from the board edge: PRG side has free space up to ~5 mm,
// RST side has a connector from 3.75 mm, so that band stays below 3.5 mm
// STEP model: the left end is straight from 2.16 mm (corner chamfer) to 7.4 mm
// from each long edge; the battery / solar connectors start 6.0 mm in
fing_band_prg = [2.3, 5.6];   // rev 8: 3.2 -> 3.3 mm (corner chamfer ends at 2.16)
fing_band_rst = [2.3, 5.6];
module corner_finger(top) {
    b  = top ? fing_band_prg : fing_band_rst;
    z0 = top ? bz0 + pcb_w - b[1] : bz0 + b[0];
    zh = b[1] - b[0];
    xi = bx0 - end_clr;                  // inner face of the finger
    yt = beam_y0 + 3.0;                  // finger tip
    translate([xi - fing_t, -fing_root, z0]) cube([fing_t, yt + fing_root, zh]);
    hull() {                             // nose: flat front face, ramped back
        translate([xi - 0.01, beam_y0, z0]) cube([fing_ov + end_clr + 0.01, 0.01, zh]);
        translate([xi - 0.01, yt - 0.01, z0]) cube([0.02, 0.01, zh]);
    }
}
module finger_pocket(top) {             // frees the finger root inside the front wall
    b  = top ? fing_band_prg : fing_band_rst;
    z0 = top ? bz0 + pcb_w - b[1] : bz0 + b[0];
    xi = bx0 - end_clr;
    translate([xi - fing_t - 0.8, -fing_root, z0 - 0.6]) cube([fing_t + 0.8 + 0.4, fing_root + 0.01, b[1] - b[0] + 1.2]);
}

module gps_shelf() {
    difference() {
        translate([gps_x0, -0.01, shelf_z0]) cube([gps_bay_w + 0.01, gps_shelf_d, shelf_t]);
        translate([gps_x0 + 4, 4, shelf_z0 - 1]) cube([gps_bay_w - 8, gps_shelf_d - 8, shelf_t + 2]);
    }
}

// ---------- lid channel ----------
module lid_channel() {
    // groove for the lid: into both side walls and the bottom wall, open at the top
    translate([-gd, int_d, -gd]) cube([int_w + 2*gd, lid_t + lid_gap, int_h + wall_tb + gd + 5]);
}
module rear_opening() {
    // U-shaped frame (sides and bottom) that only covers the 1.4 mm groove,
    // so it prints without supports; no top bar, the lid's top edge is free
    translate([0, int_d, 0]) cube([int_w, y_back - int_d + 1, int_h + wall_tb + 5]);
}
det_z = int_h - 3;                       // detent height
module detent_dimples() {
    for (sx = [0, 1]) {
        x = sx == 0 ? -gd : int_w + gd;
        translate([x, int_d + (lid_t + lid_gap)/2, det_z]) scale([1, 1.4, 1.4]) sphere(r = 0.8, $fn = 20);
    }
}

// ---------- dovetail rail on the body ----------
module dovetail_profile(top, h, ang) {
    bot = top + 2 * h * tan(ang);
    polygon([[-top/2, 0], [top/2, 0], [bot/2, -h], [-bot/2, -h]]);
}
tab_len = 18.5;     // rev 7: 22 -> 18.5 so the notch clears the lid groove
tab_y0  = -wf + 3.2 + 4.5;               // tongue starts behind the 45 degree rail front
bump_c  = tab_y0 + tab_len - 3.5;        // detent bump near the tongue's free (back) end
notch_y = [bump_c - 3, bump_c + 3];
module body_rail() {
    difference() {
        translate([int_w/2, -wf, -wall_tb + 0.01]) rotate([-90, 0, 0])
            linear_extrude(y_back + wf)                          // along +Y
                mirror([0, 1, 0]) dovetail_profile(rail_top, rail_h + 0.01, rail_ang);
        // detent notch with ramps on the rail's underside
        translate([int_w/2 - 6, 0, -wall_tb - rail_h - 0.01])
            hull() {
                translate([0, notch_y[0], 0]) cube([12, notch_y[1] - notch_y[0], 0.01]);
                translate([0, notch_y[0] + 1.2, 0]) cube([12, notch_y[1] - notch_y[0] - 2.4, 1.2]);
            }
    }
}

groove_y0 = -wf + 3;
module body_groove() {
    translate([int_w/2, groove_y0, -wall_b - 0.01]) rotate([-90, 0, 0])
        linear_extrude(y_back - groove_y0 + 1)
            dovetail_profile(rail_top + 2*dv_clr, rail_h + 0.2, rail_ang);
    // detent notch in the groove ceiling
    translate([int_w/2 - 6, 0, -wall_b + rail_h + 0.2 - 0.15]) hull() {
        translate([0, notch_y[0], 0]) cube([12, notch_y[1] - notch_y[0], 0.01]);
        translate([0, notch_y[0] + 1.2, 0]) cube([12, notch_y[1] - notch_y[0] - 2.4, 1.35]);
    }
}

module body() {
    difference() {
        union() {
            difference() {
                outer_shell();
                cube([int_w, int_d + 0.01, int_h]);
                lid_channel();
                rear_opening();
                detent_dimples();
                finger_pocket(false);
                finger_pocket(true);
            }
            board_supports();
            for (b = beams) click_beam(b);
            corner_finger(false);
            corner_finger(true);
            gps_shelf();
        }
        body_groove();
        window_cut();
        key_hole(btn_prg);
        key_hole(btn_rst);
        usb_cut();
        sma_cut();
        label_cut();
        key_label_cut();
    }
}

// ---------- lid ----------
lid_bump_r = 0.9;   // rev 7: 0.75 -> 0.9, detent engagement 0.30 -> 0.45 mm
module lid() {
    y0 = int_d + lid_gap/2;
    x0 = -gd + 0.45;  x1 = int_w + gd - 0.45;      // rev 6: 0.45 per side
    z0 = -gd + 0.05;  z1 = int_h + wall_tb;       // rests on the groove floor
    difference() {
        union() {
            translate([x0, y0, z0]) cube([x1 - x0, lid_t, z1 - z0]);
            // detent bumps on the two spring strips
            for (sx = [0, 1]) {
                x = sx == 0 ? x0 : x1;
                translate([x, y0 + lid_t/2, det_z]) scale([1, 1.2, 1.2]) sphere(r = lid_bump_r, $fn = 24);
            }
        }
        // spring strips along both side edges (free at the top end)
        for (sx = [0, 1]) {
            xs = sx == 0 ? x0 + 1.2 : x1 - 1.2 - 0.8;
            translate([xs, y0 - 1, det_z - 13]) cube([0.8, lid_t + 2, 13 + 2.5]);
            xe = sx == 0 ? x0 - 1 : x1 - 1.2 - 0.8;
            translate([xe, y0 - 1, det_z + 1.5]) cube([1.2 + 0.8 + 1, lid_t + 2, 0.8]);
        }
    }
}

// ---------- base (rail on the base, groove in the case) ----------
base_y0 = -wf;                            // flush with the case front
base_y1 = y_back + base_back;
base_x0 = -wall - base_side;  base_x1 = int_w + wall + base_side;
base_ztop = -wall_b;                      // case bottom face sits on the base top
tab_w = 12;  tab_skin = 1.3;   // rev 7: thinner tongue, same click force as rev 6
  bump_h = 0.85;
module base() {
    rail_y0 = groove_y0 + 0.2;           // ends just short of the closed groove end
    bm = (notch_y[0] + notch_y[1]) / 2;
    rtop = base_ztop + rail_h;           // top of the rail
    difference() {
        union() {
            difference() {
                rbox(base_x0, base_x1, base_ztop - base_t, base_ztop, base_y0, base_y1, 2);
                // shadow gap: the top gap_h mm are inset by gap_d on all four sides
                difference() {
                    translate([base_x0 - 1, base_y0 - 1, base_ztop - gap_h])
                        cube([base_x1 - base_x0 + 2, base_y1 - base_y0 + 2, gap_h + 1]);
                    translate([base_x0 + gap_d, base_y0 + gap_d, base_ztop - gap_h - 1])
                        cube([base_x1 - base_x0 - 2*gap_d, base_y1 - base_y0 - 2*gap_d, gap_h + 2]);
                }
            }
            // dovetail rail, ends flush with the case back; front end cut at 45
            // degrees so it prints without support when the base stands on its front
            difference() {
                translate([int_w/2, rail_y0, base_ztop - 0.01]) rotate([-90, 0, 0])
                    linear_extrude(y_back - rail_y0)
                        dovetail_profile(rail_top, rail_h + 0.01, rail_ang);
                translate([-10, 0, 0]) rotate([90, 0, 90]) linear_extrude(int_w + 20)
                    polygon([[rail_y0 - 0.5, base_ztop - 0.01], [rail_y0 - 0.5, base_ztop + rail_h + 1],
                             [rail_y0 + rail_h + 1.01, base_ztop + rail_h + 1]]);
            }
            // detent bump on the latch tab
            translate([int_w/2 - 5, 0, rtop - 0.01]) hull() {
                translate([0, bm - 2.2, 0]) cube([10, 4.4, 0.01]);
                translate([0, bm - 0.8, 0]) cube([10, 1.6, bump_h]);
            }
        }
        // latch tab inside the rail: slot around it and a void below (open underneath)
        ty0 = tab_y0;
        // rev 6: anchored at the front, slot around the sides and the back end,
        // so the tongue grows up from its anchor when the base prints standing up
        translate([int_w/2 - tab_w/2 - 1, ty0, rtop - tab_skin - 0.5]) difference() {
            cube([tab_w + 2, tab_len + 1, tab_skin + 2]);
            translate([1, -1, -1]) cube([tab_w, tab_len + 1, tab_skin + 4]);
        }
        translate([int_w/2 - tab_w/2 - 1, ty0, base_ztop - base_t - 1])
            cube([tab_w + 2, tab_len + 1, (rtop - tab_skin) - (base_ztop - base_t) + 1]);
        for (x = [base_x0 + 8, base_x1 - 8], y = [base_y0 + 8, base_y1 - 8])
            translate([x, y, base_ztop - base_t - 0.01]) cylinder(d = 8.6, h = 0.8);
    }
}

// Optional colour inlay: the outer 0.6 mm (3 layers) of the front face. Printed
// face down, so the colour change happens only in the first 3 layers.
inlay_t = 0.6;
inlay_mode = "full";   // "full" = whole front panel, "band" = only above the buttons
band_z = 29;
module front_face_2d() {
    hull() for (x = [-wall + r_out, int_w + wall - r_out], z = [-wall_b + r_out, int_h + wall_tb - r_out])
        translate([x, z]) circle(r = r_out, $fn = 48);
}
module front_inlay() {
    difference() {
        intersection() {
            translate([0, -wf + inlay_t, 0]) rotate([90, 0, 0]) linear_extrude(inlay_t) front_face_2d();
            if (inlay_mode == "band") translate([-50, -50, band_z]) cube([200, 100, 100]);
        }
        window_cut();
        button_cut(btn_prg); button_cut(btn_rst);
        for (b = [btn_prg, btn_rst]) { c = bxz(b); translate([c[0], 0, c[1]]) rotate([90,0,0]) cylinder(d = btn_d + 0.01, h = wf + 1); }
        label_cut();
    }
}
// Orange accent: the outer 0.8 mm (4 layers) of the PRG disc, printed as a
// second part of the same object. Only the first 4 layers need a colour change.
accent_t = 0.8;
module prg_cap() {
    c = bxz(btn_prg);
    difference() {
        translate([c[0], -wf + accent_t, c[1]]) rotate([90, 0, 0]) cylinder(d = btn_d, h = accent_t, $fn = 96);
        translate([c[0], -wf - (8.0 - 0.4), c[1]]) sphere(r = 8.0, $fn = 96);
    }
}

module fittest() {
    intersection() {
        body();
        translate([-20, -wf - 1, -wall_b - 0.01]) cube([int_w + 40, wf + 1 + beam_y0 + beam_d + 0.5, shelf_z0 + wall_b]);
    }
}

// ---------------------------------------------------------------------
// rev 7: white letter inlay for a multi-colour printer (ACE Pro); fills the
// 0.6 mm deep engraving exactly, printed in the first 3 layers (case face down)
module letter_inlay() {
    intersection() {
        union() { label_cut(); key_label_cut(); }
        translate([-wall - 1, -wf, -wall_b - 1]) cube([int_w + 2*wall + 2, 0.6, int_h + wall_tb + wall_b + 2]);
    }
}
if (part == "body")          rotate([90, 0, 0]) translate([0, wf, 0]) body();
else if (part == "inlay")    rotate([90, 0, 0]) translate([0, wf, 0]) letter_inlay();
else if (part == "lid")      rotate([-90, 0, 0]) translate([0, -int_d - lid_gap/2 - lid_t, 0]) lid();
else if (part == "base")     rotate([90, 0, 0]) translate([0, -base_y0, 0]) base();   // front face on the plate
else if (part == "key_prg")  key_part(true);
else if (part == "key_rst")  key_part(false);
else if (part == "fittest")  rotate([90, 0, 0]) translate([0, wf, 0]) fittest();
else if (part == "assembly") { body(); color("orange", 0.9) lid(); color("gray") base(); }
