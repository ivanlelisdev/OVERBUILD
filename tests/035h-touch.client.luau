-- Solo client with floor 2 shifted. Use simulated landscape touch.
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local ui = p.PlayerGui.QuickBuild
local panel = ui.ShiftQuote
local input = game:GetService("UserInputService"):CreateVirtualInput()
local function tap(button)
    local pos = button.AbsolutePosition + button.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset()
    input:SendTouch(1, Enum.UserInputState.Begin, pos)
    task.wait(.1)
    input:SendTouch(1, Enum.UserInputState.End, pos)
    task.wait(.3)
end
tap(ui.Shift)
assert(panel.Visible and panel.TextFits and panel.Apply.Text == "Center")
tap(panel.Back)
assert(not panel.Visible and plot.f2:GetAttribute("OffsetXStuds") == .5)
tap(ui.Shift)
tap(panel.Apply)
assert(not panel.Visible and plot.f2:GetAttribute("OffsetXStuds") == 0)
tap(ui.Shift)
assert(panel.Apply.Text == "Shift east")
tap(panel.Apply)
assert(plot.f2:GetAttribute("OffsetXStuds") == .5)
return "PASS touch cancel, center and shift"
