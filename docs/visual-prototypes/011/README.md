# 011 · Road corner

**Passed** · Open [011-road-bend.rbxlx](../../../studio/011-road-bend.rbxlx). The RoadCorner model adds one quarter turn to the [Phase 010 place](../../../studio/010-coastline.rbxlx) at a86e8fc. Both 20-stud approaches end at straight cross sections for later connections.

![The full bend alongside the test lot](011-r1-Bend-after-mobile.png)

The dark road and yellow center dashes follow the street treatment in *From Plot to Sky Tower*. The bend centers on X=32, Z=32. Twelve segments share boundaries across both sidewalks, pale curbs, white edge lines and the 11-stud roadway. Each curb is 0.45 studs wide and rises 0.33 studs above the road. Paint, expansion joints and drain details have no collision or query surfaces.

## Studio review

Studio 0.751.0.7511587, one Play client, automatic quality, 14:00 lighting, 60° vertical FOV, HUD hidden. The stationary avatar faced +Z at X=8, Z=12 after pose alignment. Only RoadCorner visibility changed for each control. The r1 label identifies the reviewed place in this commit.

| Camera and aim in studs | Before | After | Observation |
| --- | --- | --- | --- |
| A (24,5,30) → (38,0,40) | [Lot](011-r1-A-before.png) | [Inner walk](011-r1-A-after.png) | Street view turned toward the new corner. Inner slabs meet the curb and leave the grid clear. |
| Rim (49,4.5,48) → (37,0,40) | [Lot](011-r1-Rim-before.png) | [Outer walk](011-r1-Rim-after.png) | Both raised curb faces continue through the turn. |
| Top (32,42,32.01) → (32,0,32) | [Lot](011-r1-Top-before.png) | [Plan](011-r1-Top-after.png) | White lines stay inside the curbs. Center dashes follow the arc into both straights. |
| Bwide (48,36,64) → (0,2,0) | [Lot](011-r1-Bwide-before.png) | [Grid](011-r1-Bwide-after.png) | The original lot framing crops the outer bend. |
| Bend (63,35,76) → (23,0,26) | [Lot](011-r1-Bend-before.png) | [Full corner](011-r1-Bend-after.png) | The second gameplay pair includes both approaches and the entire turn. |

The [009a export procedure](../009a/README.md) preserves the original 1920 × 1079 JPEGs alongside 1920 × 1080 PNG comparisons. Check landscape framing in Bwide [before](011-r1-Bwide-before-mobile.png) and [after](011-r1-Bwide-after-mobile.png), then Bend [before](011-r1-Bend-before-mobile.png) and [after](011-r1-Bend-after-mobile.png). These are crops, not physical phone tests.

## Geometry checks

Cast down from Y=4 through eight studs with only RoadCorner included. For each sidewalk, curb and roadway, sample the middle and 0.02 studs inside both edges. Follow each straight at 80 quarter-stud midpoints and the bend at 360 angular midpoints, interpolating the polygon edges. All 7,800 rays hit the expected surface group. All 162 decorative parts had collision and queries disabled.

The center ray through the grid still hit Deck. The client retained all 34 grid lines and 308 coastline descendants. The lot and coastline XML match Phase 010. No vehicles, traffic systems or foundation work are included.
