-- Solo Client immediately after 022 and 032, before the first rent tick.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local base = plot.Foundation.Base.Footing
local remote = assert(game.ReplicatedStorage:FindFirstChild("UpgradeFooting"), "missing footing upgrade")
local existingPosts = plot.Foundation:GetAttribute("PostCapacityWU")
local function verify(rating)
    assert(base:GetAttribute("SocketCapacityWU") == rating)
    assert(base:GetAttribute("FootingCapacityWU") == 4 * rating)
    assert(plot.Foundation:GetAttribute("PostCapacityWU") == existingPosts)
    for i, expected in {160, 160, 128} do
        assert(plot["f" .. i]:GetAttribute("PostCapacityWU") == expected)
    end
end
local function expect(code, ...)
    local receipt = remote:InvokeServer(...)
    assert(receipt.code == code, receipt.code)
    return receipt
end
verify(32)
expect("FORBIDDEN", "foreign", "other", 80)
expect("INVALID", "override", id, 80, 999)
expect("PRICE_CHANGED", "old", id, 1)
expect("REQUEST_CONFLICT", "first", id, 80)
assert(p:GetAttribute("Cash") == 360)
local receipt = expect("COMMITTED", "upgrade", id, 80)
assert(receipt.balance == 280 and receipt.charged == 80)
assert(expect("COMMITTED", "upgrade", id, 80).balance == receipt.balance)
expect("REQUEST_CONFLICT", "upgrade", id, 79)
expect("OCCUPIED", "repeat", id, 80)
task.wait(.3)
verify(90)
assert(p:GetAttribute("Cash") == 280)
return "PASS base 128 to 360, posts unchanged, single debit and replay"
