# 035j · Validate connections

[CommitFloor in the Studio place](../../../studio/035j-connections.rbxlx) checks the registered post and shoe instances, their socket and component IDs, physical alignment, contact coordinates and health. Starting at the footing, each rigid bay needs a registered post to a connected level below. In this single-bay stack, one path establishes connectivity only. The validator makes no claim about a load, tipping or collapse.

## Reproduce in solo Play

1. Run [022](../../../tests/022-foundation.client.luau) on the client. Run the [fixture](../../../tests/035j-fixture.server.luau) on the server and [bay purchase](../../../tests/035j-bay.client.luau) on the client. Set Archivable back to true in the fixture and run it again before repeating the bay purchase. The [lower bay](BridgeBefore.jpg) now has zero posts and the upper bay has four. The baseline had no disconnected result.
2. Run the [cosmetic bridge](../../../tests/035j-bridge.server.luau) on the server. Its walkway touches the tower and its leg reaches the plot. Its shoe copies f1/se metadata. Run the [connection check](../../../tests/035j-connections.client.luau) on the client. Both bays remained disconnected with the [bridge in place](BridgeAfter.jpg), including after extending and retracting the balcony.
3. The same test buys a [real southeast column](Gameplay.jpg) for 30 cash. GroundedPostCount became 1 below and 4 above. Cash fell from 480 to 450. The bridge contributed nothing to either count.
4. Run the [health fixture](../../../tests/035j-health.server.luau) on the server and [probe](../../../tests/035j-probe.client.luau) on the client. The probe triggers a support revision. With health 0 both counts fell to 0. Repeating with health 1 restored 1 and 4. Stop Play to discard fixtures.

Floor purchases, column installation, shifts and edge edits trigger validation. Direct Studio health edits alone do not. Fresh Play passed the [035i regression](../../../tests/035i-edge.client.luau) with four grounded posts on both complete floors throughout extension, shift and reset. All seven [031a projection checks](../../../tests/031a-structural-input.py) passed.
