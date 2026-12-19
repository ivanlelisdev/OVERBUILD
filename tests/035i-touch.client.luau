-- Client after extending floor 2 on simulated landscape touch.
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local ui = p.PlayerGui.QuickBuild
local panel = ui.ShiftQuote
local input = game:GetService("UserInputService"):CreateVirtualInput()
local function tap(b)
    assert(b.Visible and b.TextFits)
    local pos = b.AbsolutePosition + b.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset()
    input:SendTouch(1, Enum.UserInputState.Begin, pos)
    task.wait(.08)
    input:SendTouch(1, Enum.UserInputState.End, pos)
    task.wait(.4)
end
tap(ui.Edge)
assert(panel.Visible and panel.TextFits and panel.Apply.Text == "Retract")
tap(panel.Back)
assert(plot.f2.EastExtension and not panel.Visible)
tap(ui.Edge)
tap(panel.Apply)
assert(not plot.f2:FindFirstChild("EastExtension"))
tap(ui.Edge)
assert(panel.Apply.Text == "Extend")
tap(panel.Apply)
assert(plot.f2.EastExtension and p:GetAttribute("Cash") == 480)
return "PASS touch cancel, retract and extend"
