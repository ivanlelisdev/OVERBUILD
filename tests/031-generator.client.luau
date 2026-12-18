-- Fresh solo Studio Client after 022.
local player = game.Players.LocalPlayer
local id = player:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local buy = game.ReplicatedStorage.CommitFloor
local switch = game.ReplicatedStorage.SetGeneratorEnabled
local function generator(key, level)
    return buy:InvokeServer(key, id, level, 120, nil, "generator")
end
local function expect(total, first)
    task.wait(0.35)
    assert(plot:GetAttribute("Power") == total, "Expected plot power " .. total)
    assert(plot.f1:GetAttribute("Enabled") == first)
    assert(plot.f1:GetAttribute("Power") == (first and 1 or 0))
end
assert(plot:GetAttribute("Power") == 0)
assert(generator("first", 1).balance == 600)
assert(plot:WaitForChild("f1", 5):GetAttribute("Use") == "generator")
expect(1, true)
assert(switch:InvokeServer("plot-2", 1, false) == "FORBIDDEN")
assert(switch:InvokeServer(id, 1, 42) == "INVALID")
assert(switch:InvokeServer(id, 1, true, 999) == "INVALID")
assert(game.ReplicatedStorage.SetResidenceOpen:InvokeServer(id, 1, false) == "NOT_RESIDENTIAL")
assert(switch:InvokeServer(id, 1, false) == "UPDATED")
assert(switch:InvokeServer(id, 1, false) == "UNCHANGED")
assert(generator("first", 1).balance == 600)
expect(0, false)
assert(buy:InvokeServer("first", id, 1, 120).code == "REQUEST_CONFLICT")
assert(generator("second", 2).balance == 480)
expect(1, false)
assert(switch:InvokeServer(id, 1, true) == "UPDATED")
expect(2, true)
assert(switch:InvokeServer(id, 2, false) == "UPDATED")
expect(1, true)
assert(buy:InvokeServer("home", id, 3, 120, nil, "residential").balance == 360)
assert(switch:InvokeServer(id, 3, false) == "NOT_GENERATOR")
assert(switch:InvokeServer(id, 1, false) == "UPDATED")
expect(0, false)
assert(plot:GetAttribute("Occupancy") == 4)
assert(player:GetAttribute("Cash") == 360)
return "PASS power 0/1/0/1/2/1/0, ownership, replay, use isolation, 360 cash"
