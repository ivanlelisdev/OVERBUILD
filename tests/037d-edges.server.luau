-- Disposable solo Server after 022 and 035h-setup (two generators).
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local lower, base = plot.f1, plot.Foundation
local move = game.ServerStorage.MoveGeneratorMass
local function check(x,z,expected,side)
    assert(move:Invoke(player,"f2",Vector2.new(x,z)))
    task.wait(.12)
    assert(plot:GetAttribute("SolverVerified") and base:GetAttribute("TransferredWU") == 48)
    for _, model in {lower,base} do
        assert(model:GetAttribute("OverloadedEdges") == expected, model.Name.." got "..tostring(model:GetAttribute("OverloadedEdges")))
        assert(model:GetAttribute("VulnerableSide") == side)
    end
    assert(plot.f2:GetAttribute("OverloadedEdges") == "None")
end
check(.25,0,"None","East")
local parts = {}
for _, face in {lower.Front,lower.Rear} do
    for _, column in {face.SteelBay.West,face.SteelBay.East} do
        table.insert(parts,column.Shoe)
    end
end
for _, corner in {"SW","SE","NW","NE"} do table.insert(parts,base[corner].Column) end
-- Each weakened support carries 13.76 WU. Centered demand is 12 per post.
for _, part in parts do part:SetAttribute("Health",.05) end
check(0,0,"None","Tied")
check(.25,0,"East","East")
assert(math.abs(lower:GetAttribute("PeakEdgeUtilization") - 14.25/13.76) < 1e-6)
check(-.25,0,"West","West")
check(0,-.25,"North","North")
check(0,.25,"South","South")
check(.25,-.25,"NorthEast","NorthEast")
for _, part in parts do part:SetAttribute("Health",nil) end
check(0,0,"None","Tied")
return "PASS mirrored overloaded edges, single corner, independent upper floor, footing and reset"
