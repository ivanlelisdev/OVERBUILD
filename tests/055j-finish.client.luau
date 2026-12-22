local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local m=plot.f1
local post=m.Front.SteelBay.West.Post
local rev=plot:GetAttribute("SupportRevision")
local load=post:GetAttribute("ReactionWU")
local rating=post:GetAttribute("EffectiveCapacityWU")
local peak=plot:GetAttribute("PeakUtilization")
local jacket=assert(post:FindFirstChild("RepairSleeve"))
assert(not post:FindFirstChild("TemporaryShore") and not post:FindFirstChild("FaultBand"))
assert(game.ReplicatedStorage.SetFacade:InvokeServer(plot.Name,1,"industrial")=="UPDATED")
task.wait(.45)
assert(rev==plot:GetAttribute("SupportRevision") and load==post:GetAttribute("ReactionWU"))
assert(rating==post:GetAttribute("EffectiveCapacityWU") and peak==plot:GetAttribute("PeakUtilization"))
assert(jacket.Parent==post and p:GetAttribute("Cash")==90)
return {rev,load,rating,peak,m:GetAttribute("Finish")}
