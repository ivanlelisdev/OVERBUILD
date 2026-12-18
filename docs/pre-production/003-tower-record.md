# 003 · Tower record

The server owns the tower. A blueprint describes what the player designed. Built floors describe what the player paid to construct and what still stands. Damage describes the current condition of those built components. Loading a blueprint alone grants no construction, rent or repairs.

## Example · One occupied grid cell on floor 1

The player saved a glass office design. The built office now has an industrial finish and a damaged southwest column.

```json
{
  "towerId": "tower-1",
  "ownerUserId": 12345,
  "plotId": "plot-1",
  "blueprint": {
    "floors": {
      "f1": {
        "grid": { "level": 1, "x": 2, "z": 3 },
        "use": "office",
        "support": { "sw": "column", "se": "column", "nw": "column", "ne": "column" },
        "finish": "glass"
      }
    }
  },
  "builtFloors": {
    "f1": {
      "grid": { "level": 1, "x": 2, "z": 3 },
      "use": "office",
      "support": { "sw": "column", "se": "column", "nw": "column", "ne": "column" },
      "finish": "industrial",
      "damage": { "sw": "damaged" }
    }
  }
}
```

## Reading a floor

Each floor key is stable within its tower. Use it to match a built floor with its saved design even when their fields differ. Store independent copies. A planned floor can exist only in the blueprint.

| Field | Meaning | Independent edit to the sample |
| --- | --- | --- |
| grid | Integer level (1–25) and plot-local cell coordinates x and z. Check bounds and occupancy separately. | Change x from 2 to 3. |
| use | Function of the floor. Choose office, residential, retail, generator or structural. | Change office to retail. |
| support | Map from local corner identifiers to installed structural components. Corners move with the cell. | Replace the northeast column with a reinforced column. |
| finish | Cosmetic theme. Choose glass, industrial or eco-modern. It contributes no weight, strength or income. | Change industrial to eco-modern. |
| damage | Built floor only. Map affected support identifiers to damaged or failed. An installed support without an entry is intact. | Mark the southwest column failed while retaining its installed type. |

The corner names and condition labels are example data conventions. A damage key must identify an installed support on the same floor. Independent storage does not imply permission to perform an edit in play.

## Verification procedure

Start each row above from a fresh copy of the JSON. Edit only the named field on built floor f1. Compare all five fields with the original. Exactly one should differ and the entire blueprint should remain identical.

Then remove f1 from builtFloors to represent complete loss. Its damage leaves with it. The saved glass office must remain available for a paid rebuild. Derive [structural assessments](001-gameplay-glossary.md) from current construction and conditions. Never count the saved office as a second source of load or rent.
