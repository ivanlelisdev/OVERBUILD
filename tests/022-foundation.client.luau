-- Run on the Client in a fresh solo Play session, before using the prompt.
local player = game.Players.LocalPlayer
local place = assert(game.ReplicatedStorage:FindFirstChild("PlaceFoundation"), "missing PlaceFoundation")
local id = player:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local function expect(code, ...)
    local result = place:InvokeServer(...)
    assert(result.code == code, result.code .. " instead of " .. code)
    return result
end
assert(player:GetAttribute("Cash") == 800 and not plot:FindFirstChild("Foundation"))
expect("FORBIDDEN", "foreign", "plot-2", 80)
expect("INVALID", "extra", id, 80, {cash = 900})
expect("PRICE_CHANGED", "price", id, 0)
expect("REQUEST_CONFLICT", "price", id, 80)
local first = expect("COMMITTED", "first", id, 80)
assert(first.balance == 720 and first.charged == 80)
local model = assert(plot:WaitForChild("Foundation", 5))
local retry = expect("COMMITTED", "first", id, 80)
assert(retry.balance == first.balance and retry.charged == first.charged)
expect("OCCUPIED", "second", id, 80)
expect("OCCUPIED", "second", id, 80)
local count = 0
for _, child in plot:GetChildren() do
    if child.Name == "Foundation" then count += 1 end
end
assert(count == 1 and plot.Foundation == model and player:GetAttribute("Cash") == 720)
return "PASS: one model, one debit, retries stable, new intent OCCUPIED"
