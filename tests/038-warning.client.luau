-- Solo touch Client after 022, 035h-setup and 038a-risk.server in a fresh session.
game:GetService("RunService"):UnbindFromRenderStep("JointView")
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local site=plot.Deck.FoundationSite
local camera=workspace.CurrentCamera
camera.CameraType=Enum.CameraType.Scriptable
camera.CFrame=CFrame.lookAt(Vector3.new(-23,9,-12),Vector3.new(-36,4,-30))
task.wait(.4)
local function press(prompt)
 assert(prompt.Enabled,prompt.Name)
 prompt:InputHoldBegin() prompt:InputHoldEnd() task.wait(.35)
end
for i=1,3 do press(site.FloorUse) end
press(site.PreviewPrompt)
task.wait(4)
local ui=p.PlayerGui.QuickBuild.RiskPreview
local input=game:GetService("UserInputService"):CreateVirtualInput()
local function tap(b)
    assert(ui.Visible and b.Visible and b.TextFits)
    local pos=b.AbsolutePosition+b.AbsoluteSize/2+game:GetService("GuiService"):GetGuiInset()
    input:SendTouch(1,Enum.UserInputState.Begin,pos)
    task.wait(.1)
    input:SendTouch(1,Enum.UserInputState.End,pos)
    task.wait(.45)
end
local site=plot.Deck.FoundationSite
assert(ui.Alert.Text:find("Floor 1") and ui.Alert.Text:find("East"))
assert(ui.Change.Text:find("18.0",1,true) and ui.Proceed.Text=="Build Anyway")
press(site.ConfirmFloor)
assert(ui.Visible and p:GetAttribute("Cash")==480 and not plot:FindFirstChild("f3"))
tap(ui.Inspect)
assert(ui.Inspect.Text=="Back")
tap(ui.Cancel)
task.wait(4)
assert(not ui.Visible and p:GetAttribute("Cash")==480 and not plot:FindFirstChild("f3"))
press(site.PreviewPrompt)
task.wait(4)
tap(ui.Proceed)
task.wait(.5)
assert(plot:FindFirstChild("f3") and p:GetAttribute("Cash")==360)
assert(plot.f1:GetAttribute("ReactionWU_se")==18 and plot:GetAttribute("PredictsDamage"))
return "PASS prompt blocked, inspect, cancel free, preview again and owner override 18 WU at 360 cash"
