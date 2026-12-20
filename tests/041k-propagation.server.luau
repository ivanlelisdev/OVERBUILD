-- Fresh solo Play for each case. Run 022-foundation and 038a-safe on Client first.
local cascade = true
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local lower, upper = plot.f1, plot.f2
local se, sw = lower.Front.SteelBay.East.Post, lower.Front.SteelBay.West.Post
local ne, nw = lower.Rear.SteelBay.West.Post, lower.Rear.SteelBay.East.Post
local function expectCount(count)
    local deadline = time() + 4
    repeat task.wait()
        assert(lower:GetAttribute("GroundedPostCount") ~= 2, "split simultaneous failures")
    until lower:GetAttribute("GroundedPostCount") == count or time() > deadline
    assert(lower:GetAttribute("GroundedPostCount") == count, "expected "..count.." grounded posts")
    assert(plot:GetAttribute("SolverVerified"))
    assert(plot:GetAttribute("FirstBrokenPost") == "post/1/1/0")
end

local health = cascade and .1 or 1
sw:SetAttribute("Health", health)
ne:SetAttribute("Health", health)
task.wait(.45)
assert(sw:GetAttribute("Health") == health and ne:GetAttribute("Health") == health)
assert(se:GetAttribute("ReactionWU") == 12 and plot:GetAttribute("Power") == 2)
se:SetAttribute("Health", .001)
se.Parent.Shoe:SetAttribute("OriginalQuality", .75)
expectCount(3)
assert(not se.Parent and sw:GetAttribute("ReactionWU") == 24 and ne:GetAttribute("ReactionWU") == 24)
assert(sw:GetAttribute("Health") == health and ne:GetAttribute("Health") == health)
local revision = plot:GetAttribute("SupportRevision")
if cascade then
    task.wait(.25)
    assert(sw:GetAttribute("Health") < health and sw:GetAttribute("Health") == ne:GetAttribute("Health"))
    assert(nw:GetAttribute("Health") == 1)
    expectCount(1)
    assert(not sw.Parent and not ne.Parent)
    assert(nw:GetAttribute("ReactionWU") == 48)
    expectCount(0)
    assert(not nw.Parent and not upper:GetAttribute("HasGroundPath"))
    assert(plot:GetAttribute("Power") == 0, "detached generators still supply power")
    assert(not lower:GetAttribute("Enabled") and not upper:GetAttribute("Enabled"))
    revision = plot:GetAttribute("SupportRevision")
end
task.wait(3)
expectCount(cascade and 0 or 3)
assert(plot:GetAttribute("SupportRevision") == revision)
if not cascade then
    assert(plot.Foundation:GetAttribute("TransferredWU") == 48 and plot:GetAttribute("Power") == 2)
    assert(sw:GetAttribute("Health") == 1 and ne:GetAttribute("Health") == 1)
end
return cascade and "PASS cascade 4-3-1-0" or "PASS local 4-3"
