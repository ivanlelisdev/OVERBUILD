-- After the single-charge test, set Cash to 3000 on Server in this test session.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local remote = game.ReplicatedStorage.CommitFloor
local plot = workspace.Plots[id]
assert(p:GetAttribute("Cash") == 3000 and plot.f1)
for level = 2, 25 do
    task.wait(0.2)
    local receipt = remote:InvokeServer("level-" .. level, id, level, 120)
    assert(receipt.code == "COMMITTED", receipt.code)
    assert(receipt.balance == 3000 - (level - 1) * 120)
end
local denied = remote:InvokeServer("limit-26", id, 26, 120)
assert(denied.code == "FLOOR_LIMIT")
return "PASS: 25 paid floors, floor 26 rejected"
