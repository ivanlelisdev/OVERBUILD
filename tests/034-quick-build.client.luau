-- Solo Client after 022. Run at idle, during delivery, seated, after cancel and after purchase.
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local site = plot.Deck.FoundationSite
local ui = assert(p.PlayerGui:FindFirstChild("QuickBuild"), "Quick Build missing")
local dock = ui.Dock
local pending = site.PreviewPrompt.ActionText == "Cancel preview"
assert(dock.Visible == site.PreviewPrompt.Enabled)
if dock.Visible then
    assert(dock.Preview.Visible == not pending and dock.Cancel.Visible == pending)
    assert(dock.Buy.Visible == site.ConfirmFloor.Enabled)
    assert(dock.Moving.Visible == (pending and not dock.Buy.Visible))
    assert(dock.Cancel.Position.X.Offset == 136)
    assert(dock.Quote.Text:find("120 cash", 1, true) and dock.Quote.TextFits)
    for _, button in dock:GetChildren() do
        if button:IsA("TextButton") and button.Visible then
            assert(button.TextFits and button.AbsoluteSize.Y >= 44)
        end
    end
end
return {dock.Visible, pending, dock.Buy.Visible, p:GetAttribute("Cash"), plot:GetAttribute("FloorCount") or 0}
