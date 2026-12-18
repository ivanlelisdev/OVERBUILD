# 035a · Placement quality

Open [035a-quality](../../../studio/035a-quality.rbxlx). The server records originalQuality on each built floor and its purchase receipt. The model exposes OriginalQuality separately from PrecisionBonus. The price, appearance and post ratings stay unchanged.

## Studio checks

In solo Play run [022](../../../tests/022-foundation.client.luau), [026](../../../tests/026-alignment.client.luau) and the [placement test](../../../tests/035a-quality.client.luau) in order. The baseline failed the missing quality assertion after a precise placement. The [before](QualityBefore.jpg) and [after](QualityAfter.jpg) views both show 606 cash after a free miss and successful retry.

| Placement | Expected and observed quality | Cash bonus |
| --- | ---: | ---: |
| Precise office | 1 | 6 |
| Standard structural floor | 1 | 0 |
| Auto x3 offices | 1 each | 0 each |

The server rejected a client quality override. Replaying the standard purchase kept the same receipt balance and two floors. The [gameplay view](QualityGameplay.jpg) shows 486 cash. Pressing Auto x3 then produced floors three through five. Server inspection confirmed both attributes on all three.

Run the [legacy fixture](../../../tests/035a-legacy.edit.luau) in Studio Edit. It isolates the server default and replay code in a temporary module. Missing quality became 1, explicit 0.98 and damage survived, a removed floor stayed absent and a miss gained no quality. All seven [031a checks](../../../tests/031a-structural-input.py) passed.
