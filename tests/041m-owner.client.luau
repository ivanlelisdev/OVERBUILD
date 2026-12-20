-- Solo Client after 041m-live. Check the persistent HUD and tap Inspect.
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
assert(plot:GetAttribute("OwnerUserId")==p.UserId)
local title = p.PlayerGui.ExplorationHUD.Bar.StabilityTitle
assert(title.Text=="FLOOR 2 BAY LOST" and title.TextFits,title.Text)
local quick = p.PlayerGui.QuickBuild
local button = quick.InspectBay
local input = game:GetService("UserInputService"):CreateVirtualInput()
local pos = button.AbsolutePosition + button.AbsoluteSize/2 + game:GetService("GuiService"):GetGuiInset() + Vector2.new(32,0)
input:SendTouch(1,Enum.UserInputState.Begin,pos)
task.wait(.08)
input:SendTouch(1,Enum.UserInputState.End,pos)
task.wait(.5)
local pane = quick.BayInspection
assert(pane.Visible and pane:GetAttribute("Level")==2)
assert(pane.Location.Text:find("Bay lost",1,true) and pane.Location.TextFits)
assert(not pane.Review.Visible)
return title.Text.." / "..pane.Location.Text
