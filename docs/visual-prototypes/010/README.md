# 010 · Coastline

**Passed** · Open [010-coastline.rbxlx](../../../studio/010-coastline.rbxlx) in Studio. This place preserves the [scale lot](../009-test-lot.md) from d24c361 and adds one Coastline model. Remove that model to return to the bare fixture.

![Stepped grass and rock above a narrow sand shelf and shallow water](010-r1-Rim-after.png)

The ground-level panel of *From Plot to Sky Tower* informed the stepped grass caps, exposed rock and blue water. The two headlands frame an open view from the lot. Grass sits 0.21 studs below the deck. A lower rock shelf meets the sand, and overlapping water layers continue underneath. Water is a static, noncolliding visual surface. This phase adds no swimming, road or building systems.

## Studio review

One local Play client in Studio 0.751.0.7511587, automatic quality, unchanged lighting at 14:00, vertical FOV 60°, HUD hidden. The same stationary avatar faced +Z at X=8, Z=12. For each control image only the Coastline model was hidden locally. The revision label r1 identifies this place in the same commit.

| View | Control | Coastline | Finding |
| --- | --- | --- | --- |
| A | [Before](010-r1-A-before.png) | [After](010-r1-A-after.png) | The grid remains readable. Grass meets the lot without a sky gap. |
| B | [Before](010-r1-B-before.png) | [After](010-r1-B-after.png) | Headlands stay clear of the grid. The near corner falls outside this crop. |
| Bwide | [Before](010-r1-Bwide-before.png) | [After](010-r1-Bwide-after.png) | All four corners meet the ground. |
| Top | [Before](010-r1-Top-before.png) | [After](010-r1-Top-after.png) | Continuous perimeter around the island and through the inlet. |
| Rim | [Before](010-r1-Rim-before.png) | [After](010-r1-Rim-after.png) | Rock, sand and water meet without visible holes. |

Use [009a framing](../009a/README.md) for A, B and Bwide. Top looks from (0, 155, 0.1) to the origin. Rim looks from (69, 8, 74) to (38, −4, 48). The viewport was 1920 × 1080. Retained MCP JPEGs are 1920 × 1079 and the comparison PNGs use the same one-row normalization as 009a.

Landscape checks at 800 × 450 cover [B before](010-r1-B-before-mobile.png), [B after](010-r1-B-after-mobile.png), [Bwide before](010-r1-Bwide-before-mobile.png) and [Bwide after](010-r1-Bwide-after-mobile.png). These check framing only.

## Reproduction and regression

- Filter downward rays to Coastline, starting at Y=25 and traveling 45 studs. At every integer X and Z from −34 through 34, expect land at Y ≥ −0.22. All 4,761 points passed, including the strip beyond the perimeter.
- For each of 17 Sod pieces, sample 21 evenly spaced X positions including endpoints, 0.1 studs beyond each Z edge. All 714 rays reached land at Y ≥ −7.41. The overhead and rim images cover the remaining joins visually.
- The client loaded 305 anchored coast parts across Sea, Shore and Headlands. All 34 grid lines remained present. The center ray hit Deck and the avatar spawned within 0.01 studs of the reference X and Z before pose alignment.
