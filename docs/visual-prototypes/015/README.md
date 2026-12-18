# 015 · Crane mast

**Passed** · [015-crane-mast.rbxlx](../../../studio/015-crane-mast.rbxlx) adds one static CraneMast model to the [Phase 014 place](../../../studio/014-glazed-bay.rbxlx) at aa7c4c0. The yellow open lattice follows the ground-level crane in *From Plot to Sky Tower*. The boom, cab, hook and counterweight remain outside this phase.

![Full mast beside the glazed bay, with the player for scale](015-r1-Detail-after.png)

## Repeat geometry

The mast stands at X=−16, Z=−4. Its four legs sit on 4-stud centers above a 7 × 7 stud pad. Base owns the first collar ring. Each of Section1, Section2 and Section3 adds two 5-stud lattice panels and their upper rings. The top is at Y=32. To check the repeat, translate a section vertically by 10 studs. The lower diagonals land on the preceding ring. Duplicating a collar at the join would introduce an overlap.

## Studio checks

Compare each leg end to the adjacent collar face. At each diagonal end, compare the inner brace face with the outer collar face and project both width edges onto that collar. Require positive edge clearance. Check every pair of oriented boxes for penetration using the three axes of each box and their nonzero pairwise cross products. Allow 0.001 studs for rounding at touching faces.

| Measurement | Client | Server |
| --- | ---: | ---: |
| Diagonal ends seated | 48/48 | 48/48 |
| Maximum face error, studs | 0.000022 | 0.000001 |
| Minimum edge clearance, studs | 0.16249 | 0.16258 |
| Overlapping pairs out of 16,471 | 0 | 0 |

The client compared 48 corresponding parts at each of the two repeats. All 96 matched in translated position, size and orientation. The [glazing regression](../014/README.md) retained six panes, a 0.32-stud setback and all 12,963 coverage samples. These are geometry checks only.

## Matched views

Studio 0.751.0.7511587, automatic quality, 14:00 lighting, vertical FOV 60°, HUD hidden. The stationary avatar faced +Z at X=8, Z=12. Only local mast visibility changed between each pair. After two blank exports, restarting Play restored capture. All r1 images below come from the fresh session.

| Camera → target | Control | Mast | Finding |
| --- | --- | --- | --- |
| A (0,6,32) → (0,6,0) | [Before](015-r1-A-before.png) | [After](015-r1-A-after.png) | The mast clears the foundation. Street framing crops the top. |
| Detail (−36,18,32) → (−7,15,−3) | [Before](015-r1-Detail-before.png) | [After](015-r1-Detail-after.png) | All six panels form one continuous silhouette. |
| Rim (−9,12,3) → (−15,11.5,−3) | [Before](015-r1-Rim-before.png) | [After](015-r1-Rim-after.png) | Adjacent braces share a collar with a single pin between them on each face. |
| Top (−20,5,6) → (−16,2,−4) | [Before](015-r1-Top-before.png) | [After](015-r1-Top-after.png) | The four base shoes meet the dark bed plate. |
| Bwide (48,36,64) → (0,2,0) | [Before](015-r1-Bwide-before.png) | [After](015-r1-Bwide-after.png) | The glazed bay obscures some lower lattice from this angle. The mast top remains clear. |

The [009a export procedure](../009a/README.md) retains the 1920 × 1079 MCP JPEGs alongside normalized 1920 × 1080 PNG comparisons. The 800 × 450 [before](015-r1-Bwide-before-mobile.png) and [after](015-r1-Bwide-after-mobile.png) crops check framing only.
