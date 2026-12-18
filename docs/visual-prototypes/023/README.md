# 023 · Preview and cancel an office floor

**Passed** · Tested [023-floor-preview.rbxlx](../../../studio/023-floor-preview.rbxlx) from 69951b9 in Studio 0.751.0.7511587. The cloud run had checked two cycles with mocked services. This review used solo Play with a separate client and server.

![Translucent first office floor over the foundation](023-r1-A-preview.png)

## Reproduce

1. In a fresh client run the [foundation regression](../../../tests/022-foundation.client.luau). Expect one foundation and 720 cash after the 80 cash purchase. The test passed, including duplicate rejection.
2. Run the [preview regression](../../../tests/023-floor-preview.client.luau) on Client. At the entrance press E for **Preview floor**, then E for **Cancel preview**. Repeat once. During preview check Workspace on Server.
3. Expect only the local player to see the translucent floor. Expect cancellation to restore the original plot without a charge. Both cycles passed. The client counted 214 anchored parts with transparency at least 0.5 and collision, touch and queries disabled. The server had no Workspace.FloorPreview and retained 720 cash. Both cancellations removed the preview, preserved the foundation instance and left all plot parts, transforms, sizes, parents and cash unchanged.

During a separate capture cycle all four shoe centers met the corresponding cap plates at Y=11. The maximum contact error was below 0.000001 studs. The blue panels and braces remain visible through the translucent shell. Clearing OwnerUserId locally and reloading the character from the server in separate trials each removed the preview. Restoring ownership re-enabled the prompt.

## Matched views

| World camera → target | Foundation | Preview | Cancelled |
| --- | --- | --- | --- |
| A (−36,6,−4) → (−36,6,−36) | [Before](023-r1-A-before.png) | [Office](023-r1-A-preview.png) | [After](023-r1-A-after.png) |
| Detail (−16,17,−15) → (−36,4,−40) | [Before](023-r1-Detail-before.png) | [Office](023-r1-Detail-preview.png) | [After](023-r1-Detail-after.png) |
| B (48,36,64) → (0,16,0) | [Before](023-r1-B-before.png) | [Office](023-r1-B-preview.png) | [After](023-r1-B-after.png) |
| B center crop | [Before](023-r1-B-before-mobile.png) | [Office](023-r1-B-preview-mobile.png) | [After](023-r1-B-after-mobile.png) |

Plot-1 origin (−36,0,−36), avatar frozen at local (+8,0,+12) facing +Z, HUD hidden, 14:00 daylight, Level17, 60° vertical FOV and zero roll. Studio reported 1920 × 1080. Original 1920 × 1079 JPEGs accompany normalized PNGs. The central 1600 × 900 crop was reduced to 800 × 450.

Before and after PNG hashes matched for A and Detail. B showed no residual floor. Its crop differed at 98 of 360,000 pixels, with a maximum channel difference of 38. The geometry checks above compare instances directly. Physical touch and a second observer client remain untested.
