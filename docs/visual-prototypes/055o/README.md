# 055o · Engineering and recovery

One worker, zero subagents. From cb0e37f, change only CommitFloor and FirstShift inside [the new place](../../../studio/055o-engineering.rbxlx). The normalized source lengths and rolling checksums matched the Studio scripts after Play (CommitFloor 100375 / 731053025, FirstShift 27775 / 391260200). Reused Hank’s Blender model, portrait and gestures unchanged.

## Studio solo · desktop

Start a fresh plot. Run [early build](../../../tests/055n-ahead.client.luau) in Client before accepting Hank. Three offices cost $440 including the foundation. Duplicate requests left the expected $360. After first rent, speak to Hank, review Rent and select Inspect → Weakest.

| Action | Expected | Observed |
| --- | --- | --- |
| Inspect and trace | Show live support demand and distinguish a disconnected path from full capacity | [055n](BeforeO.jpg) and [055o](AfterO.jpg) at gameplay distance. F1 SW carried 7.5 of 32 WU. [Three seconds clear of dialogue](Path.jpg) then [capacity question](Diagnosis.jpg). |
| Brace worn SW and compare fixes | Reject unrelated work without spending. Keep the paid improvement after expiry | [Footing](Footing.jpg) left 125% unbraced. [Sleeve](Sleeve.jpg) cost $30, leaving $70. Unbraced 93.75% Caution, full health. |
| Evacuate, cut, inspect and claim | Separate site, protected crew, one salvage credit | [Three practice crew](Crew.jpg) cleared before first break f3/sw. [Two surviving floors](Break.jpg). $60 salvage plus $60 starting budget. |
| Restore and identify survivors | Spend $120 once on F3 only | [F1–2 survived, F3 restored, F4 lost](Recovered.jpg). Done and EngineeringComplete true. Three live offices still operating. [HUD test](../../../tests/055k-hud.client.luau) passed with Builder 3/5 and next title Site Lead. |

## Ledger check

In a separate run after early build and first rent, run [isolation](../../../tests/055o-isolation.client.luau) before speaking to Hank. Read PlayerGui’s Isolation attribute after about 45 seconds. Expected only real rent to change. Observed PASS rent +144. Compared existing attributes on the player, plot, foundation and three original floors, including design and milestones. Checked invalid actions, expired site ID, retries, evacuation order, teardown and 20 further seconds of unchanged health and utilization after brace expiry.

Practice uses detached server graphs and a schematic. Evacuation accounts for simulated crew. No physical passenger drill, multiplayer, touch or comprehension assessment here. Skills used were frontend-design, verification-before-completion, rbx-docs-search, rbx-unit-test and computer-use.
