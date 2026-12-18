# 032 · Structural floor inspection

Open [032-structural](../../../studio/032-structural.rbxlx) in solo Play. Place the foundation. From Office press R four times, E to preview and F to buy. Once the crane returns, R enters management. F cycles managed floors. Selecting a structural floor shows its added weight and which group it strengthens.

Each structural floor weighs 16 WU. Its immediate lower group gains 25% of four 32 WU starter posts, or 32 WU once. Level 1 targets the base posts. Footing limits remain separate. The 30 WU rating in T03 applies only to that fixture. These are local ratings for the current single-bay layout. They do not predict stability.

## Solo Studio evidence

The 031 baseline rejected the new use. The entrance purchase in 032 left 600 cash, raised base post capacity from 128 to 160 WU and produced no rent. Deleting the installed structural floor on the server returned capacity to 128.

After [022](../../../tests/022-foundation.client.luau), the [032 test](../../../tests/032-structural.client.luau) built an office and two structural floors. Expected and observed post ratings were 160, 160 and 128 WU. Duplicate and changed receipts did not stack the gain. Cash ended at 360. The [031 regression](../../../tests/031-generator.client.luau) passed in a fresh session.

[Before](Before.jpg) and [after](After.jpg) use (−4,20,10) toward (−36,6,−36). The [entrance inspection](Inspection.jpg) and [iPhone 17 Pro simulation](Phone.jpg) show both values together above the movement controls. The existing glass shell, frame joins and avatar scale are unchanged.
