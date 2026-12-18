-- Solo Client immediately after 026-alignment.client.luau returns 606.
local player = game.Players.LocalPlayer
local id = player:GetAttribute("PlotId")
local buy = game.ReplicatedStorage.CommitFloor
local function cash(expected)
    local actual = player:GetAttribute("Cash")
    assert(actual == expected, ("expected %d, got %d"):format(expected, actual))
end
cash(606)
task.wait(11)
cash(618)
local receipt = buy:InvokeServer("standard", id, 2, 120)
assert(receipt.code == "COMMITTED" and receipt.charged == 120 and receipt.balance == 498)
assert(buy:InvokeServer("duplicate", id, 2, 120).code == "OCCUPIED")
task.wait(5)
cash(498)
task.wait(6)
cash(522)
assert(buy:InvokeServer("standard", id, 2, 120).balance == 498)
cash(522)
task.wait(10)
cash(546)
return "PASS 606 -> 618 -> 498 -> 522 -> 546, replay preserved live cash"
