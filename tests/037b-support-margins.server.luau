-- Disposable solo Server after 022 and 036-vertical-load with upper = "generator".
local resolve = require(game.ServerScriptService.PostReactions)
local V = Vector2.new
local a,b,c,d = V(0,0),V(1,0),V(0,1),V(1,1)
local function near(value, expected)
    assert(value and math.abs(value-expected) < 1e-6, tostring(value).." expected "..expected)
end
local function check(points, center, expected)
    local edges = {}
    for i, point in points do edges[i] = {id=tostring(i), point=point} end
    local reactions, residual, margin = resolve(edges, 10, center)
    near(margin, expected)
    near(residual.Magnitude, math.max(0,-expected)*10)
    local sum = 0
    for _, r in reactions do
        assert(r >= 0 and r < math.huge)
        sum += r
    end
    near(sum, 10)
end
check({a}, a, 0)
check({a}, V(.3,.4), -.5)
check({a,b}, V(.25,0), 0)
check({a,b}, V(.25,.5), -.5)
check({a,b}, V(1.25,0), -.25)
check({a,V(0,0)}, a, 0)
check({a,V(0,0)}, V(.3,.4), -.5)
check({a,b,c,V(0,0)}, V(.75,.75), -.5/math.sqrt(2))
check({b,V(.5,0),a}, V(.75,0), 0)
check({a,b,c}, V(.25,.25), .25)
check({c,b,a}, V(.375,.375), .25/math.sqrt(2))
check({b,a,c}, V(.5,.5), 0)
check({a,b,c}, V(.75,.75), -.5/math.sqrt(2))
check({a,b,c}, V(-.3,-.4), -.5)
check({d,b,a,c,V(.5,.5),d}, V(.5,.5), .5)

local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local function live(top, lower)
    task.wait(.2)
    assert(plot:GetAttribute("SolverVerified"))
    near(plot.f2:GetAttribute("SupportMarginCells"), top)
    near(plot.f1:GetAttribute("SupportMarginCells"), lower)
    near(plot.Foundation:GetAttribute("SupportMarginCells"), lower)
    near(plot.Foundation:GetAttribute("TransferredWU"), 40)
end
live(.5,.5)
local move = game.ServerStorage.MoveGeneratorMass
assert(move:Invoke(player,"f2",V(.25,0)))
live(.3125,.3875)
assert(move:Invoke(player,"f2",a))
local f = plot.f2
local shoes = {f.Rear.SteelBay.West.Shoe, f.Rear.SteelBay.East.Shoe,
    f.Front.SteelBay.East.Shoe, f.Front.SteelBay.West.Shoe}
for i, shoe in shoes do
    shoe:SetAttribute("Health", 0)
    if i == 1 then live(0,.5)
    elseif i == 2 then live(-.5,.2)
    elseif i == 3 then live(-math.sqrt(.5),.2)
    else
        task.wait(.2)
        assert(plot:GetAttribute("SolverVerified") and f:GetAttribute("SupportMarginCells") == nil)
    end
end
for _, shoe in shoes do shoe:SetAttribute("Health", nil) end
live(.5,.5)
return "PASS point, segment, triangle, duplicate, collinear, interior, shift, 4/3/2/1/0 and restore"
