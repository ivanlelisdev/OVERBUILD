# 032a · Structural floor quote

Open [032a-quote](../../../studio/032a-quote.rbxlx), place a foundation and press R four times from Office. Read the quote before E previews the slab. F buys it once seated. E cancels without a debit. R enters management after the crane returns.

The server publishes the same fixed price it validates at purchase. The [007 economy example](../../pre-production/007-first-ten-minutes.md) has 420 cash at 06:00. Paying 180 for the planned crane upgrade and 120 for structural floor 6 leaves 120. This arithmetic preserves the example's budget. Live pacing uses different rent and remains unverified.

For four intact starter posts, 128 × 25% adds 32 WU capacity to the group below. The floor adds 16 WU of weight, leaving a local margin increase of 16 WU. Other lower groups carry additional weight without that bonus. The preview cannot predict tipping, footing limits or overall stability. Recheck the quote against live support conditions at 038.

## Studio verification

The 032 baseline had no pre-purchase card. After [022](../../../tests/022-foundation.client.luau), the [quote test](../../../tests/032a-quote.client.luau) verified all three quantities and price before delivery. Cancellation preserved 720 cash and no floor. Quotes of 119 and 121 returned PRICE_CHANGED. Changed terms on a reused key returned REQUEST_CONFLICT. Confirming 120 and replaying left 600 and 160 WU at the base. The next quote targeted F1. Management switched back to inspection. In a separate session the [032 regression](../../../tests/032-structural.client.luau) preserved 160/160/128 WU.

[Before](Before.jpg) and [after](After.jpg) use (−4,20,10) toward (−36,6,−36). The quote sits clear of the crane and retains the avatar scale and foundation joins. The [seated preview](Game.jpg) and [iPhone 17 Pro simulation](Phone.jpg) show price and both effects above movement controls. Physical touch remains unverified.
