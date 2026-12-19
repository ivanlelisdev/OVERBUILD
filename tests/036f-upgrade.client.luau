-- Solo Client after the 036f server fixture returns the generator to center.
local id = game.Players.LocalPlayer:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local foundation = plot.Foundation
local footing = foundation.Base.Footing
local function check(rating, limiting)
    assert(footing:GetAttribute("SocketCapacityWU") == rating)
    assert(footing:GetAttribute("LimitingComponent") == limiting)
    assert(footing:GetAttribute("Overloaded") == false)
    assert(plot.f1:GetAttribute("PostCapacityWU") == 128)
    for _, corner in {"SW", "SE", "NW", "NE"} do
        local socket = foundation[corner]
        assert(math.abs(socket:GetAttribute("DemandWU") - 10) < .001)
        assert(math.abs(socket:GetAttribute("Utilization") - 10/rating) < 1e-6)
    end
end
check(32, "tie")
local receipt = game.ReplicatedStorage.UpgradeFooting:InvokeServer("feet036f", id, 80)
assert(receipt.code == "COMMITTED", receipt.code)
task.wait(.3)
check(90, "post")
return "PASS upgrade 32 to 90, all demands remain 10 WU, post group remains 128 WU"
