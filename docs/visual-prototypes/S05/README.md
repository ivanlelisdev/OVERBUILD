# S05 · Slab contact

Open [S05](../../../studio/S05-slab-contact.rbxlx) in solo Play. Place the foundation, press E to preview, wait for the crane to stop and press F to buy. The ghost adds no contact sound. The server publishes FloorCount after placing the real floor. Each increase cues the owner’s impact and settling click. The previous count starts at the existing height. Neither receipt handling nor the preview callback plays these sounds.

## Source and mix

Studio Creator Store search returned both [registered ProSoundEffects clips](../../pre-production/S02-audio-asset-register.md) as free audio. See [Creator Store guidance](https://en.help.roblox.com/hc/en-us/articles/206580683-The-Creator-Store). GetProductInfoAsync confirmed the creators and revision dates. Both streams loaded and connected in the local place. Verify access again in a published experience. No recordings are bundled.

| Cue | Trigger and stop | Source duration | Gain |
| --- | --- | --- | --- |
| Impact | On count increase, play 0–340 ms at 0.77×, ending near 442 ms | 1,463 ms | 0.11 |
| Settle | At 460 ms if the rig remains, play 0–150 ms once | 750 ms | 0.26 |

Each cue has one reusable player routed through Effects and Master. The local owner hears a fixed 2D level at all distances. The powered return ratchet drops from 0.46 to 0.08 to make room. Missing audio stays silent. The solid floor and departing hook provide visual confirmation.

## Solo Studio checks

- The S04 baseline lacked Impact. Run [022](../../../tests/022-foundation.client.luau) from 800 cash, then [S05](../../../tests/S05-slab.client.luau) from 720. Expected and observed impact/click counts were 0/0 after preview, cancellation and bad price, 1/1 after purchase, unchanged after identical replay and occupied retry, then 2/2 after the second floor. Final cash was 480.
- In a fresh run after 022, [S04](../../../tests/S04-crane.client.luau) returned zero master peaks during both cancelled returns and at idle. Neither contact player started. A subsequent F purchase produced 1/1 and left 600 cash.
- Recorded only Studio at 48 kHz from the entrance camera (−23,9,−12) facing (−36,4,−30). The first mix peaked at 0.21586. After adjusting the return ratchet and impact, the 3.17 s capture had silence until about 0.70 s, a weighted hit, a separate click around 1.16 s and continued motor travel. Peak 0.09934 was below the S03 fixture budget of 0.20. Local WAV SHA-256 is `6d9fbba7e8dcaeb2c9f3adcc671b3bf8ec77988af4f3d1ea0f01b7ea14a423be`.

[Before](Before.jpg) and [after](After.jpg) at (−4,20,10) facing (−36,6,−36) retain the avatar scale, crane silhouette and materials. The [preview](Preview.jpg) sits above the foundation. The [gameplay view](Gameplay.jpg) shows the paid floor seated on the columns.
