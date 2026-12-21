# 055a · Gameplay, progression and recovery audit

**Passed for audit coverage only.** Three fresh solo desktop Play sessions on [055-guidance](../../../studio/055-guidance.rbxlx) at ac43dae. No edits to the place. These are operator traces, separate from the [owner findings](../../references/055-overhaul.md) and the outstanding independent test.

The game rewards the act of bracing even when nothing is wrong. When something is wrong, it predicts the return of overload without offering a lasting fix for the selected lower bay. After a paid restoration it continues to recommend replacement. Those three transitions explain why completing the tutorial can still leave a player unable to decide what to do.

## Owner findings and acceptance work

Critical means a wrong decision can cost the tower or leave no apparent way forward. High means the player can proceed but cannot tell why or how. Preserve means a successful behavior needs regression coverage. Each row names the responsible [V3 work](../../references/development-bible-v3.md) and an observable retest for 055r.

| Moment | Severity | Evidence and diagnosis | Corrective rows | Retest |
|---|---|---|---|---|
| Arrival | High | A. Step 1 and price exist. Owner found the presentation generic and purpose unclear. No introduction to the plot or reason to build. | 055b–e, 055l–n | From spawn identify the owned footprint, first action and its purpose before opening a menu. Obtain owner sign-off on the visual comparison. |
| Foundation | Preserve | A. One click cost 80 and unlocked Preview. Cancellation preserved that purchase. | 055e, 055n | Trigger twice and verify one foundation and 720 cash. |
| Office | High | A. Preview presents WU and percentages before showing earning potential. Price and confirmation work. | 055c–e, 055n | Without hints name cost and intended benefit, cancel at no cost, then buy exactly once. |
| Rent | High | A. The small objective heading carries +12 while the main instruction already points elsewhere. No source or recurring rate on this screen. | 055d, 055f, 055n | With audio muted and attention on the tower, identify the paying floor, amount and interval. Reconcile three payments. |
| Risk | Critical | B. The footing purchase works on the base but leaves the limiting floor unchanged. A generic disclaimer does not identify the wrong target for this tower. | 055g–i, 055o | Distinguish base from east posts, explain 100% and reject the mismatched spend before committing. |
| Reinforcement | Critical | A and B. Brace is reachable and effective. No direct permanent post upgrade in the inspection panel. The structural floor option has a limited target. | 055g–j | In a recoverable case complete affordable targeted work and keep every connected bay within capacity for 20 simulated seconds after expiry. |
| Expiry | Critical | B and C. The forecast is accurate. Repeating a brace buys time without resolving load. Even after restoration the report repeats obsolete advice. | 055h–j, 055o–p | Predict the rebound, act before expiry, then verify the current recommendation. In a separate loss restore only the lost section and clear the active repair instruction. |
| Progression | High | A. Completion requires no danger diagnosis. The next prompt points to a hidden control and offers no milestone benefit. C. Expansion competes with recovery. | 055d, 055k–p | After graduation name the next goal, benefit and risk, reach its control from the current screen and choose between strengthening and expansion. |

## A · First office and the next decision

Use [055-guide](../../../tests/055-guide.client.luau) at each milestone. Start at 800. Expect one charge per committed purchase, rent only after completion and guidance to a reachable next action.

1. Place foundation, preview, wait for seating and cancel. Cash stayed at 720. Preview again and buy. Cash became 600. The [preview](Preview.jpg) showed 120 cash, 0 to 2.5 WU and 0 to 7.8%, with no rent comparison.
2. The objective said the office pays every 10 seconds. At [first rent](Rent.jpg) cash rose to 612. The header changed to RENT +12 and the instruction to Inspect the weakest bay. The player could also choose Auto x3. These compete for attention.
3. Inspect and brace the stable first floor. Observer checks passed at 38.17 seconds for rent, 45.87 for display and 47.72 for bracing from HUD initialization. These times include operator pauses. The title declared completion on receipt. No overload or explanation was required.
4. Leave Inspect open. [Preview floor 2](Next.jpg) appeared with the dock hidden, 13 seconds of relief left and a 6.0% ratio returning to 7.8%. Closing Inspect is an implicit extra step. The objective supplies neither an investment comparison nor a reason to choose another office.

## B · Correct purchase, wrong component

Fresh Client [022](../../../tests/022-foundation.client.luau), [038a-safe](../../../tests/038a-safe.client.luau), then [038a-risk on Server](../../../tests/038a-risk.server.luau) and [Client](../../../tests/038a-risk.client.luau). This is an injected damage fixture. Two east shoes on F1 were set to 0.1 health. The third generator placed 18 WU on the east socket against 14.72 available. Expect localized effects. The adjacent purchase regression rejected missing and stale approvals and charged only once on retry.

| Action | Cash | Footing per socket | Base utilization | F1 peak |
|---|---:|---:|---:|---:|
| Approved third generator | 360 | 32 WU | 56.25% | 122.28% |
| UpgradeFooting with fresh request ID and 80 quote | 280 | 90 WU | 20% | 122.28% |
| BraceBay at F1 with current support revision | 280 | 90 WU | 20% | 94.06% |
| After expiry | 280 | 90 WU | 20% | 122.28% |

The two interventions used the server remotes directly. Inspect showed [wear stopped](Temporary.jpg) and correctly predicted [the rebound](Expired.jpg). The 80 cash bought no relief at the limiting support. In the checkpoint, displayFooting says “Post ratings unchanged”. The Reinforce preview handler restricts a structural alternative to the bay directly below the proposed floor. A new fourth floor cannot target F1 this way. Inspect offers Brace and Remove alongside finish choices. The immediate gap is actionable diagnosis and a lasting remedy for this target. No basis here for changing the capacity formula.

## C · Partial loss with enough cash to recover

Fresh 022 and 038a-safe. Set Health to zero on all four F2 Post parts on Server. Expect F1 to stay connected, one salvage credit and one paid restoration. Use the recovery buttons, then retry via Recovery.

| Check | Observed result |
|---|---|
| [F2 lost](Loss.jpg) | Cash 480, power 1, F1 connected, F2 disconnected. Report showed post/2/0/0. Office 3 and Auto x3 remained visible alongside recovery. Visibility alone does not establish purchase eligibility. |
| Claim and quote | Cash 510, salvage due zero, repeated Claim returned EMPTY. Quoting F2 twice showed 120 with no debit. |
| [Pay and restore](Restored.jpg) | Cash 390, both paths connected, operating count and power 2, no lost level. Reusing the revision returned STALE and left 390. Net recovery cost 90. |

No restart was required. The stable HUD still showed “Replace posts and brace this bay” after the quote button disappeared. In showLoss the panel follows the retained first-break ID. Separate history from current work and confirm the restored floor. This run cannot establish affordability for an exhausted balance or recovery from every failure.

## Boundaries

Keep the [engineering contract](../../references/structural-engineering-and-destruction-bible.md) intact. The audit establishes neither T19–T21 nor a human acceptance pass. Use 055g for timed damage and affordability comparisons, 055q for devices and integrated regressions, and 055r for comprehension. The next authorized decision is whether to start 055b.
