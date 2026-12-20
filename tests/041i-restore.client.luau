-- After 041i-removal or touch-confirmed SE removal. A replacement invalidates an open review.
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local rev=plot:GetAttribute("SupportRevision")
local r=game.ReplicatedStorage
local q=r.RemovePost:InvokeServer("Preview",id,"f1/nw")
assert(q.code=="QUOTED" and q.remaining==2)
local cash=p:GetAttribute("Cash")
local result=r.AddColumn:InvokeServer("restore041i",id,"f1/se",30,rev)
assert(result.code=="COMMITTED",result.code)
assert(r.RemovePost:InvokeServer("Confirm",id,"f1/nw",q.token).code=="STALE")
task.wait(.4)
assert(plot.f1:GetAttribute("GroundedPostCount")==4 and plot.f1:GetAttribute("PostCapacityWU")==128)
assert(plot:GetAttribute("SupportRevision")==rev+1 and p:GetAttribute("Cash")==cash-30)
assert(plot:GetAttribute("FirstBrokenPost")=="post/1/1/0")
assert(r.PreviewFloor:InvokeServer(id,2,"generator").code=="QUOTED")
return "PASS stale confirmation rejected, four supports restored, first ID retained, next quote available"
