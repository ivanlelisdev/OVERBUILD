-- Solo Server after 022 and 036-vertical-load with upper = "generator".
local solve = require(assert(game.ServerScriptService:FindFirstChild("PostReactions"), "missing solver"))
local V = Vector2.new
local edges = {
    {id="sw", point=V(0,0)}, {id="se", point=V(1,0)},
    {id="nw", point=V(0,1)}, {id="ne", point=V(1,1)},
}
local function check(r, west, east)
    local sum = 0
    for corner, expected in {sw=west, nw=west, se=east, ne=east} do
        assert(math.abs(r[corner]-expected) < 1e-5, corner)
        sum += r[corner]
    end
    assert(math.abs(sum - 2*(west+east)) < .001)
end
check(solve(edges, 100, V(.5,.5)), 25, 25)
check(solve(edges, 100, V(.75,.5)), 12.5, 37.5)
edges[2].capacity, edges[4].capacity = 39, 39
check(solve(edges, 100, V(.75,.5)), 12.5, 37.5)
check(solve(edges, 100, V(.5,.5)), 25, 25)
local tri = solve({edges[1],edges[2],edges[3]}, 100, V(.25,.25))
assert(tri.sw == 50 and tri.se == 25 and tri.nw == 25)
local pair = solve({edges[1],edges[2]}, 100, V(.25,0))
assert(pair.sw == 75 and pair.se == 25)
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local function live(floor, west, east)
    local r = {}
    for _, corner in {"sw","se","nw","ne"} do
        r[corner] = floor:GetAttribute("ReactionWU_" .. corner)
    end
    check(r, west, east)
end
local move = game.ServerStorage.MoveGeneratorMass
for _, x in {0,.25,0} do
    assert(move:Invoke(player, "f2", V(x,0)))
    live(plot.f2, 6-9*x, 6+9*x)
    live(plot.f1, 10-9*x, 10+9*x)
    assert(plot.Foundation:GetAttribute("TransferredWU") == 40)
end

-- Two receiving groups must take actual reactions, not an equal split.
local build = require(game.ServerScriptService.SupportGraph)
local transfer = require(game.ServerScriptService.LoadTransfer)
local routes = {
    {id="foot", from="base"}, {id="w", from="west", to="base", point=V(0,.5)},
    {id="e", from="east", to="base", point=V(1,.5)},
}
for _, edge in edges do
    table.insert(routes, {id=edge.id, from="roof", to=edge.point.X == 0 and "west" or "east", point=edge.point})
end
local graph = build({base=0, west=1, east=1, roof=2}, routes, {})
local result = transfer(graph, {roof={frame=6, contents=94}}, {roof=V(.75,.5)})
assert(result.loads[graph.byBay.west].above == 25 and result.loads[graph.byBay.east].above == 75)
assert(result.foundation.total == 100 and result.foundation.count == 2)
return "PASS T03, triangle, pair, live upper and lower shift/reset, 25/75 routing"
