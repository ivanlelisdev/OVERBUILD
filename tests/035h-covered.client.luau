-- After shifting floor 2. A new floor must not displace the reset target.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local storage = game.ReplicatedStorage
assert(storage.CommitFloor:InvokeServer("roof", id, 3, 120, nil, "generator").code == "COMMITTED")
local roof = plot:WaitForChild("f3", 5)
task.wait(.3)
local revision = plot:GetAttribute("SupportRevision")
assert(roof:GetAttribute("OffsetXStuds") == 0)
assert(storage.ShiftFloor:InvokeServer(id, 3, .5, revision).code == "STALE")
assert(storage.ShiftFloor:InvokeServer(id, 2, 0, revision).code == "COMMITTED")
task.wait(.3)
assert(not plot:GetAttribute("ShiftedLevel") and plot.f2:GetAttribute("OffsetXStuds") == 0)
assert(roof:GetAttribute("OffsetXStuds") == 0 and p:GetAttribute("Cash") == 360)
return "PASS one shifted floor, reset after building above"
