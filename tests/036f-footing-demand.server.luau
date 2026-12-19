-- Solo Server after 022 and 036-vertical-load with upper = "generator".
local scripts = game.ServerScriptService
local feet = require(assert(scripts:FindFirstChild("FootingDemand"), "missing footing solver"))
local build, transfer = require(scripts.SupportGraph), require(scripts.LoadTransfer)
local points = {sw=Vector2.zero, se=Vector2.xAxis, nw=Vector2.yAxis, ne=Vector2.one}
local levels, edges, mass, centers = {base=0}, {}, {}, {}
local below = "base"
for corner, point in points do
    table.insert(edges, {id="foot/"..corner, from=below, point=point})
end
for level = 1, 25 do
    local key = "f"..level
    levels[key] = level
    local total, frame = require(scripts.FrameWeights).calculate({use="office"})
    mass[key] = {frame=frame, contents=total-frame}
    centers[key] = Vector2.new(.5,.5)
    for corner, point in points do
        table.insert(edges, {id=key.."/"..corner, from=key, to=below, point=point})
    end
    below = key
end
local graph = build(levels, edges, {})
local result = transfer(graph, mass, centers)
assert(math.abs(result.foundation.total-250) < .001 and result.foundation.count == 50)
local base = graph.byBay.base
local demands = feet.resolve(base, result.loads[base])
local peak = 0
for group, load in result.loads do
    for _, wu in load.reactions do peak = math.max(peak, wu / 80) end
end
assert(math.abs(peak-.78125) < 1e-6)
for corner in points do
    assert(math.abs(result.loads[graph.byBay.f1].reactions["f1/"..corner]-62.5) < .001)
    assert(math.abs(demands["foot/"..corner]-62.5) < .001)
end
local function predict(rating, weak, overloaded)
    local kind, over = feet.compare(peak, demands["foot/sw"]/rating)
    assert(kind == weak and over == overloaded)
end
predict(90, "post", false)
predict(32, "footing", true)
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local foundation = plot.Foundation
for _, x in {0,.25,0} do
    assert(game.ServerStorage.MoveGeneratorMass:Invoke(player, "f2", Vector2.new(x,0)))
    local sum = 0
    for corner, point in points do
        local socket = foundation[string.upper(corner)]
        local demand = socket:GetAttribute("DemandWU")
        assert(math.abs(demand - (10 + (point.X*2-1)*9*x)) < 1e-5)
        assert(math.abs(socket:GetAttribute("Utilization") - demand/32) < 1e-6)
        sum += demand
    end
    assert(math.abs(sum-40) < .001)
end
return "PASS T01 post limiting without overload, T02 footing overloaded, live 40 WU shift/reset"
