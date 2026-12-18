# 005 · Street-level tower reference

Use **Roblox skyscraper buckles — brace or evacuate** as the ground-level reference for the first playable tower. The street view shows how the white frame separates blue floors, how yellow machinery stands out against glass and how exposed supports carry the silhouette when the façade breaks.

![Street view of a blue glazed tower with white floor bands, a yellow climbing lift and buckling supports above a barricade](005-street-reference.png)

## Proportions and materials

Open the [original PNG](005-street-reference.png) at 100%. Coordinates start at the upper left of the 1672 × 941 image. Each sample is a lit pixel in the artwork. Use the ratios locally because the camera looks up and the tower is leaning.

| Feature | Pixel (x, y) | Sample | What to carry into the model |
| --- | --- | --- | --- |
| Floor band | (900, 190) | `#D5D3E8` | At x=900 the band starts near y=183 and ends near 200. The next starts near 268. Give matte white concrete about one fifth of this 85 px floor repeat. Keep the underside in shadow. |
| Glazed opening | (900, 240) | `#006BF7` | The remaining four fifths read as recessed blue glass. Use broad reflection patches and keep thin, dark mullions visibly narrower than the concrete. |
| Corner pier | (748, 302) | `#F2E5EA` | Across y=302 the pale corner spans roughly x=735–758. Its visible width is about 1.4 times the nearby band thickness. Join the concrete faces cleanly at each slab. |
| Exterior lift | (615, 405) | `#FDC91B` | At y=405 the yellow body spans roughly x=573–663. Its projected width is close to its visible height from roof to sill. Use painted yellow steel around blue windows and leave open gaps in the lattice behind it. |
| Failing support | (748, 602) | `#FEB6B9` | Follow the exposed diagonal down from the fractured slab. Keep a substantial load-bearing section visible through the dust. The pink cast comes from emergency lighting. Keep the intact finish neutral. |

## Limits and later review

Use the intact upper bays for normal construction. Reserve the tilt, gaps, dust and red light for failure. The yellow assembly shows an exterior lift. It does not establish crane boom dimensions. Foreground workers are closer to the camera than the building, so measure avatar clearance in Studio. The pictured HUD is outside this reference decision.

When the test lot exists, use the [capture checklist](002-capture-checklist.md). In view A compare slab depth, glass setback and corner joins against an avatar. In view B check that the white floor rhythm, yellow lift and vulnerable support remain distinct. Record matched before/after views for model changes. **Awaiting Studio** for runtime comparison.
