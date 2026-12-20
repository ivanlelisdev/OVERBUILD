# S12 · Earthquake audio

Start solo Play in [S12-quake](../../../studio/S12-quake.rbxlx). On Client run 022-foundation, 038a-safe, 045-build and [S12-listen](../../../tests/S12-listen.client.luau). Start playback capture, invoke 045-quake on Server and read S12-listen on Client again. Use the default mix. All three sounds go directly to the owner’s local output without distance attenuation. No positional listener is required.

The [register](../../pre-production/S02-audio-asset-register.md) lists the three ProSoundEffects versions checked with GetProductInfoAsync. All loaded in Studio. Target experience rights and playback remain open. One player per cue, two concurrent quake voices maximum. Check aggregate budgets at S19 and S27.

- The Warnings bus plays two bright latch taps during the forecast. Active acceleration cancels pending taps and triggers one ratchet to inspect the affected support.
- The Effects bus loops the rumble with absolute acceleration. Its maximum gain drops from 0.14 to 0.035 under the action or first-break alarm. The alarm interrupts both quake cues on Warnings. Reversals keep the loop running. Calm or plot loss stops playback.
- Unavailable clips stay silent. With the in-game master muted, the forecast and Overload · Inspect remained visible. [Before](before.jpg) · [Forecast](forecast.jpg) · [Active](peak.jpg) · [Gameplay](gameplay.jpg). Saved lighting matches 045 despite Studio viewport migration.

## Solo event log

The original 045 failed the missing-warning assertion. Seed 4501 on four generators in S12 reached 34.8 WU and SE health 0.992908. From first tap, the second played at 0.446 s, action and rumble at 1.000 s, gain released at 1.450 s and cleanup was confirmed at 2.900 s. Temporary per-player AudioAnalyzers measured peak 0.12473 warning, 0.17396 action versus 0.00716 rumble during overlap and 0.02523 rumble alone.

On two generators 044-gust matched 17 WU east and west. S11-listen timed out on back-to-back gusts. Allowing one second between server trials exposed the calm interval to the client. Both directions passed with gain 0.130 to 0.991 and ambient restoration. No wind code changed.

## Listening follow-up · Passed

Solo Play at 494da18, default mix, camera near (−28, 5.43, −31.18). Recorded 10.499 s of 24 kHz stereo system output during the four-generator trial. Two distinct metallic taps preceded the low rumble. The ratchet remained clear over it. From first tap the second sounded at 0.433 s, action and rumble started at 1.000 s, rumble gain was 0.018 at onset and released at 1.467 s. Cleanup passed at 2.900 s. The 045 regression reproduced 34.8 WU and SE health 0.992908. WAV kept outside the repository. SHA-256 1813576FB9B9E9DC0B20E63478AA809C0252D01A3FEC8EED64A5D8F2F269EBD3.
