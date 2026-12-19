-- Solo Server after 022 and 032-structural. Disposable session only.
local capacity = require(assert(game.ServerScriptService:FindFirstChild("Capacity"), "missing Capacity"))
local function near(actual, expected)
    assert(actual and math.abs(actual - expected) < 1e-6, tostring(actual) .. " expected " .. expected)
end
near(capacity(32, nil, nil, 1, nil, 0), 32)
near(capacity(30, 1, 1, 1, 10, 10), 39)
near(capacity(32, .95, .5, 1.25, 10, 29.999), 32*.95*.7*1.55)
near(capacity(32, .95, .5, 1.25, 10, 30), 32*.95*.7*1.25)
near(capacity(32, 1.03, 1, 1.5, 10, 11), 32*1.03*1.55)
near(capacity(32, 1, 0, 1.25, 10, 11), 0)
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local bay = plot.f1.Front.SteelBay
local shoe, post = bay.West.Shoe, bay.West.Post
local function verify(expected, neighbor)
    task.wait(.15)
    near(post:GetAttribute("EffectiveCapacityWU"), expected)
    near(bay.East.Post:GetAttribute("EffectiveCapacityWU"), neighbor)
    near(plot.f2.Front.SteelBay.West.Post:GetAttribute("EffectiveCapacityWU"), 40)
    near(plot.f3.Front.SteelBay.West.Post:GetAttribute("EffectiveCapacityWU"), 32)
end
verify(40,40)
local socket = plot.Foundation.SW
socket.Column:SetAttribute("Health", .5)
task.wait(.15)
near(socket:GetAttribute("EffectiveCapacityWU"), 22.4)
near(plot.Foundation.SE:GetAttribute("EffectiveCapacityWU"), 32)
socket.Column:SetAttribute("Health", 1)
shoe:SetAttribute("OriginalQuality", .95)
shoe:SetAttribute("Health", .5)
post:SetAttribute("Health", .5)
verify(26.6,40)
near(plot.Foundation.Base.Footing:GetAttribute("PeakPostUtilization"), 10.5/26.6)
plot.f1:SetAttribute("BraceStartedAt", time()-19)
verify(32*.95*.7*1.55,49.6)
task.wait(1.1)
verify(26.6,40)
shoe:SetAttribute("OriginalQuality", 1)
verify(28,40)
shoe:SetAttribute("Health", 0)
plot.f1:SetAttribute("BraceStartedAt", time())
verify(0,49.6)
assert(post:GetAttribute("ReactionWU") == nil)
assert(plot.f1:GetAttribute("GroundedPostCount") == 3)
return "PASS capped stack, group isolation, timed expiry, quality reset, broken exclusion"
