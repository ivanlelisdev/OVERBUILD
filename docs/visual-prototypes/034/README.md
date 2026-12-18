# 034 · Quick Build

Open [034-quick-build](../../../studio/034-quick-build.rbxlx) in solo Play. Place the foundation or run [022](../../../tests/022-foundation.client.luau). The bottom panel shows the selected floor and price. Select **Preview**. Cancel stays on the right during delivery. Once the slab seats, **Buy** replaces **In transit** on the left.

## Studio verification

Run the [client check](../../../tests/034-quick-build.client.luau) between actions. It failed on the [baseline](QBefore.jpg) because the dock was absent. The [updated view](QAfter.jpg) showed Office 1 for 120 cash and left the HUD and crane visible.

| Input from a fresh foundation | Action | Expected and observed |
| --- | --- | --- |
| Studio mouse | Preview, cancel in transit | No floor, 720 cash |
| Studio mouse | Preview again, wait for [Buy](QGameplay.jpg), click once | One floor, 600 cash |
| VirtualInput touch on simulated iPhone 7 | Preview and cancel after seating in [landscape](QPhone.jpg) | No floor, 720 cash |
| Same device | Rotate to [portrait](QPortrait.jpg), preview, wait and tap Buy | One floor, 600 cash |

The first mouse run exposed a moving Cancel target. Its final position stays fixed across delivery and seating. The phone views leave both movement controls clear. Restored the default device and ran [033](../../../tests/033-hud.client.luau) after 022 in fresh Play. Structural quote handoff, prompt purchase, objectives and rent passed. The dock returned for floor 2 at 612 cash.
