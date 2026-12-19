local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local level = (plot:GetAttribute("FloorCount") or 0) + 1
assert(level <= 2)
local r = game.ReplicatedStorage.CommitFloor:InvokeServer("test"..level, id, level, 120, nil, "generator")
assert(r.code == "COMMITTED", r.code)
local bay = plot:WaitForChild("f"..level, 5)
assert(bay:GetAttribute("PostCapacityWU") == (level == 1 and 0 or 128))
