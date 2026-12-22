# 055m · Hank from Blender

Reopened after the owner rejected the primitive reconstruction in a47f8d1. The six views from that revision remain in Git history. One worker, zero subagents. The [055l design](../055l/README.md) remains the approved design baseline.

## Visual comparison

[Previous Studio model](Primitive.jpg) · [Blender](Blender.png) · [FBX in Studio](Imported.jpg)

The matched portrait uses a 26° vertical field of view at (−5, 5.5, 16) relative to Hank, aimed at (0, 2.86, 0). Blender uses the same angle and vertical framing with a narrower image. Studio has brighter directional lighting and sharper highlights. The HUD was hidden for the new portrait and gestures only. Compare the helmet, moustache, cuff edges, tools and boots. [Empty street](Before.jpg) and [gameplay distance](Street.jpg) show the entrance with HUD and player.

## Asset and rig

The source is [Hank.blend](Hank.blend). To reproduce the [FBX](Hank.fbx) from this folder, run `blender -b Hank.blend --python-exit-code 1 -P export.py` in Blender 5.3. [The exporter](export.py) evaluates curves and bevels, transfers material colors to face corners, applies transforms and groups rigid pieces. It writes only the FBX. Studio’s 3D Importer uploaded the meshes to the owner-approved personal account. Reuse the IDs in the [checkpoint](../../../studio/055m-foreman.rbxlx). Reimporting creates new assets.

The 12 surfaces have 25,680 triangles in total. The torso has 8,576 and the head 8,240. Neither exceeds 20,000. Studio loaded 1.6183 units of height. Divide by 0.28 for 5.78 studs of visible geometry. Rotate 180° around Y to face local +Z. The wrench and pencil stay on Hank’s left. The rig includes an invisible root at deck height, giving 5.83 studs of total bounds. Six Motor6Ds articulate waist, neck, shoulders and elbows. The hands are integral to the forearms, so Hank points with his whole hand. Brows and mouth move independently. Only the blueprint prop and invisible pivots use parts.

## Solo Studio evidence

| Start and action | Expected | Observed |
| --- | --- | --- |
| Reopen from disk, start Play, approach within ten studs | FBX intact, visible joins, player can pass | All 12 MeshPart instances loaded. 28 parts total, none collidable, touchable or queryable. Custom avatar about 4 studs tall. |
| Run [client test](../../../tests/055m-rig.client.luau) after the greeting | Joined poses, no hand through face, clear target and props | 60 samples passed. [Wave](Wave.jpg) clears the brim. [Point](Point.jpg) aligned with the deck at dot product 0.9992 after correcting the shoulder angle. [Inspect](Inspect.jpg) holds both edges. [React](React.jpg) raises a hand and changes expression. |
| Stop each pose, replace Inspect with React, let it expire, leave during Inspect and return | Restore idle and clear props | Passed. Moving 20 studs away cancelled the plan. Re-entry waved once and returned to idle. |
| Fresh $800 plot, run [foundation regression](../../../tests/022-foundation.client.luau) | One purchase and stable retries | $720 left, one foundation, new intent OCCUPIED. |

A diagnostic preload of bare ID strings returned 12 failures. Preloading the MeshPart instances used by the game returned 12 successes, confirmed again in the saved test. Only Foreman and its children changed in the place XML. No published experience, cross-account permissions or multiplayer test. Future group deployment must verify mesh access. No office exists yet, so Hank stands beside the plot entrance. Proximity triggers Wave. The other gestures use the client Gesture event pending lesson wiring.

Skills used include computer-use, verification-before-completion, rbx-docs-search, rbx-import-asset, rbx-open-cloud-usage, rbx-permissions and rbx-unit-test. Reviewed rbx-generate-animation. Poses use local joint transforms.
