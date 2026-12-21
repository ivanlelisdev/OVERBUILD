# 055c2 · Studio component acceptance

**Passed.** The owner reviewed [all seven pairs](Pairs.jpg) and approved the f1ed3ae component kit with the listed differences. [Open the local viewer](index.html) with the sibling 055b directory present. Left is approved art, right is Studio. This decision applies only to the shared kit. Review actual gameplay separately at 055d1 and 055d2.

[Previous kit](../055c1/Old.jpg) · [Candidate at the same camera](../055c1/New.jpg) · [Default](DesktopHUD.jpg) · [Floors focused and Rent pressed](Input.jpg) · [Portrait states](../055c1/Phone.jpg) · [Portrait reference](../055b/PhoneHUD.jpg)

## Comparison record

P means visual match at component level. D means a visible deviation covered by the owner's component-only decision. Placement includes proportions, type includes outline, surfaces include texture and depth includes borders and shadows. Readability records visual scale separately from clipping.

| Studio sample | Placement | Type | Art | Surface | Depth | Color | Spacing | Readability | Observations |
|---|---|---|---|---|---|---|---|---|---|
| [Tower](DesktopHUD.jpg) | D | D | P | P | P | D | D | P | Upper controls sit below the safe inset. The outlined labels are smaller. The build price shares the white caption. |
| [Plans](DesktopMenu.jpg) | D | D | P | P | P | P | D | D | Larger illustrations, small close glyph. The isolated grid omits background dimming and surrounding HUD. |
| [Rent](DesktopRent.jpg) | P | D | P | P | D | D | D | D | Green header and operating rows match. Amounts use smaller green text without separate raised badges. |
| [Overload](DesktopRisk.jpg) | D | D | D | D | D | P | D | P | Red alert and full striped meter. Simplified inset response panel, triangular marker, no red perimeter or hazard trim. |
| [Relief](DesktopBrace.jpg) | D | D | D | D | D | P | D | P | Amber alert and expiry reading. Same triangular marker and simpler response panel, no hazard trim. |
| [Landscape tower](WideHUD.jpg) | D | D | P | P | P | D | D | P | Wider evacuation and navigation buttons, cash shifted inward, white price and higher load panel. |
| [Landscape plans](WideMenu.jpg) | D | D | P | P | P | P | D | D | Scaled grid uses about 69% of viewport width. Small details and close glyph. Background HUD and dimming omitted. |

The R1 illustrations, checker surfaces, colored rims, rounded strokes and raised controls carry through. FredokaOne differs from the web font. Keep the compact close glyph, mobile spacing and emergency treatment on the integration review list. Fixture omissions do not waive evacuation, live risk targeting, input, accessibility or motion requirements.

## Reproduce

Use [055c1](../../../studio/055c1-rivet.rbxlx) in solo Studio. At spawn [055d1](../../../tests/055d1-readout.client.luau) reported 800 and waiting for foundation. [022](../../../tests/022-foundation.client.luau) passed one debit and stable retries. Commit three offices using distinct requests, own plot ID, levels 1 through 3 and price 120. Expected and observed 360 before rent. In disposable Client Play hide the existing player ScreenGuis and hold the camera at (0,14,19) toward (-36,23,-40) at 70 degrees. Run the [fixture](../../../tests/055c2-review.client.luau). Switch Review.View attribute between HUD, Menu, Rent, Risk and Brace. Use a fresh draw after a device switch. The displayed values and screen marker are examples. No actual hazard, live menu binding or purchase action is claimed.

Desktop HD 720 reported 1279 × 720 with 1279 × 662 usable. Simulated iPhone 7 landscape at requested 844 × 390 reported 843 × 389 with 843 × 331 usable. Both reserve 58 px at top. Studio exported 1466 × 825 and 569 × 263 respectively. Compare proportional bounds. All seven draws passed TextFits and minimum 44 × 44 GUI button checks. On desktop set Floors to Focused and Rent to Pressed via Rivet.state. Observed white focus stroke and 6 px pressed offset. These states were scripted. See [055c1 input checks](../055c1/README.md) for mouse and simulated touch. Default device restored and Studio closed.
