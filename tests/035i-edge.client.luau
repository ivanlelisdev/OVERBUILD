-- Solo client after 022 and 035h setup.
local player = game.Players.LocalPlayer
local id = player:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local bay = plot.f2
local remote = assert(game.ReplicatedStorage:FindFirstChild("ExtendEdge"), "missing edge control")
local function expect(code, ...)
    local result = remote:InvokeServer(...)
    assert(result.code == code, result.code)
end
local function unchanged()
    assert(player:GetAttribute("Cash") == 480)
    assert(bay:GetAttribute("PostCapacityWU") == 128)
    assert(not plot.f1:FindFirstChild("EastExtension"))
end
expect("FORBIDDEN", "other", 2, 3, 2)
expect("INVALID", id, 2, 99, 2)
expect("INVALID", id, 2, -3, 2)
expect("INVALID", id, 2, 3, 2, "west")
expect("STALE", id, 1, 3, 2)
expect("STALE", id, 2, 3, 1)
assert(not bay:FindFirstChild("EastExtension"))
expect("COMMITTED", id, 2, 3, 2)
expect("STALE", id, 2, 3, 2)
expect("UNCHANGED", id, 2, 3, 3)
local edge = assert(bay:WaitForChild("EastExtension", 3))
local function verify()
    task.wait(.3)
    unchanged()
    local band = bay.East.Band
    local slab = edge.Slab
    assert(slab.Size.X == 3 and slab.Size.Z == band.Size.Z)
    assert((slab.Position - band.Position - Vector3.new((band.Size.X + 3)/2, 0, 0)).Magnitude < .001)
    for _, part in edge:GetChildren() do
        assert(part.Anchored and not part:GetAttribute("ComponentId"))
        local center = plot.Deck.CFrame:PointToObjectSpace(part.Position)
        assert(math.abs(center.X) + part.Size.X / 2 <= 32 and math.abs(center.Z) + part.Size.Z / 2 <= 32)
    end
end
verify()
local shift = game.ReplicatedStorage.ShiftFloor
assert(shift:InvokeServer(id, 2, .5, 3).code == "COMMITTED")
verify()
assert(shift:InvokeServer(id, 2, 0, 4).code == "COMMITTED")
verify()
expect("COMMITTED", id, 2, 0, 5)
task.wait(.3)
assert(not bay:FindFirstChild("EastExtension") and plot:GetAttribute("SupportRevision") == 6)
unchanged()
return "PASS bounded edge, shift, reset, retract, owner, stale and replay"
