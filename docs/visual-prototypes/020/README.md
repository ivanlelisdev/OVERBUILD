# 020 · Desktop and mobile visual gate

**Passed** for the five-floor [Studio prototype](../../../studio/019-test-tower.rbxlx) at 38af340. The [street reference](../../pre-production/005-visual-reference.md) calls for distinct white bands, recessed blue glazing, neutral supports and yellow machinery. These remain readable in both Play profiles. No place or asset changed.

![Galaxy A06 simulation showing all five floors and the hook against the sky](020-r1-Profile-phone.jpg)

## Matched Studio views

| Camera · position → target | Desktop | Galaxy A06 simulator | Finding |
| --- | --- | --- | --- |
| A · (0,6,32) → (0,6,0) | [Street](020-r1-A-desktop.png) | [Street](020-r1-A-phone.jpg) | The avatar fits below the bay. Both front supports, the yellow lift and open lattice remain distinct. Rear columns look paler on the phone. |
| B · (48,36,64) → (0,16,0) | [Gameplay](020-r1-B-desktop.png) | [Gameplay](020-r1-B-phone.jpg) | Both views cut off the roof. The lift partially hides the right support. Use B for the lower floors. |
| Full · (55,42,86) → (0,33,−4) | [Overview](020-r1-Full-desktop.png) | [Overview](020-r1-Full-phone.jpg) | Five floors and the crane fit. The hook overlaps the upper corner in projection. Thin grid lines break up on the phone. |
| Joint · (20,32,19) → (7,31,4) | [Corner](020-r1-Joint-desktop.png) | [Corner](020-r1-Joint-phone.jpg) | Pale bands wrap the corner without a visible gap. Narrow mullions separate blue panes. Shaded side glazing stays darker. |
| Profile · (10,33,76) → (0,33,−4) | [Silhouette](020-r1-Profile-desktop.png) | [Silhouette](020-r1-Profile-phone.jpg) | Use this angle to inspect the hook against sky. The five chevrons, lift and avatar fit between the phone controls. |

The front chevrons are more prominent than in the street reference. They preserve the construction prototype's exposed frame. The 1.3-stud header and 0.59-stud sill occupy about 19% of a 10-stud repeat, close to the reference's one fifth. The lift is slightly wider than tall. No failure effects were expected.

## Reproduction and limits

Opened the unchanged place in Studio 0.751.0.7511587. Used separate Play sessions with automatic quality, 14:00 daylight, 60° vertical field of view and zero roll. Kept machinery still and anchored the avatar facing +Z at (8,0,12) relative to the test lot. Compared devices at the same poses. [Phase 019](../019/README.md) contains the model change comparisons.

- Desktop reported 1920 × 1080, keyboard and mouse, touch disabled. Original 1919 × 1080 JPEGs accompany the normalized PNGs. The [B crop](020-r1-B-desktop-mobile.png) and [Full crop](020-r1-Full-desktop-mobile.png) use the [checklist](../../pre-production/002-capture-checklist.md) center crop.
- Samsung Galaxy A06 used LandscapeRight, preset 800 × 360. The client reported a 705 × 338 viewport and preferred touch input. Studio returned 839 × 378 JPEGs, retained unchanged. Stock movement and jump controls appear at the sides. The game HUD is absent.
- Repeated the four-join ray test from Phase 019 on both clients. All 2,784 rays per client hit. Restored the default simulator and closed Studio.

This gate covers Studio visuals. [Physical M1 performance](../../pre-production/008-device-budgets.md), touch interaction, responsive game UI and sustained motion remain unverified.
