-- Solo Server after 022 and 038a-safe on Client.
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local column = plot.f1.Front.SteelBay.East
local post = column.Post
assert(post:GetAttribute("Health") == 1, "missing initial post health")
local health = require(game.ServerScriptService.SupportHealth)
-- A controlled demand snapshot isolates unloading from the future wear clock.
local function step(demand)
    local ratio = demand / post:GetAttribute("EffectiveCapacityWU")
    health.applyLoss(post, ratio, .125)
    task.wait(.25)
    return post:GetAttribute("Health")
end
assert(step(40) == .875)
assert(math.abs(post:GetAttribute("EffectiveCapacityWU") - 29.6) < .001)
assert(step(post:GetAttribute("EffectiveCapacityWU")) == .875)
assert(step(12) == .875 and step(0) == .875)
assert(column.Shoe:GetAttribute("Health") == 1)
assert(plot.f1.Front.SteelBay.West.Post:GetAttribute("Health") == 1)
assert(plot:GetAttribute("SolverVerified") and post:GetAttribute("ReactionWU") == 12)
return "PASS 40 WU overload, capacity 29.6, boundary/12/0 WU retained .875, neighbors intact"
