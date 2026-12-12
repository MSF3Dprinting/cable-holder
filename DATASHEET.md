# Universal cable holder with containment comb, one piece (UMS V1): technical specification datasheet

## General Information
| Field | Value |
|---|---|
| Internal Ref. | N/A |
| Name | Universal cable holder with containment comb, one piece (UMS V1) |
| Product stage | Product in development: design v2.0.1 is a trial print. The structural review is below the MSF rule for four cases, and the advisor decides before clinical use. No print has been tested yet. |

## FORM
### Product picture
![](img/cable_holder_review_overview.png)

### Version / Category / Subcategory / Critical item / Dangerous goods / Short description
| Field | Value |
|---|---|
| Version | 2.0.1 (2026-12-12), trial print |
| Category / subcategory | Medical equipment accessories / monitoring cable management |
| Critical item | Yes: a failure drops cables and can damage device connectors (§4.2) |
| Dangerous goods | No |
| Short description | One printed part: a UMS V1 front part with 4 coil places on two arms rising at 45°, and a 4-slot containment comb at the bottom front. An R7 fillet joins the comb to the body. It prints standing up with no supports and uses no hardware. Inspired by Secure Mount SM06-755-R4 and SM06-740-UCC. |

### Dimensions / Use / Solution type
- **Holder:** 200 × 74 × 102 mm (W × D × H). The depth includes the 4 mm UMS interface and the 50 mm comb. Solid volume 209 cm³; about 78 g of PETG at 2 perimeters / 15 % (estimate).
- **Coil places:** 4, each 16 mm wide. The lower wall stands 16 mm above the bottom of the place. The coil rests on a full half-round (R10) across the 20 mm plate.
- **Arms:** 37.5 mm wide, rising at 45°; under each inner place 19–21 × 20 mm of section remains. Tooth between the places: 12 mm, round sides and a 2 mm flat top. End posts 11 mm, R4 tips.
- **Comb:** 4 slots × 10 mm, 28 mm deep, 12 mm thick, reaching 50 mm in front of the plate.
  - Fingers 8 mm wide, with full round tops (R4) and round tips.
  - Slot ends R5 with R4 top rounds.
  - Bottom edges start at 45° from the bed and blend into R3 (teardrop).
  - An R7 fillet wraps the comb where it meets the plate.
- **Socket test:** 66 × 32 × 47 mm; about 19 g (estimate).
- **Solution type:** printed accessory on the MSF Universal Mounting System.

### Intended use and out-of-scope uses (UMS)
Intended:
- loosely hand-coiled monitor cables and hoses (NIBP with cuff, ECG, SpO2, temperature), one per place;
- sensor and plug ends parked in the comb.

Out of scope:
- device weight, IV bags, any load above 0.5 kg per place or 1.5 kg in total;
- tight winding;
- patient contact;
- autoclaving.

### Readiness (Humanitarian Making scale: https://humanitarianmaking.org/resource/readiness-levels)
| Scale | Level |
|---|---|
| Field readiness | to be assessed by the 3D printing advisor on the Humanitarian Making scale |
| Maker readiness | to be assessed by the 3D printing advisor on the Humanitarian Making scale |
| User readiness | to be assessed by the 3D printing advisor on the Humanitarian Making scale |
| Technology readiness | to be assessed by the 3D printing advisor on the Humanitarian Making scale |
| Risk | to be assessed by the 3D printing advisor on the Humanitarian Making scale |

### Justification of using 3D printed item
Commercial anodized-aluminium cable organisers (Secure Mount, GCX) are not stocked in MSF projects. This part prints locally on the kit printer in one piece, needs no hardware, and fits the existing UMS back parts.

### Approval required by
Biomed advisor and IPC advisor. The 3D printing advisor validates the follow-up schedule.

## FIT
### Compatibility
#### Primary compatibility
- **UMS V1 back parts:** wall mount, single and double hook, vertical attachment 20 / 25 mm.
  - The interface is copied exactly from UMS V1 "Pulse oximeter holder.stl" (identical to the repo at commit 0abdf81, 2026-09-06). It is a 54 × 40 mm region with the 35 / 27 mm dovetail slot, 45° flanks and the closing ramp.
  - **Locking dimple:** Ø 2.4 mm, 0.8 mm deep, in the slot floor about 5.6 mm above the open end. The back part's bump clicks into it. The wall mount's safety lock hooks over the slot's top edge.
  - The dimple was missing in v1.0 and v2.0, because the plate behind the copied interface filled it. It is restored in v2.0.1.
  - It is placed upright with its top 3.5 mm below the hub top.
