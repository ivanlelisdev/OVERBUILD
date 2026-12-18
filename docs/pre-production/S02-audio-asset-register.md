# S02 · Audio asset register

**No audio is cleared for release.** At the [028 checkpoint](../../studio/028-office-rent.rbxlx), the repository contains no recorded clips or authored playback references. The [S01 palette](S01-sonic-palette.md) supplies creative direction only. Its D4 → A4 → B4 phrase has no recording or asset ID.

## Cue inventory

Each row reserves a cue ID. **Blocked** means exclude the clip from the build and use the listed fallback. The visual responses below describe the intended behavior when sound is unavailable. They do not certify runtime implementation.

| Cue ID | Creator | Origin | Permission | Version | Loop points | Fallback |
| --- | --- | --- | --- | --- | --- | --- |
| crane.start-ratchet | Unassigned | No recording | Blocked | None | One-shot | Silent drum start, show hook motion |
| crane.motor | Unassigned | No recording | Blocked | None | Pending loop | Silent travel, show moving load |
| crane.stop | Unassigned | No recording | Blocked | None | One-shot | Silent stop, show stationary hook |
| slab.steel-impact | Unassigned | No recording | Blocked | None | One-shot | Silent contact, show seated slab |
| slab.settle-click | Unassigned | No recording | Blocked | None | One-shot | Silent latch, keep placement confirmation |
| music.construction-motif | Unassigned | No recording | Blocked | None | Pending loop | Silence, retain independent effects and warnings |
| structure.strain | Unassigned | No recording | Blocked | None | One-shot | Mark stressed joint and direction, caption severity |
| structure.crack | Unassigned | No recording | Blocked | None | One-shot | Show damage band and affected support |
| structure.first-break | Unassigned | No recording | Blocked | None | One-shot | Mark failed joint, caption cause and side |
| structure.impact | Unassigned | No recording | Blocked | None | One-shot | Show contact at the impact site |
| structure.rumble | Unassigned | No recording | Blocked | None | Pending loop | Show extent of collapse without extra camera shake |
| structure.settling-tail | Unassigned | No recording | Blocked | None | One-shot | Show settled debris and affected area |
| warning.owner-emergency | Unassigned | No recording | Blocked | None | One-shot | Keep direction, location, severity and action visible |

The preview ghost, recurring rent and replayed receipts stay silent by design. Cancelling a lift ends its motor without a seating cue. An accidental collapse never substitutes the construction motif for a warning.

## Clearing a version

1. Give each distinct recording, material variant or replacement its own row. Keep prior versions for traceability. Record the credited creator and link the origin to the source file or catalog entry. Include the Roblox audio ID when assigned.
2. In **Permission**, link evidence covering use of that version in OVERBUILD, including any underlying samples and required credits. Record the target experience’s access check separately from the creator’s permission. Keep the row blocked while either is missing.
3. Identify the exact export in **Version** with a revision and file hash. For loops, replace **Pending loop** with start and end in milliseconds measured on that export, start inclusive and end exclusive. Require 0 ≤ start < end ≤ clip duration. Keep **One-shot** for unlooped clips.
4. Mark **Cleared** only when the row is complete and the evidence matches the export. If permission changes or playback fails, use the fallback. An alternate clip needs its own cleared entry.

Before release, match every shipped audio ID and version to a cleared row. An unknown ID, blocked row or unresolved loop excludes that clip. Preserve the [structural warning and T14 requirements](../references/structural-engineering-and-destruction-bible.md) during silence. The [V2 sound chapter](../references/development-bible-v2.md) schedules published playback checks separately.
