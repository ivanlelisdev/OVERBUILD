# 031a · Structural input v1

One installed socket resolves to one component. Several sockets can reference the same component. Count capacity, health, damage and failure once per component ID. A second connection to the same post contributes no extra capacity.

## Snapshot boundary

The server projects the paid construction in the [003 tower record](003-tower-record.md) into an immutable snapshot. Preserve the source tower, owner, plot, floor keys, grid, use, support, finish, damage and blueprint. Leave the saved design independent. Only built bays enter the projection. A closed residence or disabled generator still stands.

Keep the server's tower revision alongside the snapshot. Increment it for accepted edits. Quote and confirm against the same revision and revalidate through the [build transaction](004-build-transaction.md). Revision, owner, plot, finish, receipts, cash, occupancy and power are outside the structural digest. A cosmetic edit may change revision without changing the digest.

| Snapshot field | Contract |
| --- | --- |
| `version` | Integer 1. Reject unsupported versions. |
| `towerId` | Original tower identity. Component IDs are local to this tower. |
| `bays[floorKey]` | Original integer grid and floor use, plus a sparse `sockets` map from installed corner to component ID. A key identifies one bay even when other bays share its level. |
| `components[id]` | One record with material, originalQuality, health, damage and sorted connectionIds. Each connection resolves back to exactly one bay socket. |

## Identity and connections

Use plot-local grid units, with +X east and +Z south toward the road, consistent with the [capture axes](002-capture-checklist.md). The cell index names its northwest vertex. For a column at level L, add the corner offset to the cell coordinates. Encode the resulting integers as `post/L/X/Z` in decimal without padding. Signed coordinates are valid. Validate plot bounds separately. Levels run from 1 through 25.

| Corner | ΔX | ΔZ | 003 f1 at (2, 3), level 1 |
| --- | ---: | ---: | --- |
| nw | 0 | 0 | `post/1/2/3` |
| ne | 1 | 0 | `post/1/3/3` |
| sw | 0 | 1 | `post/1/2/4` |
| se | 1 | 1 | `post/1/3/4` |

An installed socket contributes the connection ID `floorKey/corner`, split at the last slash. Coincident installed corners on one level share a single physical post. Distinct levels and towers never share a record. Removing one connection preserves the post and its condition while any other connection remains. Removing the last retires the record. A later rebuild at that address uses fresh state and a new tower revision. Do not transfer old damage by address alone.

An absent socket contributes no connection even if another bay has a post at that vertex. A failed post retains its ID and connections for inspection but supplies zero capacity. Reject duplicate cells, dangling connections, unsupported kinds, damage on empty sockets and inconsistent descriptions of the same post. Never resolve conflicts by traversal order.

## Legacy conversion

For the 003 example, a plain column maps to concrete with originalQuality 1. Use intact and health 1 when no damage entry exists, failed and 0 for failure, and damaged and **0.70** for a legacy damaged flag. The last value is a provisional migration choice because the flag contains no measured health. Preserve explicit component health in [0, 1] on subsequent reads. Never infer quality from cosmetics or a cash bonus. The component record owns condition after conversion. Any legacy damage views must agree across all its sockets.

## Acceptance example

Append the [east bay](031a-adjacent-bays.json) to the unchanged 003 example's builtFloors. The two rows below show the same connection from opposite sides.

| Socket | Vertex | Component |
| --- | --- | --- |
| f1/se | (3, 4) | `post/1/3/4` |
| east/sw | (3, 4) | `post/1/3/4` |

Seven installed sockets yield six components. The east bay deliberately lacks nw, so f1/ne stays connected only to f1. Installing east/nw adds a second shared connection pair and leaves the component count at six.

Run `python tests/031a-structural-input.py -v` from the repository root. The [offline check](../../tests/031a-structural-input.py) reads the original JSON directly, compares the full projection with the fixture and checks cosmetic invariance using SHA-256 over compact UTF-8 JSON with sorted keys and sorted connection IDs. This check covers the contract only. No runtime migration, save writes or load simulation are included.
