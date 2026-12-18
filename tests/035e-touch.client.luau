-- Solo Client after 022 and 035c setup on the simulated phone.
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local ui = p.PlayerGui.QuickBuild
local panel = ui.FootingQuote
local input = game:GetService("UserInputService"):CreateVirtualInput()
local function tap(button)
    local pos = button.AbsolutePosition + button.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset()
    input:SendTouch(1, Enum.UserInputState.Begin, pos)
    task.wait(.1)
    input:SendTouch(1, Enum.UserInputState.End, pos)
    task.wait(.3)
end
tap(ui.Footing)
assert(panel.Visible and panel.TextFits and panel.Text:find("32 to 90") and panel.Text:find("80 cash"))
tap(panel.Back)
assert(not panel.Visible and p:GetAttribute("Cash") == 600)
tap(ui.Footing)
tap(panel.Upgrade)
task.wait(.4)
assert(panel.Visible and not panel.Upgrade.Visible and panel.TextFits)
assert(p:GetAttribute("Cash") == 520)
assert(plot.Foundation.Base.Footing:GetAttribute("SocketCapacityWU") == 90)
assert(plot.Foundation:GetAttribute("PostCapacityWU") == 160)
assert(plot.f1:GetAttribute("PostCapacityWU") == 128)
return "PASS touch cancel, upgrade and structural reinforcement isolation"
