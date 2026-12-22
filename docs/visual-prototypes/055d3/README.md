# 055d3 · Remaining player UI

Ad hoc visual pass from 055d2, approved checkpoint 23562d6. [Studio place](../../../studio/055d3-rivet.rbxlx) and [client audit](../../../tests/055d3-rivet.client.luau). The same four edited scripts matched Studio by rolling checksum. No server, rulebook or native Roblox prompt changes.

## Matched Studio review

Use the [055d2 setup](../055d2/README.md) with camera (0,14,19) facing (-36,23,-40), 70° FOV. Desktop mouse at 1279 × 662 safe area, phone simulations at 374 × 608 and 666 × 316, top inset 58. Xbox fit at 1919 × 1021.

| Previous | Approved | Change |
| --- | --- | --- |
| [Plans](../055d2/Floors.jpg) | [Plans](Plans.jpg), [short landscape](Wide.jpg) | Illustrated utility buttons and shorter rows on landscape |
| [Inspection](../055d2/InspectBay.jpg) | [Desktop](Inspect.jpg), [portrait](PhoneInspect.jpg), [wide](WideInspect.jpg) | Illustrated location header, checker surface and raised controls |
| [Removal](../055d2/Removal.jpg) | [Removal](Removal.jpg) | Red header and actions, retained corner selection |
| [Overload](../055d2/Emergency.jpg) | [Overload](Risk.jpg) | Danger color and live bay readings |
| [Brace](../055d2/Brace.jpg) | [Brace](Brace.jpg) | Caution color, countdown and expiry forecast |

[Footing](Footing.jpg) and [delivery](Preview.jpg) use the same kit. [Lift](Lift.jpg) and [recovery](Recovery.jpg) are Studio display fixtures with sample text. Their full gameplay paths, joint editing, physical devices and every transient label were not exercised.

## Checks

Run 022 and three office commits, then the 055d1 observer. Expected and observed one foundation debit, $360 left, +$36 per 10s and 23.4% load. Open floor plans, footing, inspection and removal and run the 055d2 observer. Evacuation hit testing and text fit passed after correcting caption scaling. A fresh 022 and 038a safe and risk sequence reached 122.3% and bracing showed 94.1% with a live countdown. The client audit found all 72 instantiated game actions using Rivet and matching live captions. Transparent modal backdrops and engine UI are excluded.
