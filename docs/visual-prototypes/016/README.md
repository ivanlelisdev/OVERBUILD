# 016 · Crane boom

**Passed** · [016-crane-boom.rbxlx](../../../studio/016-crane-boom.rbxlx) adds one static CraneBoom model to [Phase 015](../../../studio/015-crane-mast.rbxlx) at e927f51. The open yellow truss and dark stays follow the ground-level crane in *From Plot to Sky Tower*.

![Boom in profile with rear ballast, glazed cab and open hook](016-r1-Detail-after.png)

## Studio review

Started Play in Studio 0.751.0.7511587. Hid only CraneBoom locally for the baseline and compared the same cameras with it visible. Expected the cab, counterweight and hook to remain distinct at gameplay distance. In Bwide the blue cab sits beside the mast, the concrete blocks hang under the short rear arm and the open hook reads against the water. The avatar at (8, 2, 12) gives scale. In A the pulley projects against the bay edge. Detail and the clearance check below confirm separation.

| View | Position → target in studs | Before | After |
| --- | --- | --- | --- |
| A | (0,6,32) → (-6,30,-4) | [Hidden](016-r1-A-before.png) | [Visible](016-r1-A-after.png) |
| Detail | (-6,30,38) → (-6,30,-4) | [Hidden](016-r1-Detail-before.png) | [Visible](016-r1-Detail-after.png) |
| Bwide | (38,36,72) → (-4,21,0) | [Hidden](016-r1-Bwide-before.png) | [Visible](016-r1-Bwide-after.png) |
| Cab | (-5,36,9) → (-16,35,-4) | [Hidden](016-r1-Cab-before.png) | [Visible](016-r1-Cab-after.png) |
| Hook | (16,23,4) → (12,23,-4) | [Hidden](016-r1-Hook-before.png) | [Visible](016-r1-Hook-after.png) |
| Bwide crop | Center 1600 × 900 reduced to 800 × 450 | [Hidden](016-r1-Bwide-before-mobile.png) | [Visible](016-r1-Bwide-after-mobile.png) |

A aims upward from street level to frame the boom. FOV 60°, ClockTime 14, automatic quality, HUD hidden. The simulator viewport measured 1920 × 1080. Original Studio JPEGs measured 1920 × 1079 and were normalized to 1920 × 1080 for the PNG pairs. Play stopped and the simulator returned to default. The crop checks legibility only.

## Fit and regression

On both client and server, checked the seat underside against the four upper corner nodes. All four met at Y=32. Both lines span Y=25 to 36.14 between the pulley and trolley. The hoist including the seven hook segments clears the combined steel and glazed bay bounds by 1.73 studs along X. All 164 boom parts were anchored with collision disabled. The mast retained 182 anchored parts. XML comparison confirmed all seven earlier models unchanged and no scripts in the place.

The cab is a visual shell. Rotation, lifting and occupancy are outside this check. Physical mobile and performance testing remain pending.
