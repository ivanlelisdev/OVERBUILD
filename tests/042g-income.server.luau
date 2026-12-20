-- Server immediately after 042g-build. Wait for one complete payment cycle.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local deadline=time()+12
repeat task.wait(.1) until p:GetAttribute("Cash")>=48 or time()>deadline
assert(p:GetAttribute("Cash")==48 and plot:GetAttribute("Occupancy")==12)
local changes=0
local listener=plot:GetAttributeChangedSignal("Occupancy"):Connect(function() changes+=1 end)
for _,post in plot.f4:GetDescendants() do
    if post.Name=="Post" then post:SetAttribute("Health",0) end
end
task.wait(.4)
listener:Disconnect()
assert(changes==1,"intermediate occupancy totals: "..changes)
assert(p:GetAttribute("Cash")==48 and plot:GetAttribute("Occupancy")==4)
assert(plot.f2:GetAttribute("Open") and not plot.f4:GetAttribute("Open") and not plot.f5:GetAttribute("Open"))
plot.f1.Front.SteelBay.West.Post:SetAttribute("Health",.99)
task.wait(10.4)
assert(p:GetAttribute("Cash")==68,"expected 48 retained + 12 rent + 8 retail")
return "PASS cash 48 to 68, residents 12 to 4 once"
