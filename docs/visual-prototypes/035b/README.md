# 035b · Precision effects

**Keep quality at 1 and retain the six-cash bonus.** The proposed precise placement would make timing decisive at 130 WU. The existing cash reward already helps when rent is low. Keep misses free to retry. No off-center placement was accepted or penalized.

## Matched Studio trials

Start [035a](../../../studio/035a-quality.rbxlx) in fresh solo Play for each input. Run [022](../../../tests/022-foundation.client.luau), then the [trial](../../../tests/035b-precision.client.luau) with touch false on desktop or true on the simulated iPhone 7 in landscape. Both runs used the same entrance camera, a scripted alignment prompt and virtual button presses for Preview and Drop. Triggering the prompt immediately after seating proved unreliable. The test waits 0.6 seconds before triggering it.

| Input | Drop height | Deliberate miss | Center retry | Final quality |
| --- | ---: | --- | --- | ---: |
| [Mouse](PrecisionGameplay.jpg) | 44 px | 720 cash, no floor | 606 cash, one office | 1 |
| [Simulated touch](PrecisionPhone.jpg) | 44 px | 720 cash, no floor | 606 cash, one office | 1 |

The [before](PrecisionBefore.jpg) and [after](PrecisionAfter.jpg) views show the 120 purchase and six-cash reward. The [035a regression](../../../tests/035a-quality.client.luau) also passed after touch. One matched scripted sequence per input verifies identical outcomes under controlled timing. Human hit rates and physical handset latency remain unknown.

## Sensitivity checks

Run `python tests/035b-balance.py` from the repository root. The [007 ledger](../../pre-production/007-first-ten-minutes.md) finishes 11 floors with 320 cash without bonuses and 350 with five perfect manual placements at unchanged cycle times. At 80% rent, those five rewards delay the first shortfall from 07:20 to 08:00. This is a pacing fixture, not a live earnings forecast.

For one intact, unreinforced group of four 32 WU posts under centered loading, the [structural contract](../../references/structural-engineering-and-destruction-bible.md) gives these isolated capacities.

| Hypothetical quality | Capacity | 125 WU | 130 WU |
| --- | ---: | --- | --- |
| 0.95 accepted off-center | 121.60 WU | Overload | Overload |
| 1.00 standard | 128.00 WU | Within capacity | Overload |
| 1.03 precise | 131.84 WU | Within capacity | Within capacity |

The precise group carries thirteen whole 10 WU office loads instead of twelve. Other supports and footing limits still apply. These calculations do not certify a tower or establish that precision dominates every build.
