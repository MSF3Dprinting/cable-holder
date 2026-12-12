# Lessons learned: universal cable holder + containment comb (UMS V1), v1.0, v2.0 and v2.0.1

**Date:** 2026-12-11 · **Skill:** msf-3dp-design v1.5.0 · **Request:** Monitoring / cables and probes holder (VS8 and other monitors), UMS-compatible · **Personal data:** none.

## Outcome
- **Concepts rejected (8):** v0.1 keyhole channels + finger; v0.2 round 45° hooks; v0.3 winding posts; v0.4 bolted reel; v0.5 upright reel + pot; v0.6 hooks too sharp; v0.7 too thin.
- **Accepted:** v0.8. Two flat-printed parts: the hanger and a slide-on comb with a gravity seat. No hardware.

## Lessons
### A. Intake and direction
1. **Ask for a reference at the start.** When the requester names a commercial product or link, open its photos before the first concept. WebFetch gives only text, so view the images in the browser. Five concepts were spent before the requester's link was looked at properly; the photos showed flat profile parts at once.
2. **"Rotated around" coils** meant hanging coils on rounded hooks, not winding.
3. **The bend radius applies where the cable bears.** Hook edges must be rounded across the plate thickness; a thicker plate means a wider bearing and a gentler bend.
4. **The requester's no-go list (this item):**
   - no sliders or channels;
   - no small openings;
   - no bolts or screws;
   - no round pegs sticking out of faces;
   - no bulky backs;
   - no cavities or pots in clinical items.

### B. Design
1. **Profile parts print flat.** Hooks drawn in the layer plane carry the load along the layers; this is the "printable well" the advisor expects.
2. **The UMS slot can print face up** (its 45° flanks print without support), but confirm the fit with a socket test coupon.
3. **No-hardware comb fixing:** an in-plane dovetail tongue whose back half has 3 mm lower shoulders (a cut in the upper layers only). The comb is lifted over the front shoulders and drops into its seat: a gravity lock with no flex.
4. **Bevel and round only where the cable bears.** A global bevel on a non-convex outline makes narrow features (teeth) start mid-air. Keep every bevel under half the narrowest feature, or widen the teeth.

### C. OpenSCAD and tooling
1. **offset(delta = −x)** on non-convex outlines throws mitre spikes far away (bounds of ±500 mm); use offset(r = −x).
2. **Stacked frusta with overlapping caps** leave micro-ledges that the second overhang pass flags; build each widening cutter as one loft of rings.
3. **offset(r) offset(delta)** on an intersection result broke in openscad-fast (geometry outside the input); avoid the nested offsets there.
4. **CGAL convex-hull failures on sphere chains:**
   - avoid transforms around the hull (build in place);
   - use jittered lat-long sphere polyhedra;
   - use one sphere when a capsule is shorter than 1 mm;
   - a hull of a degenerate polyhedron (one face) returns nothing in Manifold.
5. **Customizer flattening:**
   - the [Hidden] block must hold literals only, with derived values after `// ===== Derived values =====`;
   - redefining fn_export loses to the library's later line in the flat file, and a top-level `$fn = variable` was "unknown"; use a literal `$fn` in the derived block;
   - the part menu needs an `assembly` option.

### D. Verification
1. **Reported "bridge" on a 0.2 mm chamfer step:** proved false with a layer-to-layer polygon difference; recorded and allow_bridges set in the CHECK echo.
2. **Comb clearance:** measured by signed distance between the parts of the assembly.

## Line for references/lessons.md
| Universal cable hanger + comb (v1.0) | open the requester's reference photos before concept 1 (browser, not WebFetch) · profile parts print flat, hooks in the layer plane · round bearing edges across the thickness, thicker plate = gentler bend · gravity-seat dovetail instead of hardware · bevels < half the narrowest feature · offset(r) not delta · lofts not stacked frusta · Customizer: literals in [Hidden], literal $fn, `assembly` option |

## v2.0 (2026-12-12): one piece, rounder comb
**Outcome:**
- One part printed upright.
- First review: the 45° wedge at the comb joint "cut before end". Fixed with a wrap-around R7 fillet.
- Approved at the second review.

### E. Design
1. **A one-piece request can change the orientation, and the orientation changes the form.**
   - The copied UMS slot must print upright, so the whole part prints as installed.
   - Downward wings become 45° rising arms.
   - Say so in bold at the review.
2. **Blends must run all the way round a junction.** A gusset or fillet that stops short of an edge reads as "a chamfer cut before the end".
   - Wrap the fillet along the top, round the corners and down to the bed.
   - Use one bottom-edge profile everywhere (45° from the bed blending into the face round, a teardrop), so bed edges meet without steps.
