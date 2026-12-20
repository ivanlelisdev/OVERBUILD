# 041h · Directional lean

[Place](../../../studio/041h-lean.rbxlx) · [Client checks](../../../tests/041h-lean.client.luau) · [Applied moment fixture](../../../tests/041h-moment.server.luau)

## Reproduction

In fresh solo Studio Play, run 022-foundation and 038a-safe on Client. The two generator floors weigh 48 WU. Run the client checks. The 041g baseline lacked a visual lean. With 041h the collision deck remained stationary, both loaded shoe centers stayed within 0.001 studs of their seats and reversing either horizontal axis reversed the tilt. Centered 37.5% and directional 95% remained upright. Removing the load restored visibility and removed the cosmetic parts.

Run the server fixture with sign 1, −1 and 0 in that order. This isolated solve supplies the display attributes for the shots. It uses the actual reaction and tipping modules without introducing a weather system. A 32 WU-cell push in either direction left an 8 WU-cell outward moment against 6.4 resistance. Reactions summed to 48 WU each time. At 125% the client reached the 3° cap. Floor 2 deck X moved +0.54977 and −0.54976 studs. The server deck stayed upright.

| Safe | East | West | Restored |
| --- | --- | --- | --- |
| ![Safe](safe.jpg) | ![East](east.jpg) | ![West](west.jpg) | ![Restored](restored.jpg) |

[Gameplay before](gameBefore.jpg) · [Gameplay after](gameAfter.jpg) · [Avatar and foundation](scale.jpg)

The loaded edge remains seated while the opposite edge rises. Both floors retain their relative alignment. Front camera (−36,23,4) aimed at (−36,20,−40). Gameplay (12,46,24) aimed at (−36,26,−40). Studio 0.751.0.7511598, 749 × 388 viewport, 60° FOV, 14:00, brightness 3.13515. Saved Lighting XML matched 041g. The prior Compatibility-to-Voxel migration limits comparison to current rendering.

## Live load and regression

In a separate two-generator session set all four floor 1 shoes to OriginalQuality 0.46 on Server. Invoke ServerStorage.MoveGeneratorMass on f2 at X offsets +0.5, −0.5 and 0 cells with Z zero. Restore quality to 1. The live gravity solver produced [east](liveEast.jpg) then [west](liveWest.jpg) warnings at 112.4% and 112.8% without residual tipping. Cosmetic tilt followed the overloaded side. Returning to safety removed the copies while preserving wear. The 041g muted regression passed with 0.04259 studs normal travel and under 0.00001 reduced.

## Limits

The strongest directional overload selects one rigid segment. The response is 12° per unit above 1, capped at 3°. This is a rendered pose. Walkable surfaces, queries and load calculations remain at their original coordinates. Two floors added 428 client-only parts during lean. Full-height cost, multiplayer and moving avatars on tilted floors remain unmeasured.
