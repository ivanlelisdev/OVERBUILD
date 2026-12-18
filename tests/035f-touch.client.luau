-- Client after setup with the template restored. Use simulated landscape touch.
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
local marker = ui["Joint_f1/se"]
tap(marker)
assert(card.Visible and card.TextFits and card.Text:find("f1/se") and card.Rework.TextFits)
tap(card.Close)
assert(p:GetAttribute("Cash") == 480 and marker.Visible)
tap(marker)
tap(card.Rework)
task.wait(.4)
assert(not card.Visible and not ui:FindFirstChild("Joint_f1/se"))
assert(p:GetAttribute("Cash") == 450)
return "PASS touch select, cancel, install"
