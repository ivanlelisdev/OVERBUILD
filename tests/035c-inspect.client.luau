-- Solo Client after the server fixture. Keep the joint in view between HUD and dock.
local p = game.Players.LocalPlayer
local f = workspace.Plots[p:GetAttribute("PlotId")].f1
local ui = p.PlayerGui.QuickBuild
local marker = ui["Joint_f1/se"]
local card = ui.Dock.Workmanship
local shoe = f.Front.SteelBay.East.Shoe
local origin = f.Deck.Deck.Position
local count = 0
for _, part in f:GetDescendants() do
    if part.Name == "Shoe" then
        local delta = part.Position - origin
        local corner = (delta.Z > 0 and "s" or "n") .. (delta.X > 0 and "e" or "w")
        assert(part:GetAttribute("SocketId") == "f1/" .. corner)
        assert(part:GetAttribute("OriginalQuality") == (part == shoe and .95 or 1))
        count += 1
    end
end
assert(count == 4 and marker.Visible and not card.Visible)
local point = workspace.CurrentCamera:WorldToScreenPoint(shoe.Position)
local center = marker.AbsolutePosition + marker.AbsoluteSize / 2
assert((center - Vector2.new(point.X, point.Y)).Magnitude < 2)
local input = game:GetService("UserInputService"):CreateVirtualInput()
local function tap(button)
    local pos = button.AbsolutePosition + button.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset()
    input:SendTouch(1, Enum.UserInputState.Begin, pos)
    task.wait(.1)
    input:SendTouch(1, Enum.UserInputState.End, pos)
    task.wait(.3)
end
tap(marker)
assert(card.Visible and card.TextFits and card.Text:find("f1/se") and card.Text:find("95%", 1, true))
assert(card.Text:find("Rework cost   " .. shoe:GetAttribute("ReworkCost") .. " cash", 1, true))
assert(p:GetAttribute("Cash") == 600 and f:GetAttribute("OriginalQuality") == 1)
return "PASS four sockets, projection, touch quote and unchanged balance"
