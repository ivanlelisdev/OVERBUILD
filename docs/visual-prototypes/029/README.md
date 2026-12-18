# 029 · Residential floors

Open [029-residential](../../../studio/029-residential.rbxlx) in solo Play and place a foundation. At the entrance, press **R** to switch from office to residential. Press **E** to preview, then **F** to buy when seated or **E** to cancel. Manual alignment remains on **G**.

Once a residence exists, **R** cycles through office, residential and home management. In management, **F** selects the next residence when several exist. **E** closes or reopens the selected floor. The prompt shows the floor and its occupancy. The selector shows the plot total.

## Rules

The server charges the existing 120 cash and opens each residence with four simulated residents. Both values are provisional. The structural reference's residential weight is separate from headcount. Closing removes occupants while retaining the floor and its height. Reopening costs nothing. Residential floors earn no office rent. Retail remains outside this phase.

CommitFloor accepts an optional use after the alignment token. Omission means office. A replay must match the use. SetResidenceOpen accepts the owner's plot ID, level and desired boolean, with a 0.25 second cooldown on changes. Clients never supply the count. The server mirrors occupancy on each residence and the plot, and clears plot totals on release.

## Solo Studio evidence

- The S05 baseline returned INVALID for residential. After [022](../../../tests/022-foundation.client.luau), the entrance preview showed zero residents. A purchase left 600 cash and four residents. Closing and reopening gave 0 then 4. The balance stayed at 600 beyond a payment period.
- In a fresh session run 022 then [029](../../../tests/029-residential.client.luau). Three concurrent identical submissions returned one purchase. Two homes, one close and one reopen produced exactly four server attribute changes, 0 → 4 → 8 → 4 → 8. Changed use, invalid input, foreign plot and office management were rejected. Replaying a purchase did not reopen the closed floor.
- Adding one office left 360 cash. After 11 seconds only that office paid, reaching 372. Respawn preserved eight residents and the four-change count. In a separate removal check, destroying the last occupied model reduced the total from 4 to 0 once.
- Keyboard F selected the second home and E closed it. The [024 office regression](../../../tests/024-commit.client.luau) passed single debit, replay, conflict, occupancy, rejected retry and the floor limit. Physical touch and simultaneous owners remain unverified.

[Before](Before.jpg) and [after](After.jpg) use (−4,20,10) toward (−36,6,−36). The [entrance view](Home.jpg) and [mixed tower](Mixed.jpg) retain the existing glass finish, column joins and avatar scale. Studio captures omit native prompt labels. The iPhone simulation did not establish label fit.
