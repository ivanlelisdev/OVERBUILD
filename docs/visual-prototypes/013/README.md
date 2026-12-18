# 013 · Steel bay

**Passed** · [013-steel-bay.rbxlx](../../../studio/013-steel-bay.rbxlx) adds one SteelBay model to the [Phase 012 foundation](../../../studio/012-foundation.rbxlx) at 8d2dbdb. The chevron follows the pale exposed bracing in *From Plot to Sky Tower*. Dark backing plates and bolted gussets make the joints visible against the pale steel.

![Road-facing steel bay on the two front columns](013-r1-A-after.png)

## Assembly and repeat test

The shoe centers sit over the SW and SE caps at X = ±8, Z = 4. Each shoe starts at Y = 11. The header ends at Y = 21. The bay owns the top beam. A vertical copy needs only a 10-stud upward translation.

1. In Play, clone SteelBay and translate its pivot by (0, 10, 0) without rotation. Check both models against a 0.001-stud tolerance. The client temporarily displayed the copy for the repeat view. The saved place contains one bay.
2. Compare each brace’s Heel and Crown attachments with its physical ends and joint targets. The heel centers are at (±8, 12.02, 4.98) and the crowns at (±0.52, 20.18, 4.98). Add 10 to Y for the copy. Project both width edges of each end into the local frames of its front and back plates. Require positive edge clearance and contact on both faces.
3. Check the foundation cap or previous upper flange against the shoe, then the shoe, post, collar and lower flange in sequence. Check that both shoes remain on the column centerlines.

| Studio measurement across both bays | Server | Client |
| --- | ---: | ---: |
| Brace ends checked | 8 | 8 |
| Maximum endpoint error (studs) | 0.00000024 | 0.00017212 |
| Maximum contact gap (studs) | 0.00000180 | 0.00000180 |
| Minimum plate edge clearance (studs) | 0.40725 | 0.40739 |

An initial 0.02-stud gap at the front plates was corrected by moving the plates and bolt heads inward. The table records the retest. Foundation-only rays confirmed all four cap tops at Y = 11. Unfiltered rays now encounter steel above the front caps. The entry and spawn still meet Entry and Deck when the avatar is excluded.

## Visual evidence

Studio 0.751.0.7511587, one local Play client, automatic quality, 14:00 lighting, vertical FOV 60°, HUD hidden. The stationary avatar faced +Z at X=8, Z=12. The first four controls hide SteelBay locally. The final pair compares one bay with two. The r1 files show the corrected geometry.

| Camera → target | Before | After | Review |
| --- | --- | --- | --- |
| A (0,6,32) → (0,6,0) | [Foundation](013-r1-A-before.png) | [Steel](013-r1-A-after.png) | Clear opening and aligned shoes above both columns. |
| Detail (16,19,28) → (0,11,1) | [Foundation](013-r1-Detail-before.png) | [Steel](013-r1-Detail-after.png) | Flanges, web and ribs read separately. |
| Rim (4,18,10) → (0,20.18,4.9) | [Control](013-r1-Rim-before.png) | [Apex](013-r1-Rim-after.png) | Both diagonals disappear behind the plate without daylight at the joint. |
| Bwide (48,36,64) → (0,2,0) | [Foundation](013-r1-Bwide-before.png) | [Steel](013-r1-Bwide-after.png) | The chevron remains recognizable at gameplay distance. |
| Top (0,19,24) → (0,21,4) | [Single](013-r1-Top-before.png) | [Repeat](013-r1-Top-after.png) | Upper shoes meet the shared header without a visible gap or duplicate beam. |

The [009a procedure](../009a/README.md) retains 1920 × 1079 MCP JPEGs beside the normalized 1920 × 1080 PNGs. The 800 × 450 [before](013-r1-Bwide-before-mobile.png) and [after](013-r1-Bwide-after-mobile.png) crops check framing only. This static prototype does not simulate structural loads.
