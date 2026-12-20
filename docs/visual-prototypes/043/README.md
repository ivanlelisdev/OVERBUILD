# 043 through S11 · Studio checks

Test each checkpoint in a disposable local session. The cumulative place is [S11-wind](../../../studio/S11-wind.rbxlx). Start solo cases with 022-foundation on Client. Test files are in [tests](../../../tests/). No recordings are bundled. The [asset register](../../pre-production/S02-audio-asset-register.md) identifies the Creator Store versions. Studio returned free ProSoundEffects listings and GetProductInfoAsync confirmed the creator and update timestamps. All recordings loaded in solo Play. [Creator Store guidance](https://en.help.roblox.com/hc/en-us/articles/206580683-The-Creator-Store). Check permissions in the target experience before release.

## 043 · Bounded debris

In disposable Edit only, inject 043-session into ServerScriptService and 043-observer into StarterPlayerScripts. Invoke StudioTestService:ExecuteMultiplayerTestAsync(2,"043") from a plugin. Initially one client missed the burst during startup. Waiting for both clients to signal readiness yielded identical rendered break points (−36, 21.295, −40). Each saw eight seeded, anchored concrete chips and confirmed cleanup after one second. One burst per tower replaces its predecessor. The emitter releases 12 particles once. The burst expires at 0.65 s. Reduced motion skips the burst and slab motion.

Run 042f-build, 042f-neighbor, 042f-cross, 042f-impact, then 042f-cross again in their named contexts. The visible slab reached 15.18 studs inside the adjacent deck. No changes across 4,446 monitored signals on the stationary witness. [Before](before.jpg), [after](after.jpg), [gameplay](gameplay.jpg), [crossing clip](crossing.mp4).

## S09 · Collapse

Run 038a-safe, arm S09-listen, run S09-stage on Server and read S09-listen again. Foreground stereo loopback at 24 kHz after dismissing the migration notice. Camera near the plot entrance, about 20 studs from the tower. Local gain is full through 24 studs and linear to zero at 110. Remote gain is 45% and yields to owner events for two seconds. Collapse routes to Effects. Four one-shot players, one per role, replace the prior sequence. No rumble on a bay or partial stack. Missing clips stay silent. The lost-floor HUD and visible event remain available.

| Scope | Fracture | Contact | Rumble | Settle | PCM peak |
| --- | --- | --- | --- | --- | --- |
| Bay, 40% gain | 68.14 | 68.61 | — | 69.21 | 1179 |
| Tower | 70.79 | 71.24 | 71.31 | 72.31 | 3068 |

Times in seconds since arming. The tower had a pronounced low tail and a final click. Earlier captures had overlapping output or silence. Clean WAV SHA-256 93AEA4E227DEFEFCF716AF5350F44FA35CFDA95C2204173D78ECCF00B383F39E. S08-muted plus 041i-wear retained the warning text with zero warning peak.

## S10 · Island

After 035g-setup run S10-blend twice, allowing 17 seconds between calls. Three continuously running Ambience loops use exponential crossfades. Shore fades toward worksite between 44 and 22 studs along the dominant plot axis. A camera inside a grounded bay selects interior. The source loops stop with the local session. The camera visited shore (−90,6,−36), worksite (−36,14.295,−24), interior (−36,15.295,−40), then shore, 2.5 seconds each. Peaks 0.11647, 0.02165, 0.08939 and 0.07058. Surf, machinery and air hum blended without a hard cut. Exactly three players. Muting Ambience yielded zero and restoring it yielded 0.01824. WAV SHA-256 8890A48FC99C92DDDD2C5C12AA645E0F0BF59FC2B90CA1DFBFECC72B2F111303.

## 044 · Wind

After 038a-safe run 044-gust, 044-brace and 044-gust. RunGust is a server-only BindableFunction. No automatic weather. Cardinal pressure 12.8, seed 4401, fixed 0.2 s curve, one-second forecast, fully exposed single-bay stack. Each cut uses its gravity-only result. Lower peak moment 10 WU-cells fell to 7 with bracing. Upper 2.5 and foundation 20 stayed unchanged. Both signs produced 17 versus 15.5 WU, then 12 at rest. Total remained 48. First-floor preview and 041j shared transfer passed. [Calm](calm.jpg), [forecast](forecast.jpg), [active](gust.jpg).

## S11 · Directional wind

After 038a-safe arm S11-listen on Client and run 044-gust on Server. Read S11-listen again after calm. Camera (−36,18,−8) facing −Z. One Ambience voice 14 studs along the push, full through 18 studs and silent at 30. The forecast stays quiet. The active loop fades to a stop and restores Island gain to 1. The HUD reports direction and intensity with audio unavailable. The first mix was masked. Moving the loop to 18–28 s and raising gain produced 0.130 to 0.990 in both directions. Stereo RMS estimates in half-second windows at 5 and 9 seconds were 109/270 east and 253/88 west. The stronger channel reversed and the worksite returned in calm. WAV SHA-256 95A76986EF274FA5057CB698D83F798E947E1B606CED449565F39C68C548033A.

These are local listening checks. Recheck full simultaneous voice budgets at S19 and S27. Saved Lighting XML remained identical to 042i. Captures reflect Studio's automatic Compatibility-to-Voxel migration.
