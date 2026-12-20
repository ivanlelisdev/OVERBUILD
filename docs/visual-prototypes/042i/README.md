# 042i · Collapse gate

Use a disposable copy of [042-gate](../../../studio/042-gate.rbxlx). Run the named files from [tests](../../../tests/) in their indicated Client or Server context. Each solo row starts in fresh Studio Play with 022-foundation on Client. These tests intentionally alter session-only towers.

| Case | Sequence after 022 | Observed |
| --- | --- | --- |
| 042g | 042g-build, immediately 042g-income | 48 retained. Shop +8 and office +12. Occupancy changed once from 12 to 4. |
| T01–T03 | 036-vertical-load with generator upper, 036f-footing-demand, 036e-post-reactions | 250 WU, 62.5 each. Post peak 0.78125. Starter feet overloaded. Live 40 WU shift and reset passed. |
| T02, T07, T08 | 042i-hazards | Fixed 62.5 WU input exhausted a 32 WU socket at step 16. The 80 and 90 WU controls took no damage. Both synthetic moment curves reduced peak reactions from 15 to 13.5 WU with a 30% intervention. No live weather or automatic foundation wear is claimed. |
| T03 | 038a-safe, 041b-wear | First step 0.99, next 0.979698. Unloading stopped wear. |
| T04 | 035g-setup, 041i-removal | SW and NE 12 WU each, 24 WU grounded. |
| T05 | Office then residence at 120 each, 042a-t05 | One occupancy change, cash 480. Adjacent plot unchanged. Client received four failed footing IDs and no survivors. |
| T06 | 036-vertical-load with generator upper, 037e-tipping | 6/2/0 in solver. Live residual 12 to 3 WU-cells. Check initial resistance before the first 0.2 s wear step. |
| T09 | 038a-safe, 041l-rescue client, server, client. Repeat with late true. | 81.17% held. 104.14% broke under brace. |
| T10–T11 | 041j-shared, 041m-t11 | Shared reactions conserved 34 WU. Neighbor kept earning 12. |
| T15 | 036a-frame-weights, 026-alignment, 042i-quality | 45 combinations. Standard and precise posts both 32 WU. Only precise earned 6. |
| T16 | 038a-safe, 042i-rate, 042i-tick, 042i-rate. Repeat with paced true. | 59.88 and 19.76 FPS. Both broke on step 6, seed 7919, first post/1/0/-1, all four lower IDs matched. |

The slower client adds a bounded render workload. The rates are measured averages on one desktop. Simulation ticks count active fixed steps and direct drop transitions. Presentation uses synchronized server time separately.

## 042h · Studio multiplayer

In disposable Edit only, load 042h-session as a Script under ServerScriptService and 042h-observer as a LocalScript under StarterPlayerScripts. From a Studio plugin call StudioTestService:ExecuteMultiplayerTestAsync(2, "042h"). The server adds another client after two matching reports. EndTest returns the result. Discard the injected scripts without saving.

Owner, observer and late joiner matched the server snapshot at revision 7, sequence 1. Failed IDs were post/2/0/-1, post/2/0/0, post/2/1/-1 and post/2/1/0. Only f1 survived. The 042d and 042e cut and restoration also returned all four floors and cleared failed IDs. No artificial packet loss or live service load test was performed.
