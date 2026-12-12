// cable_holder.scad — universal monitor cable holder, ONE piece: 4 coil places + containment comb, UMS V1 front part
// (working file, v2.0.1). MSF 3D Printing for All · msf-3dp-design v1.5.0 · request: Monitoring / cables and probes holder
// Critical part: yes (failure can drop cables and damage device connectors) — Biomed + IPC sign-off before use
// Frame: installed = print position (printed upright, comb on the bed). Back face y = 0 (UMS slot behind, y > 0),
// front toward -y, bed z = 0. The UMS V1 slot prints upright, exactly as in the UMS files.
// History: v1.0 (2026-12-11) was two flat-printed parts (hanger + slide-on comb). Requester 2026-12-12: one piece, and
// more curved edges where cables and probes touch the comb. Printed upright, every cable-bearing edge is a top-facing
// curve, so large rounds print cleanly; the arms rise at 45 degrees (an arm that falls outward would start in mid-air).
// Construction: the plate is ONE lofted solid (its outline offset slice by slice for the face rounds and the
// half-round bearings), the comb another; they meet the UMS interface and the collar at clean angles, so the
// mesh has no tangent booleans and exports clean. A collar fillet wraps the comb where it meets the plate.
include <common.scad>
include <helpers.scad>
include <ums_interface.scad>

/* [Part] */
// What to show or export
part = "holder"; // [holder:Holder (one piece in print position), coupon_socket:UMS socket test piece (print it first)]

/* [Coil places] */
// Plate thickness, mm (a coil bends over a full half-round of this diameter)
plate_t = 20;     // [16:1:22]
// Place width, mm (one hand-made coil each)
notch_w = 16;     // [14:1:16]
// Height of the lower wall above the bottom of a place, mm (keeps the coil in)
lip_h = 16;       // [16:1:20]

/* [Containment comb] */
// Number of cable slots
comb_n = 4;       // [2:1:4]
// Slot width, mm (cables up to this minus 1 mm slide in freely)
slot_w = 10;      // [8:1:10]
// Slot depth from the front edge, mm
slot_d = 28;      // [20:1:34]
// Comb thickness, mm
comb_t = 12;      // [10:1:16]

/* [Hidden] */
// false in the context scenes (they draw the exported STL instead)
build = true;
// hub half-width: comb half-width plus 5 mm so hanging coils clear the comb
hw = 45;
// arm tip and end post
x_end = 100;
end_w = 11;
// face round of the plate, convex corner rounds of the outline (at least r_edge)
r_edge = 3;
r_c = 4;
// least wall under a place, at the faces
wall_under = 3;
// comb: depth in front of the plate, finger width, fillet radius where it meets the plate
comb_dep = 50;
finger_w = 8;
r_col = 7;
// UMS V1 locking dimple (the back part's bump clicks into it): centre height below the slot top, and the box that captures it
dimple_z = -33;
dimple_box = 4;

// ===== Derived values =====
$fn = 64;                                               // export resolution of this part
t = plate_t;
s2 = sqrt(2);
pitch = slot_w + finger_w;
comb_w = comb_n * pitch + finger_w;
r_top = finger_w / 2;                                   // comb fingers: full round (bullnose) on top
notch_x = [hw + notch_w / 2, x_end - end_w - notch_w / 2];
tooth_w = notch_x[1] - notch_x[0] - notch_w;
x_t = (notch_x[0] + notch_x[1]) / 2;                    // tooth between the places of an arm: full round top
r_t = tooth_w / 2;
// vertical width of a 45 degree arm: enough for the lower wall, the bearing and wall_under below the outer place
bv = lip_h + t / 2 + r_t + s2 * (notch_w / 2 + 1.293 * r_edge + wall_under);
band_w = bv / s2;                                       // arm width across the arm
Zh = max(47.5, bv);                                     // hub top (UMS slot ends 3.5 mm below): the arms then rise
xb = hw + bv - Zh;                                      // from the bed right beside the comb (x = hw)
h_t = Zh + x_t - hw;                                    // tooth apex, on the arm's 45 degree top line
z_tip = Zh + x_end - hw - 6;                            // flat top of the arm tip
notch_bot = [Zh - lip_h, h_t - lip_h];                  // place bottoms at the mid-plane
// fixed centres of the outline's convex rounds (radius r_c, minus the face round at each slice)
c_tb = [x_end - r_c, x_end - r_c - xb + r_c * s2];      // tip, bottom corner
c_tt = [x_end - r_c, z_tip - r_c];                      // tip, top corner
c_t45 = [x_end - 6 + (s2 - 1) * r_c, z_tip - r_c];      // tip flat to 45 degree line
c_e = let(x = notch_x[1] + notch_w / 2 + r_c) [x, x + Zh - hw - r_c * s2];   // end post to outer place
c_h = [notch_x[0] - notch_w / 2 - r_c, Zh - r_c];       // hub top to inner place
// comb outline
yf = -t - comb_dep;
// bottom edges on the bed, everywhere (plate, comb, collar): 45 degrees from the bed blending into an R3 round, the
// printable form of the face round (a teardrop); same radius as the face round, so the edges run into each other
r_bb = r_edge;
c_bed = r_bb * (2 - s2);                                // inset at the bed
d_bb = r_bb * (1 - 1 / s2);                             // where the 45 degree part meets the round
zc_b = r_bb;                                            // the round ends (vertical) here
echo("HARDWARE none");
echo(str("DIMS band_w=", band_w, " tooth_w=", tooth_w, " height=", z_tip));

