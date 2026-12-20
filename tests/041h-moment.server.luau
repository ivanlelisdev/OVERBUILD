-- Disposable solo server after 022 and 038a-safe. Change sign to -1, then 0.
-- Inject only the display inputs from an isolated applied-moment solve.
local sign = 1
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local floor=plot.f1
local solve=require(game.ServerScriptService.PostReactions)
local tip=require(game.ServerScriptService.Tipping)
local points={sw=Vector2.zero,se=Vector2.xAxis,nw=Vector2.new(0,-1),ne=Vector2.new(1,-1)}
local edges,capacities={},{}
for id,point in points do
    table.insert(edges,{id=id,point=point})
    capacities[id]=32
end
local W=plot.Foundation:GetAttribute("TransferredWU")
assert(W==48 and plot:GetAttribute("SolverVerified"))
local loads,residual=solve(edges,W,Vector2.new(.5,-.5),Vector2.new(32*sign,0))
local total=0
for _,r in loads do total+=r end
assert(math.abs(total-W)<.001 and math.abs(residual.X-8*sign)<.001)
local _,ratio=tip.publish(floor,residual,points,capacities)
assert(math.abs(ratio-1.25*math.abs(sign))<.001)
floor:SetAttribute("PeakUtilization",math.max(.375,ratio))
floor:SetAttribute("VulnerableSide",sign==1 and "East" or sign==-1 and "West" or "Tied")
plot:SetAttribute("PeakUtilization",floor:GetAttribute("PeakUtilization"))
plot:SetAttribute("StabilityClass",sign==0 and "Stable" or "Overloaded")
assert(not workspace:FindFirstChild("Lean_"..plot.Name))
assert(plot.f2.Deck.Deck.CFrame.UpVector==Vector3.yAxis)
return {residual=residual.X,ratio=ratio,weight=total}
