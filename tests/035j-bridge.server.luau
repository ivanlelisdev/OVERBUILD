-- Solo Server after the two test bays. A decorative walkway touches the frame
-- and has a leg that reaches the plot, even carrying copied connection metadata.
local player = game.Players:GetPlayers()[1]
local plot = workspace.Plots[player:GetAttribute("PlotId")]
assert(plot.f1:GetAttribute("HasGroundPath") == false)
assert(plot.f2:GetAttribute("HasGroundPath") == false)
local bridge = Instance.new("Model")
bridge.Name = "CosmeticBridge"
local function part(name, size, offset)
    local piece = Instance.new("Part")
    piece.Name = name
    piece.Size = size
    piece.CFrame = plot.f2.Deck.Deck.CFrame * CFrame.new(offset)
    piece.Anchored = true
    piece.Color = Color3.fromRGB(255, 193, 30)
    piece.Parent = bridge
    return piece
end
part("Walkway", Vector3.new(12, .6, 4), Vector3.new(14.7, 0, 0))
part("Post", Vector3.new(1, 20.7, 1), Vector3.new(20, -10.65, 0))
local shoe = part("Shoe", Vector3.new(2, .3, 2), Vector3.new(20, -21, 0))
shoe:SetAttribute("SocketId", "f1/se")
shoe:SetAttribute("ComponentId", "post/1/1/0")
shoe:SetAttribute("ContactXZ", Vector2.new(1, 0))
bridge.Parent = plot.f1
return "Bridge installed for Studio test"
