# 035h · Shift one floor

Open [035h-shift](../../../studio/035h-shift.rbxlx) in solo Play. Select **Shift** beneath Footing, review the [offset](ShiftQuote.jpg) and select **Shift east** or **Back**. Open Shift again to **Center**. The server permits one shifted floor at a time. A new shift targets the highest floor and requires four installed columns.

The roadmap leaves distance and price open. This checkpoint uses a free, reversible 0.5-stud step east, smaller than the 1.4-stud shoe width. The server uses the original pivot for each move. It checks ownership, revision, target level, installed shoes and plot bounds. The shift does not calculate load or certify stability.

## Contact checks

Run [022](../../../tests/022-foundation.client.luau), [two-bay setup](../../../tests/035h-setup.client.luau) and the [contact test](../../../tests/035h-contacts.client.luau) on the client. The baseline lacked ShiftFloor. The new place passed the following checks.

| Contact | Centered X | Shifted X | Z |
| --- | ---: | ---: | ---: |
| NW | 0 | 0.03125 | -1 |
| NE | 1 | 1.03125 | -1 |
| SW | 0 | 0.03125 | 0 |
| SE | 1 | 1.03125 | 0 |

One cell spans 16 studs. Each shoe reports ContactXZ as a Vector2 in grid units. The second coordinate is Z. Socket and component IDs keep the original grid address. The test compared all eight shoes with their physical positions and checked every part on both floors and the foundation. Cash stayed at 480 and both post ratings stayed at 128 WU. Stale, duplicate, foreign and oversized requests produced no additional movement.

Compare [centered](ShiftBefore.jpg), [shifted](ShiftAfter.jpg) and [gameplay distance](ShiftGameplay.jpg). After the contact test resets the floor, shift east with the mouse. The server reported southeast X of 1 below and 1.03125 above. The [touch test](../../../tests/035h-touch.client.luau) passed Back, Center and Shift east on a [simulated iPhone 7](ShiftPhone.jpg). Restore the default device and run the [covered-floor test](../../../tests/035h-covered.client.luau). The third floor stayed centered, a second shift was rejected and floor two returned to center.

Fresh Play rejected an incomplete bay before the 035f column purchase regression passed. All seven 031a checks passed. Stop Play to release the setup camera.
