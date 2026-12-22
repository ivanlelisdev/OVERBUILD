# 055f · Income and financial detail

[Studio checkpoint ac12ca3](../../../studio/055f-income.rbxlx) from [055e](../../../studio/055e-placement.rbxlx). LocalFailure returns the actual paying floor amounts alongside its totals. CommitFloor credits cash immediately and groups settlements within 450 ms in the owner's RentReceipt attribute. Each receipt includes a sequence, plot, amounts by floor and balance at settlement. No client award path. The latest receipt is session-only and does not provide a transaction history.

ExplorationHUD shows the payment at the projected source, with a bounded fallback when the source is offscreen. A short balance pulse leaves the actual amount intact. Reduced motion suppresses the pulse and lift. Only the first receipt can play a short cue through Effects and Master. Preview, duplicate and later payments remain silent. FoundationPrompt shows current rates separately from the last payment and explains operating requirements.

## Studio evidence

The owner identified diagonal tools and a button-like payment in the first playtest. The revised catalogue packs visible tools into [one row](Tools.jpg) or [two rows](Full.jpg). At HD size Footing and Auto were both 264 × 44 at y=442 with only those two available. The four-button grid used y=417 and 467. The payment uses floating outlined text with no button surface. Repeated the three-period checks after both fixes.

Same three-office setup in both builds. Use 022 followed by three office commits at $120 each. HD 720 safe area 1279 × 662, camera (−15,29,9) facing (−36,4,−36), 70° field of view. Desktop mouse and simulated phone layouts.

| State | Previous | Candidate |
| --- | --- | --- |
| Tower | [Prior HUD](OldPayment.jpg) | [First office](First.jpg) and [grouped payment](Pay.jpg) |
| Rent drawer | [Prior rates](OldLedger.jpg) | [Current rates and last receipt](Ledger.jpg) |
| Phones | | [Portrait payment](PhonePay.jpg), [portrait drawer](PhoneLedger.jpg), [landscape drawer](WideLedger.jpg) |

## Replay

In fresh solo Play run [022](../../../tests/022-foundation.client.luau) then the [income observer](../../../tests/055f-income.client.luau). Repeat with count 3 after muting Master and enabling Reduce Motion. Read ExplorationHUD.Bar attributes CheckedPeriods and CueStarts after 32 seconds. A replay writes the same receipt with whitespace locally so the change signal fires with an unchanged ID.

| Check | Expected and observed |
| --- | --- |
| Office preview and cancel | $720, no receipt or first rent |
| Single office | $600 start, then $612, $624, $636. Three verified receipts, one cue start including replay |
| Three offices | $360 start, then $396, $432, $468. Three verified receipts of $36, $12 per floor, zero muted cue starts |
| Disconnect | Add residential F2 after the single office. Run [042a T05](../../../tests/042a-t05.server.luau) on Server. Removing the last support cleared occupancy once and the rate reached zero. Cash held at $528 and the receipt stayed at ID 4 across the next period |

The 055-guide first-rent check and 055d2 drawer checks passed. Compared all four Studio sources with disk by rolling checksum ignoring initial blank lines. No physical device or published audio permission test.
