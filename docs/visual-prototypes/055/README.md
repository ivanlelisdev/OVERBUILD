# 055 | First-session guidance

[Studio checkpoint](../../../studio/055-guidance.rbxlx) from 054. The initial button and proximity prompt share the same request, price and retry path. The HUD follows the server's first income payment, verified bay readings and successful temporary brace. It leaves purchases optional and returns to ordinary objectives after five seconds. Only the current session is tracked.

## Acceptance still open

Start a new player at spawn without a walkthrough or the screenshots below. Observe silently. Record elapsed time from spawn to first rent, the warning they identify and their independent reinforcement, plus floor count at ten minutes. Ask afterward what the percentage and expiry meant. Capture the player's explanation and what they actually did. A visible panel alone cannot establish understanding. The ten-minute floor target is for tuning. No new-player result is claimed.

## Solo Studio verification

Matched spawn views with the default camera. The foundation prompt was outside the view. The new button shows the price and keeps the movement area clear.

| 054 | 055 |
|---|---|
| ![Before](Before055.jpg) | ![After](After055.jpg) |

Use [the observer](../../../tests/055-guide.client.luau) on Client at spawn, after buying an office, at first rent, with Inspect open and immediately after bracing. In a fresh desktop Play session, click Place foundation, Preview, Buy when seated, Inspect after rent and Brace 20s. Expected one debit per purchase and a real payment before the rent cue. Observed 800 to 720 to 600 to 612 cash. Office weight stayed 10 WU. All observer checks passed. Times from HUD initialization were 17.93 s for rent, 24.91 s for risk display and 26.76 s for the accepted brace. Utilization fell from 7.8% to 6.0%. The normal floor objective resumed.

![First rent](Rent055.jpg)
![Temporary brace](Brace055.jpg)

## Adjacent risk regression

In iPhone 17 Pro landscape simulation run 022, 038a-safe, 038a-risk.server and 038a-risk.client. Unquoted and stale commitments were rejected. The approved retry charged once, leaving 360 cash and 18 WU east reaction. In an initial delayed run the bay failed and recovery took priority. In fresh Play the warning appeared at 4.60 s, Inspect at 7.63 s and the simulated brace tap succeeded at 8.78 s. The HUD kept the risk message ahead of rent guidance. Observed 122.3% to 94.1% and back to 122.3% after expiry. Device simulation was restored to default. Physical devices and multiplayer remain untested.

| Spawn | Warning |
|---|---|
| ![Phone](Phone055.jpg) | ![Overload](Warning055.jpg) |
| ![Brace](Reinforce055.jpg) | ![Expiry](Expiry055.jpg) |
