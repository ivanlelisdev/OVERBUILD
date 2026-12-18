-- Fresh solo Client after 022. Leave the building controls idle.
local player = game.Players.LocalPlayer
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local buy = game.ReplicatedStorage.CommitFloor
local manage = game.ReplicatedStorage.SetResidenceOpen
local function count(n)
    task.wait(0.35)
    assert(plot:GetAttribute("Occupancy") == n, "Expected " .. n)
end
local function home(key, level)
    return buy:InvokeServer(key, plot.Name, level, 120, nil, "residential")
end
local function change(level, open)
    return manage:InvokeServer(plot.Name, level, open)
end
count(0)
assert(buy:InvokeServer("bad", plot.Name, 1, 120, nil, "unknown").code == "INVALID")
local replies = {}
for i = 1, 3 do
    task.spawn(function() table.insert(replies, home("first", 1)) end)
end
local deadline = time() + 5
repeat task.wait() until #replies == 3 or time() > deadline
assert(#replies == 3)
for _, receipt in replies do
    assert(receipt.code == "COMMITTED" and receipt.balance == 600 and receipt.use == "residential")
end
count(4)
assert(plot.f1:GetAttribute("Open") and plot.f1:GetAttribute("Occupancy") == 4)
assert(buy:InvokeServer("first", plot.Name, 1, 120).code == "REQUEST_CONFLICT")
assert(manage:InvokeServer("plot-2", 1, false) == "FORBIDDEN")
assert(change(1, 4) == "INVALID")
assert(home("second", 2).balance == 480)
count(8)
assert(change(1, false) == "UPDATED" and change(1, false) == "UNCHANGED")
assert(home("first", 1).balance == 600)
count(4)
assert(not plot.f1:GetAttribute("Open") and plot.f2:GetAttribute("Open"))
assert(change(1, true) == "UPDATED" and change(1, true) == "UNCHANGED")
count(8)
assert(buy:InvokeServer("office", plot.Name, 3, 120).balance == 360)
assert(change(3, false) == "NOT_RESIDENTIAL")
task.wait(11)
count(8)
assert(player:GetAttribute("Cash") == 372)
return "PASS occupancy 0/4/8/4/8, one office payment, 372 cash"
