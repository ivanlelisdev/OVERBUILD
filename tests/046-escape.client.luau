-- Client after 022, 038a-safe and 045-build. Start 045-quake on server.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local remote=game.ReplicatedStorage.Evacuate
assert(not remote:InvokeServer("foreign"))
local button=p.PlayerGui.ExplorationHUD.Bar.Evacuate
local deadline=time()+15
repeat task.wait() until button.Text:find("QUAKE") or time()>deadline
assert(plot:GetAttribute("QuakeForecast") and plot.Foundation.SE.Column:GetAttribute("Health")==1)
assert(remote:InvokeServer())
task.wait(.3)
local d=(p.Character.HumanoidRootPart.Position-plot.ScaleSpawn.Position).Magnitude
assert(d<6 and not remote:InvokeServer())
return {landing=d,caption=button.Text}
