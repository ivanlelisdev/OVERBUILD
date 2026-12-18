-- Solo Play client. Repeat after rotation and after construction.
local hud = game.Players.LocalPlayer.PlayerGui.ExplorationHUD
local bar = hud.Bar
local slot = bar.Stability
assert(hud.Enabled and slot.Visible and bar.StabilityTitle.Text == "STABILITY")
assert(slot.Text == "Pending inspection" and slot.TextColor3 == Color3.new(1, 1, 1))
assert(slot.TextFits and slot.AbsoluteSize.X >= 160, tostring(slot.AbsoluteSize))
local pos, size = slot.AbsolutePosition, slot.AbsoluteSize
local edge = bar.AbsolutePosition + bar.AbsoluteSize
assert(pos.X >= bar.AbsolutePosition.X and pos.X + size.X <= edge.X and pos.Y + size.Y <= edge.Y)
for _, other in {bar.Cash, bar.Objective, bar.CashTitle, bar.ObjectiveTitle} do
    local p, s = other.AbsolutePosition, other.AbsoluteSize
    assert(pos.X >= p.X + s.X or p.X >= pos.X + size.X
        or pos.Y >= p.Y + s.Y or p.Y >= pos.Y + size.Y, other.Name)
end
return {slot.Text, tostring(hud.AbsoluteSize), tostring(size), tostring(slot.TextBounds)}
