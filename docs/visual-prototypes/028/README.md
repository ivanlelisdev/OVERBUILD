# 028 · First office rent

**Passed in solo Studio.** The server starts a separate clock for each committed office. Every full 10 seconds earns 12 cash, a provisional rate that funds another 120-cash office in 100 seconds. The server checks ownership and the standing floor before paying. It counts elapsed periods since purchase and records how many it has settled. Receipts retain their original balances. No client request collects rent.

## Studio checks

| Start and action | Expected | Observed |
| --- | --- | --- |
| Place the foundation, buy a standard office and wait 11 seconds | 720 − 120 + 12 | The 027 baseline stayed at 600. A fresh 028 session reached 612. |
| In a separate session run [022](../../../tests/022-foundation.client.luau), invoke RunHoist from spawn, open Preview floor, wait through delivery and a full period, cancel and wait another period | No rent | One foundation, Delivered hoist, 720 during preview and 720 after cancellation. |
| Run [026](../../../tests/026-alignment.client.luau) from 720 | Miss earns nothing. Centered retry charges 120 and awards 6 once | 720 then 606. Replay, conflict and stale token checks passed. |
| Immediately run [028](../../../tests/028-office-rent.client.luau) | One payment, second purchase, then two payments per cycle | 618 → 498 → 498 after five seconds → 522 → 546. Duplicate rejected. Replay returned 498 while live cash stayed 522. |

[Before](OfficeBefore.jpg) and [after](OfficeAfter.jpg) use the same camera at (−4,20,10) facing (−36,6,−36). [Gameplay distance](Gameplay.jpg) shows the avatar at the base. The framed glass, supports, crane and hoist retain their proportions and joins. An XML comparison found only the CommitFloor script changed. Multiplayer payments, persistence and future damage rules were outside this check.
