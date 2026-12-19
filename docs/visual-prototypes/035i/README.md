# 035i · East edge extension

Open [035i-edge](../../../studio/035i-edge.rbxlx) in solo Play. Choose **Edge**, review the [floor and direction](EdgeQuote.jpg) and select **Extend** or **Back**. Open Edge again to retract. The server accepts a single three-stud extension on the highest floor. The fixed length, east side and zero price are prototype choices.

## Studio checks

- Run [022](../../../tests/022-foundation.client.luau), [035h setup](../../../tests/035h-setup.client.luau) and the [geometry test](../../../tests/035i-edge.client.luau) on the client. The original place lacked the endpoint. The new place rejected foreign, oversized, negative, extra, wrong-floor and stale inputs. A repeated target added nothing. The slab stayed flush during shift and reset. Retraction left 480 cash and 128 WU of post capacity.
- Compare the [before](EdgeBefore.jpg) and [after](EdgeAfter.jpg) views using the mouse. The [side view](EdgeGameplay.jpg) shows the concrete join and yellow rails. The [gameplay view](Distance.jpg) includes the avatar for scale.
- With floor two extended, run the [touch test](../../../tests/035i-touch.client.luau) on simulated iPhone 7 landscape. Back preserved the extension. Retraction and [re-extension](EdgePhone.jpg) passed. Restore the default device.
- With the balcony retracted, run the [boundary fixture](../../../tests/035i-boundary.server.luau) on the solo server and the [boundary check](../../../tests/035i-boundary.client.luau) on the client. The fixture moved floor two 21 studs east. Its band ended at 29.7 studs. The proposed 32.7 exceeded the 32-stud half-width. The server returned OUT_OF_BOUNDS without adding geometry or changing the revision. Stop Play to discard the fixture.

The [035h contact regression](../../../tests/035h-contacts.client.luau) passed in fresh Play. No load or stability estimate is implied.
