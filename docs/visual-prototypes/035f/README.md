# 035f · Add a column

Select a yellow **+** on a vacant corner, check the bay and socket, then choose **Add column** or **Close**. The provisional price is 30 cash, one quarter of a floor. A new column contributes 32 WU of rated capacity. The server derives the assembly and its position from the approved floor template. The quote makes no prediction of stability.

## Reproduce in solo Studio

1. Open [035f-column](../../../studio/035f-column.rbxlx). Run [022](../../../tests/022-foundation.client.luau) on the client. Standard floors have four occupied corners, so no plus appears on them.
2. Run the [fixture](../../../tests/035f-fixture.server.luau) on the server, then [setup](../../../tests/035f-setup.client.luau) on the client. Two generator bays start without the southeast assembly. No installed support is removed.
3. On the server restore `game.ReplicatedStorage.FloorPreview.Front.SteelBay.East.Archivable = true` so that the server can clone a replacement. Stop Play after each trial to reset the camera and fixture.
4. Select the [first bay](ColumnBefore.jpg) and check its [quote](ColumnQuote.jpg). Run the [purchase test](../../../tests/035f-column.client.luau). The [installed column](ColumnAfter.jpg) uses post/1/1/0 at f1/se, eight studs east and south of the deck center. Cash fell from 480 to 450 once. Capacity rose from 96 to 128 WU on f1 alone. The second bay stayed at 96 and the footing stayed at 128.
5. Aim higher at floor two and confirm with the mouse. The [gameplay view](ColumnGameplay.jpg) shows both completed bays and 420 cash. In a fresh run repeat steps 1–3 and run the [touch test](../../../tests/035f-touch.client.luau) on simulated iPhone 7 landscape. Closing preserved 480 and [confirmation](ColumnPhone.jpg) left 450.

Foreign plots, invalid corners, occupied sockets, changed prices, stale revisions, missing bays and changed retry targets were rejected. An identical retry returned the original receipt. The default device was restored. The 035d two-defect regression and seven 031a projection checks passed. Physical phone testing remains open.
