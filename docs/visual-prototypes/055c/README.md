# 055c · Rivet components

[Before](Before.jpg) · [Desktop sheet](Desktop.jpg) · [Gamepad focus](Gamepad.jpg) · [Portrait states](Portrait.jpg) · [Landscape caution](Landscape.jpg)

## Reproduce in solo Studio

Open [055c](../../../studio/055c-rivet.rbxlx) and start Play. Run [055-guide](../../../tests/055-guide.client.luau) on Client at spawn. Expected and observed PASS start. The checkpoint adds only ReplicatedStorage.Rivet. [Source](../../../studio/Rivet.luau) matches the tested Edit module (rolling hash 249704985). No automatic mount, remote calls, rewards or changes to the solver.

Run [gallery](../../../tests/055c-gallery.client.luau) once, then [checks](../../../tests/055c-check.client.luau) after each device switch. For matched captures set the scriptable camera from (-10,19,13) toward (-28,1,-27) and toggle PlayerGui.RivetStudy.Enabled. For isolated captures disable sibling ScreenGuis in disposable Play. Stop Play to discard. This centered component sheet deliberately mixes examples. Never mount it over the game as navigation. It can cover legacy phone labels.

## Results

All four safe rectangles passed TextFits, sheet bounds, 44 px minimum targets, press offset, selection ring and inactive control checks. Buttons measured 144 × 61 and cards 144 × 65. Set the study Mode attribute to States for Office focused, Plans disabled, Brace pressed and Repair pending. Income shows the additional crane and cash icons and the timed example. Other modes restore overload.

| Studio client | Action and expected outcome | Observed |
|---|---|---|
| Desktop 1186 × 526 | Click Brace once | One callback, count 2 → 3 |
| iPhone 7 landscape 666 × 316 | Tap Office | Count 3 → 4 |
| iPhone 7 portrait 374 × 608 | Tap Plans and Repair in States, then Office | Count stayed 4 then reached 5, Touch reported |
| Xbox 1919 × 1021 | Run selection and fit checks | Passed |
| Generic Gamepad on desktop | Select Office, D-pad right then down, A on Repair | Plans then Repair, Gamepad1 confirmed. A activated Office and Repair separately, one callback each. |

The static sheet has no audio, tween, flashing or continuous animation. All tests used those same silent, motion-free components. The pressed face changes position by 3 px immediately. The [contrast table](../../pre-production/006-ui-tokens.md) covers actual opaque backings and caption strokes. No physical hardware or system preference switching tested.

The warning uses illustrative 055a ratios. A 122.3% reading retains its number at full gauge. A 94.1% sample names the remaining time and return to overload. The caller supplies severity, location and advice. No thresholds live here. At 055d bind to authoritative state, retain evacuation, and manage selection when an action becomes pending. With legacy screens enabled selection could transfer to their Toggle. Check full navigation separately.
