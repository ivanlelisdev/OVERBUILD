-- Fresh solo client after the 022 foundation regression.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local remote = assert(game.ReplicatedStorage:FindFirstChild("CommitFloor"), "missing CommitFloor")
local function check(code, ...)
    local receipt = remote:InvokeServer(...)
    assert(receipt.code == code, receipt.code .. " expected " .. code)
    return receipt
end
assert(p:GetAttribute("Cash") == 720)
check("FORBIDDEN", "foreign", "plot-2", 1, 120)
check("INVALID", "extra", id, 1, 120, {cash = 900})
check("INVALID", "fraction", id, 1.5, 120)
check("FLOOR_LIMIT", "high", id, 26, 120)
check("OUT_OF_ORDER", "skip", id, 2, 120)
check("PRICE_CHANGED", "quote", id, 1, 0)
check("REQUEST_CONFLICT", "quote", id, 1, 120)
local first = check("COMMITTED", "buy1", id, 1, 120)
local floor = assert(plot:WaitForChild("f1", 5))
assert(first.floorId == "f1" and first.balance == 600 and first.charged == 120)
check("REQUEST_CONFLICT", "buy1", id, 2, 120)
check("OCCUPIED", "other", id, 1, 120)
check("OUT_OF_ORDER", "skip", id, 2, 120)
local retry = check("COMMITTED", "buy1", id, 1, 120)
assert(retry.floorId == first.floorId and retry.balance == first.balance)
assert(plot.f1 == floor and p:GetAttribute("Cash") == 600)
return "PASS single charge, replay, conflict, occupied, rejected retry and floor 26"
