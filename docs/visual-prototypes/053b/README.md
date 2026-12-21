# 053b · Wide starter building

Open [053b-wide](../../../studio/053b-wide.rbxlx) for the playable checkpoint. Start solo Play on plot 1. Each test sequence below begins in a fresh session with [022](../../../tests/022-foundation.client.luau) on Client unless specified. The baseline is [053b.1](../053b1/README.md). One worker ran both children in order under the authorized exception.

## 053b.2 · Passed in solo Studio

| Previous two offices | Wide two offices |
|---|---|
| ![Previous](Base2.jpg) | ![Wide](WideFinal.jpg) |
| Glass | Industrial |
| ![Glass](GlassFinal.jpg) | ![Industrial](Industrial.jpg) |

Camera at (−7,12,10) toward (−36,15,−40), iPhone 14 landscape simulation. [Actual spawn camera](Spawn.jpg). During integration, the old spawn fell within the wider footprint. The new spawn sits nine studs farther toward the road and faces the entrance. The upstairs lift control retains its original reach from the arrival point.

The frame doubles from 17.4 to 34.8 square. The inner deck is 29.2 square. Support centers move from ±8 to ±16 relative to the tower center. The four existing post paths remain intact. Extra mullions divide the six window groups on each face. Diagonals follow the wider joints. Story pitch stays ten studs. The 37.4 slab retains the entrance step and clears the crane pad by 0.8. The wider panel area does not change income or game weight.

1. Run [crane clearance](../../../tests/053b1-crane.client.luau) then [delivery](../../../tests/053b2-delivery.client.luau). Expected one 80-cash foundation, six attached stays and an aligned payload within the plot. Observed 720 cash after retries, six anchors and 210 samples with the pulley over the payload. The seated slab matched the header within 0.001 studs.
2. Tap Buy. Run [053](../../../tests/053-facade.client.luau) and read again after three payments. Expected stable geometry, weight, reactions and rent. Observed glass, industrial and glass with 600 → 612 → 624 → 636 cash. All part and floor assertions passed. An earlier run was interrupted by buying floor two before the final read. The isolated rerun completed first.
3. Buy another office. [Wide geometry](../../../tests/053b2-wide.client.luau) verified both levels, four aligned shoes each and 24 additional mullions per level. The tower remains readable at [gameplay distance](Distance.jpg). Intermediate views before the spawn and lift-control refinements show the [delivery](WideDelivery.jpg), [industrial corner](Finish.jpg), [side](Side.jpg) and [rear](Rear.jpg).
4. Position the avatar beside Construction.Landings.Call0. [051](../../../tests/051-ride.client.luau) confirmed floor-two release and evacuation during descent. In fresh Play beside MaterialHoist.Controls, [027](../../../tests/027-hoist.client.luau) with RunHoist invoked in place of H confirmed one ten-stud delivery, one release and an empty return over 358 samples with unchanged cash.

## 053b.3 · Passed in solo Studio

The 32-stud contact spacing is the solver cell. The collector graph retains four corner identities. A half-stud shift now represents 1/64 cell. Use the new contact and balance fixtures for this checkpoint. Historical 035h and 037c expectations use the old spacing.

| Start after 022 | Action and expectation | Observed |
|---|---|---|
| [038a-safe](../../../tests/038a-safe.client.luau) | [Extend and retract](../../../tests/053b3-balance.client.luau) with moment 6 × 1.5 / 32 | Quotes matched 6 and 12 WU. Reactions and margins followed the moment at constant 48 WU. |
| Fresh 038a-safe | [Shift and reset](../../../tests/053b3-contacts.client.luau) | Four upper contacts moved 0.5 studs. Lower transforms stayed fixed. Stale and foreign calls failed. Reset restored all positions. |
| Office then residence | [042a server](../../../tests/042a-t05.server.luau) removes three foundation columns then the last | Last path loss reduced 22 WU to zero. Occupancy changed once. Cash remained 480 and plot 2 stayed unchanged. |
| [042d-build](../../../tests/042d-build.client.luau) | [047a server](../../../tests/047a-design.server.luau) cuts floor three. [048](../../../tests/048-salvage.client.luau) claims once. [050](../../../tests/050-section.client.luau) restores floor three only. | Two survivors carried 34 WU. Paid 60 once and charged 120 once. Four residents returned. Floor four remained lost. |
| [Six offices](../../../tests/042f-build.client.luau) | Run 042f-neighbor on Server, 042f-cross on Client, 042f-impact on Server and read 042f-cross again. Expect cosmetic crossing only. | Six slabs fell east. Visible crossing reached 19.40 studs. Zero neighboring changes across 4,830 watchers. Debris cleared. |

| Before support loss | After partial recovery |
|---|---|
| ![Loaded](Loaded.jpg) | ![Recovered](Rebuilt.jpg) |

Solo evidence only. The neighboring plot used a disposable witness. Live multiplayer, passenger pairs, physical devices, long-session performance and persistence remain unverified. No Roblox publishing step was performed.
