-- Fresh solo Server after 022 and 035g-setup. One near-failed corner.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local f=plot.f1
local column=f.Front.SteelBay.East
local cash=p:GetAttribute("Cash")
local id=column.Shoe:GetAttribute("ComponentId")
column.Post:SetAttribute("Health",.001)
column.Shoe:SetAttribute("OriginalQuality",.3)
task.wait(.75)
assert(not column.Parent and plot:GetAttribute("FirstBrokenPost")==id)
assert(plot:GetAttribute("FirstBreakCause")=="Overload")
assert(f:GetAttribute("GroundedPostCount")==3 and f:GetAttribute("HasGroundPath"))
assert(f:GetAttribute("ReactionWU_sw")==12 and f:GetAttribute("ReactionWU_ne")==12)
assert(plot.Foundation:GetAttribute("TransferredWU")==24 and plot:GetAttribute("SolverVerified"))
assert(p:GetAttribute("Cash")==cash and plot:GetAttribute("FloorCount")==1)
return "PASS timed first break, T04 12+12 WU, one standing paid floor"
