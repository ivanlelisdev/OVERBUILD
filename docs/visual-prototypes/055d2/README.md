# 055d2 · Navigation and evacuation

[Studio comparisons](review.html) pair R1 with [ade9958](../../../studio/055d2-navigation.rbxlx). Before views use [2f23d18](../../../studio/055d1-settings.rbxlx). Camera at (0,14,19) aimed at (-36,23,-40), 70° FOV. Solo Studio safe areas were 1279 × 662, 843 × 331, 374 × 608 and Xbox 1919 × 1021. The first three exclude a 58 px top inset. Captures use Studio display scale.

## Reproduction and results

1. Run the [HUD observer](../../../tests/055d1-live.client.luau) at spawn and after building. Expected and observed $800 before placement. Run 022, then commit three offices at $120 each with separate request IDs. One foundation charge, $360 left, 3/5 floors, 23.4% load and three $12 rows totaling $36 per 10 seconds.
2. Open Floors or Build, Rent, Inspect and Settings. Run the [menu observer](../../../tests/055d2-navigation.client.luau) while open. Evacuate passed hit testing, including Footing, Shift, Edge and removal review. Closing returned control. Preview and cancel restored Build. W moved the avatar 6.39 studs with Rent open. Evacuate returned the player to spawn from Rent and inspection.
3. On the Xbox emulator, A opened Build, the D-pad moved Office to Homes and back, and B restored Build. From Rent, left reached Evacuate. B restored Rent, Inspect and Settings from their respective panels. Phone simulation with Master at zero and Reduce Motion enabled passed text fit and 44 px control checks in the three main menus. No physical device testing.
4. Fresh play, run 022, 038a-safe, then 038a-risk Server and Client. The live observer confirmed F1 east at 122.3%, $360 and zero rent. Inspect showed the affected bay. A 20-second brace showed 94.1%, a countdown and predicted 122.3% after expiry. The observer confirmed the rebound. No damage or payout formula changed.

## Owner review

The owner approved ade9958 and the differences below. Focus uses live selection. The pressed Homes comparison uses the Rivet pressed state.

| Views | R1 comparison |
| --- | --- |
| Desktop, landscape and portrait plans | Blue header, outlined type, checker plate, raised cards, selection, lock and yellow preview match the hierarchy. Smaller art and shallower shadows. Extra utility row scrolls on compact layouts. Portrait uses two columns. |
| Rent across sizes | Green header, earnings and interval remain legible. Compact rows reuse office artwork. The drawer expands across narrow screens. |
| Inspection, removal, overload and brace | Evacuate stays upper left. The live striped load display distinguishes red overload and amber relief. The centered navy panel retains flat controls and plain labels in place of the illustrated R1 response panel. |
