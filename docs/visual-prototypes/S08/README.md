# S08 · First-break priority

[Studio place](../../../studio/S08-priority.rbxlx) · [Asset register](../../pre-production/S02-audio-asset-register.md)

## Playback check

Fresh solo Play in Studio 0.751.0.7511598. Run 022-foundation and 035g-setup on Client. Run [priority](../../../tests/S08-priority.client.luau), start stereo loopback during the eight-second lead-in and read QuickBuild attributes S08Log and S08Result after playback. Baseline 041i lacked the alarm. Updated result was PASS.

The fixture runs the actual PlotCrane.CraneAudio.Motor loop at gain 0.42 without moving the crane. It confirms removal of f1/se through the server. The listener was at (−28, 5.43, −31.18) facing mostly +Z. FirstBreakAnchor stayed at the former post position (−28, 15.29, −32). Expected one clearly audible failure over continuous machinery, no alarm restarts, followed by normal gain and crack playback.

| Time relative to motor | Observed |
| --- | --- |
| 0.000 s | Motor started. Effects peak before break 0.02185. |
| 0.800 s | Sent confirmed southeast removal. |
| 0.867 s | One joint impact and one owner alarm. Warnings peak 0.15970, Effects peak 0.01894 including onset, Master peak 0.16092. |
| Next ten attempts | Alternating steel and concrete requests all returned false. Motor stayed active. Alarm source position advanced without rewinding to 0.242 s. |
| Confirmation replay | Existing receipt returned. No additional impact or alarm. |
| After protection | Machinery multiplier restored to 1. Effects peak returned to 0.02185. A concrete pop played without starting the alarm. |

The 6.609 s, 24 kHz stereo system recording contained a steady whir, then a distinct heavy strike with a short metallic warning. The loudest 100 ms break window measured about −25 dBFS RMS versus −42 dBFS for the running motor immediately beforehand. The capture ends during attenuation. Studio meters verified recovery. Local WAV SHA-256 E248E6CFBB45C92CD927072680B5F38AAB9ECF016154472988E8CC96C7137507. No audio is redistributed.

## Routing and sources

GetProductInfoAsync confirmed ProSoundEffects and both register timestamps. [S05 impact](../S05/README.md) and [S04 ratchet](../S04/README.md) are existing free Creator Store sources. Both loaded locally. Published experience access remains unverified.

The first server FirstBrokenPost transition for this owner stops lower-priority strain or material playback. BreakImpact uses Heavy Clunking Hits 1 at gain 0.115, distance gain 1 through 16 studs, 0.15 at 64 and zero at 100. BreakAlarm uses Ratchet Wrench 5 at gain 0.46 directly on Warnings regardless of listener distance. Both end at their region limits. One voice each, no loops. The machinery fader ahead of Effects drops to 20% for one second. Master, Warnings and Effects user levels are preserved. Unavailable recordings stay silent. The five-second HUD notice identifies the floor, corner, cause and inspection action independently.

## Regressions

In a fresh fixture run [muted](../../../tests/S08-muted.client.luau) on Client followed by [041i wear](../../../tests/041i-wear.server.luau) on Server. S08Muted reported zero warning peak, minimum machinery gain 1 and both labels fitting. T04 retained 12 + 12 WU. [Before](before.jpg), [after](after.jpg) and [gameplay](gameplay.jpg) show the muted warning. Matched camera (−24,15.3,−24) toward (−28,15.3,−32), 60° FOV, 749 × 388 viewport. Saved lighting matched 041i. Current rendering only after the reported Compatibility-to-Voxel migration.

S03 measured silence on each muted bus and through scene replacement with Master muted. Confirmed removal and replacement tests passed. The local S07 sequence played steel, concrete, reinforced concrete and steel after release. No multiplayer or independent listener study.
