# 036 · Vertical load

Open [036-vertical-load](../../../studio/036-vertical-load.rbxlx) in solo Play. Inspect the floor model attributes. WeightWU is the local base weight from the [structural reference](../../references/structural-engineering-and-destruction-bible.md). LoadAboveWU is the supported weight above the bay. VerticalLoadWU includes both. Totals restart at zero on each support revision. The HUD still shows pending inspection.

## Matched comparison

Run [022](../../../tests/022-foundation.client.luau) followed by the [comparison](../../../tests/036-vertical-load.client.luau) in two fresh sessions. Change the upper use to generator for the second session. The baseline lacked LoadAboveWU. Both server and client readings matched the expected values.

| Upper use | Lower own WU | Above WU | Lower total WU |
| --- | ---: | ---: | ---: |
| [Office](office.jpg) | 16 | 10 | 26 |
| [Generator](generator.jpg) | 16 | 24 | 40 |

The same lower structural floor carried 14 WU more. Capacity stayed at 128 WU and cash at 480 in both runs. Replaying the receipt and attempting a duplicate purchase left the totals unchanged. The views document the identical geometry. The assertions verify the loads.

After the generator comparison run the [mixed check](../../../tests/036-mixed.client.luau). Adding residential, retail and office floors gave [five floors](mixed.jpg) with totals of 76, 60, 36, 24 and 10 WU from bottom to top. Shifting the top floor preserved every total.

## Disconnected stack

Repeat the [035j bridge fixture](../035j/README.md) in fresh Play. Run the [gap check](../../../tests/036-gap.client.luau) before and after its connections client test. Both generators retained 24 WU of local weight. The cosmetic bridge provided no supported-load readings. Installing the real post restored totals of 48 and 24 WU. These are whole-floor sums only. No stability classification is inferred.
