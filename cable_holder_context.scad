// cable_holder_context.scad — context-of-use scenes for v2.0.1 (illustration only, never exported)
// The holder is drawn from its exported STL (stl/cable_holder_holder_v2.0.1.stl): exactly what is printed.
include <cable_holder.scad>
build = false;                       // the holder is drawn from its STL; -D part=... must not add a second copy
/* [Scene] */
scene = "installed"; // [installed, exploded, section]
section_axis = "x"; // [x, y]
ctx_section_at = 81;
ctx_explode = 40;
assert($preview, "preview renders only");
module holder_stl() color("white") import("stl/cable_holder_holder_v2.0.1.stl", convexity = 10);
// a hand-made coil hanging in a place: n loops draped over the half-round bearing, teardrop shaped
module coil(i, side, n = 3, cd = 6, rb = 40, l = 70, col = "dimgray") {
    x = side * notch_x[i]; zb = notch_bot[i];
    for (k = [0 : n - 1]) color(col) translate([x + (k - (n - 1) / 2) * (cd + 0.5), 0, 0]) rotate([90, 0, 90])
        linear_extrude(cd, center = true) difference() {
            hull() { translate([-t / 2, zb - t / 2]) circle(r = t / 2 + cd, $fn = 48); translate([-t / 2, zb - t / 2 - l]) circle(r = rb, $fn = 96); }
            hull() { translate([-t / 2, zb - t / 2]) circle(r = t / 2, $fn = 48); translate([-t / 2, zb - t / 2 - l]) circle(r = rb - cd, $fn = 96); }
        }
}
module back_part() {   // UMS V1 back part on a monitor stand pole (ghost)
    color("gainsboro", 0.6) translate([-27, 4, Zh - 50]) cube([54, 18, 50]);
    color("silver", 0.6) translate([0, 40, -150]) cylinder(d = 25, h = 320, $fn = 48);
}
module items() {
    coil(1, -1, 3, 8, 42, 75, "darkslategray");        // NIBP hose
    coil(0, -1, 3, 6, 38, 65, "gray");                 // ECG trunk cable
    coil(0, 1, 4, 4.2, 36, 60, "black");               // SpO2 cable
    coil(1, 1, 3, 3.5, 34, 60, "slategray");           // temperature probe
    color("cornflowerblue") translate([-notch_x[1], -t / 2, notch_bot[1] - t / 2 - 75 - 42 - 22]) rotate([0, 90, 0]) cylinder(d = 45, h = 70, center = true, $fn = 48);
}
module comb_items() {   // cables running through the comb slots, sensor and plug heads resting on top
    for (i = [0 : comb_n - 1]) let(x = (i - (comb_n - 1) / 2) * pitch, y = -t - comb_dep + slot_d - slot_w / 2) {
        color("dimgray") translate([x, y, -120]) cylinder(d = slot_w - 4, h = comb_t + 125, $fn = 16);
        color(i % 2 == 0 ? "royalblue" : "slategray") translate([x - 8, y - 9, comb_t]) cube([16, 20, 14]);
    }
}
if (scene == "installed") { holder_stl(); items(); comb_items(); back_part(); }
if (scene == "exploded")  { holder_stl(); translate([0, ctx_explode, 0]) back_part(); }
if (scene == "section") difference() {
    union() { holder_stl(); coil(1, 1, 3, 3.5, 34, 60, "slategray"); }
    if (section_axis == "x") translate([ctx_section_at - 400, -300, -300]) cube([400, 600, 600]);
    else translate([-300, ctx_section_at, -300]) cube([600, 400, 600]);
}