- **Cables in the comb:** up to 9 mm, which covers the Mindray VS8 accessories and other monitors' cables.
#### Compatible accessories
None.

### Tolerance to misalignment
One piece, so nothing to misalign. The UMS fit and the click into the dimple depend on the site's printer: the socket test checks them before the holder is printed.

### Parameters (Customizer)
| Parameter | Default | Range | What it changes | Confirmed by test print |
|---|---|---|---|---|
| part | holder | holder, coupon_socket | what is shown or exported | n/a |
| plate_t | 20 | 16–22 mm | plate thickness = diameter of the half-round a coil rests on | no |
| notch_w | 16 | 14–16 mm | width of each coil place (the tooth follows) | no |
| lip_h | 16 | 16–20 mm | height of the lower wall above the bottom of a place | no |
| comb_n | 4 | 2–4 | comb slots | no |
| slot_w | 10 | 8–10 mm | comb slot width | no |
| slot_d | 28 | 20–34 mm | comb slot depth | no |
| comb_t | 12 | 10–16 mm | comb thickness | no |

The arm width, hub height and part height follow from these values: the arms always keep at least 3 mm of wall under each place at the faces.

### Manufacturing Instructions
#### 3D printing optimization
- **Print position:** standing up, as installed.
  - The comb lies on the bed.
  - The arms rise at 45°, so they print without support.
  - The UMS slot prints upright, as in the UMS files.
- **Edges:** every plate edge is rounded R3 at both faces.
  - Edges on the bed start at 45° and blend into the same R3, so plate, comb and fillet edges run into each other.
  - Rounded tops end in small flats on the tooth (2 mm) and the comb fingers (2 mm), so the last layers print cleanly. The R4 arm tips close almost to a point (a flat of about 0.3 mm); the section checks pass.
- **Coil places:** the bottom of each place is a full half-round across the plate, printed as a dome.
- **No supports, no brim.**
#### Material and color
PETG, white or a light colour (IPC: soiling stays visible). PLA is acceptable for a trial only.
#### Hardware and other materials
None.
#### 3D Printer
MSF kit printer (Original Prusa MK4S / CORE One). The footprint is 200 × 74 mm.
#### Slicer settings
- 0.2 mm layers, the default profile (2 perimeters, 15 % infill). The structural review is for this profile.
- 4 perimeters and 40–60 % infill are recommended as an extra, not relied on.
- Do not re-orient. No supports.
#### Post processing instructions
Remove any stringing from the comb slots and the coil places. No sanding needed.
#### Assembly instructions
Slide the holder down onto the UMS back part until it clicks (the bump drops into the dimple). On the wall mount, the safety lock also snaps over the top of the slot.
#### QC procedures
| When | What to check | Result | Checked by | Validated by (3D printing advisor) |
|---|---|---|---|---|
| Installation day | fit, click into the dimple, function, stability, no sharp edges, cleaned | | | |
| + 2 weeks | cracks, whitened areas, layers opening (arm roots, comb joint), cleanliness | | | |
| + 1 month | same + wear in the coil places and comb slots | | | |
| + 3 months | same + keep / reprint / redesign | | | |
| + 6 months, + 12 months, then every 6 months | same | | | |

## FUNCTION
### Detailed description
**Hub:** the centre of the plate carries the UMS V1 slot on its back. The comb is at its bottom front.

**Arms:** each arm rises at 45° and carries 2 coil places, with a round-topped tooth between them and an end post at the tip.
- A coil is lifted over the tip and slides down into a place.
- It rests on a half-round across the whole plate thickness, so the cable bends round R10.
- The lower wall (16 mm) keeps it in when bumped. Lifting it straight up releases it.

**Comb:** 4 slots open at the front.
- A cable slides in from the front and its head rests on the rounded fingers.
- Pulling the cable forward or lifting the head releases it.
- Nothing flexes (no flexing lock, §8.3).

### Structural review (T24)
**Method.** Sections were cut from the release STL every 0.5 mm along each arm, perpendicular to it, and horizontally through the hub for the comb case. Each uses a skin model (2 perimeters, 0.9 mm, plus 15 % infill) and a PETG layer bond of 15 MPa (conservative). The bending comes from the 3D moment of the load about each section. Layers are horizontal and the arms run at 45° to them, so half of the arm's bending stress acts across the layers. The MSF rule: a margin of at least 10 on the layer bond at the default profile, when a load crosses the layers. Numbers: `docs/verification/export/T24_structural_review.json`.

![weak sections](img/cable_holder_T24_weak_sections.png)