3. **Rounded tops need a small flat** (2 mm). A section exactly at the apex of a full round reads as a 1 mm wall.

### F. OpenSCAD and tooling
1. **Pillow-rounded plates: one loft of analytically offset outlines.**
   - Lines move, convex arcs shrink round fixed centres, the bearing drops along a circle.
   - This replaced y-slices plus boolean cutters, which left tangent coincidences and 1000+ zero-area faces in the binary STL.
   - The loft renders in about 1 s and the mesh is clean.
2. **Never let booleans meet tangentially.** Start and end a fillet 0.3 mm inside the bodies it blends, so it crosses them at about 18°.
3. **Check the binary (float32) STL that ships, not an ASCII export.** Slivers that ASCII hides become zero-area faces and stray bodies in binary.
4. **Library name clashes break the flattened Customizer file.** `min_wall` in common.scad overrode the design's value only in the flat file (the part came out 2 mm lower). Give design variables their own names.
5. **A test piece in the `part` menu is named `coupon_*`,** so the linter does not ask for `all` / `assembly`.
6. **Context scenes that include the design** need a hidden `build = true` flag set to false. `-D part=...` overrides `part = "none"`, and a second, yellow copy appears in the renders.
7. **Imported STLs inside difference() in the OpenCSG preview need `convexity = 10`,** or the cut renders empty.

### G. Structural review (found in the build pass by the fresh-reader check)
1. **Run T24 on the real weakest section, before the review.**
   - Cut sections from the STL every 0.5 mm along each arm, perpendicular to it.
   - Take the 3D moment of each load about each section centroid, with the skin model.
   - The reviews quoted margins of "about 8–11" from the full arm band (37.5 × 20 mm, Z about 1000 mm³). The section under the inner place (19 × 20 mm, Z about 400 mm³) gave 3–7 for pushes and knocks.
   - **Say so in bold** in the next message. Ship only as a trial print until the advisor decides.
2. **An upright 45° arm puts half of every bending stress across the layers.**
   - The one-piece request forced the upright print. The v1.0 arms printed flat, along the layers.
   - A 50 N knock 75 mm from the weakest section cannot reach a margin of 10 at 2 perimeters / 15 % in any reasonable section.
   - Raise this at the concept stage, with the numbers, whenever a request forces an orientation. Print settings cannot be required (§5.5), so only the geometry or the orientation can fix it.
3. **The strengthening that works for this concept** is a thicker plate plus more wall under the places (22 mm plate, +6 mm): the coil and hand cases reach 10–23. The tip knock stays at about 5, which is a decision for the advisor.

### H. UMS interface (v2.0.1, found by the requester: "I miss the locking point/hole")
1. **A copied interface can lose a feature in its overlap layer.**
   - The copied region keeps the locking dimple as a hollow in its 1 mm root layer, below the slot floor.
   - The plate behind it (solid up to the slot floor) filled it in the union, in v1.0 and in v2.0. The back part's bump then pressed on a flat plate: no click, no lock.
   - Fix: cut every hollow of the copy out of the finished part afterwards (a small box at the spot, minus the copy), or keep every other body out of the copy's root layer.
2. **T18 must look where the mating parts touch, including below the slot floor.**
   - Sections at 7 heights, only for y ≥ 0.05, passed a socket without its dimple.
   - Use instead: the volume difference over the whole copied region, root layer included; rays through the dimple; and a clash test of every back part placed as installed.
   - The missing dimple then shows at once: a 2.2 mm³ clash with every bump, against 0.02 mm³ for the reference front part.
3. **Read the project's earlier lessons on an interface before copying it.** The pulse oximeter holder lessons (2026-12-11) already asked for dimple chords by ray casting and for clash tests with every back part. Neither was done here.

## Line for references/lessons.md (v2.0)
| Universal cable holder + comb (v2.0, one piece) | one-piece request → orientation from the copied interface (UMS upright) → arms rise at 45°, flagged in bold · fillets wrap every junction down to the bed, one teardrop bed edge everywhere · round tops end in a 2 mm flat · plates with face rounds = one loft of offset outlines, no tangent booleans (fillets cross at about 18°) · check the binary STL as shipped · no library name clashes (min_wall) · test piece = coupon_* · context scenes: build flag, import convexity = 10 · T24 on sections cut perpendicular to the arm from the STL, not the full band: upright 45° arms put half the bending across the layers (margins 3–7, not 11) · copied UMS interface: its dimple lives in the 1 mm root layer, so cut the copy's hollows out of the finished part; T18 = region volume difference including the root layer + dimple rays + clash test of every back part placed as installed (a missing dimple = 2.2 mm³ clash) |
