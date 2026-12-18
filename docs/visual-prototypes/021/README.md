# 021 · Assign plots

**Passed** · [021-plots.rbxlx](../../../studio/021-plots.rbxlx) starts playable construction on four empty lots. The [five-floor prototype](../../../studio/019-test-tower.rbxlx) at 8d4245a remains available separately. Its tower, crane, lift and foundation were display fixtures. The new place keeps daylight, expands the coast horizontally by 2.2× and moves the road corner beside plot-4.

![Four separate grids on the construction island](021-r1-Overview-after.png)

## Ownership contract

ServerScriptService.AssignPlots reserves the first free plot before waiting for character parts. It sets Player.PlotId and the corresponding Workspace.Plots model's OwnerUserId as attributes. Player.RespawnLocation points to that model's ScaleSpawn. CharacterAdded positions the character on the existing claim. PlayerRemoving releases the claim and offers it to an unassigned player. Claims last one session. Server code should verify both attributes against the calling player before allowing construction.

The Deck center defines local X and Z, with ground at Y=0. Each 64 × 64 grid has 16 four-stud cells per side and a spawn offset of (+8,+12). The centers leave eight studs between grid boundaries.

| Studio player | Plot on both spawns | Center X, Z |
| --- | --- | --- |
| Player1 | plot-1 | −36, −36 |
| Player2 | plot-2 | 36, −36 |
| Player3 | plot-3 | −36, 36 |
| Player4 | plot-4 | 36, 36 |

## Reproduce the check

1. Open the place in Studio. In Edit, temporarily insert [the test](../../../tests/021-plots.server.luau) as a Script named PlotCheck in ServerScriptService. Keep it out of the saved place.
2. From a Studio plugin call `game:GetService("StudioTestService"):ExecuteMultiplayerTestAsync(4, "PlotCheck")` and inspect the returned string. The script checks four simultaneous clients, reloads each character and checks the same plot IDs, distinct characters, ownership, spawn references and positions inside the original grids. Join order may differ.
3. Expect four unique stable claims. The original prototype failed with `missing Plots`. The new place returned `PASS Player1=plot-1, Player2=plot-2, Player3=plot-3, Player4=plot-4 | 4 stable claims, 8 characters`. Removed the temporary test after the run.

In solo Play the player appeared on plot-1. Locally changing PlotId to plot-2 and setting its OwnerUserId did not change server state. The server still reported plot-1 owned and plot-2 free. XML checks confirmed nonoverlapping lots, 34 grid lines each and unchanged lighting.

## Visual regression

Studio 0.751.0.7511587, 14:00 daylight, 60° vertical FOV, zero roll and hidden HUD. Matched world cameras with the frozen avatar facing +Z at the same local spawn offset, moving from (8,12) to (−28,−24) in world X/Z. Studio reported automatic quality before and Level17 after. Compare layout only. Original 1919 × 1080 JPEGs accompany 1920 × 1080 PNGs.

| Position → target | Prototype | Playable |
| --- | --- | --- |
| Overview (86,172,145) → (0,0,0) | [Before](021-r1-Overview-before.png) | [After](021-r1-Overview-after.png) |
| Gameplay (48,36,64) → (0,16,0) | [Before](021-r1-B-before.png) | [After](021-r1-B-after.png) |
| Plot-1 (−36,6,−4) → (−36,6,−36) | [Before](021-r1-Spawn-before.png) | [After](021-r1-Spawn-after.png) |
| Center crop at 800 × 450 | [Before](021-r1-B-before-mobile.png) | [After](021-r1-B-after-mobile.png) |

The perimeter strips remain separate and the spawn has clear footing. Leave and refill behavior, more than four connections and physical mobile performance were not tested. No foundation placement is included.
