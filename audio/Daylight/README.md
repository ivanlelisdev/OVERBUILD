# Daylight v2 · S15 and S16

For the current Studio baseline see [S17 Settle](S17.md).

[Open the S16 checkpoint](../../studio/S16-Daylight.rbxlx). On Windows, leave Studio open in Edit and run this from the repository root in PowerShell.

```powershell
./audio/Daylight/Install-Studio.ps1
```

The script verifies the five [checksums](SHA256SUMS) and copies missing Ogg files under the active Studio version’s content/sounds/OVERBUILD-Daylight directory. It refuses to overwrite a different mix. Repeat after Studio updates. Alternatively copy [the whole folder](OVERBUILD-Daylight) to content/sounds. Start a fresh Play session. No Python or instrument banks are required for playback.

ConstructionScore runs only in Studio. All four stereo voices loop together on the local Music bus without spatial attenuation. Missing files leave music silent. Structural warnings, effects and the inspection readout are separate. Published playback still requires authorized assets, experience permissions and a runtime integration.

## Verified in solo Studio

The place has 35 scripts. Only ConstructionScore differs from S16-emergency when comparing trimmed source. The 48-bar D major arrangement runs at 100 BPM in 4/4. Thirteen stems feed four mixes, each 5,080,320 stereo frames at 44.1 kHz, looping over [0, 115.2) seconds. Gains move over 0.45 seconds toward danger and 1.2 seconds toward relief.

1. Run [the loop probe](../../tests/S16-Daylight-loop.client.luau) on Client, then read it again after 116 seconds. Music analyzer peaks before, during and after mute were 0.1102, 0 and 0.2114. All four voices played through a natural wrap from 115.179 to 0.085 seconds. Maximum measured separation was 22 ms.
2. From fresh Play run 022-foundation and 038a-safe on Client, 038a-risk.server on Server and [the brace test](../../tests/S16-Daylight.client.luau) on Client. Preview stayed Normal at 81.5%, purchase selected Confirmed at 122.3%, and the brace restored Normal at 94.1%. Normal and Confirmed times matched at 51.840, 53.163 and 55.125 seconds. The Music peaks were 0.0772, 0.1096 and 0.1397. After brace expiry the tower disconnected at F1 and selected Critical.
3. In a fresh two-generator setup, buy a third generator at 120 using PreviewFloor and CommitFloor, then repeat 038a-risk.server with shoe health 0.3 instead of 0.1. At 96.98% utilization the structural Critical label selected Concern at 0.36 gain. Both setups passed foundation retry and the 6 and 12 WU safe quotes.

## Rebuilding the score

The Ogg files are the approved renders. [sources.json](sources.json) pins the render environment and bank hashes. The production workstation used music-production 0.17.0 with Python, NumPy, FluidSynth, FFmpeg and local banks. The renderer reads ~/.music-skill/banks.json for fluidsynth.path, ffmpeg.path and soundfont.path. Place the pinned VSCO and VCSL SF2 files in ~/.music-skill/runtime/build with one version of each. Use a clean scratch directory to avoid overwriting previous renders.

```powershell
$source = Resolve-Path ./audio/Daylight
$work = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ([guid]::NewGuid().ToString()))
Copy-Item "$source/*.py" $work
Push-Location $work
try {
    & "$HOME/.music-skill/env/Scripts/python.exe" score.py
    if ($LASTEXITCODE) { throw 'Base rendering failed' }
    & "$HOME/.music-skill/env/Scripts/python.exe" danger.py
    if ($LASTEXITCODE) { throw 'Adaptive rendering failed' }
} finally { Pop-Location }
$work.FullName
```

A clean render matched each committed track using FFmpeg decoded PCM hashes (`ffmpeg -v error -i FILE -f hash -hash sha256 -`). Container serial numbers may differ. The score and render scripts omit the private gameplay demonstration. No captured effects, sample banks, executables or host-specific configuration are included. See the [audio register](../../docs/pre-production/S02-audio-asset-register.md) for provenance.
