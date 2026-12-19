-- Run on Server after 022 and 036-vertical-load with upper = "generator".
local scripts = game.ServerScriptService
local transfer = require(assert(scripts:FindFirstChild("LoadTransfer"), "missing LoadTransfer"))
local build = require(scripts.SupportGraph)
local levels = {base=0, west=1, east=1, roof=2, isolated=2}
local edges = {
    {id="a", from="base"}, {id="b", from="base"},
    {id="w", from="west", to="base"}, {id="e", from="east", to="base"},
    {id="rw", from="roof", to="west"}, {id="re", from="roof", to="east"},
}
local samples = {west={frame=6}, east={frame=6}, roof={frame=6, equipment=18}, isolated={frame=6}}
for remaining = 2, 0, -1 do
    local graph = build(levels, edges, {})
    local result = transfer(graph, samples)
    local f = result.foundation
    assert(f.samples["isolated/frame"] == nil)
    assert(f.samples["west/frame"] == 6 and f.samples["east/frame"] == 6)
    if remaining > 0 then
        assert(f.samples["roof/equipment"] == 18 and f.samples["roof/frame"] == 6)
        assert(f.total == 36 and f.count == 4)
    else
        assert(f.total == 12 and f.count == 2)
    end
    assert(transfer(graph, samples).foundation.total == f.total)
    table.remove(edges)
end
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
for _, x in {0, .25, 0} do
    assert(game.ServerStorage.MoveGeneratorMass:Invoke(player, "f2", Vector2.new(x,0)))
    assert(plot.Foundation:GetAttribute("TransferredWU") == 40)
    assert(plot.Foundation:GetAttribute("MassSampleCount") == 4)
    assert(plot.f1:GetAttribute("LoadAboveWU") == 24)
end
return "PASS diamond 36/36/12, isolated excluded, live foundation 40 WU / 4 samples after shift and reset"
