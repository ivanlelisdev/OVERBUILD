# 008 · Device budgets

**18 December 2026 · Desktop baseline recorded.** The empty Studio session had slow frames before any tower existed. Repeat the control before attributing a slowdown to construction. These provisional limits are project decisions for the [25-floor slice](000-vertical-slice-scope.md).

## Test devices

- **D1 · Measured.** HP Victus 15-fa1xxx, Core i5-12450H, 15.65 GiB usable RAM, Intel UHD and RTX 4050 Laptop GPU, Windows 11 build 26200. Studio 0.751.0.7511587. Client viewport approximately 1094 × 550. Active adapter, graphics level and power mode were unrecorded.
- **M1 · Planned.** Physical Android phone with 4 GB RAM, landscape, manual graphics level 3. Record the actual model, OS, viewport and Player version when available. No handset was tested. A desktop crop cannot qualify this tier.

## D1 control run

Studio CLI opened the default baseplate with one local server and one stationary client on the same laptop. After 10 seconds of warm-up, the client captured 840 RenderStepped intervals over 30.633 seconds and polled memory and traffic 30 times about one second apart. [Captured summary](008-studio-baseline.json) arrays contain median, p95 and maximum in that order. Sort ascending and take rank ceil(percentile × sample count), counting from one.

| Client metric | Median | p95 | Maximum |
| --- | ---: | ---: | ---: |
| Frame interval (ms) | 17.50 | 67.94 | 341.39 |
| Total memory (MB) | 1704.86 | 1767.87 | 1769.05 |
| Receive (KB/s) | 0.368 | 0.458 | 0.474 |
| Send (KB/s) | 0.448 | 0.520 | 0.539 |

Memory uses GetTotalMemoryUsageMb. Receive and send use DataReceiveKbps and DataSendKbps respectively. Local traffic excludes real network conditions. Studio memory includes tooling overhead. Keep Studio and standalone Player results separate.

## Proposed acceptance limits per client

| Metric | Desktop Player | Mobile Player |
| --- | ---: | ---: |
| Median frame interval | ≤ 18 ms | ≤ 34 ms |
| p95 frame interval | ≤ 33.4 ms | ≤ 50 ms |
| Maximum single frame | ≤ 100 ms | ≤ 150 ms |
| Peak memory above matched empty control peak | ≤ 350 MB | ≤ 180 MB |
| p95 receive | ≤ 50 KB/s | ≤ 50 KB/s |
| p95 send | ≤ 15 KB/s | ≤ 15 KB/s |

The D1 Studio control exceeds the desktop p95 and maximum targets. Its median alone would hide the stalls. This is a diagnostic warning. Player acceptance remains untested.

## Repeat and decide

1. Record device, active GPU, power mode, resolution, graphics level, client version, server region, player count and revision. Use identical settings within each pair. Recheck the blank scene first. If it exceeds frame limits, profile the host and repeat before judging the build.
2. Repeat the control timing above. For later gameplay checks, pair empty and loaded runs in the same runtime. Use one player, then four with separate 25-floor towers. Match camera framing using [view B](002-capture-checklist.md). Capture steady construction and a separate collapse window with the first break five seconds into sampling.
3. Save three paired runs per scenario with raw samples. Compare each client separately. Subtract only the matching control peak for memory. Use absolute frame and traffic values. Require every run within all limits and no crash or disconnect. Missing evidence leaves that device pending. Investigate a miss before expanding height.
