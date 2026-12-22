# 055e · Foundation and first office

[Checkpoint 2fd62b3](../../../studio/055e-placement.rbxlx) from [055d3](../../../studio/055d3-rivet.rbxlx). All five changed scripts matched Studio by source checksum. The server publishes the existing footing geometry, office rate and interval. The client draws a nonphysical footprint and uses the same placement and purchase requests as before.

## Solo Studio replay

Use [the client observer](../../../tests/055e-placement.client.luau) at each stop. The one-office check runs before the first payment. Use [055-guide](../../../tests/055-guide.client.luau) after payment.

1. Start with $800. [Review the footprint](Review.jpg), cancel, reopen and confirm $80. The guide and offer disappeared on placement. Cash stayed at $800 through cancellation, then reached $720 with one foundation.
2. Choose Build, Office and Preview. [During delivery](Flight.jpg) Cancel was available and Buy was hidden. [Once seated](Ready.jpg) the panel showed $120, +$12 per 10 seconds and the solver estimate from 0 to 2.5 WU per support. Cancel removed the ghost. The crane returned to idle with $720 and zero floors.
3. Repeat the preview, wait for seating and buy once. Expected and observed one [operating office](Operating.jpg), $600 and 7.8% load. First rent raised cash to $612. The 055d1 HUD and 055-guide first rent observers passed. The 022 and 024 server checks also passed in a separate session, including replay without a second debit.

## Views and limits

Compare [old spawn](Before.jpg) with [review](Matched.jpg) and [old office preview](BeforeOffice.jpg) with [new preview](Ready.jpg). HD 720, 1279 × 662 safe area, mouse, 70° camera at (−15,29,9) aimed at (−36,4,−36). The gameplay [opening view](Review.jpg) uses the native player camera after initial framing. [Portrait](Phone.jpg) at 374 × 608 and [landscape](Wide.jpg) at 666 × 316 show the review. The [short landscape preview](WideReady.jpg) leaves the wallet visible after the spacing fix. Repeated cancel, retry, buy and first rent in landscape. Xbox simulation with seeded selection moved focus to Confirm and back to the foundation action on cancellation.

These are Studio checks. Physical hardware, multi-client play and the 055f owner income gate remain unverified.
