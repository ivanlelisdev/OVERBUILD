-- Fresh solo Studio Client after 022. Do not operate the prompts during the test.
local player = game.Players.LocalPlayer
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local buy = game.ReplicatedStorage.CommitFloor
local manage = game.ReplicatedStorage.SetResidenceOpen
local function purchase(key, level, use)
    return buy:InvokeServer(key, plot.Name, level, 120, nil, use)
end
local function check(expected)
    local actual = player:GetAttribute("Cash")
    assert(actual == expected, ("expected %d, got %d"):format(expected, actual))
end
local function change(level, open)
    assert(manage:InvokeServer(plot.Name, level, open) == "UPDATED")
    task.wait(0.35)
end
local started = time()
local function period(n, expected)
    repeat task.wait() until time() >= started + n * 10 + 1
    check(expected)
end
check(720)
assert(buy:InvokeServer("forged", plot.Name, 1, 120, nil, "retail", 999).code == "INVALID")
assert(buy:InvokeServer("foreign", "plot-2", 1, 120, nil, "retail").code == "FORBIDDEN")
assert(purchase("shop", 1, "retail").balance == 600)
assert(plot:WaitForChild("f1", 5):GetAttribute("Use") == "retail")
assert(purchase("shop", 1, "office").code == "REQUEST_CONFLICT")
assert(manage:InvokeServer(plot.Name, 1, false) == "NOT_RESIDENTIAL")
plot:SetAttribute("Occupancy", 999)
period(1, 600)
assert(purchase("a", 2, "residential").balance == 480)
period(2, 488)
assert(purchase("b", 3, "residential").balance == 368)
period(3, 384)
change(2, false)
period(4, 392)
change(3, false)
period(5, 392)
change(2, true)
assert(purchase("shop", 1, "retail").balance == 600)
check(392)
period(6, 400)
return "PASS retail 0/8/16/8/0/8, replay preserved balance, spoof ignored, 400 cash"
