# S03 · Client mix

Open [S03-mix](../../../studio/S03-mix.rbxlx) in Play. Choose **Audio**. Use − and + for ten percentage points per step. Press a percentage to mute and **Muted** to restore its previous level. Master affects all four OVERBUILD channels. Changing it preserves their settings. The panel scrolls on short screens.

Each scene owns its sources and input wires. Feed each stream into Music, Effects, Ambience or Warnings under SoundService.OverbuildMix. Each AudioFader feeds Master, which feeds the local AudioDeviceOutput. This graph survives scene teardown and character respawn within one client session. It leaves other Roblox audio alone. Visual warnings must remain available with all channels muted.

## Studio evidence

The 028 copy returned “Missing mix” before implementation. With S03, five connected faders started at unity. Mouse clicks moved Music to 90%, then muted it. Respawn preserved zero and unmute restored 90%. Lowering Master, Effects, Ambience and Warnings one step left Music at 100%. The [foundation regression](../../../tests/022-foundation.client.luau) still produced one model and one debit.

Run the [client probe](../../../tests/S03-mix.client.luau) in a fresh solo session. Studio’s local volume slider sample played at 0.1 on each source. An AudioAnalyzer measured the master stream for 0.9 seconds after each 0.25 second settling interval. Expected signal on enabled paths and zero on muted paths.

| Event in playback order | Observed linear peak |
| --- | ---: |
| Music, then muted | 0.03955 → 0 |
| Effects, then muted | 0.03955 → 0 |
| Ambience, then muted | 0.03955 → 0 |
| Warnings, then muted | 0.03955 → 0 |
| Four voices together, then Master muted | 0.07415 → 0 |
| Destroy Lot sources and meter, create Tower sources and meter, play all four | 0 |
| Restore Master | 0.15822 |

Music peak sample over successive frames, scaled by 10,000, around the attack and decay — 0, 396, 396, 243, 215, 215, 188, 136, 108, 75, 46, 46, 20, 11, 11, 11, 7, 5. The probe reports the complete trace on each run. Provisional test budget for this fixture is four voices, one per channel, with a combined peak below 0.20. Recheck with production sources at S19 and S27.

The system recording included unrelated audio and was excluded. These are isolated playback measurements. Listening quality, physical touch and persistence across reconnects remain unverified. No probe audio ships. All [S02 cues](../../pre-production/S02-audio-asset-register.md) remain blocked.

## Views

[Before](Before.jpg) and [after](After.jpg) from (−4,20,10) toward (−36,6,−36) show the same avatar scale, crane and lot. The closed control leaves the [foundation entrance](Gameplay.jpg) visible. The [desktop panel](Levels.jpg) sits on the right. On the [simulated iPhone 17 Pro](Phone.jpg), centering the panel cleared the jump button that overlapped the first layout.
