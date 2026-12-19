-- Solo Server after 038a-safe. East posts retain 14.72 WU each.
local p = game.Players:GetPlayers()[1]
local f = workspace.Plots[p:GetAttribute("PlotId")].f1
for _, shoe in {f.Front.SteelBay.East.Shoe, f.Rear.SteelBay.West.Shoe} do
    shoe:SetAttribute("Health",.1)
end
task.wait(.3)
return "Ready for 038a-risk client"
