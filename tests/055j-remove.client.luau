local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local m=plot.f1
local post=m.Front.SteelBay.West.Post
local api=game.ReplicatedStorage.RemovePost
local jacket=assert(post:FindFirstChild("RepairSleeve"))
local q=api:InvokeServer("Preview",plot.Name,"f1/sw")
assert(q.token,q.code)
local result=api:InvokeServer("Confirm",plot.Name,"f1/sw",q.token)
assert(result.code=="COMMITTED",result.code)
task.wait(.3)
assert(not jacket:IsDescendantOf(workspace) and not post:IsDescendantOf(workspace))
return {result.componentId,m:GetAttribute("StabilityClass"),plot:GetAttribute("PeakUtilization")}
