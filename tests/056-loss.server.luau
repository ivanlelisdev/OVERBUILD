local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
for _,part in plot.f2:GetDescendants() do
    if part.Name=="Post" then part:SetAttribute("Health",0) end
end
task.wait(1)
assert(plot:GetAttribute("SalvageDue")==30 and p:GetAttribute("Cash")==480)
return "PASS loss"
