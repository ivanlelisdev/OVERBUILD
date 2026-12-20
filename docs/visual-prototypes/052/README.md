# 051 and 052 · Studio travel checks

Start from [S13](../../../studio/S13-recovery.rbxlx) after 050a. Work solo. The new TowerLift server script installs the exterior cars when the plot has operating floors. LiftControls handles proximity input. The server checks the landing, root distance and height, operating path, destination and trip occupancy. Plot visitors can ride without obtaining construction permissions. The passenger checkpoint also releases an anchored rider immediately when AssignPlots handles evacuation.

## 051 · Construction

In [051](../../../studio/051-lift.rbxlx) run 022-foundation and 038a-safe on Client. The baseline had no RideLift. With two generators built, stand at the rear yellow lift call post or run the first four executable lines of [051-cut](../../../tests/051-cut.server.luau) on Server. Run [051-ride](../../../tests/051-ride.client.luau). Expect floor 26 and remote boarding to be rejected. The ascent must carry the avatar, release it inside F2, then allow evacuation on descent. All passed. The floor 2 deck center was (−36, 21.295, −40) and the released root settled at (−36, 23.592, −40). Evacuation ended at (−28, 2.002, −24), unanchored.

Run 051-cut on Server and immediately invoke the following on Client.

```luau
local p = game.Players.LocalPlayer
assert(game.ReplicatedStorage.RideLift:InvokeServer(p:GetAttribute("PlotId"),"Construction",0,2)=="BOARDING")
task.wait(3)
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local root = p.Character.HumanoidRootPart
assert(plot:GetAttribute("OperatingFloorCount")==1 and not root.Anchored)
assert((root.Position-plot.ScaleSpawn.Position).Magnitude<5)
```

Zeroing the destination posts during ascent also returned the rider to the same spawn, free to move. The two-generator 022 and 038a-safe checks and 051 arrival and evacuation passed again with the passenger car installed.

## 052 · Passenger

In disposable Edit on [052](../../../studio/052-passenger.rbxlx), inject [the pair server fixture](../../../tests/052-pair.server.luau) into ServerScriptService and [the client fixture](../../../tests/052-pair.client.luau) into StarterPlayerScripts. From a Studio plugin run `game:GetService("StudioTestService"):ExecuteMultiplayerTestAsync(2,"052")`. Remove both fixtures after testing.

Both runs passed. The owner built three offices. Two players requested F2 from ground via the same RemoteFunction. The server checked both roots moving together, spaced 3.5 studs apart. The final run released the riders at (−34.25, 23.592, −40) and (−37.75, 23.592, −40). All three floors remained operating. Reversing the order of the two riders between runs did not change the result.

The construction and passenger prompts initially competed for the same key. The passenger call now uses F or gamepad Y. In solo Play the prompt opened the selector. Studio device simulation offset the first automated taps by 46 pixels. Correcting the simulated input location selected F2 and activated Ride. After the four-second boarding window the solo rider arrived unanchored and the panel closed. A remote return outside the call radius was denied. Moving near the upper call station allowed descent to (−33.25, 2.002, −61).

## Visual checks and limits

[Baseline](before51.jpg) · [Construction](after51.jpg) · [Moving](mid51.jpg) · [Both cars](after52.jpg) use the same view relative to the F2 deck, looking at offset (0, −7, −11) from a further (−28, 9, −51). [Avatar at the landing](lobby52.jpg) · [Floor selector](selector52.jpg).

The yellow 7-stud-wide cage has blue glazing, a steel guide and open diagonal bracing per reference 005. The passenger car has a white frame and cyan trim. At two floors the rear cars cleared each other and the crane. The standard avatar fit under the canopy. These are nonstructural exterior rigs. The server holds roots during travel and transfers them into the enclosed bay at a stop. There is no walk-through opening or door animation. Other avatar scales, 25-floor travel, physical touch devices and network impairment were not tested. The saved lighting matches S13.
