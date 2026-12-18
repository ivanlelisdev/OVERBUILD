-- Solo Client after 022. Test two separate support groups and receipt replay.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local buy = game.ReplicatedStorage.CommitFloor
local function build(key, level, use)
    return buy:InvokeServer(key, id, level, 120, nil, use)
end
assert(build("base", 1, "office").code == "COMMITTED")
assert(plot:WaitForChild("f1", 5):GetAttribute("PostCapacityWU") == 128)
assert(build("second", 2, "structural").balance == 480)
local second = plot:WaitForChild("f2", 5)
assert(second:GetAttribute("WeightWU") == 16)
assert(second:GetAttribute("CapacityGainWU") == 32)
assert(second:GetAttribute("ReinforcesLevel") == 1)
assert(build("second", 2, "structural").balance == 480)
assert(build("duplicate", 2, "structural").code == "OCCUPIED")
assert(build("second", 2, "generator").code == "REQUEST_CONFLICT")
assert(plot.f1:GetAttribute("PostCapacityWU") == 160)
assert(second:GetAttribute("PostCapacityWU") == 128)
assert(build("third", 3, "structural").balance == 360)
assert(plot:WaitForChild("f3", 5):GetAttribute("PostCapacityWU") == 128)
assert(second:GetAttribute("PostCapacityWU") == 160)
assert(plot.f1:GetAttribute("PostCapacityWU") == 160)
assert(p:GetAttribute("Cash") == 360)
return "PASS 16 WU each, groups 160/160/128, replay and conflict"
