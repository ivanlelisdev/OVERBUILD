-- Client after 042d-cut. Exercise both directions on the surviving generator.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local switch = game.ReplicatedStorage.SetGeneratorEnabled
for _,enabled in {false,true} do
    assert(switch:InvokeServer(id,1,enabled)=="UPDATED")
    task.wait(.4)
    assert(plot:GetAttribute("Power")== (enabled and 1 or 0))
end
local objective = p.PlayerGui.ExplorationHUD.Bar.Objective
assert(objective.Text=="Floors 1-2 usable" and objective.TextFits,objective.Text)
return "PASS surviving generator toggled, "..objective.Text
