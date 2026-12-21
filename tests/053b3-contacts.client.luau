-- Solo Client after 022 and 038a-safe on the wide frame.
local player = game.Players.LocalPlayer
local id = player:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local shift = assert(game.ReplicatedStorage:FindFirstChild("ShiftFloor"), "missing shift endpoint")
local lower, upper = plot.f1, plot.f2
local poses = {}
for _, model in {plot.Foundation, lower, upper} do
    for _, part in model:GetDescendants() do
        if part:IsA("BasePart") then poses[part] = part.CFrame end
    end
end
local function verify(offset, revision)
    task.wait(.3)
    assert(plot:GetAttribute("SupportRevision") == revision)
    assert(player:GetAttribute("Cash") == 480)
    for part, pose in poses do
        local delta = part:IsDescendantOf(upper) and offset or 0
        assert(part.CFrame:FuzzyEq(pose + Vector3.new(delta, 0, 0), .0001), part:GetFullName())
    end
    for level, model in {lower, upper} do
        local dx = level == 2 and offset or 0
        assert(model:GetAttribute("OffsetXStuds") == dx and model:GetAttribute("PostCapacityWU") == 128)
        local seen = {}
        for _, shoe in model:GetDescendants() do
            if shoe.Name ~= "Shoe" then continue end
            local corner = shoe:GetAttribute("SocketId"):sub(-2)
            local x = corner:sub(2) == "e" and 1 or 0
            local z = corner:sub(1, 1) == "s" and 0 or -1
            assert(shoe:GetAttribute("ComponentId") == string.format("post/%d/%d/%d", level, x, z))
            local point = shoe:GetAttribute("ContactXZ")
            assert(point == Vector2.new(x + dx / 32, z))
            local localPos = plot.Deck.CFrame:PointToObjectSpace(shoe.Position)
            assert(math.abs(localPos.X - (point.X * 32 - 16)) < .001)
            assert(math.abs(localPos.Z - (point.Y * 32 + 12)) < .001)
            assert(not seen[corner])
            seen[corner] = true
        end
        assert(seen.nw and seen.ne and seen.sw and seen.se)
    end
end
local function expect(code, ...)
    local r = shift:InvokeServer(...)
    assert(r.code == code, r.code)
end
verify(0, 2)
expect("FORBIDDEN", "other", 2, .5, 2)
expect("INVALID", id, 2, 2, 2)
expect("INVALID", id, 2, .5, 2, 0)
expect("STALE", id, 1, .5, 2)
expect("STALE", id, 2, .5, 1)
expect("COMMITTED", id, 2, .5, 2)
expect("STALE", id, 2, .5, 2)
expect("UNCHANGED", id, 2, .5, 3)
verify(.5, 3)
expect("COMMITTED", id, 2, 0, 3)
verify(0, 4)
return "PASS four shifted contacts, bounds, owner, revision, fixed lower bay and exact reset"
