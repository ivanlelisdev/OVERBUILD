# 007 · First ten minutes

A solo builder can unlock the basic auto-crane at **06:00**, immediately start a structural floor and finish **11 floors by 10:00**. This sample tests the [slice pacing goal](000-vertical-slice-scope.md) without Robux, offline earnings, precision bonuses, help or time spent waiting for cash.

## Tuning assumptions

- Start with 800 cash. Spend 80 on the foundation at spawn. Allow 60 seconds for setup, including claiming the plot and learning the crane. The foundation does not count as a floor.
- Charge 120 at the start of each floor. A manual cycle takes 60 seconds including preview, alignment and opening. Each open office earns 1 cash every 2 seconds, starting two seconds after completion. The structural floor earns nothing.
- For this trial, completing five manual offices unlocks the basic auto-crane for 180 earned in-game cash. Allow 40 seconds per assisted cycle including player selection and delivery. Keep one job active at a time.
- Use the fifth build cycle to inspect the next load preview. Assume it warns about another office. Choose a structural floor for level 6, then resume offices. The warning is a scenario input. Actual risk depends on the design.

## Cash ledger

Credit rent earned during the previous interval, complete the current job, then pay for the next action. Count each [confirmed floor](004-build-transaction.md) once. Cash is the balance after the row. The player continues selecting floors and inspecting supports during assisted construction.

| Time | Completed floors | Open offices | Rent gained | Spent | Cash | Next action |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| 00:00 | 0 | 0 | 0 | 80 | 720 | Set up foundation |
| 01:00 | 0 | 0 | 0 | 120 | 600 | Align office 1 |
| 02:00 | 1 | 1 | 0 | 120 | 480 | Start office 2 |
| 03:00 | 2 | 2 | 30 | 120 | 390 | Start office 3 |
| 04:00 | 3 | 3 | 60 | 120 | 330 | Start office 4 |
| 05:00 | 4 | 4 | 90 | 120 | 300 | Start office 5 and inspect risk |
| 06:00 | 5 | 5 | 120 | 300 | 120 | Buy auto-crane for 180 and start structural floor 6 for 120 |
| 06:40 | 6 | 5 | 100 | 120 | 100 | Start office on floor 7 |
| 07:20 | 7 | 6 | 100 | 120 | 80 | Start office on floor 8 |
| 08:00 | 8 | 7 | 120 | 120 | 80 | Start office on floor 9 |
| 08:40 | 9 | 8 | 140 | 120 | 100 | Start office on floor 10 |
| 09:20 | 10 | 9 | 160 | 120 | 140 | Start office on floor 11 |
| 10:00 | 11 | 10 | 180 | 0 | 320 | Review tower |

## Checks and playtest handoff

First rent arrives at 02:02. At 06:00 the player has 420 before spending, enough for both the upgrade and the next floor. The lowest closing balance is 80. Total cash reconciles as 800 + 1,100 rent − 80 foundation − 1,320 floors − 180 upgrade = 320.

**Sensitivity check.** Reduce rent alone to 80% of each interval’s income. The upgrade still fits, but at 07:20 only 100 is available for a 120 floor. Pause the job there. Counting future rent would hide the shortfall.

In a later uncoached Studio session, record first rent, upgrade time, warning recognition, reinforcement choice, any cash stalls and completed floors at ten minutes. Compare with the 10–15 floor target before adjusting one variable at a time. This ledger establishes affordability under the stated assumptions. It does not measure player speed.
