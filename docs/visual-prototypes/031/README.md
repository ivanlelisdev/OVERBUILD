# 031 · Generator floors

Open [031-generator](../../../studio/031-generator.rbxlx) in Play and place a foundation. From Office, press **R** three times to select Generator. Press **E** to preview and **F** to buy once seated. After the crane returns, press **R** to manage floors. **F** cycles through residences and generators when multiple floors are available. **E** switches the selected generator or opens and closes the selected home.

The server starts each purchased generator enabled. Each supplies one power unit and costs 120 cash. Both values are provisional. The floor exposes Enabled and Power. The plot exposes total Power. The server recomputes supply from enabled generators still on the plot. Switching costs nothing and never changes occupancy or earnings. This phase reuses the glass floor shell. Equipment mass and power consumers are outside this checkpoint.

## Solo Studio checks

- The 030 baseline rejected generator purchases. In 031 the entrance preview produced zero power. Confirmation left 600 cash and one unit. Keyboard E set Enabled to false and both outputs to zero. Prompt activation under iPhone 17 Pro simulation restored one unit. Removing the running model on the server returned supply to zero.
- Run [022](../../../tests/022-foundation.client.luau) then [031](../../../tests/031-generator.client.luau) in fresh solo Play. Expected and observed output was 0 → 1 → 0 → 1 → 2 → 1 → 0 for purchase, shutdown, a second purchase, restart and two shutdowns. A repeated shutdown and purchase replay preserved zero. Invalid, foreign and wrong-use requests were rejected. Four residents and 360 cash remained.
- Selecting the second generator and enabling it restored one unit. The next selected floor offered Close residence. A client edit to 999 power left the server at one before and after respawn.
- In a separate session after 022, the [029 regression](../../../tests/029-residential.client.luau) passed occupancy, duplicate requests and office rent with 372 cash. Physical touch, native prompt label fit and simultaneous owners remain unverified.

[Before](Before.jpg) and [after](After.jpg) use (−4,20,10) toward (−36,6,−36). The [preview](Preview.jpg) and [entrance view](Gameplay.jpg) show the existing glass finish, seated frame, crane clearance and avatar scale. Native prompt text is absent in these captures.
