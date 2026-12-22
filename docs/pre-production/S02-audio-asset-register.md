# S02 · Audio asset register

**S11 · Studio playback verified for the newly registered collapse, island and wind cues.** The [S01 palette](S01-sonic-palette.md) supplies creative direction. S15 now sequences its D4 → A4 → B4 phrase in Studio.

## Cue inventory

Each row reserves a cue ID. **Blocked** means exclude the clip from the build and use the listed fallback. The visual responses below describe the intended behavior when sound is unavailable. They do not certify runtime implementation.

| Cue ID | Creator | Origin | Permission | Version | Loop points | Fallback |
| --- | --- | --- | --- | --- | --- | --- |
| crane.start-ratchet | ProSoundEffects | [Ratchet Wrench 5](https://create.roblox.com/store/asset/9118046636) | [Cleared in Studio](../visual-prototypes/S04/README.md) | 2024-11-04T23:49:27.423Z | One-shot 40–380 ms | Silent drum start, show hook motion |
| crane.motor | ProSoundEffects | [Electric Whir](https://create.roblox.com/store/asset/9125699809) | [Cleared in Studio](../visual-prototypes/S04/README.md) | 2024-11-05T00:48:06.043Z | 1860–2380 ms | Silent travel, show moving load |
| crane.stop | ProSoundEffects | [Metal Latches 2](https://create.roblox.com/store/asset/9116728376) | [Cleared in Studio](../visual-prototypes/S04/README.md) | 2024-11-04T22:01:40.85Z | One-shot 0–420 ms | Silent stop, show stationary hook |
| slab.steel-impact | ProSoundEffects | [Heavy Clunking Hits 1](https://create.roblox.com/store/asset/9116673678) | [Cleared in Studio](../visual-prototypes/S05/README.md) | 2024-11-04T21:58:05.007Z | One-shot 0–340 ms | Silent contact, show seated slab |
| slab.settle-click | ProSoundEffects | [Metal Click 8](https://create.roblox.com/store/asset/9116544969) | [Cleared in Studio](../visual-prototypes/S05/README.md) | 2024-11-04T21:49:32.287Z | One-shot 0–150 ms | Silent latch, keep placement confirmation |
| lift.motor | ProSoundEffects | [Electric Whir](https://create.roblox.com/store/asset/9125699809) | [Studio only](../visual-prototypes/S16/README.md) | 2024-11-05T00:48:06.043Z | 1860–2380 ms | Car movement |
| lift.door | ProSoundEffects | [Metal Latches 2](https://create.roblox.com/store/asset/9116728376) | [Studio only](../visual-prototypes/S16/README.md) | 2024-11-04T22:01:40.85Z | One-shot 0–420 ms | Visible stop |
| rent.first | ProSoundEffects | [Elevator Bell Synth Chimes 11](https://create.roblox.com/store/asset/9114302479) | [Studio only](../visual-prototypes/055f/README.md) | 2024-11-04T20:09:39.11Z | First receipt only, 0–460 ms at 1.45× | Floating first rent text and balance |
| lift.bell | ProSoundEffects | [Elevator Bell Synth Chimes 11](https://create.roblox.com/store/asset/9114302479) | [Studio only](../visual-prototypes/S16/README.md) | 2024-11-04T20:09:39.11Z | One-shot 0–1050 ms | Landing and release |
| music.construction-motif | OVERBUILD score, ProSoundEffects sample | [Music Box Swan Lake Single Notes 1](https://create.roblox.com/store/asset/9117040377) | [Studio only](../visual-prototypes/S16/README.md) | 2024-11-04T22:22:26.307Z | Single strike from 109 ms, score 0–9600 ms | Silent build, retain warnings |
| music.mallet | ProSoundEffects | [Aluminum Pipe Rubber Mallet Hits Hollow 5](https://create.roblox.com/store/asset/9113100200) | [Studio only](../visual-prototypes/S16/README.md) | 2024-10-31T18:19:10.317Z | One-shot, 240 ms gate | Silent beat |
| music.tap | ProSoundEffects | [Metal Click 8](https://create.roblox.com/store/asset/9116544969) | [Studio only](../visual-prototypes/S16/README.md) | 2024-11-04T21:49:32.287Z | One-shot, 130 ms gate | Silent beat |
| music.tension | OVERBUILD score, ProSoundEffects sample | [Music Box Swan Lake Single Notes 1](https://create.roblox.com/store/asset/9117040377) | [Studio only](../visual-prototypes/S16/README.md) | 2024-11-04T22:22:26.307Z | Single strike from 109 ms, score 0–9600 ms | Stability label and inspection |
| structure.strain | Unassigned | No recording | Blocked | None | One-shot | Mark stressed joint and direction, caption severity |
| structure.crack | Unassigned | No recording | Blocked | None | One-shot | Show damage band and affected support |
| structure.first-break | ProSoundEffects | [Heavy Clunking Hits 1](https://create.roblox.com/store/asset/9116673678) | [S05 source](../visual-prototypes/S05/README.md), [S08 local](../visual-prototypes/S08/README.md) | 2024-11-04T21:58:05.007Z | One-shot 0–460 ms at 0.65× | Show failed floor, corner and cause |
| structure.fracture | ProSoundEffects | [Rock Cracks 6](https://create.roblox.com/store/asset/9125869504) | [Studio playback only](../visual-prototypes/043/README.md) | 2024-11-05T00:50:10.137Z | One-shot 0–280 ms | Break point and chips |
| structure.impact | ProSoundEffects | [Heavy Clunking Hits 1](https://create.roblox.com/store/asset/9116673678) | [Studio playback only](../visual-prototypes/043/README.md) | 2024-11-04T21:58:05.007Z | One-shot 0–460 ms | Slab contact |
| structure.rumble | ProSoundEffects | [Hollow Rumble 1](https://create.roblox.com/store/asset/9112795463) | [Studio playback only](../visual-prototypes/043/README.md) | 2024-10-31T17:54:56.793Z | One-shot 1000–2150 ms | Tower loss HUD |
| structure.settling-tail | ProSoundEffects | [Metal Click 8](https://create.roblox.com/store/asset/9116544969) | [Studio playback only](../visual-prototypes/043/README.md) | 2024-11-04T21:49:32.287Z | One-shot 0–150 ms | Settling fade |
| island.shore | ProSoundEffects | [Zuma Beach 4](https://create.roblox.com/store/asset/9119677305) | [Studio playback only](../visual-prototypes/043/README.md) | 2024-11-05T00:19:55.89Z | Loop 0–40200 ms | Visible shoreline |
| island.worksite | ProSoundEffects | [Oil Refinery Ambience 3](https://create.roblox.com/store/asset/9112840131) | [Studio playback only](../visual-prototypes/043/README.md) | 2024-10-31T17:58:12.103Z | Loop 0–36000 ms | Visible construction |
| island.interior | ProSoundEffects | [Command Room Tone 2](https://create.roblox.com/store/asset/9125446564) | [Studio playback only](../visual-prototypes/043/README.md) | 2024-11-05T00:45:02.86Z | Loop 0–34600 ms | Enclosed bay |
| wind.gust | ProSoundEffects | [Desert Wind Whistley Light Gusts 1](https://create.roblox.com/store/asset/9114057104) | [Studio playback only](../visual-prototypes/043/README.md) | 2024-10-31T20:06:29.877Z | Loop 18000–28000 ms | HUD push and strength |
| quake.warning | ProSoundEffects | [Metal Latches 2](https://create.roblox.com/store/asset/9116728376) | [Studio only](../visual-prototypes/S12/README.md) | 2024-11-04T22:01:40.85Z | Two shots 0–420 ms at 1.4× | Quake direction and peak WU |
| quake.action | ProSoundEffects | [Ratchet Wrench Gear Winding 5](https://create.roblox.com/store/asset/9118046636) | [Studio only](../visual-prototypes/S12/README.md) | 2024-11-04T23:49:27.423Z | One-shot 40–380 ms at 0.7× | Overload · Inspect |
| recovery.salvage | ProSoundEffects | [Metal Click 8](https://create.roblox.com/store/asset/9116544969) | [Studio only](../visual-prototypes/S13/README.md) | 2024-11-04T21:49:32.287Z | One-shot 0–150 ms | Cash and salvage due |
| recovery.rebuild | ProSoundEffects | [Heavy Clunking Hits 1](https://create.roblox.com/store/asset/9116673678) | [Studio only](../visual-prototypes/S13/README.md) | 2024-11-04T21:58:05.007Z | One-shot 0–340 ms | Restored bay and next quote |
| quake.rumble | ProSoundEffects | [Hollow Rumble 1](https://create.roblox.com/store/asset/9112795463) | [Studio only](../visual-prototypes/S12/README.md) | 2024-10-31T17:54:56.793Z | Loop 1000–2150 ms | Signed direction and acceleration |
| warning.owner-emergency | ProSoundEffects | [Ratchet Wrench 5](https://create.roblox.com/store/asset/9118046636) | [S04 source](../visual-prototypes/S04/README.md), [S08 local](../visual-prototypes/S08/README.md) | 2024-11-04T23:49:27.423Z | One-shot 40–380 ms at 0.45× | Post lost · Inspect |

The preview ghost, recurring rent and replayed receipts stay silent by design. Cancelling a lift ends its motor without a seating cue. An accidental collapse never substitutes the construction motif for a warning.

## Clearing a version

1. Give each distinct recording, material variant or replacement its own row. Keep prior versions for traceability. Record the credited creator and link the origin to the source file or catalog entry. Include the Roblox audio ID when assigned.
2. In **Permission**, link evidence covering use of that version in OVERBUILD, including any underlying samples and required credits. Record the target experience’s access check separately from the creator’s permission. Keep the row blocked while either is missing.
3. Identify the exact export in **Version** with a revision and file hash. For hosted references with no exported file, record the asset ID and the provider’s update timestamp. Recheck changed sources before use. For loops, replace **Pending loop** with start and end in milliseconds, start inclusive and end exclusive. Require 0 ≤ start < end ≤ clip duration. Keep **One-shot** for unlooped clips.
4. Mark **Cleared** only when the row is complete and the evidence matches the export. If permission changes or playback fails, use the fallback. An alternate clip needs its own cleared entry.

Before release, match every shipped audio ID and version to a cleared row. An unknown ID, blocked row or unresolved loop excludes that clip. Preserve the [structural warning and T14 requirements](../references/structural-engineering-and-destruction-bible.md) during silence. The [V3 sound chapter](../references/development-bible-v3.md) schedules published playback checks separately.

## S15 and S16 recomposition · archived v1 audition

Original Rivet Line arrangement, version 1, D major, 96 BPM, 4/4. Music cycles span [0, 120) seconds. The stabilization example is a one-way transition. No Roblox IDs assigned. No publication clearance recorded. See ~/Music/OVERBUILD-Rivet/render-config.json for exact source commits and bank hashes.

- [Versilian VCSL](https://github.com/sgossner/VCSL) b15 and [VSCO 2 CE](https://github.com/sgossner/VSCO-2-CE) b5, CC0 1.0. Steinway B, vibraphone, timpani, clarinet and section strings. Original rendered music may be used commercially. No banks packaged for distribution.
- [MuseScore MS Basic](https://github.com/musescore/MuseScore/tree/32f0a26e5b70d784a891a3637f32124431abed6f/share/sound), brush kit 40, MIT per pinned setup. Retain notices with bank copies. Only rendered performance in previews.
- Gameplay WAV alone includes SHA-256 verified Studio captures from [S04](../visual-prototypes/S04/README.md) and [S05](../visual-prototypes/S05/README.md). Private monitoring only. Exclude this mix from distribution. No separate structural or ambience recordings verified.
- Offline gain automation only. No runtime voices allocated. Existing silent fallback, warnings and inspection readouts unchanged. Verify experience permissions and runtime limits before release.

## Daylight v2 · Studio baseline

[Score, installation and playback checks](../../audio/Daylight/README.md) · [Source versions and bank hashes](../../audio/Daylight/sources.json) · [Ogg file hashes](../../audio/Daylight/SHA256SUMS).

The original arrangement uses VCSL b15, VSCO b5 and MS Basic as above, including harp and pizzicato. Only rendered music and original score code are packaged. No private effects recordings. D major, 100 BPM, 48 bars. Four local Music voices share [0, 115200) ms in stereo Vorbis quality 6. Normal uses S15-Rivet-Line-Reimagined, Concern uses S16-Structural-Concern, Confirmed uses Confirmed and Critical uses S16-Critical-Danger. Each is a .ogg file. Source and runtime checks cover local Studio only. No published IDs or experience permissions. Earlier S15 and S16 cue rows describe the original checkpoints.

## S17 Settle v1
Original Daylight salvage resolution in Settle.ogg using the same pinned VCSL CC0 harp and piano. Local Studio only, no published ID or experience permission verified. [Source, mix, trigger, fallback and evidence](../../audio/Daylight/S17.md).
