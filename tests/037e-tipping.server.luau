-- Solo Server after 022 and 036-vertical-load with upper = "generator".
local scripts = game.ServerScriptService
local tip = require(assert(scripts:FindFirstChild("Tipping"), "missing Tipping"))
local solve = require(scripts.PostReactions)
local V = Vector2.new
local points = {sw=V(0,0), se=V(1,0), nw=V(0,-1), ne=V(1,-1)}
local edges, capacities = {}, {}
for id, point in points do
    table.insert(edges, {id=id,point=point})
    capacities[id] = 20
end
local function near(a,b)
    assert(a and math.abs(a-b)<1e-5, tostring(a).." expected "..b)
end
-- T06: center 6 WU, equipment 18 WU one cell east of center.
local function test(counter, external)
    local weight = 24 + counter
    local center = V(30/weight,-.5)
    local reactions, residual = solve(edges, weight, center, external)
    local total = 0
    for _, r in reactions do assert(r>=0) total += r end
    near(total,weight)
    return tip.evaluate(residual,points,capacities)
end
local outside = test(0)
near(outside.moment,6)
near(outside.resistance,4)
near(outside.ratios.ne,1.5)
near(outside.ratios.se,1.5)
assert(not outside.ratios.sw)
near(test(4).ratio,.5)
near(test(8).moment,0)
near(test(8,V(4,0)).moment,2)
local reverse = test(8,V(-32,0))
near(reverse.ratios.sw,.5)
assert(not reverse.ratios.ne)
assert(tip.evaluate(V(1,0),points,{ne=0,se=0}).lost)

-- Remove both eastern supports. Moving the generator west counterbalances
-- the residual about the remaining two posts without changing its mass.
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local f = plot.f2
local a,b = f.Front.SteelBay.East.Shoe, f.Rear.SteelBay.West.Shoe
local oldA,oldB = a:GetAttribute("Health"),b:GetAttribute("Health")
local move = game.ServerStorage.MoveGeneratorMass
assert(move:Invoke(player,"f2",Vector2.zero))
near(f:GetAttribute("ResidualMomentWUCells"),0)
a:SetAttribute("Health",0)
b:SetAttribute("Health",0)
-- Sample the initial solve before 041b wear reduces resistance at 0.2 s.
task.wait()
near(f:GetAttribute("ResidualMomentWUCells"),12)
near(f:GetAttribute("ResistingMomentWUCells"),6.4)
near(f:GetAttribute("TippingRatio"),1.875)
near(f:GetAttribute("PeakEdgeUtilization"),1.875)
assert(f:GetAttribute("OverloadedEdges") == "West")
assert(move:Invoke(player,"f2",V(-.5,0)))
near(f:GetAttribute("ResidualMomentWUCells"),3)
near(f:GetAttribute("TippingRatio"),3/6.4)
assert(f:GetAttribute("OverloadedEdges") == "None")
assert(plot:GetAttribute("SolverVerified") and plot.Foundation:GetAttribute("TransferredWU")==40)
a:SetAttribute("Health",oldA)
b:SetAttribute("Health",oldB)
task.wait(.25)
assert(move:Invoke(player,"f2",Vector2.zero))
near(f:GetAttribute("TippingRatio"),0)
local base = plot.Foundation
local se,ne = base.SE.Column,base.NE.Column
local h1,h2 = se:GetAttribute("Health"),ne:GetAttribute("Health")
se:SetAttribute("Health",0)
ne:SetAttribute("Health",0)
task.wait(.25)
near(base:GetAttribute("ResidualMomentWUCells"),20)
near(base:GetAttribute("PeakEdgeUtilization"),20/6.4)
assert(base:GetAttribute("OverloadedEdges") == "West")
se:SetAttribute("Health",h1)
ne:SetAttribute("Health",h2)
task.wait(.25)
near(base:GetAttribute("TippingRatio"),0)
assert(base:GetAttribute("OverloadedEdges") == "None")
return "PASS T06 6/2/0, push reversal, zero resistance, live 12 to 3 WU-cells and restore"
