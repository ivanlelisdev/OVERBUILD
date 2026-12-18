# 035d · Single-joint rework

In [035d-rework](../../../studio/035d-rework.rbxlx), select an orange defect marker, review its socket and price, then choose **Rework** or **Close**. The server validates the plot, installed shoe, quality, quote and balance. A confirmed correction restores quality to 1. The [previous inspection](ReworkBefore.jpg) had no purchase action. The [new card](ReworkAfter.jpg) shows both controls.

## Reproduce in solo Studio

Begin each run with [022](../../../tests/022-foundation.client.luau) and [035c setup](../../../tests/035c-setup.client.luau) on the client. The structural floor leaves 600 cash and earns no rent.

1. Run the [two-defect fixture](../../../tests/035d-fixture.server.luau) on the server and [replay test](../../../tests/035d-rework.client.luau) on the client. The southeast shoe changed from 0.95 to 1. Its health remained 0.70. The southwest shoe remained 0.93 and both rear shoes stayed at 1. The [gameplay view](ReworkGameplay.jpg) shows the remaining marker and 570 cash.
2. Identical retries returned the original receipt. A new key on the corrected shoe returned NO_DEFECT. Reusing the key on another shoe returned REQUEST_CONFLICT. Foreign plots, extra fields, missing floors and outdated prices were rejected.
3. For the mouse check, set server cash to 20 and request southwest rework. The card reported insufficient funds. A rejected request stayed rejected on replay after restoring 570. A fresh click completed at 540.
4. In fresh Play after setup use the [single defect](../../../tests/035c-fixture.server.luau), [inspection](../../../tests/035c-inspect.client.luau) and [touch test](../../../tests/035d-touch.client.luau) on a simulated iPhone 7. The [phone card](ReworkPhone.jpg) and marker cleared after one debit to 570.

The default device was restored. Fresh Play passed 022, 026 and 035a. Receipts share the existing server session limits. Cross-session persistence and physical phone testing remain open.
