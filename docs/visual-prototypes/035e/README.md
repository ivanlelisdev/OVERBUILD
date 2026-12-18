# 035e · Footing upgrade

In [035e-footing](../../../studio/035e-footing.rbxlx), place a foundation and select **Footing** below Audio. Review the change and select **Upgrade** or **Back**. The server charges 80 cash once for all four sockets. This provisional price matches foundation placement because the references specify only the ratings.

## Studio evidence

The [baseline](FootBefore.jpg) lacked an upgrade endpoint. The [matched view](FootAfter.jpg) shows the new control. The [upgraded panel](FootGameplay.jpg) reports 90 WU per socket. This is a capacity record. The structural solver has yet to calculate demand.

| Check in fresh solo Play | Expected and observed |
| --- | --- |
| Run [022](../../../tests/022-foundation.client.luau), [032](../../../tests/032-structural.client.luau) and the [footing test](../../../tests/035e-footing.client.luau) before the first rent tick | Footing total rose from 128 to 360 WU. Post groups stayed 160, 160 and 128. Cash went from 360 to 280 once. Replay returned the same balance. |
| Repeat with changed terms, a foreign plot, extra arguments or a fresh key after upgrade | No extra debit or capacity change. |
| Run 022 and [035c setup](../../../tests/035c-setup.client.luau), then [touch](../../../tests/035e-touch.client.luau) on simulated iPhone 7 | [Back](FootPhone.jpg) preserved 600 cash. Upgrade left 520. Reinforced foundation posts stayed at 160 and floor one at 128. |
| Mouse purchase with a server test balance of 79, then restore 720 and try again | First attempt kept 79 and 32 WU per socket. The second left 640 and 90 WU per socket. Adding a structural floor afterward raised foundation post capacity to 160 while the footing stayed at 360. |

The server also rejected an upgrade before placement. Default device settings were restored.
