-- Fresh solo Play after 022-foundation and 038a-safe. Run the client listener first.
local late = false
local p = game.Players:GetPlayers()[1]
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local bay = plot.f1
local sw = bay.Front.SteelBay.West.Post
local se = bay.Front.SteelBay.East.Post
sw:SetAttribute("Health", late and .27 or .52)
se:SetAttribute("Health", .001)
se.Parent.Shoe:SetAttribute("OriginalQuality", .75)
local deadline = time()+4
repeat task.wait() until bay:GetAttribute("BraceStartedAt") or time()>deadline
assert(bay:GetAttribute("BraceStartedAt") and not se.Parent)
local health = sw:GetAttribute("Health")
assert(health < (late and .27 or .52) and health > 0)
assert(sw:GetAttribute("ReactionWU") == 24)
local ratio = 24/(32*(.4+.6*health)*1.3)
assert(math.abs(sw:GetAttribute("Utilization")-ratio)<.0001)
assert((ratio>1)==late and not plot.f2:GetAttribute("BraceStartedAt"))
if late then
    repeat task.wait() until not sw.Parent or not bay:GetAttribute("BraceStartedAt") or time()>deadline+17
    assert(not sw.Parent and bay:GetAttribute("BraceStartedAt") and plot:GetAttribute("FirstBrokenPost")=="post/1/1/0")
else
    task.wait(2)
    assert(sw:GetAttribute("Health")==health and bay:GetAttribute("GroundedPostCount")==3)
    assert(plot.Foundation:GetAttribute("TransferredWU")==48)
end
return {health=health, ratio=ratio, broken=not sw.Parent}
