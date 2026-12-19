-- Solo Server after 022 and 036-vertical-load with upper = "generator".
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local top = plot.f2
local pivot = top:GetPivot()
local function check(x, z)
    assert(top:GetAttribute("EquipmentWU") == 18, "generator equipment mass")
    assert(top:GetAttribute("WeightWU") == 24 and plot.f1:GetAttribute("VerticalLoadWU") == 40)
    assert(top:GetAttribute("EquipmentOffsetCells") == Vector2.new(x, z))
    assert(top:GetAttribute("LocalCentroidCells") == Vector2.new(x, z) * .75)
    assert(top:GetPivot() == pivot and plot.f1:GetAttribute("EquipmentWU") == 0)
end
check(0, 0)
local move = game.ServerStorage.MoveGeneratorMass
assert(not move:Invoke(player, "f1", Vector2.zero))
assert(not move:Invoke(player, "f2", Vector2.new(1, 0)))
check(0, 0)
for _, offset in {Vector2.new(.25, 0), Vector2.new(-.25, .125), Vector2.zero} do
    assert(move:Invoke(player, "f2", offset))
    check(offset.X, offset.Y)
end
return "PASS centered, east, northwest and reset at 24 WU, lower 40 WU"
