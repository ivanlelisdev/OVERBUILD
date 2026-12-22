# 055k · Operating milestones

[Candidate](../../../studio/055k-milestones.rbxlx) from fbb7b9c. Solo Studio, mouse, plot-1. CommitFloor advances the session record only on a verified live inventory solve. The reward is a visible title. Each new rank supersedes the previous one. No money, prices, permissions, tower ratings or unlocks changed. ExplorationHUD shows current operating floors separately from the highest earned title. G4 remains open.

## Opening and intermediate decisions

- [Before spawn](Before.jpg) and [after spawn](Start.jpg), [before three](OldThree.jpg) and [after three](Three.jpg). Desktop viewport 1186 × 584, usable 1186 × 526. Same camera offset (−20, 8, 40) from the deck-relative point (−16, 14, 12), looking two studs below it. The taller Rivet card keeps the original helmet, plate and progress bar. An extra line shows the benefit or competing investment. [Earlier tester view](ReviewK.jpg) preceded final wording changes.
- Run 022-foundation on Client. One debit, retry stable. [Foundation](Foundation.jpg) leads to an office. Run the first purchase only in [first](../../../tests/055k-first.client.luau), then wait for the [office](Office.jpg) to [pay](Rent.jpg). The next office offers $12 per 10 s and adds load. Repeat the full script with the same request keys. The baseline lacked a title. Candidate awarded Builder once and retained $372 across the F3 retry. Execute between rent ticks for the balance assertion.
- Run [grow](../../../tests/055k-grow.client.luau) to five. Each purchase and replay returned the same balance. [Site Lead](Five.jpg) compares office income with spending $80 on base capacity. [HUD assertions](../../../tests/055k-hud.client.luau) passed on desktop and muted, reduced-motion iPhone 14 simulation in [portrait](PortraitK.jpg) and [landscape](WideK.jpg), usable 388 × 704 and 749 × 330. This card adds no input targets.
- Run [loss](../../../tests/055k-loss.server.luau) on Server. F3 loss left two operating floors, best five and Site Lead. [Recovery](Recovery.jpg) directed rebuilding from F3. Studio rendered only HUD during this capture. [Restore](../../../tests/055k-restore.client.luau) claimed $90 salvage and rebuilt F3–5, restoring the 5/10 objective without a third award.

## Height limits

On a new Play after 022, [fund](../../../tests/055k-fund.server.luau) supplied $4,000 to isolate height from waiting. With standard ratings, grow to [ten](StandardTen.jpg) earned Architect at 78.125%. [Twelve](Limit.jpg) reached 93.75% and safety displaced expansion. PreviewFloor for F13 office returned risky at 101.5625%. Even 25 minimum-weight offices demand 250 WU against four standard 32 WU posts, at most 198.4 WU with capped reinforcement. Stable 25-floor progression needs separate engineering and balance decisions.

For the isolated goal demonstration run [height adapter](../../../tests/055k-height.edit.luau) in a disposable Edit copy. It temporarily changes post rating to 100 WU. Start Play, run 022, fund, then [height notice and footing purchase](../../../tests/055k-height.client.luau). Run grow with successive goals, allowing first rent to settle. The real commit, solve, receipt and HUD paths run with the fixture rating.

| Operating | Title | Next |
| --- | --- | --- |
| [10](Ten.jpg) | Architect | 15, Engineer |
| [15](Fifteen.jpg) | Engineer | 20, City Planner |
| [20](Twenty.jpg) | City Planner | 25, Landmark |
| [25](Landmark.jpg) | Landmark | Inspect and repair worn supports |

[Cap check](../../../tests/055k-cap.client.luau) found six titles and FLOOR_LIMIT at 26. Discard the adapter. Saved XML uses 32 WU and contains no fixture notice. Tested source matched saved byte counts and rolling checksums for CommitFloor (91666, 1073838081) and ExplorationHUD (26786, 964616784).

## G4 · Blocked

The tester response redirected execution to 055k. No unprompted account of the next objective, benefit and tradeoff was provided. Record an independent tester's words on the final build before advancing. Screens and scripted checks establish behavior only. Cross-session persistence remains at 056.
