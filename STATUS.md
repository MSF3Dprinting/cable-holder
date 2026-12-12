# STATUS: universal cable holder with containment comb, one piece (UMS V1), v2.0.1 (2026-12-12)

**State:** trial print, not for clinical use.
- The requester (3D printing advisor) approved the v2.0 design review on 2026-12-12, after the comb joint was revised.
- In the build, the fresh-reader check found the structural figures shown at the reviews overstated. Corrected, T24 is not met at the default profile (see below).
- v2.0.1 (same day) restores the UMS locking dimple, which the requester found missing. It had been missing in v1.0 and v2.0 too.

**Verified (v2.0.1):**
- printability of both print STLs, both overhang passes; a dense section check every 0.5 mm on both;
- the binary STL as shipped is a clean mesh (watertight, 1 body, 0 zero-area faces);
- parameter sweep (25 one-parameter cases) and 60 random combinations (30 holder, 30 socket test): 85 / 85 pass;
- the Customizer file is identical to the working file, and lint passes;
- UMS interface (T18, `docs/verification/export/T18_interface_identity.json`):
  - the copied region matches the repo (commit 0abdf81);
  - the dimple is 0.8 mm deep, as in the reference;
  - all ten back-part files, placed as installed, clash exactly as with the reference front part;
  - the wall mount's safety lock catches 1.2 mm over the slot's top edge;
- hand structural review, sections every 0.5 mm along the arms (`docs/verification/export/T24_structural_review.json`):
  - pass: cable pulled down 11, comb 13;
  - **below the rule of 10:** coil pushed 6–7, hand on an arm tip 6, knock on an arm tip 3.

**Not verified:**
- slicer grams and time (no slicer here);
- socket fit and click on the site's printer;
- first article;
- load, many-cycle and cleaning tests;
- Biomed + IPC sign-off.

**Open decisions (advisor):**
- T24: v2.1 stronger arms (22 mm plate, +6 mm wall under the places: 10–23, tip knock 5; needs a design review), or accept v2.0.1 as a documented exception, or sealed internal slits;
- readiness levels.

**Next:**
1. Print the socket test (`stl/cable_holder_coupon_socket_v2.0.1.stl`). It must click into place on each back part used on site. Its result carries over to v2.1, because the UMS slot does not change.
2. Decide on T24. Print the holder for a fit and look trial only.
3. Report back:
   - fit and click;
   - coils hanging and releasing;
   - cables in the comb;
   - any sharp spots or layer steps that are hard to wipe;
   - grams and time.
4. Record the follow-up dates.

**Files:** cable_holder.scad (working), cable_holder_customizer.scad, cable_holder_context.scad, cable_holder_zones.json, variants.txt, stl/, img/, README.md, DATASHEET.md, docs/ (brief, verification, lessons).
