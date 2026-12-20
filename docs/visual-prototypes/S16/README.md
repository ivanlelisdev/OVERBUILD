# S14–S16 · Studio listening log

Solo runs based on 052 at 5c355c0. The [register](../../pre-production/S02-audio-asset-register.md) lists Creator Store sources. GetProductInfoAsync confirmed the ProSoundEffects creator and update timestamp for each ID. Studio playback verified access in these local files. Release permissions and target experience playback remain open. No raw samples or system recordings are redistributed in Git.

## S14 · Lift travel

[Place](../../../studio/S14-lift.rbxlx) · [Client fixture](../../../tests/S14-listen.client.luau). Start fresh solo Play. Run 022-foundation and 038a-safe on Client. Stand beside Construction.Call0 as in 051. Run the fixture, start capture within seven seconds, and run it again after 13 seconds to read the log.

The server sends riders a numbered event for each leg including empty-car recall. The local motor follows the derivative of the car's smoothstep curve. Playback speed ranges from 0.68 to 1.48. A verified stop ends the motor and triggers the latch followed 180 ms later by a two-tone bell. A cancellation only stops the motor. One voice per cue through Machinery → Effects → Master, with no distance attenuation. A motor timeout covers lost end signals. The existing car motion, passenger status and release onto the landing remain available if audio is unavailable. Door audio represents the docking latch. The enclosed bay still has no animated doors.

The 052 baseline lacked LiftSound. With the camera near (−34.43, 6.74, −50.30), the first ascent produced a rising and falling motor at 0.89, 1.23 and 0.83 speed. Door at 1.983 s and bell at 2.183 s each started once. Descent at 3.517 s was interrupted by evacuation without another arrival. A separate passenger ride reached F2 with one motor, one latch and one bell. In the final S16 mix the corresponding starts were 0.033, 1.967, 2.171 and 3.538 s. The latch and two-tone chime remained distinct over the theme. No two-client audio or empty-car recall listening test ran.

## S15 · Rivet Line

[Place](../../../studio/S15-theme.rbxlx) · [Client fixture](../../../tests/S15-loop.client.luau). Run in solo Play and read again after 40 seconds. This original D major phrase uses the [S01](../../pre-production/S01-sonic-palette.md) D4, A4, B4 opening on beats one, one-and and two at 100 BPM. The individual metallic note measured approximately 828 Hz in loopback. The score transposes this single strike into a plucked lead and low accompaniment. Pipe hits and small clicks alternate beneath them. The melody, accents, timing and envelopes are sequenced in ConstructionScore. No recorded tune or external song is used.

Four bars of 4/4 span [0, 9600) ms. Each eighth note derives from elapsed client time. Gains decay to zero before retriggering, with no rewind of an audio file at the bar boundary. One local voice each for Pluck, Footing, Tap and Mallet. All feed Music → Master without distance attenuation. Unavailable voices skip their notes. Muting preserves the clock and all gameplay prompts. No independent positional listener is required. In the final isolated capture the camera was near (−28.49, 5.43, −31.17).

Three loops sounded continuous, with no audible click, pause or doubled beat at the joins. Observed 45 lead attacks in 28.800 s, longest eighth-note interval 0.304 s. The Music analyzer peaked at 0.03352 and then zero with Music muted. The final S16 repeat measured 45 attacks in 28.800 s and a maximum interval of 0.317 s. The four-voice S03 probe is provisional. Retest combined production budgets at S19 and S27.

## S16 · Emergency layer

[Place](../../../studio/S16-emergency.rbxlx) · [Client fixture](../../../tests/S16-brace.client.luau). In fresh solo Play run 022-foundation and 038a-safe, then 038a-risk.server on Server, then the fixture on Client. Start capture within seven seconds. Read the fixture again after 18 seconds. The first test incorrectly expected COMMITTED from BraceBay. The corrected fixture expects BRACED and retries only stale revisions during wear.

The same 100 BPM clock and 9600 ms cycle drive a low D3 pulse with E-flat tension every fourth strike. A verified owner damage prediction raises the tension stem over 0.45 s. The lead and clicks recede, the low accompaniment softens and the mallet adds a second attack. Release below the 97% threshold with no damage prediction takes 1.2 s. Existing structural warnings remain independent. One extra Music voice uses the same pitched source and local routing. Silence leaves the existing stability and inspection readouts intact.

| Time | Tick | Peak utilization | Observation |
| --- | --- | --- | --- |
| 1.53 s | 46 | 81.5% | Risky preview, silent tension stem |
| 5.18 s | 58 | 122.3% | Confirmed generator load, lead peak 0 and tension peak 0.0541 |
| 6.65 s | 63 | 94.1% | F1 brace released danger |
| 9.65 s | 73 | 94.1% | Lead peak 0.0644, tension 0, cash 360 |

The low pulse replaced the bright melody during overload. The phrase returned in progress after reinforcement without a restart. No emergency cue was delayed to a bar line.

## Local evidence

24 kHz stereo system recordings kept outside Git. SHA-256 identifies the reviewed takes.

| Take | Duration | SHA-256 |
| --- | --- | --- |
| S14-lift, final mix | 10.799 s | CF423FEFDA94D4DAF57EDCC4D94ED8CFAD6CF6B942FAA22D0BCEBC63A82913A9 |
| S15-Rivet-Line, final mix with Ambience muted | 31.389 s | 4E19C481B8C3C736FA4C3491CC3733B174C6BC3AD804B1D1ED1B4380F2B01A12 |
| S16-release | 15.789 s | 067FB3D826E559776A413C5675777C352AAB9A01B32939583C9FF18D8DC4D9DB |
