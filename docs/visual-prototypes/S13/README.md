# S13 · Recovery audio

Solo Studio Play in [S13](../../../studio/S13-recovery.rbxlx). Run 022-foundation and 038a-safe on Client. On Server set Health to 0 on every Post in floor 2 and let the drop finish. Expect 480 cash and 30 salvage due. Run [S13-listen](../../../tests/S13-listen.client.luau) on Client, start loopback capture within eight seconds and run the fixture again after playback to read the log.

## Playback

Both clips were ready. GetProductInfoAsync matched the [registered versions](../../pre-production/S02-audio-asset-register.md). Creator Store access was verified only in Studio. Confirm permission and target experience access before release. Camera near (−27.77, 5.50, −31.17). Both nonspatial voices route to the owner's Effects bus at default Master and Effects levels of 1. No distance attenuation. One voice per cue, two total. Each ends at its region boundary or restarts on a newer success of that kind. Unavailable audio stays silent. Cash, salvage due and the next floor quote remain visible.

| Seconds from claim | Result |
| --- | --- |
| 0.033 | One bright Metal Click 8 at speed 1.24 and gain 0.36 for +30 |
| 0.883 | EMPTY retry, silent |
| 1.833 | Confirm floor 2 for 120 |
| 1.904 | One lower heavy impact at speed 0.72 and gain 0.16 |
| 2.867 | STALE retry, silent |
| 3.583 | Both stopped, 390 cash, two power |

The 10.999 s 24 kHz stereo loopback clearly separated the brief click from the longer impact over ambient sound. Local WAV outside Git, SHA-256 73E8F6C1B84F5BC2FDDE44DC8C755BB191B7ADCB65C6776AEAB437E6FE919A04.

In a separate run, firing RecoveryCue again from Server with sequence 1 Salvage and 2 Rebuild after both successes left the playback log unchanged. Fresh 022, 042d-build and 047a-design with Effects set to zero before 048-salvage and 050-section showed Salvage +60 then Quote floor 4. One credit and one 120 debit left three operating floors and four models. No reload tested.
