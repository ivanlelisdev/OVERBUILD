-- After the first purchase in a fresh solo session.
local remote = game.ReplicatedStorage.CommitFloor
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local replies = {}
for _, key in {"race", "race", "other-race"} do
    task.spawn(function()
        local r = remote:InvokeServer(key, id, 2, 120)
        table.insert(replies, r)
    end)
end
local deadline = time() + 10
repeat task.wait() until #replies == 3 or time() >= deadline
local results = {}
for _, r in replies do
    assert(not results[r.requestId] or results[r.requestId] == r.code)
    results[r.requestId] = r.code
end
assert(#replies == 3)
assert((results.race == "COMMITTED" and results["other-race"] == "OCCUPIED")
    or (results.race == "OCCUPIED" and results["other-race"] == "COMMITTED"))
assert(workspace.Plots[id]:WaitForChild("f2", 5) and p:GetAttribute("Cash") == 480)
return "PASS concurrent duplicate and competing purchase, 480 cash"
