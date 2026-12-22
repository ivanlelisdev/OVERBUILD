# 055m · Foreman Hank

One worker, zero subagents. Started from 9951de4 and the approved [055l design](../055l/README.md). The 055k playable checkpoint had no foreman.

[Blender source](Hank.blend) · [Playable checkpoint](../../../studio/055m-foreman.rbxlx) · [Client test](../../../tests/055m-rig.client.luau)

The original Blender model uses six editable groups. Blender Lab MCP saved the working copy. Converted 33 torso and leg pieces using evaluated dimensions, centers and palette. Blender coordinates (x, y, z) map to Roblox (−0.85x, 0.8z, −0.9y) for legs and (−0.85x, 0.88(z − 2.46), −0.9y) relative to the waist for clothing. The native version simplifies bevels and curves. Hands, arms and expressive face use Roblox parts. Eight Motor6Ds drive the waist, neck, shoulders, elbows and wrists. All animation runs in StarterPlayerScripts.Foreman. No asset upload, external character, economy or structural changes.

## Solo Studio checks

| Start and action | Expected | Observed |
| --- | --- | --- |
| Empty plot, matched 1186 × 584 street camera | Visible at avatar scale with the approach open | [Before](Before.jpg) and [after](Street.jpg). Helmet included, 5.749 studs tall beside a 4.03-stud custom avatar. Boots contact the deck. All 89 parts ignore collision, touch and queries. |
| Approach, then fire each local Gesture at dialogue distance | Clear hat, eyes and hand silhouettes, connected joints | [Wave](Wave.jpg) clears brim. [Point](Point.jpg) faces the plot. [Inspect](Inspect.jpg) holds the plan below the moustache. [React](React.jpg) raises a palm and changes brows. No visible clipping in these views. |
| Within ten studs run the client test after the greeting | Stable joints, correct props and cancellation | 60 samples across four poses passed. Stop reset every gesture. React replaced Inspect, timed out and left no paper. Moving 20 studs away cancelled Inspect. Re-entry triggered Wave and returned to Idle after three seconds. |
| Same plot, $800, run [022](../../../tests/022-foundation.client.luau) | One foundation and one debit | $720 left. Retry reused the result and a new intent returned OCCUPIED. |

The checkpoint lacks the proposed construction office. Hank stands at the entrance beside the assigned plot instead. Only the proximity greeting plays automatically. Other gestures are testable through workspace.ForemanHank.Gesture on the client. Lesson wiring belongs to 055n and later. No multiplayer or new-player claim.

Skills used across the run include verification-before-completion, test-driven-development, computer-use, rbx-docs-search and rbx-unit-test. Reviewed rbx-import-asset and rbx-generate-animation for pipeline choices. Motion is procedural.
