# 002 · Studio capture checklist

Use these proposed presets for matched visual comparisons. Keep the original images alongside crops.

## Set the scene

- [ ] Record phase, revision, asset, reference image, Studio version, graphics quality, lighting preset and animation pose. Freeze moving parts at the same pose for each pair.
- [ ] Anchor the frame at the center of the test lot at ground level. Use lot-local studs, with +Y up, +Z toward the road and +X to the right when viewed from the road. Record the lot transform. Keep it fixed across revisions.
- [ ] Use a 1920 × 1080 viewport excluding editor chrome, vertical field of view 60°, zero roll and no selection outlines. Keep the same scale avatar at (+8, 0, +12), feet on the ground, facing the road.

## Capture both views

| View | Camera position | Look-at point | Inspect |
| --- | --- | --- | --- |
| A · Street detail | (0, 6, 32) | (0, 6, 0) | Avatar scale, sockets, seams, material changes and clipping |
| B · Gameplay distance | (48, 36, 64) | (0, 16, 0) | Silhouette, supports, crane clearance and warning readability |

- [ ] Capture A and B before the change. Restore each preset after the change and repeat. Match HUD visibility within each pair. Record any necessary framing adjustment and recapture both sides with that preset.
- [ ] Save PNGs as `<phase>-<revision>-<A|B>-<before|after>.png`. Compare fixed landmarks at 100% zoom. Reject mismatched framing. Check moving parts through their travel separately.

## Repeat the landscape mobile crop

- [ ] From each B original, select a 1600 × 900 rectangle starting at pixel (160, 90) from the top left. Exclude the right and bottom endpoints (1760, 990). Resize to 800 × 450 and append `-mobile` before the extension.
- [ ] Compare both crops at actual size. Check that the subject, warning words, shapes and actions remain recognizable when present. Record any cutoff and attach the originals and crops to the review.
- [ ] Log the result, evidence paths and next fix. A crop checks framing only. Verify touch controls, safe areas and responsive layout in a separate mobile Studio run. Mark missing runtime evidence **Awaiting Studio**.
