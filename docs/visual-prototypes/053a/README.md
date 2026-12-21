# 053a · Starter footprint study

**Recommend 2× for a future integration trial.** It gives four times the gross floor area and two full window groups across the front. The 2.5× variant ends in a half group and leaves little working space behind the foundation.

| Frame | Exterior | Open plan | Rear clearance | Crane pad overlap with frame envelope |
|---|---|---|---|---|
| 17.4 square | ![Current scale](Base.jpg) | ![Current plan](BasePlan.jpg) | 18 | 0 |
| 34.8 square | ![Double](Double.jpg) | ![Double plan](DoublePlan.jpg) | 9.3 | 4.9 |
| 43.5 square | ![Wide](Wide.jpg) | ![Wide plan](WidePlan.jpg) | 4.95 | 9.25 |

All lengths in studs. Run `python tests/053a-scale.py` from the root to regenerate [the standalone place](../../../studio/053a-scale.rbxlx). Expect three models at X −72, 0 and 72. The script checks the 053 deck, header, foundation and pad dimensions. Negative signed overlap means free space. The 64 square plot retains the four-stud offset and 1.3 slab projection. The pad spans X −19.5 to −12.5 relative to center.

## Studio observations

Start with two 10-stud stories, a fixed five-stud mannequin, 4 × 6 bed, desk and short partition. Compare from local (29,7,49) and (0,62,1) toward (0,10,0). Expect a broader silhouette and consistent human scale. All three glazed shells met their deck bands without visible gaps at this distance. The original furniture crowds the center. Double leaves a clear route past the partition. These are simplified open-top models with continuous glass and inset posts. Finish detailing, doors, full apartments and occupancy remain untested.

In solo Play on the center model, expect the player to stay on the upper floor when moving right. The avatar [spawned atop the mannequin](Play.jpg), then [stepped down and moved clear](Walk.jpg) after D for 520 ms. [Gameplay distance](Gameplay.jpg). Use an offset spawn for any future playable trial.

## Integration risks

Both wider slabs need a relocated crane and a fresh boom, trolley and payload clearance check. Rebuild footing and support sockets together. The displayed posts carry no simulated load. Under the Structural Engineering and Destruction Bible, define connected collectors and grounded contacts before recomputing reactions. Recheck eccentric loads, support loss, first break and debris bounds. The existing 16-stud cell and half-stud shift need separate validation. Area ratios imply no automatic change to WU or income. The 053 place stays unchanged.
