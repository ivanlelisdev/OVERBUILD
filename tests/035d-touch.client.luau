-- Client immediately after the 035c inspection test.
local p = game.Players.LocalPlayer
local ui = p.PlayerGui.QuickBuild
local card = ui.Dock.Workmanship
local input = game:GetService("UserInputService"):CreateVirtualInput()
local function tap(button)
    local pos = button.AbsolutePosition + button.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset()
    input:SendTouch(1, Enum.UserInputState.Begin, pos)
    task.wait(.1)
    input:SendTouch(1, Enum.UserInputState.End, pos)
    task.wait(.3)
end
assert(card.Visible and card.Rework.TextFits)
tap(card.Rework)
task.wait(.5)
assert(not card.Visible and not ui:FindFirstChild("Joint_f1/se"))
assert(p:GetAttribute("Cash") == 570)
assert(workspace.Plots[p:GetAttribute("PlotId")].f1.Front.SteelBay.East.Shoe:GetAttribute("OriginalQuality") == 1)
return "PASS touch rework"
