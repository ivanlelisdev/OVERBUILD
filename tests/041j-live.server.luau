-- Solo Server after 022 and 038a-safe. Fail one lower support beneath two generators.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local lower,upper=plot.f1,plot.f2
local post=lower.Front.SteelBay.East.Post
local function check()
    assert(plot:GetAttribute("SolverVerified"))
    assert(plot.Foundation:GetAttribute("MassSampleCount")==4)
    assert(plot.Foundation:GetAttribute("TransferredWU")==48)
    assert(lower:GetAttribute("GroundedPostCount")==3 and upper:GetAttribute("GroundedPostCount")==4)
    assert(lower:GetAttribute("ReactionWU_se")==nil)
    assert(lower:GetAttribute("ReactionWU_sw")==24 and lower:GetAttribute("ReactionWU_ne")==24)
    assert(lower:GetAttribute("ReactionWU_nw")==0)
    for _,key in {"sw","se","nw","ne"} do assert(upper:GetAttribute("ReactionWU_"..key)==6) end
end
assert(post:GetAttribute("ReactionWU")==12)
post:SetAttribute("Health",.001)
post.Parent.Shoe:SetAttribute("OriginalQuality",.75)
local deadline=time()+3
repeat task.wait() until not post.Parent or time()>deadline
assert(not post.Parent and plot:GetAttribute("FirstBreakCause")=="Overload")
check()
local revision=plot:GetAttribute("SupportRevision")
task.wait(.6)
check()
assert(plot:GetAttribute("SupportRevision")==revision,"unexpected repeated failure")
return "PASS next solve and three step intervals later: 48 WU, four samples, SW/NE 24 each, NW zero, SE absent"
