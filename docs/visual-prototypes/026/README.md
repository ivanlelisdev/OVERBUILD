# 026 · Manual alignment

**Passed** · Open [026-alignment.rbxlx](../../../studio/026-alignment.rbxlx). Place the foundation and press E to deliver the office slab. Once seated, F still buys normally. For a precision attempt press G, then F when the prompt reads **CENTER - Drop**. A miss keeps the slab moving. Try F again on the next pass or press E to cancel.

![Slab moving above the office frame](026-r1-Detail-aim.png)

## Tuning and scoring

Manual mode lifts the load two studs and moves the trolley three studs to either side. Each sweep takes six seconds with a center crossing every three seconds. The first second is excluded. The chosen tolerance is 0.85 studs, giving about 0.55 seconds per crossing. The server scores at receipt time using its own clock. Network delay can affect close calls.

The player needs the full 120 cash. A precise drop earns **6 cash once** (5% of price), for a net cost of 114. These are initial tuning choices. The server binds the attempt to the player, character, plot and next level. It checks the token and computes the offset independently. A miss leaves construction and cash untouched. A retry uses a new request ID. An identical replay returns the original decision. Cash and receipts remain session-only.

## Verification

Studio 0.751.0.7511587, solo Play. Run the [foundation check](../../../tests/022-foundation.client.luau) followed by the [alignment test](../../../tests/026-alignment.client.luau) on Client. The [025 baseline](../../../studio/025-crane.rbxlx) lacked StartAlignment as expected.

| Action | Expected and observed |
| --- | --- |
| Start on a foreign plot or skipped level, then submit a forged token | No start and no award. Forged token returned STALE. |
| Drop at 1.5 seconds then retry at 3 seconds | MISSED with 720 cash and no f1, then COMMITTED with 606 cash. Replaying either decision preserved the outcome. Changed terms conflicted and reuse on level two failed. |
| Repeat using E, G and F in a fresh session | The prompt reported a miss. On the next centered input the server reported one paid floor, PrecisionBonus 6 and 606 cash. |
| Start level two and cancel during the sweep | Hook returned to Idle with no payload. One floor and 606 cash remained. A subsequent standard purchase left 486 cash. |
| Run adjacent regressions | The [crane test](../../../tests/025-crane.client.luau) passed 210 samples and exact return. The [purchase test](../../../tests/024-commit.client.luau) passed single debit, replay, conflict, occupancy and floor 26 rejection. |

## Matched cameras

| World position → target | Seated | Moving | Paid |
| --- | --- | --- | --- |
| A (−36,6,−4) → (−36,21,−40) | [Before](026-r1-A-before.png) | [Aim](026-r1-A-aim.png) | [After](026-r1-A-after.png) |
| Detail (−32,23,6) → (−40,23,−40) | [Before](026-r1-Detail-before.png) | [Aim](026-r1-Detail-aim.png) | [After](026-r1-Detail-after.png) |
| B (48,36,64) → (0,16,0) | [Before](026-r1-B-before.png) | [Aim](026-r1-B-aim.png) | [After](026-r1-B-after.png) |
| B center crop | [Before](026-r1-B-before-mobile.png) | [Aim](026-r1-B-aim-mobile.png) | [After](026-r1-B-after-mobile.png) |

Plot-1 origin (−36,0,−36), frozen avatar at local (+8,0,+12) facing +Z, HUD hidden, 14:00 daylight, Level17, 60° vertical FOV and zero roll. Studio returned 1920 × 1079 JPEGs for the 1920 × 1080 viewport. PNGs normalized to viewport size. The crop reduces the central 1600 × 900 to 800 × 450. Detail shows the hook tracking the offset slab. B keeps the raised boom visible after purchase. Physical touch, multiplayer latency and observer views remain untested.
