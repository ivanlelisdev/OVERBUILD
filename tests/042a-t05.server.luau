-- Solo Server after 022, standard office then residence. Disposable physical severance.
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local base = plot.Foundation
local other = workspace.Plots[plot.Name=="plot-1" and "plot-2" or "plot-1"]
local count,revision = #other:GetDescendants(),other:GetAttribute("SupportRevision")
assert(plot:GetAttribute("Occupancy")==4 and base:GetAttribute("TransferredWU")==22)
local changes = 0
local watcher = plot:GetAttributeChangedSignal("Occupancy"):Connect(function() changes+=1 end)
for _,corner in {"NW","SW","NE"} do base[corner].Column:Destroy() end
task.wait(.3)
assert(plot.f1:GetAttribute("HasGroundPath") and plot:GetAttribute("Occupancy")==4)
local last = base.SE.Column
last.Parent = nil
task.wait(.4)
assert(plot:GetAttribute("SolverVerified") and base:GetAttribute("TransferredWU")==0,"last path still loaded")
assert(plot:GetAttribute("Occupancy")==0 and not plot.f2:GetAttribute("Open"))
local cash = player:GetAttribute("Cash")
plot.f1.Front.SteelBay.East.Post:SetAttribute("Health",.99)
task.wait(10.6)
watcher:Disconnect()
assert(changes==1 and player:GetAttribute("Cash")==cash)
assert(#other:GetDescendants()==count and other:GetAttribute("SupportRevision")==revision)
last:Destroy()
return {cash=cash,changes=changes,neighbor=other.Name}
