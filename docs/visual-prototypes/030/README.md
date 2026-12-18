# 030 · Retail

Open [030-retail](../../../studio/030-retail.rbxlx) in solo Play and place a foundation. From Office, press **R** twice to select Retail, **E** to preview and **F** to purchase once seated. With a residence built, the next **R** enters home management. Use **E** there to close or reopen the selected residence.

Each retail floor costs 120 cash and pays 2 cash per current resident on that plot every 10 seconds from purchase. These are provisional values. Each shop counts the full population. A home closed before a payment contributes nothing to it. The server settles any completed periods before changing occupancy, including empty periods, so reopening never grants back pay. Office rent stays at 12 per period.

## Solo Studio results

The 029 baseline rejected retail as INVALID. Run [022](../../../tests/022-foundation.client.luau) and then [030](../../../tests/030-retail.client.luau) in a fresh session. From 720 cash, buying one shop left 600. A local occupancy edit to 999 had no effect. Each row matched the expected balance.

| Action before payment | Residents | Expected retail | Observed balance |
| --- | ---: | ---: | ---: |
| Leave the tower empty | 0 | 0 | 600 |
| Buy one home | 4 | 8 | 488 |
| Buy another home | 8 | 16 | 384 |
| Close the first home | 4 | 8 | 392 |
| Close the second home | 0 | 0 | 392 |
| Reopen the first and replay the shop receipt | 4 | 8 | 400 |

The server rejected an extra demand argument, another plot, a changed receipt use and residence controls on a shop. The [029 regression](../../../tests/029-residential.client.luau) used an unknown type for its invalid case and still ended at 372 with one office payment.

The entrance prompts selected and purchased Retail 4. With two shops and four residents the server measured 304 → 320 over ten seconds. The iPhone 17 Pro simulator reached Close residence via prompt activation. Physical touch, native label fit and multiple owners remain unverified.

[Before](Before.jpg) and [after](After.jpg) use (−4,20,10) toward (−36,6,−36). The [mixed tower](Tower.jpg) and [entrance](Gameplay.jpg) retain the glass finish, column joins, crane clearance and avatar scale. Floor use changes income independently of appearance.
