# 055h · Lasting interventions

Solo Studio on [055h](../../../studio/055h-interventions.rbxlx). Only the CommitFloor script changes from 055f. No HUD, geometry, damage law or brace changes. Use a fresh Play for each row.

## T19 · Rescue

Run 022-foundation then 055g-setup on Client. Five paid generators leave $120 and 30/32 WU on each base corner. Run 055h-load on Server and immediately run 055h-rescue on Client with matching mode, then 055h-hold. After 42 seconds read VerifiedAfter and CheckedSeconds on the client plot. Schedule the calls together to avoid human delay during wear.

| Mode and initial peak | Work | Braced quote and actual after work | Unbraced quote and actual | Further observed seconds | Cash left |
|---|---|---|---|---|---|
| column 125% | F1 SW joint rework | 93.75% | 94.906% | 20.11 | $90 |
| foot 125% | Upgrade footing | 75% | 93.75% | 20.18 | $40 |
| damage 125% | F1 SW repair | 93.75% | 93.75% | 20.13 | $90 |

Five operating floors, verified solve, no further predicted damage. The wrong footing quote still pointed to F1 after expiry and commitment refused the charge. Wear continued from injection. Scripted selection and instantaneous work finished with 19.55–19.65 s of brace remaining. Actual player selection time remains unmeasured. Rework corrects quality and leaves wear intact. Repair restores health and leaves quality intact.

## T20 · Rejections and loss

- Each rescue rejected another plot ID, cancellation replay and a pre-brace revision. Duplicate commits returned the original balance and one debit. Solo ownership check only. No second network client.
- Same setup, load mode poor then 055h-poor. An eligible $80 job with $0 returned INSUFFICIENT_FUNDS without improving the overloaded footing.
- Same setup, load mode severe then 055h-severe. At 25% health the post reached 170.45%. Wear invalidated the quote within 0.55 s. After loss, post/1/0/0 was detached and ineligible, $120 intact. Use FirstBrokenPost since the detached instance retained a stale health value.
- Same setup, skip injection. Run 055g-six then immediately 055h-unload and 055h-hold. With zero rent and cash the brace still left 112.5% at the base. Removing F6 for $0 with no refund left five generators, five power and $0. The server blueprint retained F5 and omitted F6. Peak matched 93.75% for 20.12 s beyond expiry.
- Separate fresh run in order with 022-foundation, 042d-build, 047a-design (Server), 055h-loss, 048-salvage and 050-section. Lost F3 and F4 preserved the blueprint, two operations and 34 WU. Direct repair returned DISCONNECTED. Salvage paid $60 once. Rebuilding F3 charged $120 once, kept F2, restored four occupants and left F4 lost. Session recovery only. Durable reload remains at 056.

## Server interface for 055i

Invoke ReplicatedStorage.Intervention with action, plot ID, kind, target and optional token. Quote returns the live, unbraced, immediate and post-expiry governing readings (current, unbraced, immediate, after). Check blocked before offering Commit. Pass the same kind, target and returned token for Cancel or Commit. One outstanding quote per session. Refresh after wear or revision changes.

Repair and Rework take a connected post address such as f1/sw ($30 each). Footing takes base ($80). Unload takes the connected top generator key on an unshifted, unextended tower and must reduce unbraced overload. It sacrifices the floor and its power without salvage. No new player controls in this checkpoint. Existing controls still use the previous routes. The Studio Edit script and checkpoint matched at 90,673 bytes and rolling checksum 958453838.
