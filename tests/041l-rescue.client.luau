-- Arm before the server test. Run again immediately after to check the displayed result.
local player = game.Players.LocalPlayer
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local pane = player.PlayerGui.QuickBuild.BayInspection
if pane:GetAttribute("T09Result") then
    local result = pane:GetAttribute("T09Result")
    assert(result == "PASS", result)
    return result
end
pane.Visible = true
local post = plot.f1.Front.SteelBay.West.Post
local listener
listener = post:GetAttributeChangedSignal("Health"):Connect(function()
    local health = post:GetAttribute("Health")
    if post:GetAttribute("ReactionWU") ~= 24 or health == .52 or health == .27 then return end
    listener:Disconnect()
    local input = game:GetService("UserInputService"):CreateVirtualInput()
    local button = pane.Review
    local pos = button.AbsolutePosition + button.AbsoluteSize/2 + game:GetService("GuiService"):GetGuiInset() + Vector2.new(32,0)
    input:SendTouch(1,Enum.UserInputState.Begin,pos)
    task.wait(.06)
    input:SendTouch(1,Enum.UserInputState.End,pos)
    task.wait(.35)
    local expected = health < .3 and "Still wearing" or "Wear stopped"
    local ok = plot.f1:GetAttribute("BraceStartedAt") and pane.Visible and pane.Action.TextFits
        and pane.Action.Text:find(expected,1,true)
    pane:SetAttribute("T09Result", ok and "PASS" or pane.Action.Text)
end)
return "armed"
