# 018 · Daylight

**Passed** · [018-daylight.rbxlx](../../../studio/018-daylight.rbxlx) adds Lighting to [Phase 017](../../../studio/017-exterior-lift.rbxlx) at f058a68. Workspace is unchanged. The [street reference](../../pre-production/005-visual-reference.md) calls for neutral intact supports, blue glazing and yellow machinery.

![Daylight at street level](018-r1-A-after.png)

## Studio comparison

Read the Phase 017 lighting in Studio, then launched Phase 018 in Play. Captured the loaded daylight first and reproduced the measured Phase 017 defaults locally for the before views. Both use 14:00. The baseline had shadows off, brightness 1, latitude 41.7333 and neutral 0.5 ambient indoors and out.

Client and server agreed on global shadows, softness 0.32, latitude 56, ambient RGB (0.40, 0.44, 0.51) and outdoor RGB (0.56, 0.61, 0.68). Studio 0.751.0.7511587 loaded brightness 3.135 and exposure 0 from XML values 2.2 and 0.12. Compare against the runtime values when checking future imports.

| Camera · position → target | Phase 017 lighting | Daylight |
| --- | --- | --- |
| A · (0,6,32) → (0,6,0) | [Before](018-r1-A-before.png) | [After](018-r1-A-after.png) |
| B · (48,36,64) → (0,16,0) | [Before](018-r1-B-before.png) | [After](018-r1-B-after.png) |
| Sky · (0,2,21) → (0,15,4) | [Before](018-r1-Sky-before.png) | [After](018-r1-Sky-after.png) |
| Shade · (-15,13,17) → (-7,3,4) | [Before](018-r1-Shade-before.png) | [After](018-r1-Shade-after.png) |
| B · central 1600 × 900 at half size | [Before](018-r1-B-before-mobile.png) | [After](018-r1-B-after-mobile.png) |

Expected both edges of the support to remain visible in sun and shade. Sky shows the bright front face and darker return against blue sky. Shade separates the front column from the slab while preserving the base plate and bolts. In B the lift partly hides the right column in both frames. The left support, white diagonals, hook and lift remain distinct in the crop.

Mean pixel luma in 13 × 13 patches centered at the PNG coordinates below uses 0.2126R + 0.7152G + 0.0722B on 8-bit channels. The absolute gap measures local separation.

| Support / background | Before | After | Absolute gap |
| --- | --- | --- | --- |
| Sky (540,795) / (648,795) | 125 / 169 | 226 / 169 | 44 → 57 |
| Shade (936,420) / (1035,420) | 122 / 141 | 217 / 132 | 19 → 85 |

Automatic quality, 60° vertical FOV, zero roll, HUD hidden, static machinery and frozen avatar facing +Z at (8,0,12) from the lot origin. Original Studio JPEGs measured 1920 × 1079 from a 1920 × 1080 viewport. PNGs normalized to 1920 × 1080. Restored the default simulator and closed both windows. Physical mobile and performance checks remain pending.
