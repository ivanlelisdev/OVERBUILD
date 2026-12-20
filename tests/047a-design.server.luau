-- Server after 022 and 042d-build. Record the independent design before the cut.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local function read()
    return game.HttpService:JSONDecode(game.ServerStorage.ReadBlueprint:Invoke(p))
end
local before=read()
assert(before.f3.grid.level==3 and before.f3.support.ne=="column" and before.f4.use=="generator")
assert(not before.f3.damage and not before.f3.open and plot:GetAttribute("Occupancy")==4)
for _,post in plot.f3:GetDescendants() do
    if post.Name=="Post" then post:SetAttribute("Health",0) end
end
task.wait(.8)
local after=read()
assert(after.f3.support.ne=="column" and after.f3.use=="residential" and after.f4.grid.level==4)
assert(plot:GetAttribute("Occupancy")==0 and plot:GetAttribute("Power")==1)
assert(plot.Foundation:GetAttribute("TransferredWU")==34 and plot:GetAttribute("OperatingFloorCount")==2)
return "design existed before loss, 2 survivors, 34 WU, no residents"
