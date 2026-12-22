# 055n · Hank’s first shift

Solo Studio, mouse input, 1186 × 584. Started from db68628 with owner-approved 055m. [Checkpoint](../../../studio/055n-first-shift.rbxlx) adds FirstShift under StarterPlayerScripts and connects the ExplorationHUD objective to the lesson while safe. The guide reads the assigned plot, built inventory and server RentReceipt. It sends no requests to spend or grant money. The portrait follows the existing Blender rig. The camera and movement remain under player control.

## Blank plot

| Start and action | Expected and observed |
| --- | --- |
| Spawn with $800 beside Hank | [Before](Before.jpg) and [after](Start.jpg) at gameplay distance. Talk opened the [site tour](Welcome.jpg). Find my plot, Back, then accept the outlined plot. No debit. |
| Review the slab, cancel, reopen and confirm | [055e check](../../../tests/055e-placement.client.luau) returned Start $800 after cancellation. One foundation left $720. |
| Floors → Office → Preview, wait for the crane, Buy | [Seated preview](Preview.jpg) retained $720. Buying left $600 and one office. Hank explained Auto without starting a batch. |
| Track rent, wait for F1 and open Rent | Actual receipt 1 credited $12, balance $612. Closing the ledger prompted the F1 rate and ten-second interval. The lesson uses the paid floor instance so a later batch from another floor cannot replace its evidence. |
| Acknowledge the rate, compare options and buy two more offices | [Choice](Choice.jpg) then no build pointers. Three operating floors, one Builder title, $36 per ten seconds. The [normal goal](Builder.jpg) returned. [055k HUD](../../../tests/055k-hud.client.luau) passed during the crane return and after it settled. |

## Early work

In a new session run [ahead](../../../tests/055n-ahead.client.luau) on the client before talking. The same request keys were retried for every purchase. Three offices and a foundation left $360, exactly $440 spent. Talk, accept, acknowledge Auto, wait for income, open [Rent](Ledger.jpg), close and acknowledge the rate. The paid F1 row was highlighted. The second $36 payment brought the balance to $432 with no additional purchase. [Finish check](../../../tests/055n-finish.client.luau) confirmed three operating floors, one title, no tutorial objective and the receipt balance. Run it after a settled payment on either path.

Studio script lengths and rolling checksums matched the saved XML for FirstShift and ExplorationHUD. No changes to simulation, pricing, rewards or Hank assets. The internal Lesson value advances to 6 to indicate handoff only. No sixth lesson, practice, graduation or replay implemented here. No new-player comprehension, mobile, controller or multiplayer claim. G2 and G4 remain open.

Skills used were frontend-design, rbx-docs-search, rbx-unit-test, computer-use and verification-before-completion.
