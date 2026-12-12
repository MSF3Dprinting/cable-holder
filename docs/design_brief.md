# Design brief: universal monitor cable and probe holder (UMS V1 front part)

**Request:** Monitoring / cables and probes holder. In wards and ERs, loose monitor cables and probes on beds and trolleys tangle, strain their connectors and get damaged during transfers. Devices: STD monitor EEMDMONP22- (Mindray VS8) and accessories, plus other monitors. Acceptance: dimensional fit, rounded edges, many-cycle use test, cleaning compatibility, labelled as a non-OEM accessory.

## Intake answers (2026-12-11)
- New universal **UMS V1 front part**; it is not a rework of the VS8 pole collar v2.0 (Nov 2026)
- Holds NIBP hose + cuff, SpO2 cable + finger sensor, temperature probe, ECG trunk cable / leads
- "Universal" means a range of sizes in one print
- Hung on UMS back parts: monitor stand pole, bed rail or headboard, trolley or bedside table
- Coiled cables + parked sensors; parts let go at about 5 N (see the design drivers below)
- Wiped between patients (Surfanios, bleach, IPA). Failure can damage the device or its cables → **critical item**
- PETG, light colour; Biomed + IPC sign-off; cable sizes not measured (published sizes)

## Design drivers from the requester's correction (concept v0.1 rejected in part)
1. Cables are **wound round winding posts**, not slid into channels → three winding pairs (hook 45° up + horizontal peg)
2. **Trays** for probes, sensors and small devices, for several cables → three open compartments with cable notches and drain holes
3. The side horns stay (coils of the NIBP hose with its cuff, and the ECG cable)
- Concept v0.1 (vertical keyhole channels, 45° sensor finger) is kept in the history; its 5 N release figure no longer applies.
4. v0.2 round hooks at 45° and teardrop pegs were rejected: "will not be printed nicely" → no round pegs or cylinders sticking out of a face; flat-sided profiles only
5. v0.3 winding posts (bar Ø-equivalent 16 × 10 mm, window 13 × 26 mm) were rejected: "the holes will be too small" and "the diameter of the cable coil will be too small, so the cable will be damaged" → openings large enough to pass a coiled bundle easily; **minimum bend / coil diameter** set by the requester (asked 2026-12-11); the same rule applies to the side horns (top radius 10 mm in v0.1–v0.3)

## Defaults
UMS interface copied from "Pulse oximeter holder.stl" (repo, July 2026). Printed upright as installed, with no supports. Tray walls 2.4 mm (robust against knocks and wiping). Hooks Ø12 mm (large radius for hands and cables). One holder per stand. Label on the packaging only.

## v1.0 → v2.0 (requester, 2026-12-12)
- **"It needs to be printed as one piece, not two."**
  - The UMS slot dictates an upright print (as in the UMS files), so the holder prints as installed.
  - The comb lies on the bed.
  - The wings that hung down at 25° became arms rising at 45°, which print without support (flagged in bold at the review).
- **"The front comb needs more curved edges where the cables and probes touch."**
  - Fingers with full round tops (R4), round tips and round slot ends (R5 with R4 top rounds).
  - Bottom edges start at 45° from the bed and blend into R3.
- **First v2.0 review:** "the transition of the front comb and back body is not nice at the edges, like the chamfer is cut before end". The 45° wedge was replaced by an R7 fillet that wraps the comb along the top, round both corners and down both sides to the bed.
- **Plate back to 20 mm** (the v0.7 request "thicker so the cable bends less"). The coil now rests on a full half-round R10.
- **Build pass (structural review):** the margins shown at the reviews were overstated. Corrected, at the default profile: cable pulled down 11, comb 13, coil pushed 6–7, hand on an arm tip 6, knock on an arm tip 3 (rule: 10). v2.0 ships as a trial print. Advisor decision open: v2.1 stronger arms (22 mm plate, +6 mm wall under the places), accept as an exception, or sealed slits.
- **v2.0.1 (requester: "I miss the locking point/hole"):** the UMS locking dimple was missing in v1.0 and v2.0. It is restored as an exact copy and checked against all six back parts. Nothing else changed.
