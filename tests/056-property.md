# Phase 056 · Property reload

Use a disposable unpublished copy of [the checkpoint](../studio/056-property.rbxlx). Run [the store fixture](056-store.edit.luau) once in Edit. It substitutes a JSON round trip for UpdateAsync and exposes the normal save function to the Studio server. Never save the fixture to the place or commit the returned records. They contain the account ID.

1. In fresh Play A run [foundation](022-foundation.client.luau) and [two generators](038a-safe.client.luau) on Client. Run [the loss](056-loss.server.luau) on Server. Call `return game.ServerStorage.Checkpoint056:Invoke(false)` on Server to retain the unclaimed record privately. Expect 480 cash and 30 due.
2. Claim once on Client with `return game.ReplicatedStorage.Recovery:InvokeServer("Claim").code`. Expect PAID. Call `return game.ServerStorage.Checkpoint056:Invoke(true)` on Server for the released record. The hook rejects a competing load and tests a stale write after release. Stop Play.
3. In Edit set the string attribute `Fixture` on ServerScriptService.PropertySession to the released JSON. In fresh Play B run [the T12 retry](050a-retry.client.luau). Expect EMPTY at 510, one 120 rebuild, STALE on retry and two generators at 390. Capture the released record again. Verify no outstanding salvage or paid loss on f2.
4. Stop Play. Set Fixture to the unclaimed record. Run [the version zero conversion fixture](056-migrate.edit.luau) in Edit. It seeds a graduate, industrial finish, damaged southwest post and missing northeast post. In fresh Play C run [the migration checks](056-migration.client.luau). Capture without release. Verify version 1, f1 southwest health 0.5, intact quality 1, no f2 northeast component and a column in the corresponding design socket. Failed posts map to zero health. Run the T12 retry again.
5. For a mixed-use control start from B's released rebuild. Change f1 use in both floors and design to residential, remove its enabled flag and set open true. Disable f2, give its built floor the eco-modern finish and set rating to 90. Reload. Expect occupancy 4, power 0, 390 cash, verified solver, upgraded footing and the selected finish.

All five local checks passed in solo Studio. The store fixture calls the save path directly. It cannot establish Roblox network durability, shutdown timing or live service permissions.

## Published Studio procedure

Use a separate published test experience with Studio API access and the unmodified checkpoint. Studio uses PropertyStudio_v1 and live servers use Property_v1. On a fresh test account repeat A, claim and leave normally. Rejoin without injecting any record, run B and rejoin again to verify the rebuilt balance and inventory. Repeat with a graduated account and compare the original receipt. Check an autosave and shutdown. Keep 056 open until those results are recorded.

## Published Studio results

Passed on OVERBUILD - Private Testing, universe 10793076277, place 124865323669250, version 3. Four separate solo Play sessions used the same initially empty Studio profile. No fixture, record injection or direct DataStore writes. Server checks read the owner's PropertyStudio_v1 record with caching disabled.

| Session | Action and expected result | Observed |
| --- | --- | --- |
| A | Start at 800, run 022 and 038a, lose f2 and claim 30 once. Check the 60-second autosave. | Retry EMPTY. At 64 seconds the store held 510, zero due, two floors, f2 health zero, loss recorded and generator design intact. |
| B | Rejoin at 510 and run 050a-retry. Stop before the autosave interval to exercise departure and shutdown. | EMPTY, one 120 rebuild, duplicate STALE, 390 and two operating generators. |
| C | Verify the rebuild persisted. Accept Hank, buy f3 office, use its rent receipt, trace the path and finish both practice scenarios. | Rejoined with 390, power two and f2 health one. All eight lessons completed. Three Resume calls matched the grant. Stopped at 51 seconds with 306. |
| D | Rejoin and compare the original receipt, title, eight flags and tower against the saved result. | 306 at join. All flags and Site graduate restored. Three Resume calls matched C's receipt. Store confirmed the same receipt, three floors, f3 office and office blueprint. |

Normal solo Stop exercises the combined exit path. The test does not distinguish which callback wrote last or simulate a crash. The test profile remains graduated. Use a fresh profile for a repeat from 800.
