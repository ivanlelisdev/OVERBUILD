# 017 · Exterior lift shell

**Passed** · [017-exterior-lift.rbxlx](../../../studio/017-exterior-lift.rbxlx) adds ExteriorLift to [Phase 016](../../../studio/016-crane-boom.rbxlx) at ff532cc. The [street reference](../../pre-production/005-visual-reference.md) informed the yellow steel, blue glazing and open lattice. The 9.6 × 8.5 × 6.4 stud car opens toward the tower. The saved shell is static.

![Two standard R6 rigs standing inside the car](017-r1-Fit-loaded.png)

## Studio checks

- **Travel** · From the parked pose, offset Car vertically from −7.75 to +3.75 studs in 0.25 increments, then restore it. Expected the shoes to clear both guides. On client and server, GetPartsInPart found zero intersections with surrounding geometry across all 26 car parts at all 47 positions, excluding the car and player. The nearest shoe face is at Z=4.32, leaving 0.095 studs to the tracks and only 0.02 to the lower sockets. Preserve that clearance when changing the base.
- **Capacity** · In Play, placed two standard 4 × 5 × 1 R6 rigs facing the road with feet at Y=9.1 and centers at X=12.85 and 17.15, Z=7.8. Used root placement after the model pivot initially put the feet below the tread. Server bounds showed 0.25 studs on each side, 0.30 between rigs and 2.4 overhead. Client overlap checks found no body part intersecting the car. Larger accessories and moving riders remain untested.
- **Regression** · Checked both tie ends against the concrete column at Y=6 and steel post at Y=16 and the left guide. All ends met within 0.001 studs on client and server. XML comparison preserved all eight earlier models. No test rigs or scripts ship with the shell.

## Matched captures

Studio 0.751.0.7511587, automatic quality, ClockTime 14, 60° vertical FOV, zero roll, HUD hidden. Lot centered at world origin with +Z toward the road. Frozen avatar at (8, 0, 12) facing +Z. Hid only ExteriorLift locally for each baseline. Original Studio JPEGs from the 1920 × 1080 viewport measured 1920 × 1079 and were normalized to 1920 × 1080 PNGs. The left reference region at (20, 450), 380 × 100 pixels, matched exactly in all four pairs.

| Position → target | Before | After |
| --- | --- | --- |
| A · (0,6,32) → (0,6,0) | [Hidden](017-r1-A-before.png) | [Visible](017-r1-A-after.png) |
| B · (48,36,64) → (0,16,0) | [Hidden](017-r1-B-before.png) | [Visible](017-r1-B-after.png) |
| Detail · (23,14,25) → (15,12,6) | [Hidden](017-r1-Detail-before.png) | [Visible](017-r1-Detail-after.png) |
| Entry · (6,13,16) → (15,12,7.8) | [Hidden](017-r1-Entry-before.png) | [Visible](017-r1-Entry-after.png) |
| B · central 1600 × 900 at half size | [Hidden](017-r1-B-before-mobile.png) | [Visible](017-r1-B-after-mobile.png) |

The yellow car, lattice and hook remain distinct in the gameplay crop. The hook appears behind the upper lattice in Detail. Entry shows the open side and tread. The loaded view uses (15,12.5,20) → (15,12.5,7.8). Play stopped and the simulator returned to default. Physical mobile and performance checks remain pending.
