-- Fresh solo client after 022. All five preview quotes must be safe.
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local r=game.ReplicatedStorage
for i=1,5 do
    local q=r.PreviewFloor:InvokeServer(id,i,"generator")
    assert(q.code=="QUOTED" and not q.risky,tostring(i).." "..tostring(q.after))
    local receipt=r.CommitFloor:InvokeServer("diag"..i,id,i,120,nil,"generator",q.token)
    assert(receipt.code=="COMMITTED",receipt.code)
    task.wait(.3)
end
local post=plot.f1.Front.SteelBay.West.Post
local socket=plot.Foundation.SW
return {p:GetAttribute("Cash"),post:GetAttribute("ReactionWU"),post:GetAttribute("EffectiveCapacityWU"),socket:GetAttribute("DemandWU"),socket:GetAttribute("EffectiveCapacityWU"),plot:GetAttribute("PeakUtilization"),post.Parent.Shoe:GetAttribute("ReworkCost")}
