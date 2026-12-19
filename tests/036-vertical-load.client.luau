-- Fresh solo Client after 022. Repeat in fresh Play with upper = "generator".
local upper = "office"
local expected = assert(({office = 10, generator = 24})[upper])
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local commit = game.ReplicatedStorage.CommitFloor
local function place(level, use)
    local result = commit:InvokeServer("load"..level, id, level, 120, nil, use)
    assert(result.code == "COMMITTED", result.code)
    local floor = assert(plot:WaitForChild("f"..level, 4))
    task.wait(.2)
    return floor
end
local function check(floor, own, above)
    assert(floor:GetAttribute("WeightWU") == own, "wrong own weight on "..floor.Name)
    assert(floor:GetAttribute("LoadAboveWU") == above, "wrong upper load on "..floor.Name)
    assert(floor:GetAttribute("VerticalLoadWU") == own + above, "wrong total on "..floor.Name)
end
local lower = place(1, "structural")
check(lower, 16, 0)
local top = place(2, upper)
check(top, expected, 0)
check(lower, 16, expected)
local revision = plot:GetAttribute("SupportRevision")
place(2, upper)
assert(commit:InvokeServer("duplicate", id, 2, 120, nil, upper).code == "OCCUPIED")
assert(plot:GetAttribute("SupportRevision") == revision)
check(lower, 16, expected)
assert(lower:GetAttribute("PostCapacityWU") == 128 and p:GetAttribute("Cash") == 480)
return {upper, lower:GetAttribute("LoadAboveWU"), lower:GetAttribute("VerticalLoadWU")}