**Weakest section:** the arm under each inner place, about 19–21 × 20 mm (area about 340 mm², Z about 410 mm³ out of plane and 350 mm³ in plane). For a side knock on a tip, it is the end post under the outer place (14 × 20 mm).

| Load case (50 N unless stated) | Where it acts | Path · layer direction | Stress: shell / across the layers | Margin on the layer bond | Result |
|---|---|---|---|---|---|
| Coil weight, 0.3 kg (3 N) | outer place | arm in its plane · 45° | 0.16 / 0.08 MPa | > 100 | pass |
| Cable caught and pulled down (transfer) | outer place | arm in its plane · 45° | 2.7 / 1.3 MPa | 11 | pass |
| Hand pressing on the comb | comb front, 56 mm in front of the hub section | hub above the comb, across the layers | 1.1 MPa across (Z about 2500 mm³, section at 16 mm height) | 13 | pass |
| Coil pushed from the front | coil at an outer place | arm out of its plane · 45° | 4.2 / 2.1 MPa | 7 | **below 10** |
| Coil pushed sideways | coil at an outer place, along the plate | arm in its plane · 45° | 5.3 / 2.6 MPa | 6 | **below 10** |
| Hand pressing down on an arm tip | tip | arm in its plane · 45° | 4.9 / 2.5 MPa | 6 | **below 10** |
| Knock on an arm tip (bed, trolley) | tip, from the front or the side | arm out of or in its plane · 45° | 9–10 / 4.5–5.2 MPa | 3 | **below 10** |
| Coil lifted or pulled sideways by hand | coil | lifts out over the 16 mm lower wall | lets go | n/a | as intended (release) |
| Cable pulled forward out of the comb | cable | slides out of the open slot | lets go | n/a | as intended (release) |
| UMS slot | up to 1.5 kg in total | as all UMS V1 front parts, printed upright like them | inherited | n/a | inherited |

**Estimated failure at the layer bond** (default profile): about 150 N for a knock on an arm tip, 300 N for a hand pressing down on it, 300–350 N for a push on a coil at an outer place, and 550 N for a coil pulled down. **Stated working limit:** 0.5 kg per place and 1.5 kg in total, well under a third of these.

