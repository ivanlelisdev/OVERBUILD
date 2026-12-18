-- Solo client after the foundation regression. Press E to start and E again at Seated.
local rig = assert(workspace:FindFirstChild("PlotCrane"))
local player = game.Players.LocalPlayer
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local cash = player:GetAttribute("Cash")
local foundation = plot.Foundation
local hoist = rig.CraneBoom.Hoist
local rest = {}
for _,part in hoist:GetChildren() do
    rest[part] = {part.CFrame, part.Size}
end
local function waitState(state)
    local deadline = time() + 30
    repeat task.wait() until rig:GetAttribute("State") == state or time() > deadline
    assert(rig:GetAttribute("State") == state, state)
end
waitState("Delivering")
local samples = 0
while rig:GetAttribute("State") == "Delivering" do
    local slab = rig.Payload.Slab
    local delta = hoist.Pulley.Position - slab.Position
    assert(math.abs(delta.X) < .001 and math.abs(delta.Z) < .001)
    for _,name in {"Line11.4", "Line12.6"} do
        local line = hoist[name]
        assert(math.abs(line.Position.Y + line.Size.Y / 2 - hoist.Trolley.Position.Y + .43) < .001)
        assert(math.abs(line.Position.Y - line.Size.Y / 2 - hoist.Pulley.Position.Y - .8) < .001)
    end
    samples += 1
    task.wait()
end
waitState("Seated")
assert((rig.Payload.Slab.Position - workspace.FloorPreview.Deck.Header.Position).Magnitude < .001)
assert(samples > 1)
waitState("Returning")
waitState("Idle")
assert(not rig:FindFirstChild("Payload") and not workspace:FindFirstChild("FloorPreview"))
for part,initial in rest do
    assert(part.CFrame == initial[1] and part.Size == initial[2])
end
assert(plot.Foundation == foundation and player:GetAttribute("Cash") == cash)
return "PASS return to rest, samples " .. samples
