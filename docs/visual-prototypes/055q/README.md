# 055q · Integrated verification · Blocked

Tested [055p](../../../studio/055p-graduation.rbxlx) at 1548c7a in two fresh solo Studio sessions. One worker, zero subagents. No place edits. Skills used were verification-before-completion, rbx-docs-search, rbx-unit-test, rbx-device-simulator-lua, rbx-perf-profiling and computer-use. Existing Hank rig and gestures only.

## Reproduction

Run [observer](../../../tests/055q-observe.client.luau) once in Client before building. Use mouse for Hank, Inspect, Rent, replay and settings. Drive purchases and repairs through game remotes in Studio Client. These runs exercise server transactions, not every placement gesture. For example, use [early construction](../../../tests/055n-ahead.client.luau) for the skipped route. Extend the same office requests to levels 4 and 5. Let rent fund repairs.

Expected danger to dismiss Hank and leave evacuation available, with no double charges or lost survivors. On a disposable solo Server set the owned plot's f1.Front.SteelBay.West.Post Health attribute to 0.12. Let the solver publish. Inspect the HUD, quote Repair on f1/sw through Intervention and commit the same token twice. For a five-office loss run [F3 failure](../../../tests/055k-loss.server.luau), then [claim and restore](../../../tests/055k-restore.client.luau). Review the HUD again once stable. No fake Emergency flag. Damage is injected, not a timed natural disaster or a passenger evacuation test.

| Route and captures in order | Observed |
| --- | --- |
| Guided · [before](GuidedBefore.jpg) · [risk](GuidedRisk.jpg) · [loss](GuidedLoss.jpg) · [after](GuidedAfter.jpg) | Accepted on a blank plot. Built slab, office, reviewed payment and added two offices. Traced Weakest, completed both drills, graduated and built to five. First tested 0.35 health, then 0.12. Caution at 82.76% interrupted graduation. F3 loss left F1–2. Repair correctly refused while disconnected. Restored F3–5, then repaired. Stable, five operating. |
| Returning · [before](ReturningBefore.jpg) · [risk](ReturningRisk.jpg) · [loss](ReturningLoss.jpg) · [after](ReturningAfter.jpg) | Respawn in the same session, purchase F6 and open Replay. Critical at 99.31% dismissed replay. Repair, then zero all F6 posts. Five survived. Second claim EMPTY, repeated F6 restore STALE. Six stable, same [graduation receipt](../../../tests/055p-graduation.client.luau). Rejoin belongs to 056. |
| Skipped · [before](SkippedBefore.jpg) · [risk](SkippedRisk.jpg) · [loss](SkippedLoss.jpg) · [after](SkippedAfter.jpg) | Fresh plot, Skip at greeting, build five. Five offices gave $60 per 10s in Ask Hank. Warning dismissed advice with master muted and motion reduction on. Repaired before F3 loss, restored three. Five stable, no graduation. |

## Transactions

[Observer snapshots](observations.json). Returning counts below are cumulative from guided spawn. Each session started at $800. Each foundation cost $80, each office or restore $120 and each post repair $30. Each repair retry returned the original balance. No drill money entered live cash.

| Snapshot | Slabs / offices / repairs | Claims / paid / restores | Rent batches / paid | Grants | Cash |
| --- | --- | --- | --- | --- | --- |
| Guided | 1 / 5 / 1 | 1 / $90 / 3 | 26 / $408 | 1 | $240 |
| Returning | 1 / 6 / 2 | 2 / $120 / 4 | 43 / $624 | 1 | $204 |
| Skipped | 1 / 5 / 1 | 1 / $90 / 3 | 9 / $240 | 0 | $60 |

Guided receipt balance matched $228 just before sampling. The snapshot then ran $12 ahead of displayed receipts. CommitFloor pays immediately and batches receipts for 0.45s. Keep that transient difference visible. Both final session balances reconcile exactly.

## Platform and accessibility

Run [layout probe](../../../tests/055q-layout.client.luau) after Skip and recovery, near Hank with the first failure report expanded. Expected separate controls, legible current guidance and access to advice. Sizes below are HUD pixels. All sampled visible buttons met the 44 px minimum before clipping or overlap.

| Input and evidence | Result |
| --- | --- |
| [Desktop mouse](Desktop.jpg) 1186 × 526 | Resume and Ask Hank separate. Milestone fit passed. The legacy 055d1-readout check fails at InspectBay because it checks separation from the entire full-screen Bar. Preserve this test issue separately from actual button collisions. |
| [iPhone 13 portrait](Phone.jpg) 388 × 704 | Resume overlaps Floors 31 × 45 and Settings 21 × 6, obscures load. |
| [iPhone 13 landscape](Landscape.jpg) 749 × 330 | Resume overlaps Report 190 × 44. |
| [iPhone 7 portrait](Narrow.jpg) 374 × 608 · [landscape](NarrowLand.jpg) 666 × 316 | Floors 38 × 45 and Settings 28 × 6 in portrait. Report 190 × 51 in landscape. |
| [iPad A16](Tablet.jpg) 819 × 1121 | No measured Resume collision. Ask Hank hidden alongside Resume here and on both phones. |
| [Xbox preset](Gamepad.jpg) 1919 × 1021 | Gamepad preferred input. Opening dialogue selected Continue. Physical controller traversal pending. |
| [Preferences](Prefs.jpg) | Music down, mute and unmute, master Off and Reduce Motion On. Settings fit and volume assertions passed. Warning text and icons remained visible. Audio output and all motion effects unverified. |

Phone and tablet were Studio touch presets. Mouse simulation did not activate portrait Resume. No physical touch claim. Simulator returned to default with portrait preference and original graphics/memory settings. Desktop objective spot check on Desktop.jpg at x 902–1153, y 121–144 gave median backing luminance 0.0335 and bright text sample 1.0, about 12.6:1 against 4.5:1. Full contrast coverage and enlarged text pending.

## Budget diagnostics

Victus 15-fa1xxx, 15.65 GiB RAM, High performance, local server, Studio 0.751.0.7511598, saved graphics 10, Studio play quality 21, 1186 × 584 viewport. Active GPU unconfirmed. After 10s warmup, sampled RenderStepped for 30s and Stats once per second during each route opening. Returning shared the guided session. [008 limits](../../pre-production/008-device-budgets.md) are Player targets.

| Run | Frames | ms median / p95 / max | Peak MB | p95 receive / send KB/s |
| --- | ---: | --- | ---: | --- |
| Guided | 1800 | 16.70 / 17.95 / 37.90 | 2750.71 | 5.89 / 0.70 |
| Skipped | 1801 | 16.68 / 17.99 / 39.92 | 2835.60 | 1.02 / 0.64 |
| Desktop targets | | 18 / 33.4 / 100 | +350 over matched blank | 50 / 15 |
| Android targets | | 34 / 50 / 150 | +180 over matched blank | 50 / 15 |

Frame and traffic diagnostics below desktop limits. No matched blank peak, three paired standalone trials, four-player collapse windows or physical 4 GB Android run. Device acceptance pending.

## Hold 055r

Fix Resume placement and advice access first. The expanded first failure report also still says “Replace posts and brace this bay” after all five floors are operating, Stable and no salvage remains. Separate historical cause from current action. Rerun these paths and the phone probes before human testing.
