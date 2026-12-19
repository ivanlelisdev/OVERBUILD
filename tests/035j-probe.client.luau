-- Solo client. An edge edit triggers connection validation.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local rating = plot.f1.Front.SteelBay.East.Shoe:GetAttribute("Health")
local target = rating == 0 and 3 or 0
local r = game.ReplicatedStorage.ExtendEdge:InvokeServer(id, 2, target, plot:GetAttribute("SupportRevision"))
assert(r.code == "COMMITTED", r.code)
task.wait(.4)
for _, bay in {plot.f1, plot.f2} do assert(bay:GetAttribute("HasGroundPath") == (rating > 0)) end
return {rating, plot.f1:GetAttribute("GroundedPostCount"), plot.f2:GetAttribute("GroundedPostCount")}
