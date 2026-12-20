# S02 · Audio asset register

**S08 · Five Creator Store recordings cover seven registered cues in solo Studio.** The other six cues remain blocked. The [S01 palette](S01-sonic-palette.md) supplies creative direction. Its D4 → A4 → B4 phrase has no recording or asset ID.

## Cue inventory

Each row reserves a cue ID. **Blocked** means exclude the clip from the build and use the listed fallback. The visual responses below describe the intended behavior when sound is unavailable. They do not certify runtime implementation.

| Cue ID | Creator | Origin | Permission | Version | Loop points | Fallback |
| --- | --- | --- | --- | --- | --- | --- |
| crane.start-ratchet | ProSoundEffects | [Ratchet Wrench 5](https://create.roblox.com/store/asset/9118046636) | [Cleared in Studio](../visual-prototypes/S04/README.md) | 2024-11-04T23:49:27.423Z | One-shot 40–380 ms | Silent drum start, show hook motion |
| crane.motor | ProSoundEffects | [Electric Whir](https://create.roblox.com/store/asset/9125699809) | [Cleared in Studio](../visual-prototypes/S04/README.md) | 2024-11-05T00:48:06.043Z | 1860–2380 ms | Silent travel, show moving load |
| crane.stop | ProSoundEffects | [Metal Latches 2](https://create.roblox.com/store/asset/9116728376) | [Cleared in Studio](../visual-prototypes/S04/README.md) | 2024-11-04T22:01:40.85Z | One-shot 0–420 ms | Silent stop, show stationary hook |
| slab.steel-impact | ProSoundEffects | [Heavy Clunking Hits 1](https://create.roblox.com/store/asset/9116673678) | [Cleared in Studio](../visual-prototypes/S05/README.md) | 2024-11-04T21:58:05.007Z | One-shot 0–340 ms | Silent contact, show seated slab |
| slab.settle-click | ProSoundEffects | [Metal Click 8](https://create.roblox.com/store/asset/9116544969) | [Cleared in Studio](../visual-prototypes/S05/README.md) | 2024-11-04T21:49:32.287Z | One-shot 0–150 ms | Silent latch, keep placement confirmation |
| music.construction-motif | Unassigned | No recording | Blocked | None | Pending loop | Silence, retain independent effects and warnings |
| structure.strain | Unassigned | No recording | Blocked | None | One-shot | Mark stressed joint and direction, caption severity |
| structure.crack | Unassigned | No recording | Blocked | None | One-shot | Show damage band and affected support |
| structure.first-break | ProSoundEffects | [Heavy Clunking Hits 1](https://create.roblox.com/store/asset/9116673678) | [S05 source](../visual-prototypes/S05/README.md), [S08 local](../visual-prototypes/S08/README.md) | 2024-11-04T21:58:05.007Z | One-shot 0–460 ms at 0.65× | Show failed floor, corner and cause |
| structure.impact | Unassigned | No recording | Blocked | None | One-shot | Show contact at the impact site |
| structure.rumble | Unassigned | No recording | Blocked | None | Pending loop | Show extent of collapse without extra camera shake |
| structure.settling-tail | Unassigned | No recording | Blocked | None | One-shot | Show settled debris and affected area |
| warning.owner-emergency | ProSoundEffects | [Ratchet Wrench 5](https://create.roblox.com/store/asset/9118046636) | [S04 source](../visual-prototypes/S04/README.md), [S08 local](../visual-prototypes/S08/README.md) | 2024-11-04T23:49:27.423Z | One-shot 40–380 ms at 0.45× | Post lost · Inspect |

The preview ghost, recurring rent and replayed receipts stay silent by design. Cancelling a lift ends its motor without a seating cue. An accidental collapse never substitutes the construction motif for a warning.

## Clearing a version

1. Give each distinct recording, material variant or replacement its own row. Keep prior versions for traceability. Record the credited creator and link the origin to the source file or catalog entry. Include the Roblox audio ID when assigned.
2. In **Permission**, link evidence covering use of that version in OVERBUILD, including any underlying samples and required credits. Record the target experience’s access check separately from the creator’s permission. Keep the row blocked while either is missing.
3. Identify the exact export in **Version** with a revision and file hash. For hosted references with no exported file, record the asset ID and the provider’s update timestamp. Recheck changed sources before use. For loops, replace **Pending loop** with start and end in milliseconds, start inclusive and end exclusive. Require 0 ≤ start < end ≤ clip duration. Keep **One-shot** for unlooped clips.
4. Mark **Cleared** only when the row is complete and the evidence matches the export. If permission changes or playback fails, use the fallback. An alternate clip needs its own cleared entry.

Before release, match every shipped audio ID and version to a cleared row. An unknown ID, blocked row or unresolved loop excludes that clip. Preserve the [structural warning and T14 requirements](../references/structural-engineering-and-destruction-bible.md) during silence. The [V2 sound chapter](../references/development-bible-v2.md) schedules published playback checks separately.
