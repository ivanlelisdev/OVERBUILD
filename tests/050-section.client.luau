-- Client after 048-salvage. Complete before next rent tick.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local r=game.ReplicatedStorage.Recovery
local report=p.PlayerGui.ExplorationHUD.Bar.Recovery.Report
assert(report.Text:find(plot:GetAttribute("FirstBrokenPost"),1,true) and report.Text:find("Replace"))
local intact=plot.f2
local cash=p:GetAttribute("Cash")
assert(r:InvokeServer("Quote",2).code=="STALE")
assert(r:InvokeServer("Quote",4).code=="STALE")
local q=r:InvokeServer("Quote",3)
assert(q.code=="QUOTED" and q.price==120,q.code)
assert(r:InvokeServer("Restore",3,q.revision-1).code=="STALE")
local result=r:InvokeServer("Restore",3,q.revision)
assert(result.code=="RESTORED" and result.charged==q.price,result.code)
assert(r:InvokeServer("Restore",3,q.revision).code=="STALE")
task.wait(.25)
assert(p:GetAttribute("Cash")==cash-q.price)
assert(plot.f2==intact and plot:GetAttribute("OperatingFloorCount")==3)
assert(plot:GetAttribute("Occupancy")==4 and plot:GetAttribute("Power")==1)
assert(plot:GetAttribute("LostBayLevel")==4 and plot:GetAttribute("SolverVerified"))
local count=0
for _,model in plot:GetChildren() do if model.Name:match("^f%d+$") then count+=1 end end
assert(count==4 and r:InvokeServer("Claim").code=="EMPTY")
return "paid 120 once, 3 operating, 4 models, f4 remains lost"
