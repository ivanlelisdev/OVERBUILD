# 033a · Stability before inspection

Start [033a-risk](../../../studio/033a-risk.rbxlx) in solo Play with an empty plot. Run the [client check](../../../tests/033a-risk.client.luau) on desktop and after each simulated rotation. Expect white **Pending inspection** with room for the full message, clear of cash and objective. No safety rating is available.

The [033 portrait baseline](PortraitBefore.jpg) failed the width check at 140 px. At the same 374 px safe width, the [revised portrait](PortraitAfter.jpg) gave the 143 × 16 px text a 160 × 22 px slot. Landscape at 666 px and desktop at 802 px also passed. At [318 px](Stacked.jpg) the fields stacked and Stability had 174 px. Audio and movement controls stayed clear.

The desktop [before](Before.jpg) and [after](After.jpg) views kept the same layout. Restore the default device and run [022](../../../tests/022-foundation.client.luau), [033](../../../tests/033-hud.client.luau) and the client check again. The foundation charged once. Quote, crane, purchase and rent checks passed. The [gameplay view](Gameplay.jpg) showed 612 cash, Preview floor 2 and Pending inspection.
