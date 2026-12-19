-- Disposable solo Server after 022 and 036-vertical-load with upper = "generator".
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local move = game.ServerStorage.MoveGeneratorMass
local V = Vector2.new
local function check(offset, side)
    assert(move:Invoke(player, "f2", offset))
    assert(plot:GetAttribute("SolverVerified"))
    assert(plot.Foundation:GetAttribute("TransferredWU") == 40)
    assert(plot.Foundation:GetAttribute("MassSampleCount") == 4)
    for _, floor in {plot.f1, plot.f2} do
        local delta = assert(floor:GetAttribute("ImbalanceWU"), "missing imbalance")
        -- Moving 18 WU by d cells adds 18d to one side and removes 18d from the other.
        assert((delta - offset*36).Magnitude < .001, tostring(delta))
        assert(floor:GetAttribute("VulnerableSide") == side, floor.Name .. " " .. tostring(floor:GetAttribute("VulnerableSide")))
    end
end
check(Vector2.zero, "Tied")
check(V(.25,0), "East")
check(V(-.25,0), "West")
check(V(0,-.25), "North")
check(V(0,.25), "South")
check(V(.25,-.125), "NorthEast")
check(Vector2.zero, "Tied")
-- Capacity loss can change peak utilization without creating a mass shift.
local shoe = plot.f1.Front.SteelBay.West.Shoe
local initial = shoe:GetAttribute("Health")
shoe:SetAttribute("Health", .5)
task.wait(.2)
assert(plot.f1:GetAttribute("ImbalanceWU").Magnitude < .001)
assert(plot.f1:GetAttribute("VulnerableSide") == "SouthWest")
assert(plot.f2:GetAttribute("VulnerableSide") == "Tied")
shoe:SetAttribute("Health", initial)
task.wait(.2)
check(Vector2.zero, "Tied")
-- Loss of every lower path clears both floors, including the intact upper bay.
local shoes = {}
for _, face in {plot.f1.Front, plot.f1.Rear} do
    for _, column in {face.SteelBay.West, face.SteelBay.East} do
        table.insert(shoes, column.Shoe)
        column.Shoe:SetAttribute("Health", 0)
    end
end
task.wait(.2)
assert(plot:GetAttribute("SolverVerified"))
for _, floor in {plot.f1, plot.f2} do
    assert(floor:GetAttribute("ImbalanceWU") == nil and floor:GetAttribute("VulnerableSide") == nil)
end
for _, item in shoes do item:SetAttribute("Health", initial) end
task.wait(.2)
check(Vector2.zero, "Tied")
return "PASS 40 WU, four samples, +/-9 WU on each axis, diagonal, reset and isolated capacity loss"
