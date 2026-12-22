# 055g · How much time does the player have?

**The limiting component determines what works.** A footing upgrade left an overloaded F1 post unchanged. A brace on F1 left an overloaded footing unchanged. With severe damage the post failed even while braced. No production changes.

## Studio evidence

Run on [055f](../../../studio/055f-income.rbxlx), blob ac12ca3. [Raw measurements](traces.txt) include client HUD times, server events and samples. One solo run per case. No injected weather. Times are seconds from fault injection, using GetServerTimeNow on both sides. Client times include replication and frame scheduling. The warning is the first Overload text change, not human reaction time. Commands were scripted at 0.45 s for brace, 1.50 s for footing and 2.50 s for rework. These are best-case selections, not a measured player completion time. Work commits synchronously. Acknowledgement minus scheduled time includes frame and remote latency.

Five generators leave $120, with 30 WU on both the F1 southwest post and SW base socket, each rated 32 WU (93.75%). Except for the severe case the injected limit is 24 WU (125%). Brace costs $0 for 20 s. Capacity values below are WU on the affected component. Other components can govern the whole tower.

| Case | HUD | Action and capacity | Expiry and outcome |
| --- | ---: | --- | --- |
| F1 workmanship, quality 0.75 | 0.049 | Untreated. Wear by 0.215 | First break 8.015, giving 7.966 s from warning |
| Same F1 defect | 0.048 | Brace acknowledged 0.515, 30.820. $80 upgrade at 1.565 raised base 32 → 90 but left F1 at 30.820. $30 rework at 2.564 restored quality, 41.093 | Expired 20.498. F1 31.610 at 94.91%, health 0.9797. Five connected, no wear at 42.232. $10 left |
| SW footing, health 7/12 | 0.047 | Untreated, 24 throughout | No break by 25.215 despite damage flag. No finite static failure time established |
| Same footing | 0.048 | F1 brace acknowledged 0.514, post 41.600, footing still 24. Upgrade at 1.566, footing 67.500 for $80 | Expired 20.498. Base 44.44%, F1 93.75%. Five connected, no wear at 42.215. $40 left |
| F1 post, health 7/12, good joint | 0.050 | Wear by 0.216. Brace acknowledged 0.498, 30.691 at 97.75%. Health held at 0.5629 | Expired 20.481. Capacity 23.184 at 21.015 after wear resumed. First break 25.698, 5.217 s after expiry |
| F1 post, health 0.25 | 0.049 | Starts at 17.600 (170.45%). Brace acknowledged 0.500. Still 142.73% at 0.817 with 21.019 capacity | Break 2.215 while braced. Zero connected at 21.717. Zero reported load means path loss, not recovery |

The first two successful interventions held through the required extra 20 seconds, with unchanged health after expiry. The joint job finished 5.451 s ahead of the untreated break in a separate matched run, with 17.934 s of brace time left. The footing job had 18.932 s of brace time left. No untreated footing break was observed against which to calculate failure margin. These are measured examples, not countdown guarantees or T19–T20 acceptance.

## Blockers for 055h

- **No affordable recovery in a natural build.** Without seeded faults, buy a sixth generator for the remaining $120. Preview and actual both reached 112.5% (36/32 at both locations). The $80 upgrade returned INSUFFICIENT_FUNDS. F1 bracing gave 41.6 WU but left the footing at 32, peak 112.5%. After expiry post health fell below 1. Cash and rent were zero. A visible percentage can stay flat even when one target responds.
- **Quality and health differ.** Rework changes quality, not health. At 0.5629 health the unbraced F1 capacity is about 23.61 WU. A good joint has no quality improvement left. Provide a lasting option or load reduction before expiry. For late breaks verify the salvage and rebuild path separately.
- **Static footing warning differs from wear.** In CommitFloor, publishVerticalLoads queues overloaded grounded posts, but queues foundation columns only during a quake. Static base overload can report PredictsDamage without losing health. Keep forecasts conditional. Do not infer infinite survival under hazards.
- **Timing risk.** Two wear ticks passed before scripted brace activation. An immediate remote does not establish that players can find, select and finish the right operation. Measure actual player time separately.

## Replay

1. Start fresh solo Play per case. Run [022](../../../tests/022-foundation.client.luau) then [setup](../../../tests/055g-setup.client.luau) on Client. The adjacent regression checks one debit, rejection and replay. Setup checks every safe preview before committing.
2. Run [arm](../../../tests/055g-arm.client.luau) on Client. Set mode in [load](../../../tests/055g-load.server.luau) and run on Server. Modes are control, column, footControl, foot, damage and severe. Never use a live place.
3. Read the Trace attributes on PlayerGui.ExplorationHUD.Bar and the assigned plot. Run [check](../../../tests/055g-check.server.luau) on Server at the endpoint. Allow at least 42 seconds for successful rescues. Callback readings can precede republishing. Compare settled samples and ignore residual attributes on destroyed parts.
4. For the unmodified economic case use [six](../../../tests/055g-six.client.luau) directly after setup instead of arm and load. Inspect again after the brace expires. No production fixtures, interface changes or new visual approval.
