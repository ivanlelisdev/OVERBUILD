# 041i · First post and redundant paths

[Studio place](../../../studio/041i-first-post.rbxlx) · Solo Play, one owner

## Confirmed removal

Start a fresh session. Run 022-foundation and 035g-setup on Client. This creates one paid 24 WU generator on four 32 WU posts with 600 cash. The 041h baseline lacked the live confirmation endpoint.

Run [the confirmation test](../../../tests/041i-removal.client.luau). Alternatively, open Inspect and choose Remove. Select NW and cancel. Verify four posts remain. Reopen Remove, review SE and choose Remove post. The simulated landscape touch run reproduced these steps.

| Before | Review | Confirmed |
| --- | --- | --- |
| ![Four posts](before.jpg) | ![Removal review](review.jpg) | ![Three posts](after.jpg) |

The server solves a detached preview and rechecks the selected assembly, ownership, revision and forecast on confirmation. A pending quote expires after 20 seconds or is superseded by another preview. Cancellation, invented tokens, foreign plots, changed targets and extra arguments left the bay intact. An exact confirmation retry returned the existing receipt. Reusing it for another corner returned REQUEST_CONFLICT. Removal neither debited nor refunded cash. No path remaining blocks manual confirmation.

## T04

Expected two diagonal contacts to carry the centered load. After southeast removal, server and client reported 12 WU southwest and 12 WU northeast. Northwest carried zero. Three grounded contacts remained, with 96 WU nominal capacity and the full 24 WU at the foundation. [Inspection](confirmed.jpg) matched the forecast increase from 18.75% to 37.5%. The floor remained standing. One revision was issued. The first recorded component was post/1/1/0.

Run [replacement](../../../tests/041i-restore.client.luau) on Client after removal. Adding the missing column cost 30 once, invalidated an open northwest review and restored four contacts and 128 WU. The first component ID persisted. The next generator could be quoted.

In a separate fresh fixture run [timed failure](../../../tests/041i-wear.server.luau) on Server after 022 and 035g-setup. At 0.001 health and 0.3 original quality on the shoe, the existing wear step exhausted southeast post health. The assembly disappeared, the server recorded Overload and the same diagonal paths survived. No second failure was required.

## Regression and limits

A separate fresh 022 and 038a-safe sequence matched 6 and 12 WU quotes. The 041h client test returned +0.54977 and −0.54976 studs. [Gameplay before](gameBefore.jpg) and [after](gameAfter.jpg) retain the adjacent frame, floor and crane. [Avatar scale](scale.jpg) shows the foundation. Matched close views used (−24,15.3,−24) looking at (−28,15.3,−32). Studio 0.751.0.7511598, 749 × 388, 60° FOV, 14:00 and brightness 3.13515. Saved Lighting XML matched 041h. Current rendering cannot establish parity with earlier Compatibility lighting.

The tests cover solo Play and simulated touch. Cross-client timing, physical devices, saves, salvage and cascades were outside this checkpoint. No recording or published place was created.
