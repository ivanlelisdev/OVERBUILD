-- Solo Server after 022 and two standard offices. Sever all four upper supports together.
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local upper = plot.f2
assert(upper:GetAttribute("GroundedPostCount")==4)
local posts = {}
for _,part in upper:GetDescendants() do
    if part.Name=="Post" then table.insert(posts,part) end
end
assert(#posts==4)
for _,post in posts do post:SetAttribute("Health",0) end
task.wait(.5)
assert(plot:GetAttribute("SolverVerified") and not upper:GetAttribute("HasGroundPath"))
assert(plot.f1:GetAttribute("HasGroundPath") and plot.Foundation:GetAttribute("TransferredWU")==10)
for _,part in upper:GetDescendants() do
    if part:IsA("BasePart") then
        assert(part.Transparency==1 and not part.CanCollide and not part.CanQuery and not part.CanTouch, part:GetFullName())
    end
end
return "PASS upper gone, 10 WU remains"
