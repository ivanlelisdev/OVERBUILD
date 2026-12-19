-- Client after bridge fixture. Force real edits with and without a connection.
local player = game.Players.LocalPlayer
local id = player:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local storage = game.ReplicatedStorage
local function verify(grounded, count)
    task.wait(.4)
    assert(plot.f1:GetAttribute("GroundedPostCount") == count)
    assert(plot.f2:GetAttribute("GroundedPostCount") == (grounded and 4 or 0))
    assert(plot.f1:GetAttribute("HasGroundPath") == grounded)
    assert(plot.f2:GetAttribute("HasGroundPath") == grounded)
    assert(plot.f1:GetAttribute("PostCapacityWU") == count * 32)
    assert(plot.f2:GetAttribute("PostCapacityWU") == 128)
end
assert(plot.f1:WaitForChild("CosmeticBridge", 3))
verify(false, 0)
assert(storage.ExtendEdge:InvokeServer(id, 2, 3, 2).code == "COMMITTED")
verify(false, 0)
assert(storage.ExtendEdge:InvokeServer(id, 2, 0, 3).code == "COMMITTED")
verify(false, 0)
assert(player:GetAttribute("Cash") == 480)
assert(storage.AddColumn:InvokeServer("real", id, "f1/se", 30, 4).code == "COMMITTED")
verify(true, 1)
assert(player:GetAttribute("Cash") == 450)
return "PASS bridge ignored, real column connects both bays once"
