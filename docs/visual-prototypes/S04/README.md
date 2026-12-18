# S04 · Crane motion

Open [S04](../../../studio/S04-crane-audio.rbxlx), place the foundation and preview an office. Listen for the ratchet, changing motor pitch and brake. Cancel during travel or after seating. The hook returns silently on cancellation. A paid return runs under power.

## Sources and playback

The [register](../../pre-production/S02-audio-asset-register.md) links the three ProSoundEffects listings. Roblox Studio Creator Store search returned each as free audio. See [Roblox Creator Store guidance](https://en.help.roblox.com/hc/en-us/articles/206580683-The-Creator-Store). Studio verified creator and update times via GetProductInfoAsync. All three players loaded and connected in the local place, with durations 631, 3307 and 1395 ms respectively. No audio files are distributed. Recheck target experience access before publication.

The local owner hears a fixed-level 2D feed through Effects → Master. The camera at (−23,9,−12) faces the entrance. Distance does not change gain. One voice at a time replaces the previous voice. Unavailable clips stay silent. The moving hook and stationary carriage show the same state visually.

| Motion | Cue and stop condition | Gain |
| --- | --- | --- |
| Delivery, manual alignment or paid return from rest | Ratchet until 340 ms or interruption | 0.46 |
| Continued travel | Motor loops at 0.8–1.2× with pulley speed. Alignment continues into paid retraction. Cancel, seating or idle stops it. | 0.42 |
| Normal seating or paid return home | Brake for up to 420 ms. Cancel or a new trip cuts it short. | 0.11 |

## Studio event log

S03 lacked CraneAudio. Run [022](../../../tests/022-foundation.client.luau) then the [S04 client test](../../../tests/S04-crane.client.luau) in solo Play. Expected one active voice during travel and zero after either cancellation. Observed master linear peaks follow.

| Trial | Start | Motor | Late loop | Brake | Cancelled return | Idle |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Cancel in transit | 0.12394 | 0.02228 | — | — | 0 | 0 |
| Cancel at seat | 0.12956 | 0.02229 | 0.02229 | 0.03086 | 0 | 0 |

Both trials retained 720 cash and removed the payload. Effects mute produced zero while the motor ran. After unmuting, a confirmed purchase left 600 cash, the return measured 0.02030 and idle measured zero. The S03 four-channel fixture budget was 0.20. The isolated crane stayed below that value.

The 5.67 s Studio process capture at 48 kHz showed start near 0.4 s, motor near 0.8 s, brake near 4.0 s and silence by 4.5 s. Listening revealed a repeating knock in the first loop. Trimming to 1860–2380 ms removed it and reduced the motor peak from 0.10532 to 0.02229. Local WAV SHA-256 is `fefdd860acff96062837d7577e0de8aa3eb35065b97b6aac25bf2f5f79c0623a`.

[Before](Before.jpg) and [after](After.jpg) from (−4,20,10) toward (−36,6,−36) retain the crane silhouette, avatar scale, materials and joins. [Travel](Motion.jpg) shows the suspended load clear of the frame. [Entrance view](Gameplay.jpg) shows the controls. Manual alignment audio and published multiplayer playback remain unverified.
