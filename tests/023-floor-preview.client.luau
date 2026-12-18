-- Run on Client after 022-foundation.client.luau. Trigger the prompt twice per cycle.
local player = game.Players.LocalPlayer
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local site = plot.Deck.FoundationSite
local toggle = site.PreviewPrompt
local foundation = plot.Foundation
local original = {}
for _, part in workspace.Plots:GetDescendants() do
    if part:IsA("BasePart") then
        original[part] = {part.CFrame, part.Size, part.Parent}
    end
end

assert(player:GetAttribute("Cash") == 720 and toggle.Enabled)
assert(not site.ProximityPrompt.Enabled and not workspace:FindFirstChild("FloorPreview"))
for cycle = 1, 2 do
    print("Select Preview floor", cycle)
    local ghost = assert(workspace:WaitForChild("FloorPreview", 30))
    local count = 0
    for _, part in ghost:GetDescendants() do
        if part:IsA("BasePart") then
            assert(part.Anchored and not part.CanCollide and not part.CanTouch and not part.CanQuery)
            assert(part.Transparency >= 0.5)
            count += 1
        end
    end
    assert(count == 214 and player:GetAttribute("Cash") == 720)
    print("Select Cancel preview")
    local deadline = os.clock() + 30
    repeat task.wait() until not ghost.Parent or os.clock() >= deadline
    assert(not workspace:FindFirstChild("FloorPreview"))
    assert(plot.Foundation == foundation and player:GetAttribute("Cash") == 720)
    for part, before in original do
        assert(part.CFrame == before[1] and part.Size == before[2] and part.Parent == before[3])
    end
    for _, part in workspace.Plots:GetDescendants() do
        if part:IsA("BasePart") then assert(original[part]) end
    end
end
return "PASS: two cancellations, unchanged plots and 720 cash"
