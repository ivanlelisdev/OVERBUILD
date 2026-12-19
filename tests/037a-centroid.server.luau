-- Solo Server after 022 and 036-vertical-load with upper = "generator".
local scripts = game.ServerScriptService
local build = require(scripts.SupportGraph)
local transfer = require(scripts.LoadTransfer)
local V = Vector2.new
local function near(actual, expected)
    assert(actual and (actual-expected).Magnitude < 1e-6, tostring(actual) .. " expected " .. tostring(expected))
end

-- Mirror a rigid office and generator pair about X=1. A lone contact at
-- (1,0) transmits its reaction there, not at the upper mass position.
local graph = build({base=0, left=1, right=1, empty=1, isolated=1}, {
    {id="foot", from="base", point=V(1,0)},
    {id="post", from="left", to="base", point=V(1,0)},
    {id="unused", from="empty", to="base", point=V(0,0)},
}, {{kind="rigid", a="left", b="right"}})
local office = {frame=6, contents=4}
local generator = {frame=6, equipment=18}
local function layout(a,b)
    local result = transfer(graph, {left=a, right=b, isolated=office},
        {left=V(.5,.25), right=V(1.5,.25), isolated=V(4,4)})
    local function load(key) return result.loads[graph.byBay[key]] end
    assert(load("empty").centroid == nil and load("isolated").centroid == nil)
    assert(result.foundation.total == 34 and result.foundation.count == 4)
    near(load("base").centroid, V(1,0))
    return load("left").centroid
end
near(layout(office,generator), V(41/34,.25))
near(layout(generator,office), V(27/34,.25))

local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local origin = V(.5,-.5)
for _, d in {Vector2.zero, V(.25,-.125), V(-.25,-.125), V(-.25,.125), Vector2.zero} do
    assert(game.ServerStorage.MoveGeneratorMass:Invoke(player,"f2",d))
    assert(plot:GetAttribute("SolverVerified"))
    near(plot.f2:GetAttribute("LoadCentroidCells"), origin + d*(18/24))
    near(plot.f1:GetAttribute("LoadCentroidCells"), origin + d*(18/40))
    near(plot.Foundation:GetAttribute("LoadCentroidCells"), origin + d*(18/40))
    near(plot.f1:GetAttribute("LocalCentroidCells"), Vector2.zero)
    assert(plot.Foundation:GetAttribute("TransferredWU") == 40)
end
return "PASS mirrored rigid groups, contact transfer, empty and isolated groups, live X/Z mirrors and reset"