// ---------------------------------------------------------------- plate: one loft through XZ outlines across the plate
// At each slice the outline is offset inward by the face round f (lines move, convex arcs shrink round fixed
// centres), the place bottoms drop along a circle of radius t/2 (a full half-round bearing across the plate) and the
// bed line rises near the faces in the same teardrop as the comb's bottom edges.
function f_edge(d) = d >= r_edge ? 0 : r_edge - sqrt(r_edge * r_edge - pow(r_edge - d, 2));
function arc(c, r, a0, a1, n) = [for (k = [0 : n]) c + r * [cos(a0 + (a1 - a0) * k / n), sin(a0 + (a1 - a0) * k / n)]];
function plate_half(y) = let(
    dm = min(abs(y + t / 2), t / 2), d = t / 2 - dm,
    f = f_edge(d), dr = t / 2 - sqrt(max(0, t * t / 4 - dm * dm)), zb = d < d_bb ? f : max(0, c_bed - d),
    rb = notch_w / 2 + f, rr = r_c - f)
    concat([[0, zb], [xb + zb - f * s2, zb]],                                      // bed line to the arm foot
           arc(c_tb, rr, -45, 0, 5), arc(c_tt, rr, 0, 90, 6), arc(c_t45, rr, 90, 135, 4),   // arm tip
           arc(c_e, rr, 135, 180, 4),                                              // end post into the outer place
           arc([notch_x[1], notch_bot[1] - dr + rb], rb, 0, -180, 24),             // outer place
           arc([x_t + 1, h_t - r_t + 1], r_t - 1 - f, 0, 90, 12),                  // tooth: rounds and a 2 mm
           arc([x_t - 1, h_t - r_t + 1], r_t - 1 - f, 90, 180, 12),                // flat top
           arc([notch_x[0], notch_bot[0] - dr + rb], rb, 0, -180, 24),             // inner place
           arc(c_h, rr, 0, 90, 6), [[0, Zh - f]]);                                 // hub top
function plate_ring(y) = let(h = plate_half(y), n = len(h))
    concat(h, [for (i = [n - 2 : -1 : 1]) [-h[i][0], h[i][1]]]);
// slices: dense near the faces, plus exact slices where the bed chamfer and the face round end
function qsort_desc(v) = len(v) <= 1 ? v : let(p = v[floor(len(v) / 2)])
    concat(qsort_desc([for (x = v) if (x > p) x]), [p], qsort_desc([for (x = v) if (x < p) x]));
module plate() {
    ks = [-d_bb, -t + d_bb, -c_bed, -t + c_bed, -r_edge, -t + r_edge];
    ys = qsort_desc(concat(ks, [for (k = [0 : 36]) let(y = -t / 2 + t / 2 * sin(90 - 5 * k))
                                   if (min([for (q = ks) abs(q - y)]) > 0.05) y]));     // back face to front face
    rotate([90, 0, 0]) loft([for (y = ys) [for (p = plate_ring(y)) [p[0], p[1], -y]]]);
}

// ---------------------------------------------------------------- containment comb: one loft through XY outlines
// Outline offset inward by u at each height: teardrop bottom edge (45 degrees, then R3), straight wall, full
// round on top (fingers become a bullnose: every edge a cable or probe touches is curved). Finger tips are full
// rounds, so the slot mouths flare. R3 fillets meet the plate face; the root runs 9 mm into the hub.
function comb_ring(u) = let(
    W = comb_w / 2, rf = finger_w / 2 - u, rs = slot_w / 2 + u, yft = yf + finger_w / 2, ysb = yf + slot_d - slot_w / 2)
    concat([for (i = [0 : comb_n]) let(xf = -W + finger_w / 2 + i * pitch) each concat(
               arc([xf, yft], rf, 180, 360, 12),                                                // finger tip
               i < comb_n ? arc([xf + pitch / 2, ysb], rs, 180, 0, 12) : [])],                 // slot back
           [[W - u, -t / 2 - u], [-W + u, -t / 2 - u]]);                                       // root, inside the hub
