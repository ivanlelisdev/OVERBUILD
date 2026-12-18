# 035c · Inspect workmanship

In [035c-workmanship](../../../studio/035c-workmanship.rbxlx), aim at a defective shoe and select its orange **!**. The card shows the socket ID, quality and provisional rework price. Select **Close** to return to Quick Build. Inspection never submits a purchase.

## Reproduce in solo Studio

1. Run [022](../../../tests/022-foundation.client.luau) then [setup](../../../tests/035c-setup.client.luau) on the client. The latter fixes the camera and buys a structural floor. The [clean view](JointBefore.jpg) has 600 cash and no marker.
2. Run the [server fixture](../../../tests/035c-fixture.server.luau) once. It changes only the southeast shoe to 0.95. Normal builds receive no penalty.
3. Click the marker and close the [desktop card](JointAfter.jpg). On the simulated iPhone 7 in landscape run the [touch check](../../../tests/035c-inspect.client.luau). The [phone card](JointTouch.jpg) showed the same f1/se, 95% and 30 cash. The balance stayed 600 and floor quality stayed 1.
4. Restore the fixture attribute to 1 on the server. The card and marker disappeared. Stop Play to release the test camera.

The baseline lacked socket IDs. The check compares all four positions with the deck center, including the reversed rear frame. The touch target center tracked the projected shoe within two pixels. A [second gameplay view](JointGameplay.jpg) confirmed tracking after moving the camera. Markers hide at HUD and dock boundaries and while building.

Fresh Play passed 022, 026 and 035a. Physical phone testing remains open. The price is a tuning assumption because the references specify no amount.
