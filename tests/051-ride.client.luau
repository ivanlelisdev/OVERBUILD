-- Client after 022, 038a-safe and positioning at Construction.Call0.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local root=p.Character.HumanoidRootPart
local function ride(a,b)
    return game.ReplicatedStorage.RideLift:InvokeServer(plot.Name,"Construction",a,b)
end
assert(ride(0,26)=="INVALID" and ride(2,0)=="DENIED")
assert(ride(0,2)=="BOARDING")
task.wait(.6)
assert(root.Anchored and root.Position.Y>4)
task.wait(2.2)
assert(not root.Anchored and (root.Position-plot.f2.Deck.Deck.Position).Magnitude<5)
assert(ride(2,0)=="BOARDING")
task.wait(.6)
assert(game.ReplicatedStorage.Evacuate:InvokeServer())
task.wait(.6)
assert(not root.Anchored and (root.Position-plot.ScaleSpawn.Position).Magnitude<5)
return "F2 released, evacuation released"
