-- Fresh solo Studio client after the 022 foundation regression.
local storage = game.ReplicatedStorage
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local start = assert(storage:FindFirstChild("StartAlignment"), "missing StartAlignment")
local buy = storage.CommitFloor
assert(p:GetAttribute("Cash") == 720)
assert(not start:InvokeServer("plot-2", 1))
assert(not start:InvokeServer(id, 2))
assert(buy:InvokeServer("fake", id, 1, 120, "forged").code == "STALE")
local run = assert(start:InvokeServer(id, 1))
local function waitFor(seconds)
    repeat task.wait() until workspace:GetServerTimeNow() >= run.at + seconds
end
waitFor(1.5)
local miss = buy:InvokeServer("miss", id, 1, 120, run.token)
assert(miss.code == "MISSED" and not plot:FindFirstChild("f1"))
assert(p:GetAttribute("Cash") == 720)
waitFor(3)
local hit = buy:InvokeServer("hit", id, 1, 120, run.token)
assert(hit.code == "COMMITTED" and hit.bonus == 6 and hit.balance == 606)
assert(buy:InvokeServer("hit", id, 1, 120, run.token).balance == 606)
assert(buy:InvokeServer("hit", id, 1, 120).code == "REQUEST_CONFLICT")
assert(buy:InvokeServer("miss", id, 1, 120, run.token).code == "MISSED")
assert(buy:InvokeServer("reuse", id, 2, 120, run.token).code == "STALE")
assert(plot:WaitForChild("f1", 5) and p:GetAttribute("Cash") == 606)
return "PASS miss, retry, capped bonus, receipt replay, stale token"
