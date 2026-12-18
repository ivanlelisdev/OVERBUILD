# 035g · Reversible support preview

Open [035f-column](../../../studio/035f-column.rbxlx) in solo Play. The place has no new removal control or remote. The [Studio preview](../../../tests/035g-preview.client.luau) clones one four-post bay into a ViewportFrame. An avatar copy supplies scale. Only the southeast assembly moves out of the displayed copy. Undo returns the same assembly. Close discards the entire preview.

## Repeat the check

1. Run [022](../../../tests/022-foundation.client.luau) and [setup](../../../tests/035g-setup.client.luau) on the client. This buys one generator bay and leaves 600 cash. Run the preview on the client.
2. Select **Remove SE**. While the copy shows three posts, run the [server check](../../../tests/035g-isolation.server.luau) on the server. Select **Undo** on the client.
3. With all four posts visible, switch to simulated iPhone 7 landscape and run the [reversal check](../../../tests/035g-reverse.client.luau) on the client. Restore the default device after testing.

| State | Expected and observed |
| --- | --- |
| [Before](Before.jpg) | Four distinct starter components at 32 WU each, 128 WU total. |
| [Preview](Removed.jpg) | The copy lacks f1/se and shows 96 WU. The server still owns post/1/1/0 at f1/se with 128 WU total, 600 cash and revision 1. |
| [Undo](Restored.jpg) | The same shoe, post and fittings returned at their original transforms. Capacity returned to 128 WU. |
| [Simulated touch](Phone.jpg) | Two removal and undo cycles passed. Closing on a third removal discarded the copy. The [gameplay view](GGameplay.jpg) shows the intact paid bay. |

The fixture counts unique installed components. It makes no load redistribution, damage or collapse prediction. Live removal stays disabled until the 038 and 041 gates. Fresh Play also passed the [035f placement regression](../../../tests/035f-column.client.luau).
