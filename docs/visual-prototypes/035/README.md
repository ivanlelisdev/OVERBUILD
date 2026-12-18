# 035 · Basic auto-crane

After placing a foundation, choose a floor type and press **Auto x3** to repeat that type up to three times within the tower limit. The price applies to each floor. **Stop** cancels unsubmitted work. After a funds pause, **Resume** continues the remaining batch. Leaving the session ends the job.

## Studio checks

The [baseline](AutoBefore.jpg) failed the missing Auto control check. The [updated dock](AutoAfter.jpg) keeps manual Preview beside Auto. The [gameplay view](AutoGameplay.jpg) shows the remaining count and Stop during delivery.

In fresh solo Play run [022](../../../tests/022-foundation.client.luau), then the [035 client test](../../../tests/035-auto-crane.client.luau) on the simulated iPhone 7. Five structural floors leave 120 cash. The test taps Auto once and expects exactly one office followed by a pause.

- Desktop reached [six floors and zero cash](AutoPause.jpg). Simulated touch held at six through the seven-second observation, with 12 cash after rent. No seventh preview appeared.
- On desktop a test-only server refill to 300 left Resume visible with two floors outstanding. Clicking Resume completed floors seven and eight and restored the manual dock for nine.
- Simulated Stop during initial delivery left zero floors and 720 cash. Stopping the paused job restored [034](../../../tests/034-quick-build.client.luau) manual Preview and Cancel. Six floors remained while rent rose from 12 to 24.

The client sequences the existing crane and server purchases. No offline building or structural safety rating is provided.
