-- Server during the missing-support preview.
local p = game.Players:GetPlayers()[1]
local plot = workspace.Plots[p:GetAttribute("PlotId")]
assert(p:GetAttribute("Cash") == 600 and plot:GetAttribute("SupportRevision") == 1)
assert(plot.f1:GetAttribute("PostCapacityWU") == 128)
assert(plot.f1.Front.SteelBay.East.Shoe:GetAttribute("ComponentId") == "post/1/1/0")
assert(plot.Foundation.Base.Footing:GetAttribute("FootingCapacityWU") == 128)
return "PASS server still has original support, rating, cash and revision"
