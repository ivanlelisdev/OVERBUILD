# 054 | Eco-modern facade

Open [054](../../../studio/054-eco.rbxlx), select Inspect, choose a connected floor with Next and tap its finish. Green marks the current choice. The server retains the built finish separately from design intent. The street terrace is decorative and noncolliding. It adds no walkable area or structural contacts.

## Matched Studio views

The [053b camera](../053b/README.md) looks from (-7,12,10) to (-36,15,-40). The avatar stands at street level. The four central window groups span 19.2 studs. The ledge meets the south sill at 17.36 studs from center. Pale bands and exposed braces retain the [005 silhouette](../../pre-production/005-street-reference.md). Teal glazing, timber rails and paired planters distinguish the finish.

| Glass | Industrial | Eco-modern |
|---|---|---|
| ![Glass](Glass054.jpg) | ![Industrial](Industrial054.jpg) | ![Eco](Eco054.jpg) |

![Sill and planters](Detail054.jpg)
![Stacked terraces](Stack054.jpg)
![Simulated touch controls](Controls054.jpg)
![Mixed finishes at gameplay distance](Gameplay054.jpg)

## Solo Play checks

1. Start with 022 on Client and one office. Run 053-facade through three payments. Expected unchanged readings and rent. Glass, industrial and restored glass passed at 12 cash per tick. Tap Eco-modern in simulated iPhone 14 landscape. Cash advanced from 636 to 648, weight stayed 10 WU and the selected button turned green.
2. Return to glass and add a second office. Run [054-terraces](../../../tests/054-terraces.client.luau) and 053b2-wide. Expected two flush ledges at ten-stud pitch. All six transitions passed, with no overlap detected against queryable floor geometry. Support revision, floor readings, corner alignment and 24 extra mullions per floor stayed intact.
3. Fresh Play with 022, 038a-safe, 054-terraces and 053b3-balance. Both generators passed the same swaps. Extending and retracting the east edge held 48 WU and unchanged supports. The terrace follows floor transforms as a child of the floor model. Collapse motion, multiplayer, physical devices and persistence remain unverified.
