-- Solo client after 022 and 026. Replay the standard purchase without a second charge.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local buy = game.ReplicatedStorage.CommitFloor
local precise = plot:WaitForChild("f1", 5)
assert(precise:GetAttribute("PrecisionBonus") == 6)
assert(precise:GetAttribute("OriginalQuality") == 1, "precise quality missing")
assert(buy:InvokeServer("override", id, 2, 120, nil, "structural", 2).code == "INVALID")
local function purchase()
    return buy:InvokeServer("standard", id, 2, 120, nil, "structural")
end
local first = purchase()
assert(first.code == "COMMITTED" and first.originalQuality == 1 and first.bonus == 0)
local floor = plot:WaitForChild("f2", 5)
assert(floor:GetAttribute("OriginalQuality") == 1 and floor:GetAttribute("PrecisionBonus") == 0)
local replay = purchase()
assert(replay.originalQuality == 1 and replay.balance == first.balance)
assert(plot:GetAttribute("FloorCount") == 2 and p:GetAttribute("Cash") == first.balance)
return "PASS precise, standard, override rejection and replay"
