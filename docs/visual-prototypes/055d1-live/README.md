# 055d1 · Live HUD review

**Changes requested.** The owner declined approval of [place](../../../studio/055d1-live.rbxlx) blob 61a61ff. No visual deviations accepted. [Comparison sheet](Review.jpg) shows R1, previous and live from left to right. The lower row shows spawn, foundation and portrait. This is a review checkpoint only.

| View | Reference | Previous | Live |
|---|---|---|---|
| Desktop | [R1](../055b/DesktopHUD.jpg) | [055c1](Before.jpg) | [Three offices](Desktop.jpg) |
| Landscape | [R1](../055b/WideHUD.jpg) | [055c1](BeforeWide.jpg) | [Three offices](Wide.jpg) |
| Narrow | [Portrait](../055b/PhoneHUD.jpg) | [Historical readout](../055d1/Phone.jpg) | [Portrait](Portrait.jpg) and [small landscape](Small.jpg) |

Desktop keeps the R1 perimeter positions, illustrated controls, checker surfaces, raised edges and outlined type. Differences include Audio, the safe top margin, smaller objective text, live first-build steps instead of a badge, white price, and no floating rent callout. Landscape also shifts cash inward and compresses the stack. Portrait places cash and capacity higher and crowds the upper tower. The compact warning uses a triangle and capacity panel. The live emergency overlay and complete menus still need separate review. These are observed differences, not attributed reasons for the owner's decision.

## Studio checks

Use solo Client with the camera at (0,14,19) facing (-36,23,-40), 70° FOV. Run [the live observer](../../../tests/055d1-live.client.luau) between steps. Start both checkpoints with 022 then CommitFloor for levels 1 to 3, separate IDs, own plot ID and price 120. No screen fixtures. The three changed LocalScripts matched saved source by rolling checksum. No solver or economy edits.

- [Spawn](Spawn.jpg) and [foundation](Foundation.jpg) showed 800 with price 80 then 720 with preview price 120. 055-guide start and 022 single debit and retry passed.
- Three offices gave 360, +36 per 10 seconds, 3/5 and 23.4%. Checked price 120 via F4 mouse preview and cancel. Floors, Rent and Inspect panels opened. [Focus and press](Input.jpg) show scripted selection of Floors and pressed Rent, ring visible and face offset 6 px.
- Fresh 022, 038a-safe, 038a-risk Server then Client reproduced [122.3% F1 east](Warning.jpg), [landscape](WideWarning.jpg) and [portrait](PhoneWarning.jpg). Three generators gave 360, zero rent and inspection guidance. Missing and stale approval rejected, retry charged once.
- Safe rectangles 1279 × 662, 843 × 331, 374 × 608, 666 × 316 and Xbox 1919 × 1021 passed three-office checks after tightening the smaller landscape build button and wallet. Top inset 58 px on desktop and phone. Simulated 844 × 390 landscape and HD 720 captured at Studio display scale. Checked primary widget separation, 44 px button minimum, readout fit and replicated values. Physical hardware, controller traversal, all panels, emergency access with menus open, reduced motion and mute settings were not verified. Default simulator restored.
