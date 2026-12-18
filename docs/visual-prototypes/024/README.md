# 024 · Commit an office floor

**Passed** · Open [024-commit-floor.rbxlx](../../../studio/024-commit-floor.rbxlx). Place the foundation, face the entrance and use E to preview the next office. E cancels and F confirms for 120 cash. The first floor leaves 600 cash. The next preview rises ten studs. The prompts stop at 25 paid floors.

![Committed office on the four foundation columns](024-r1-A-after.png)

## Server behavior

CommitFloor takes a request ID, plot ID, integer level and quoted price. This phase fixes the design to one glass office with four columns over the existing site. The server checks plot ownership before replaying receipts. The purchase runs without yielding. It records a stable f1–f25 entry with empty damage, records the receipt, deducts cash and publishes the model under the plot. FloorCount tracks the paid height. The preview is local. No blueprint changes or rent occur.

The [transaction contract](../../pre-production/004-build-transaction.md) applies within the current session. A matching retry returns the original balance and floor ID. Changed terms conflict. New intents can only target the next unoccupied level. The server retains up to 256 decisions per player, with a burst of 12 new requests and six replenished per second. Leaving releases the floors with the plot. Cash and receipts do not survive reconnects. Durable saves and structural warnings remain future work.

## Studio checks

Tested in Studio 0.751.0.7511587, solo Play. The Phase 023 baseline passed the foundation regression and lacked CommitFloor as expected. Run each scenario on the new place in a fresh session after the [foundation regression](../../../tests/022-foundation.client.luau).

1. Run the [single-charge test](../../../tests/024-commit.client.luau) on Client. It passed with one f1 and 600 cash after replay. Foreign plots, extra fields, a fractional level, skipped levels, changed quotes and occupied levels were rejected. The earlier rejection for level 2 remained a rejection after level 1 was built.
2. Continue from step 1. Temporarily set the player's Cash attribute to 3000 on the test server. Run the [limit test](../../../tests/024-limit.client.luau) on Client. Server inspection found 25 models centered at Y=16 through 256 in ten-stud increments. The next request returned FLOOR_LIMIT with 120 cash and no f26. The test balance is absent from the saved place.
3. In a fresh session run the [cancellation regression](../../../tests/023-floor-preview.client.luau) with the entrance in view. Two E cycles preserved the plot and 720 cash. E then F replaced the translucent preview with one server office and left 600. The second preview centered at Y=26. Cancel it and run the [concurrent test](../../../tests/024-concurrent.client.luau). Two submissions with one ID plus another ID for the same level produced one winning intent and one OCCUPIED outcome. After character reload the server still reported two floors and 480 cash. Setting test cash to 119 and requesting floor 3 returned INSUFFICIENT_FUNDS with no f3 or debit.

## Matched views

| Camera · world position → target | Preview | Paid |
| --- | --- | --- |
| A (−36,6,−4) → (−36,6,−36) | [Before](024-r1-A-before.png) | [After](024-r1-A-after.png) |
| Detail (−16,17,−15) → (−36,6,−40) | [Before](024-r1-Detail-before.png) | [After](024-r1-Detail-after.png) |
| B (48,36,64) → (0,16,0) | [Before](024-r1-B-before.png) | [After](024-r1-B-after.png) |
| B center crop | [Before](024-r1-B-before-mobile.png) | [After](024-r1-B-after-mobile.png) |

Plot-1 origin (−36,0,−36), frozen avatar at local (+8,0,+12) facing +Z. HUD hidden, 14:00, Level17, vertical FOV 60°, zero roll. The 1920 × 1080 viewport produced 1920 × 1079 JPEGs. PNGs normalized to 1920 × 1080. The B crop reduces the central 1600 × 900 to 800 × 450. The four corners remain seated after confirmation. Blue panes, white braces and the slab shadow distinguish the paid floor. Physical touch and simultaneous players remain untested.
