-- Solo Studio server only. Restore the original pose after the client boundary check.
assert(game:GetService("RunService"):IsStudio())
local p = game.Players:GetPlayers()[1]
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local bay = plot.f2
assert(not bay:FindFirstChild("EastExtension"))
bay:PivotTo(bay:GetPivot() + Vector3.new(21, 0, 0))
local band = bay.East.Band
local outside = plot.Deck.CFrame:PointToObjectSpace(band.Position).X + band.Size.X / 2
assert(outside < 32 and outside + 3 > 32)
return {outside, outside + 3}
