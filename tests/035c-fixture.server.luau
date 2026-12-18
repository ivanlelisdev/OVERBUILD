-- Solo Studio Server after one floor. No live placement penalty.
local p = game.Players:GetPlayers()[1]
local floor = workspace.Plots[p:GetAttribute("PlotId")].f1
local shoe = floor.Front.SteelBay.East.Shoe
assert(shoe:GetAttribute("SocketId") == "f1/se")
shoe:SetAttribute("OriginalQuality", .95)
return shoe:GetFullName()
