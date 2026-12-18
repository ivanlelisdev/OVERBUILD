# 033 · Exploration HUD

Open [033-hud](../../../studio/033-hud.rbxlx) in solo Play. The top bar follows replicated cash and the current building task. Stability reads **Pending inspection** until structural results exist. The structural card and open Audio panel temporarily replace the bar. Closing them restores the current values.

## Studio checks

The 032a baseline lacked ExplorationHUD. The new place started at 800 cash with **Place foundation**. Run [022](../../../tests/022-foundation.client.luau) then [033](../../../tests/033-hud.client.luau). The test observed the expected sequence.

| Event | Cash | Objective |
| --- | ---: | --- |
| Foundation paid | 720 | Preview floor 1 |
| Slab moving | 720 | Wait for the crane |
| Slab seated | 720 | Confirm or cancel |
| Office bought | 600 | Wait for return |
| Hook home | 600 | Preview floor 2 |
| First office payment | 612 | Preview floor 2 |

Selecting a generator in management showed **Manage floor 2**. Audio hid the bar while open. The bar returned and retained the management objective after respawn. The [032a regression](../../../tests/032a-quote.client.luau) passed preview, cancellation, price validation, replay and inspection in a separate session.

## Layout evidence

[Before](Before.jpg) and [after](After.jpg) use (−4,20,10) facing (−36,6,−36). The [entrance view](Manage.jpg) shows the avatar and foundation below the bar. The place retains the previous geometry, materials and crane motion.

In Studio, each label reported TextFits and stayed within the bar vertically. The right edge left at least 8 pixels before Audio. Safe-area sizes were 802 × 310 on desktop, 666 × 316 on [iPhone 7 landscape](Small.jpg), 374 × 608 on [iPhone 7 portrait](Portrait.jpg) and 750 × 323 on [iPhone 17 Pro landscape](Phone.jpg). The portrait layout moves the objective below cash and stability. The phone captures show the movement and jump controls unobstructed. Physical handset testing remains open.
