# 027 · Material hoist

**Passed** · Open [027-material-hoist.rbxlx](../../../studio/027-material-hoist.rbxlx), place a foundation and face the yellow mast on its right. Press H near the switch. One strapped pallet travels ten studs up and five studs across to the shelf. The empty carriage returns automatically.

![Pallet reaching the receiving shelf](027-r1-Detail-motion.png)

Each foundation has one cargo delivery. The machine has no passenger controls, reload or economy effects. The server checks ownership and distance, reserves the pallet before scheduling movement and transfers the original pallet from the carriage to the hoist at six seconds. Clients animate from the replicated start time. The four-second empty return ends at ten seconds. Removing the foundation removes its hoist.

## Studio verification

Studio 0.751.0.7511587, solo Play. The [026 baseline](../../../studio/026-alignment.rbxlx) had no hoist. The first implementation received the model before its controls, so the client now waits for the moving parts and controls. Reopened the corrected place for both checks.

1. Before construction a request returned NO_HOIST. Run the [foundation check](../../../tests/022-foundation.client.luau), start the [hoist regression](../../../tests/027-hoist.client.luau) on Client and press H. Expect one transfer, an empty return and unchanged cash. Across 354 motion samples the skid stayed 0.45 studs above the carriage center. The original pallet changed parent once. Client and server reported Delivered, one release, skid at (−24,11.2,−32) and carriage at (−19,0.75,−32). Cash stayed at 720. A foreign plot request returned FORBIDDEN. Requests during travel, return and after delivery returned ALREADY_STARTED.
2. In another fresh session after foundation placement, issue five concurrent RunHoist requests for plot-1 and reload the character during travel. One returned STARTED and four returned ALREADY_STARTED. Both client and server again reported one release and the same final positions.
3. After the first delivery the [crane regression](../../../tests/025-crane.client.luau) passed 210 samples and exact return. The [alignment regression](../../../tests/026-alignment.client.luau) passed miss, retry, capped bonus, receipt replay and stale token checks. The delivered pallet stayed on the shelf.

## Matched views

| World camera → target | Ready | Moving | Delivered |
| --- | --- | --- | --- |
| A (−36,6,−4) → (−30,7,−34) | [Before](027-r1-A-before.png) | [Lift](027-r1-A-motion.png) | [After](027-r1-A-after.png) |
| Detail (−12,10,−16) → (−22,8,−32) | [Before](027-r1-Detail-before.png) | [Lift](027-r1-Detail-motion.png) | [After](027-r1-Detail-after.png) |
| B (48,36,64) → (0,16,0) | [Before](027-r1-B-before.png) | [Lift](027-r1-B-motion.png) | [After](027-r1-B-after.png) |
| B center crop | [Before](027-r1-B-before-mobile.png) | [Lift](027-r1-B-motion-mobile.png) | [After](027-r1-B-after-mobile.png) |

Plot-1 origin (−36,0,−36), frozen avatar at local (+8,0,+12) facing +Z. HUD hidden, 14:00 daylight, Level17, 60° vertical FOV and zero roll. The 1920 × 1080 viewport produced 1920 × 1079 JPEGs. PNG copies normalized to viewport size. The crop reduces the central 1600 × 900 to 800 × 450. A shows the pallet clearing the avatar. Detail shows the receiving shelf level with the platform. The two yellow machines remain distinct in B. Physical touch and remote observers remain unverified.
