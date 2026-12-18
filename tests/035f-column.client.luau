-- Client after 035f setup and restoring template Archivable on the server.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local add = assert(game.ReplicatedStorage:FindFirstChild("AddColumn"), "missing AddColumn")
local function expect(code, ...)
    local r = add:InvokeServer(...)
    assert(r.code == code, r.code)
    return r
end
expect("FORBIDDEN", "other", "other", "f1/se", 30, 2)
expect("INVALID", "bad", id, "f1/middle", 30, 2)
expect("OCCUPIED", "west", id, "f1/sw", 30, 2)
expect("PRICE_CHANGED", "cheap", id, "f1/se", 1, 2)
expect("STALE", "stale", id, "f1/se", 30, 8)
expect("STALE", "missing", id, "f3/se", 30, 2)
assert(p:GetAttribute("Cash") == 480)
local r = expect("COMMITTED", "add", id, "f1/se", 30, 2)
assert(r.componentId == "post/1/1/0" and r.balance == 450)
assert(expect("COMMITTED", "add", id, "f1/se", 30, 2).balance == 450)
expect("REQUEST_CONFLICT", "add", id, "f2/se", 30, 2)
expect("OCCUPIED", "again", id, "f1/se", 30, 3)
task.wait(.4)
local bay = plot.f1
local column = bay.Front.SteelBay.East
assert(column.Shoe:GetAttribute("SocketId") == "f1/se")
assert(column.Shoe:GetAttribute("ComponentId") == r.componentId)
assert(column.Shoe:GetAttribute("OriginalQuality") == 1)
local delta = column.Shoe.Position - bay.Deck.Deck.Position
assert(math.abs(delta.X - 8) < .001 and math.abs(delta.Z - 8) < .001)
assert(column.Post.Anchored and bay:GetAttribute("PostCapacityWU") == 128)
assert(plot.f2:GetAttribute("PostCapacityWU") == 96 and not plot.f2.Front.SteelBay:FindFirstChild("East"))
assert(plot.Foundation.Base.Footing:GetAttribute("FootingCapacityWU") == 128)
assert(p:GetAttribute("Cash") == 450)
return "PASS one paid column, exact socket and isolated capacity"
