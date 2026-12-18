-- Solo Client after 022, 035c setup and the 035d server fixture.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local f = workspace.Plots[id].f1
local remote = assert(game.ReplicatedStorage:FindFirstChild("ReworkJoint"), "missing rework endpoint")
local function request(code, ...)
    local result = remote:InvokeServer(...)
    assert(result.code == code, result.code)
    return result
end
local target = f.Front.SteelBay.East.Shoe
local neighbor = f.Front.SteelBay.West.Shoe
local function unchanged()
    assert(neighbor:GetAttribute("OriginalQuality") == .93)
    assert(f.Rear.SteelBay.East.Shoe:GetAttribute("OriginalQuality") == 1)
    assert(f.Rear.SteelBay.West.Shoe:GetAttribute("OriginalQuality") == 1)
    assert(target:GetAttribute("Health") == .7 and f:GetAttribute("OriginalQuality") == 1)
end
request("FORBIDDEN", "foreign", "other", "f1/se", 30)
request("INVALID", "extra", id, "f1/se", 30, 1)
request("PRICE_CHANGED", "stale", id, "f1/se", 1)
request("STALE", "gone", id, "f2/se", 30)
request("REQUEST_CONFLICT", "joint", id, "f1/se", 30)
unchanged()
assert(p:GetAttribute("Cash") == 600 and target:GetAttribute("OriginalQuality") == .95)
local first = request("COMMITTED", "fix", id, "f1/se", 30)
local replay = request("COMMITTED", "fix", id, "f1/se", 30)
assert(first.charged == 30 and first.balance == 570 and replay.balance == first.balance)
assert(replay.requestId == first.requestId and replay.socketId == "f1/se")
request("REQUEST_CONFLICT", "fix", id, "f1/sw", 30)
request("NO_DEFECT", "again", id, "f1/se", 30)
task.wait(.3)
unchanged()
assert(p:GetAttribute("Cash") == 570 and target:GetAttribute("OriginalQuality") == 1)
return "PASS one debit, replay, conflicts, ownership, quote, health and three neighbors"
