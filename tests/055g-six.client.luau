-- Fresh solo after 055g setup. No seeded damage, quality or cash.
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local r=game.ReplicatedStorage
local q=r.PreviewFloor:InvokeServer(id,6,"generator")
assert(q.code=="QUOTED" and q.risky and q.after==1.125)
local start=time()
local result=r.CommitFloor:InvokeServer("last",id,6,120,nil,"generator",q.token)
assert(result.code=="COMMITTED" and result.balance==0)
local peak=plot:GetAttribute("PeakUtilization")
local foot=plot.Foundation.SW
local post=plot.f1.Front.SteelBay.West.Post
local before={post:GetAttribute("ReactionWU"),post:GetAttribute("EffectiveCapacityWU"),
    foot:GetAttribute("DemandWU"),foot:GetAttribute("EffectiveCapacityWU")}
local insufficient=r.UpgradeFooting:InvokeServer("base",id,80)
local braced=r.BraceBay:InvokeServer(id,1,plot:GetAttribute("SupportRevision"))
task.wait(.4)
assert(insufficient.code=="INSUFFICIENT_FUNDS" and braced=="BRACED")
return {elapsed=time()-start,quote=q.after,quotedLevel=q.level,peak=peak,before=before,
    post=post:GetAttribute("EffectiveCapacityWU"),foot=foot:GetAttribute("EffectiveCapacityWU"),
    after=plot:GetAttribute("PeakUtilization"),cash=p:GetAttribute("Cash"),
    rent=plot:GetAttribute("RecurringRent"),wear=plot:GetAttribute("PredictsDamage")}
