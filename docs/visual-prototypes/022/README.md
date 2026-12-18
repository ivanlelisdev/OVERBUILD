# 022 · Place a foundation

**Passed** · Open [022-foundation.rbxlx](../../../studio/022-foundation.rbxlx) and press Play. Use **Place foundation** near your spawn (E on keyboard). The server charges 80 of the starting 800 cash. The [Phase 012 foundation](../012/README.md) occupies the single approved site on the player's plot. The slab center is (0, −4) in local X/Z. The entry faces +Z and leaves the spawn clear. A foundation does not count as a floor.

![Placed foundation beside the avatar](022-r1-Detail-after.png)

## Server contract

The [Phase 021 place](../../../studio/021-plots.rbxlx) at 9d1cd35 supplies the unchanged Workspace and Lighting. AssignPlots initializes Player.Cash on claim and removes the foundation before releasing a plot. StarterPlayerScripts.FoundationPrompt provides the owner prompt. ReplicatedStorage.PlaceFoundation accepts a request ID, assigned plot ID and expected cost. The server checks ownership against both Player.PlotId and the plot's OwnerUserId. Clients cannot specify coordinates, price charged or model.

The server checks the receipt before occupancy and commits without yielding. A new intent on an occupied site returns OCCUPIED. Identical retries return the stored result. Changed terms under a used ID return REQUEST_CONFLICT. The server limits new requests to a burst of 12 with three replenished per second and retains up to 128 decisions per player. Cash, receipts and geometry last for this session only. Reconnect persistence and arbitrary placement are outside this check.

## Studio verification

Roblox Studio 0.751.0.7511587, solo Play. Run [the regression](../../../tests/022-foundation.client.luau) on Client before pressing E. The baseline failed with missing PlaceFoundation. The new place passed.

| Start and action | Expected and observed |
| --- | --- |
| Empty plot, request plot-2 as plot-1 owner, send extra data, then an incorrect quote | FORBIDDEN, INVALID and PRICE_CHANGED. Reusing the price ID with changed terms returned REQUEST_CONFLICT. |
| 800 cash, confirm once, retry the same ID, then send a second ID twice | COMMITTED, original receipt, OCCUPIED twice. Server and client each saw one 81-part anchored model, 720 cash and no neighboring construction. |
| Reload the character and try again | Same plot, one foundation, 720 cash, prompt disabled and OCCUPIED. |
| Fresh session, press E through Studio keyboard input | Prompt changed from enabled to disabled and cash fell from 800 to 720. |
| Set cash to 79 on the test server and request placement | INSUFFICIENT_FUNDS, no model. After restoring 800 the same ID still returned the rejection. |
| Submit two new IDs from concurrent client tasks | One COMMITTED and one OCCUPIED. Server confirmed 720 cash and one model. |

## Matched views

Plot-1 origin (−36,0,−36). Avatar at local (+8,0,+12) facing +Z. Static pose, HUD hidden, 14:00, quality Level17, 60° vertical FOV and zero roll. The 1920 × 1080 viewport produced 1919 × 1080 JPEGs. PNG copies normalized to 1920 × 1080. The B crop uses the central 1600 × 900 at half size.

| Camera · world position → target | Empty | Placed |
| --- | --- | --- |
| A (−36,6,−4) → (−36,6,−36) | [Before](022-r1-A-before.png) | [After](022-r1-A-after.png) |
| Detail (−16,17,−15) → (−36,4,−40) | [Before](022-r1-Detail-before.png) | [After](022-r1-Detail-after.png) |
| B (48,36,64) → (0,16,0) | [Before](022-r1-B-before.png) | [After](022-r1-B-after.png) |
| B crop | [Before](022-r1-B-before-mobile.png) | [After](022-r1-B-after-mobile.png) |

Four columns meet the sockets and the step clears the avatar. The gameplay crop shows the footprint confined to plot-1. Physical touch, player replacement and simultaneous builds by different players remain untested.
