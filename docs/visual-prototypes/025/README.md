# 025 · Crane delivery and return

**Passed** · Open [025-crane.rbxlx](../../../studio/025-crane.rbxlx). Place the foundation, face the entrance and press E. The trolley carries the office header 12 studs in two seconds, then lowers it five studs in 1.5 seconds. Press E during travel or at rest over the columns to return the load. Once seated, F confirms the purchase and sends the empty hook home.

![Four straps supporting the slab over the office preview](025-r1-Detail-seated.png)

The owner's client assembles the [mast](../015/README.md) and [boom](../016/README.md). The moving load is a copy of the office header. Its counterpart in the preview stays invisible to prevent overlapping surfaces. The load starts suspended at the pickup point. The preview appears when it lands. The paid model replaces both on confirmation. The mast adds a ten-stud section after the hook returns for the next level. Server purchase rules remain unchanged from [024](../024/README.md).

## Studio verification

Studio 0.751.0.7511587, solo Play. The original 024 place passed the [foundation regression](../../../tests/022-foundation.client.luau) and had no PlotCrane. The new place passed the same test. Start the [motion regression](../../../tests/025-crane.client.luau) on Client with the crane idle. Press E, wait for Seated, then press E again. Repeat after buying level one.

| Check | Expected and observed |
| --- | --- |
| Cancel during traverse | With the load at X=−27.93 and F disabled, E reversed travel. Pulley returned to (−24,33.56,−40), payload absent and cash 720. |
| Cancel after seating | Slab reached (−36,20.35,−40) and matched the header within 0.001 studs. Both lines met trolley and pulley throughout 210 samples. All hoist transforms and sizes returned exactly. Foundation unchanged, no preview or payload, 720 cash. |
| Confirm with F | Payload released, hook returned empty and seat rose to Y=42.22. Server saw the paid f1 header at Y=20.35, no local rig and 600 cash. |
| Cancel level two | Header reached Y=30.35. Another 210 samples passed. Hoist returned to the raised rest pose with 600 cash and the original foundation. |

## Matched views

| World camera → target | Rest | Seated | Cancelled |
| --- | --- | --- | --- |
| A (−36,6,−4) → (−36,21,−40) | [Before](025-r1-A-before.png) | [Load](025-r1-A-seated.png) | [After](025-r1-A-after.png) |
| Detail (−32,23,6) → (−40,23,−40) | [Before](025-r1-Detail-before.png) | [Load](025-r1-Detail-seated.png) | [After](025-r1-Detail-after.png) |
| B (48,36,64) → (0,16,0) | [Before](025-r1-B-before.png) | [Load](025-r1-B-seated.png) | [After](025-r1-B-after.png) |
| B center crop | [Before](025-r1-B-before-mobile.png) | [Load](025-r1-B-seated-mobile.png) | [After](025-r1-B-after-mobile.png) |

A aims up to retain the jib. Detail separates the straps and hook from the roof. B keeps the avatar and adjacent plots visible. Plot-1 origin (−36,0,−36), frozen avatar at local (+8,0,+12) facing +Z. HUD hidden, 14:00 daylight, Level17, 60° vertical FOV and zero roll. Studio returned 1920 × 1079 JPEGs for the 1920 × 1080 viewport. PNGs normalized to viewport size. The crop reduces the central 1600 × 900 to 800 × 450.

Physical touch, observer clients and crane travel above level two remain untested.
