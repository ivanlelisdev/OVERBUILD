# 019 · Five-floor test tower

**Passed** · [019-test-tower.rbxlx](../../../studio/019-test-tower.rbxlx) builds on [Phase 018](../../../studio/018-daylight.rbxlx) at d1cfff6. TestTower contains five identical 10-stud floors from Y=11 to 61. Each has 214 anchored parts and 24 blue panes. The original SteelBay and GlazedBay now live under TestTower/Floor1/Front. The rear faces the opposite direction. Glazed sides and decks close the volume. The white bands and blue glazing follow the [street reference](../../pre-production/005-visual-reference.md).

![Full tower and raised crane](019-r1-Full-after-mobile.png)

The original jib would intersect the tower. Three additional copies of the mast section raise the boom seat from Y=32 to 62. The lift remains at the first bay. No scripts or additional towers were added.

## Fit in Studio Play

Expected four continuous joins with no overlapping floor assemblies. The first test found a 0.02-stud intrusion at each side frame meeting a collar. Stepped the end mullions inward for their upper 0.19 studs, reopened the corrected place and repeated these checks on both client and server.

- Counted 1,070 anchored tower parts and 120 panes. Shoe bottoms and upper flange tops differed from their target elevations by at most 0.00000153 studs.
- For each join at Y=21, 31, 41 and 51, cast 3-stud rays inward from all four sides at Y ± 0.01. Used 87 positions per side at 0.2-stud spacing. All 2,784 rays hit on each runtime.
- Part overlap queries found no intersections across neighboring floors, between new side or deck parts and the other floor components, or between the tower and the foundation, lift or crane. The query excluded internal contacts within each reused front or rear bay.
- Daylight retained runtime brightness 3.135. XML checks preserved Lighting, the lot, road, coastline, foundation, lift and original front bay geometry.

## Matched views

Studio 0.751.0.7511587, automatic quality, 14:00 daylight, 60° vertical FOV, zero roll, HUD hidden. Lot origin at world zero. Frozen avatar facing +Z at (8,0,12). For the baseline, retained the original front bay, removed the added geometry locally and lowered the boom 30 studs. The 1920 × 1080 viewport yielded 1919 × 1080 JPEGs. PNGs normalized to 1920 × 1080. Crops use the central 1600 × 900 at half size.

| Camera · position → target | Baseline | Tower |
| --- | --- | --- |
| A · (0,6,32) → (0,6,0) | [Before](019-r1-A-before.png) | [After](019-r1-A-after.png) |
| B · (48,36,64) → (0,16,0) | [Before](019-r1-B-before.png) | [After](019-r1-B-after.png) |
| Full · (55,42,86) → (0,33,-4) | [Before](019-r1-Full-before.png) | [After](019-r1-Full-after.png) |
| Joint · (20,32,19) → (7,31,4) | [Before](019-r1-Joint-before.png) | [After](019-r1-Joint-after.png) |
| Rear · (-45,34,-74) → (0,31,-4) | [Before](019-r1-Rear-before.png) | [After](019-r1-Rear-after.png) |
| B crop | [Before](019-r1-B-before-mobile.png) | [After](019-r1-B-after-mobile.png) |
| Full crop | [Before](019-r1-Full-before-mobile.png) | [After](019-r1-Full-after-mobile.png) |

The gameplay crop cuts off the roof. Full shows all five floors and the crane. After changing viewpoints, returned to [Full](019-r1-Full-repeat.png) and [Joint](019-r1-Joint-repeat.png). Full matched at every third pixel sampled in the central region. Joint had small color variations (583 of 34,840 pixels differed in the strip x=600–1269, y=538–589, maximum green difference 10/255). No visible flicker or open seam appeared in these views. This samples fixed viewpoints only. Physical mobile and sustained motion remain unverified.