function comb_u(z) = z <= zc_b - r_bb / s2 ? c_bed - z
                   : z <= zc_b ? r_bb - sqrt(max(0, r_bb * r_bb - pow(zc_b - z, 2)))
                   : z <= comb_t - r_top ? 0
                   : r_top - sqrt(max(0, r_top * r_top - pow(z - comb_t + r_top, 2)));
module comb() {
    zs = concat([0], [for (a = [45 : -9 : 0]) zc_b - r_bb * sin(a)],                  // chamfer, bottom round
                [for (a = [0 : 15 : 75]) comb_t - r_top + r_top * sin(a)]);           // wall, top round
    loft([for (z = zs) [for (p = comb_ring(comb_u(z))) [p[0], p[1], z]]]);
}
// Collar: an R7 fillet that wraps the comb where it meets the plate — along the top, round the top corners and
// down both sides to the bed chamfer, unbroken. Built as one loft: the comb's cross-section grown by g, g running
// along a quarter circle from the plate face to the comb. Both ends are set 0.3 mm into the plate and the comb, so
// the fillet meets them at a clean 18 degree angle instead of a tangent (no fragile boolean, no visible step).
function collar_half(g) = let(W = comb_w / 2)
    concat([[0, 0], [W + g - c_bed, 0]],
           arc([W + g - r_bb, zc_b], r_bb, -45, 0, 5),                                         // bed chamfer and round
           arc([W - r_top, comb_t - r_top], r_top + g, 0, 90, 8), [[0, comb_t + g]]);           // side and top
function collar_ring(g) = let(h = collar_half(g), n = len(h)) concat(h, [for (i = [n - 2 : -1 : 1]) [-h[i][0], h[i][1]]]);
module collar() {
    cs = r_col - 0.3;                                                     // circle centre (s, g), radius r_col
    sg = concat([[-cs - 2.5, cs]], [for (a = [180 : 7.5 : 270]) [cs + r_col * cos(a), cs + r_col * sin(a)]], [[cs + 1, -0.3]]);
    rotate([90, 0, 0]) loft([for (q = sg) [for (p = collar_ring(q[1])) [p[0], p[1], t + q[0]]]]);
}

module ums_interface() translate([0, 0, Zh - 3.5]) ums_front_interface_raw();    // copied, never redrawn, upright
// The copied interface keeps the dimple as a hollow in its 1 mm root layer; the plate behind it would fill it,
// so the hollow is cut out of everything afterwards (exact reference facets, 0.8 mm deep).
module ums_dimple() translate([0, 0, Zh - 3.5]) difference() {
    translate([-dimple_box / 2, -0.9, dimple_z - dimple_box / 2]) cube([dimple_box, 1.4, dimple_box]);
    ums_front_interface_raw();
}

module holder() difference() { union() { plate(); comb(); collar(); ums_interface(); } ums_dimple(); }

// bed chamfer for the test piece: its bottom c rebuilt from its section, shrinking 45 degrees toward the bed
module bed_chamfer(c) {
    difference() { children(); translate([-500, -500, -10]) cube([1000, 1000, c + 10]); }
    n = round(c / 0.2);
    for (i = [0 : n - 1]) translate([0, 0, i * c / n]) linear_extrude(c / n + 0.01)
        offset(r = -(c - (i + 0.5) * c / n)) projection(cut = true) translate([0, 0, -c - 0.005]) children();
}
// UMS socket test: the hub top with the slot, its locking dimple and a 10 mm plate, printed upright like the holder
module socket_test() bed_chamfer(0.6) {
    translate([0, 0, -(Zh - 47)]) intersection() {
        difference() { union() { plate(); ums_interface(); } ums_dimple(); }
        translate([0, 0, Zh - 47]) linear_extrude(60) offset(r = 2) offset(delta = -2) translate([-33, -10]) square([66, 15]);
    }
    linear_extrude(4) offset(r = 3) offset(delta = -3) translate([-33, -28]) square([66, 19]);   // foot in front: stands firm
}

if (build && part == "holder") { echo("CHECK expect_bodies=1"); holder(); }
if (build && part == "coupon_socket") { echo("CHECK expect_bodies=1"); socket_test(); }
