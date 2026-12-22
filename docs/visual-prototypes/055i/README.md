# 055i · Socket inspection and repairs

[Checkpoint](../../../studio/055i-inspection.rbxlx) · [Client assertions](../../../tests/055i-inspect.client.luau) · [Server contract](../055h/README.md)

Only FoundationPrompt changed from 2e9955b. In solo Studio the tested source and saved XML matched at 104584 bytes and rolling checksum 1117909036. No change to prices, server eligibility, solver, or world art.

## Replay and observed outcomes

Start fresh solo Play with 022-foundation and 055g-setup on Client. Expect one foundation debit, safe retries and five generators with $120 left. Both passed. Open Inspect. Run 055i-inspect on Client with Repairs open after each settled interaction. Compare the returned peak and cash against the price and rounded forecast. Wear varies with click timing.

1. Set 055h-load on Server to damage. Immediately press Brace 20s on F1, then Repairs. Expected automatic selection of the limiting post. Observed SW at 30/30.4 WU, 55% health and 98.6% under brace. [Footing](Warning.jpg) left the expiry forecast at 128.2% and disabled payment with $120 still available. [Repair](Repair.jpg) showed instant $30 work and 93.8% after expiry. [Receipt](Receipt.jpg) showed $90 remaining. Actual peak was 0.9375 and remained there when the brace ended. NE selected a different healthy post without charge.
2. With the same five floors, inject foot. Back → Weakest → Repairs selected Base SW at 125%. [Upgrade base](Pressed.jpg) quoted $80 and 93.8% at F1. Paid once, leaving $10. Run 055h-hold with client ExpectedPeak set to 0.9375. Verified 20.18 more seconds, five operating floors and no predicted wear. The earlier post-only hold was interrupted by injecting the footing fault.
3. Fresh setup then 055g-six. Inspect → Repairs → [Unload](Unload.jpg) disclosed removal of F6, one power lost and no refund. $0 paid, $0 left, five powered floors, 112.5% → 93.75%. A new footing quote showed Need $80 and disabled payment. Brace expiry invalidated the pending review. Reselecting a corner refreshed it.

## Visual checks

[Before](Before.jpg) and [after](After.jpg) use plot-1 at gameplay distance, camera position (−18.354, 17.006, 23.582), look vector (−0.230, −0.322, −0.919), viewport 1186 × 584, safe area 1186 × 526. Desktop mouse. Compare [R1 navigation](../055b/DesktopMenu.jpg) and [brace warning](../055b/DesktopBrace.jpg). The compact inspector keeps the approved checker plate, tool art, outlined lettering, raised buttons and evacuation access. Repairs shares the row with Brace and Close. Gold marks the socket, purple the preview and a white ring marks focus. Orange warns about overload and the label also names the problem. Pressed view uses Rivet's explicit Pressed state.

Studio iPhone 14 simulation used [portrait](Portrait.jpg) and [landscape focus](Landscape.jpg), safe areas 388 × 704 and 749 × 330. The inspection sheet fit, label TextFits checks passed and button bounds were at least 44 × 44. Direct input on the [portrait simulator](Touch.jpg) selected NE after the remote mouse helper failed to activate it. Restored default device, portrait preference and original performance settings. Controller focus was exercised via GuiService. Physical gamepad, hardware phones and independent player timing remain untested. No G3 or owner acceptance claim.
