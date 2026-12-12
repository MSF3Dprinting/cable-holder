# Universal cable holder with containment comb, one piece (UMS V1)
![overview](img/cable_holder_review_overview.png)

**Status: trial print, not for clinical use yet.** The hand strength check at the default print profile is below the MSF rule (a margin of 10 on the layer bond) for a push on a coil, a hand on an arm tip and a knock on an arm tip. The 3D printing advisor decides before any clinical use (DATASHEET, structural review).

**What it is:** one printed part that holds patient-monitor cables. It has 4 places for hand-coiled cables and a 4-slot comb at the front where sensor and plug ends rest. It is a UMS V1 front part, after the Secure Mount SM06-755-R4 hanger and SM06-740-UCC containment head.

**Use:** on a monitor stand pole, bed rail, trolley or wall, wherever a UMS V1 back part is fitted. Each place takes one loosely hand-coiled cable: NIBP hose with cuff, ECG, SpO2 or temperature.

**Not for:** carrying devices, IV bags or any load above 0.5 kg per place or 1.5 kg in total; winding cables tightly.

**Fits:** any UMS V1 back part. The slot is copied exactly from the UMS V1 "Pulse oximeter holder", including its **locking dimple**: the small hole the back part's bump clicks into ([picture](img/cable_holder_ums_lock_section.png)). It was checked against all six UMS V1 back parts. The comb takes Mindray VS8 (EEMDMONP22-) cables, and other monitors' cables up to 9 mm.

**Holds:** about 0.3 kg of coiled cable per place; up to 0.5 kg per place and 1.5 kg in total (the UMS slot). Hand check, 50 N, default profile, margin on the layer bond: cable pulled down 11, hand on the comb 13, coil pushed 6–7, hand on an arm tip 6, knock on an arm tip 3. Nothing has been load-tested yet.

**Critical item:** yes. Biomed and IPC approve it before use.

**Non-OEM accessory:** label the bag, not the part.

## Parts to print
| # | Part | File | Qty | Picture |
|---|---|---|---|---|
| T | UMS socket test: print it first and slide it onto a back part | `stl/cable_holder_coupon_socket_v2.0.1.stl` | 1 | ![](img/cable_holder_coupon_socket_iso.png) |
| 1 | Holder (one piece) | `stl/cable_holder_holder_v2.0.1.stl` | 1 | ![](img/cable_holder_holder_iso.png) |

Both files are in print position. The holder prints **standing up, exactly as it hangs**: the comb lies on the bed and the UMS slot is upright at the back, as in the UMS files. The arms rise at 45°, so they need no support. Print with no supports and no brim.

## Hardware
None.

## Print
- **Material:** PETG, white or a light colour. PLA is acceptable for a trial print only.
- **Settings:** the printer's default profile (0.2 mm layers, 2 perimeters, 15 % infill). 4 perimeters and 40–60 % infill are recommended as an extra; the hand check does not rely on them.
- **Weight and time:** about 78 g for the holder and 19 g for the socket test, estimated from the model. They were not sliced here, so record the slicer's grams and time on the first print.
- **Order:** print the socket test first. It must slide onto the back part easily, click into place (the bump drops into the dimple) and hold without rattle. If it doesn't, tell the 3D printing advisor before printing the holder.

## Install and use
![in place](img/cable_holder_holder_context.png) ![sliding on](img/cable_holder_holder_exploded.png)
1. **Mount:** slide the holder down onto the UMS V1 back part until it clicks: the bump drops into the dimple. On the wall mount, the safety lock also snaps over the top of the slot.
2. **Coils:** coil each spare cable loosely by hand, with loops of about 15–20 cm (Ø 100 mm or more). Lift the coil over an arm tip and let it slide down into a place. Put one cable in each place, and the NIBP hose with its cuff on an outer place. Never wind tightly.
3. **Sensor and plug ends:** slide the cable into a comb slot from the front. The head rests on top.
4. **Before a transfer:** lift the coils off. Cables slide out of the comb to the front.

**Openings:** the 4 coil places are open at the top and the 4 comb slots are open at the front. There are no other openings and no closed pockets.

## Where cables touch
![edges](img/cable_holder_review_edges.png)
- **Comb:** the fingers have full round tops (R4), round tips and round slot ends. The bottom edges start at 45° and blend into R3.
- **Coil places:** a coil rests on a full half-round (R10) across the 20 mm plate.
- **Joint:** an R7 fillet wraps the comb where it meets the body ([before and after](img/cable_holder_review_joint.png)).

## Clean
Wipe with Surfanios, bleach 1:10 or IPA, passing the wipe through each place and each comb slot. Do not autoclave.

## Check
**Before use:**
- it slides on without forcing and does not rattle;
- it clicks into place and does not lift off without a firm pull upward;
- hang and remove a coil 10 times;
- drop a cable into each comb slot and pull it out again;
- no sharp edges or strings;
- it is cleaned.

**Hold limit:** 0.5 kg per place, 1.5 kg in total.

**Not verified yet:** nothing has been printed. Not checked: the fit on a real UMS back part, print quality of the arm tips and comb, grams and time, strength (hand estimates only), many-cycle use and cleaning.

**Then, validated by the 3D printing advisor:**
| When | Check | Date | Result | Validated |
|---|---|---|---|---|
| Installation day | fit, function, stability, cleaned | | | |
| + 2 weeks | cracks, whitened areas, layers opening (arm roots, comb joint), cleanliness | | | |
| + 1 month | same + wear in the coil places and comb slots | | | |
| + 3 months | same + keep / reprint / redesign | | | |
| + 6 months, + 12 months, then every 6 months (critical item) | same | | | |

Replace it at the first crack, whitened area or opening layer. Reprinting is the normal fix.

## Details
`DATASHEET.md` holds the full specification: parameters, structural review, tests, risk assessment, readiness and version history. `cable_holder_customizer.scad` is the one-file version for the OpenSCAD Customizer, with sliders and menus.

| Role | Name | Date |
|---|---|---|
| Designed by | Claude (Anthropic), msf-3dp-design skill v1.5.0, for the MSF 3D Printing Advisor | 2026-12-12 |
| Approved by (Biomed / IPC) | | |
| Tested by | | |

Version 2.0.1 (trial print), 2026-12-12. Designed by Claude using the MSF 3D printing design skill v1.5.0 (https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL), for verification and accountability.