**Result: T24 is not met at the default profile.** Four cases are below the rule, so v2.0.1 is a trial print until the advisor decides. 4 perimeters / 40 % infill would raise these four cases to about 5–13, but the rule does not allow relying on it (§5.5). Options for the advisor:
- **v2.1, stronger arms:** 22 mm plate and 6 mm more wall under the places, 112 mm tall, about 95 g. The coil, hand and comb cases reach 10–23; the tip knock stays at about 5. This needs a design review.
- **Accept v2.0.1** as a documented exception, with the tip-knock risk recorded (R4).
- **Sealed internal slits** in the arms (§5.5, the advisor's option). Not modelled here.

The figures given at the v2.0 design reviews ("about 8–11") were wrong. They used the full arm band (37.5 × 20 mm, Z about 1000 mm³) instead of the section under the inner place. This build corrects them.

**Where it could bend or the layers open:** the arm under each inner place, the end posts, and the hub just above the comb. All three are on the follow-up checklist.

### Additional notes
- **Rejected concepts, kept for the record:**
  - v0.1 keyhole channels + finger: no sliders wanted;
  - v0.2 round 45° hooks: print quality;
  - v0.3 winding posts: openings and bend radius too small;
  - v0.4 bolted reel: no bolts; back too bulky;
  - v0.5 upright reel with pot: bulky, unstable, cavities;
  - v0.6 hooks: too sharp.
- **v1.0** (two flat-printed parts: hanger + slide-on comb): the requester asked for one piece and more curved comb edges.
- **v2.0 first review:** the 45° wedge between the comb and the body stopped short of the comb sides ("like the chamfer is cut before end"). It was replaced by the R7 fillet that wraps the comb down to the bed.
- **Forced by the one-piece upright print:** the arms rise at 45° (in v1.0 they hung down at 25° and printed flat, along the layers). Now half of every arm load crosses the layers, which is why T24 is not met. The 45° edges and the rounds show fine 0.2 mm layer steps.
- **Requester's rules:** cables never wound tightly; no small openings; no hardware; no flexing locks.

### Cleaning and disinfection
Wipe with Surfanios, bleach 1:10 or IPA, passing the wipe through each place and each slot. Do not autoclave.

### Packaging and storing instructions
One holder per bag. The bag label reads "Non-OEM accessory: 3D printed, MSF", with the version and print date. No marking on the part.

### Related links, standards, safety considerations
- MSF UMS V1: https://github.com/MSF3Dprinting/Universal-Mounting-System
- Secure Mount cable management (inspiration): https://securemount.com/products/cable-management/

### Spaulding Classification (IPC)
Non-critical (no patient contact). Low-level disinfection by wiping.

### Risk assessment (UMS, critical item)
| # | Hazard / failure point | Foreseeable harm | Likelihood | Severity | Mitigation |
|---|---|---|---|---|---|
| R1 | UMS slot fit too loose on the site's printer, or no lock | holder lifts off or drops with cables, connectors damaged | low | moderate | socket test before printing; locking dimple copied exactly (restored in v2.0.1) and checked against all six back parts; slot printed upright as in the UMS files; in-service checks |
| R2 | Coil knocked out of its place | cable falls, connector strained | low | low | 16 mm lower wall; coils lift out only upward |
| R3 | Cable left wound tightly | cable damage | low | moderate | instructions: loose hand coils only; R10 bearing |
| R4 | Arm cracks under an inner place or at an end post after a knock, a push on a coil or a hand on a tip (layers at 45°) | coils fall, connectors strained | medium | moderate | hand margins 3–7 for these cases, below the MSF rule of 10. Trial print until the advisor decides; v2.1 stronger arms proposed; follow-up checks; replace at the first crack |
| R5 | Soiling in the comb slots or coil places | IPC | medium | low | open shapes only, rounded junctions, light colour |
| R6 | Fine layer steps on the 45° edges and rounds hold residue | IPC | medium | low | narrow edges, wiped along; light colour shows soiling |

## VERIFICATION (from the build)
| Test | Result | Evidence |
|---|---|---|
| T4/T5/T6/T7/T8/T19 printability: holder and socket test, both overhang passes. The dimple's top facets reach 65° over 0.7 mm² in all (largest facet 0.014 mm²), as in UMS V1, inside the copied-interface zone | pass | docs/verification/export/EXPORT_LOG.txt, holder.check.json, coupon_socket.check.json |
| T19 dense section check: a section every 0.5 mm of height, holder and socket test | pass | docs/verification/export/holder_sections_every_0.5mm.check.json, coupon_socket_sections_every_0.5mm.check.json |
| Mesh as shipped (binary STL): watertight, 1 body, 0 zero-area faces | pass | check JSON files |
| T1–T3 parameter sweep: every slider at both ends and at inner values (25 one-parameter cases), plus 60 random combinations (30 holder, 30 socket test), each checked | 85 / 85 pass | docs/verification/export/sweep_report_2026-12-12.txt |
| T22 Customizer file = working file (volume, size, triangles) | pass | EXPORT_LOG (flatten --verify) |
| T25 Customizer lint (working and Customizer files) | pass | EXPORT_LOG |
| T18 UMS interface identical to the reference (v2.0.1, new method): the 40 mm interface region including the 1 mm root layer with the dimple; the dimple's depth profile; all ten UMS V1 back-part files placed as installed; the wall mount's safety lock | pass: difference 0.5 mm³ (slivers beside the slot's top corners, not on a mating face); dimple 0.8 mm deep, as the reference; every back part clashes exactly as with the reference front part; lock catch 1.2 mm, as the reference. v1.0 and v2.0 failed: the dimple was filled. | docs/verification/export/T18_interface_identity.json |
| T24 structural review (hand, skin model, sections every 0.5 mm along the arms) | **not met**: cable pulled down 11 and comb 13 pass; coil pushed 6–7, hand on a tip 6 and knock on a tip 3 are below 10 | docs/verification/export/T24_structural_review.json; this datasheet |
| T15 slicer grams and time | not run (no slicer in this environment) | record on the first print |
| Physical: socket test, first article, load, many-cycle use, cleaning | **not done** | follow-up schedule |

## Version history
| Version | Date | Change |
|---|---|---|
| 1.0 | 2026-12-11 | First release: two flat-printed parts (hanger + slide-on comb), after concepts v0.1–v0.8 |
| 2.0 | 2026-12-12 | One piece printed upright. Comb edges fully rounded. Arms rise at 45°. R10 half-round bearings on a 20 mm plate. R7 fillet wrapping the comb. Teardrop bed edges. Socket test renamed coupon_socket. Trial print: T24 below the MSF rule for pushes and knocks (structural review). |
| 2.0.1 | 2026-12-12 | UMS locking dimple restored. In v1.0 and v2.0 the plate behind the copied interface had filled it, so the back part's bump had nothing to click into (reported by the requester). The interface was checked again against the repo and all six back parts. No other change. |
