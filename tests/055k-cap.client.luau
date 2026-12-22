local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local bar=p.PlayerGui.ExplorationHUD.Bar
local r=game.ReplicatedStorage
assert(plot:GetAttribute("OperatingFloorCount")==25 and p:GetAttribute("TowerTitle")=="Landmark")
assert(p:GetAttribute("TitleCount")==6 and bar.ObjectiveTitle.Text=="LANDMARK COMPLETE")
local result=r.CommitFloor:InvokeServer("pastCap",id,26,120,nil,"office")
assert(result.code~="COMMITTED" and not plot:FindFirstChild("f26"))
assert(p:GetAttribute("TitleCount")==6)
return {result.code,p:GetAttribute("BestOperating"),bar.Objective.Text}
