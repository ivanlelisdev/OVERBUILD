-- Solo server after the real column purchase. Use 1 to restore.
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
plot.f1.Front.SteelBay.East.Shoe:SetAttribute("Health", 0)
