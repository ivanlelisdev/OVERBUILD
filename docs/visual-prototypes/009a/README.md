# 009a · Studio scale review

**Passed** for the [test lot](../009-test-lot.md) at revision 8ee9c4d. One Studio 0.751.0.7511587 Play client, automatic quality, unchanged lighting at 14:00, vertical FOV 60°, HUD hidden. The same frozen avatar faced +Z at X=8, Z=12. Only the local visibility of Grid and Perimeter changed between the bare deck and marked views.

| Camera | Bare deck | Marked lot | Landscape crops |
| --- | --- | --- | --- |
| A · Street | [Before](009-8ee9c4d-A-before.png) | [After](009-8ee9c4d-A-after.png) | — |
| B · Gameplay | [Before](009-8ee9c4d-B-before.png) | [After](009-8ee9c4d-B-after.png) | [Before](009-8ee9c4d-B-before-mobile.png) / [After](009-8ee9c4d-B-after-mobile.png) |
| Bwide · Full perimeter | [Before](009-8ee9c4d-Bwide-before.png) | [After](009-8ee9c4d-Bwide-after.png) | [Before](009-8ee9c4d-Bwide-before-mobile.png) / [After](009-8ee9c4d-Bwide-after-mobile.png) |

![Full perimeter with the avatar on the four-stud grid](009-8ee9c4d-Bwide-after-mobile.png)

## Findings

- A shows the feet meeting the deck on the grid intersection. The concrete stays visible between thin lines. The cyan axis and heavier major lines are distinct.
- B retains the player and grid but clips the near corner. Bwide keeps the same position (48, 36, 64) and lowers the aim point from (0, 16, 0) to (0, 2, 0). Both adjusted crops retain every corner. The yellow perimeter meets cleanly against the dark trim. Fine ticks recede at distance. Use A to judge individual cells.
- Each repeat of the marked views matched the corresponding JPEG by SHA-256. No fixed-camera flicker appeared in these samples. Motion and physical mobile behavior remain outside this static framing check.

## Reproduction

Use the [capture checklist](../../pre-production/002-capture-checklist.md) and pass both camera vectors directly to MCP screen_capture in Client mode. The default follow camera can override a prior camera assignment. Confirm the reported viewport before capture. On this host the HD simulator setting of 1921 × 1081 yielded a 1920 × 1080 client viewport.

MCP exported 1920 × 1079 JPEGs. The six original files sit alongside the PNGs with matching basenames. Resample the full frame to 1920 × 1080 with bicubic interpolation for the PNG comparison, then crop B and Bwide at (160, 90) to 1600 × 900 and resize to 800 × 450. No scene content was retouched. Stop Play and restore the prior simulator settings.
