-- Fresh Client after 022. Confirm a safe office through the normal prompt.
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

press(site.PreviewPrompt)
task.wait(4)
local ui=p.PlayerGui.QuickBuild

local forecast = ui.Dock.LoadForecast
assert(forecast.Visible and forecast.TextFits and forecast.Text:find("2.5 WU",1,true))
assert(not ui.RiskPreview.Visible and p:GetAttribute("Cash")==720)
press(site.ConfirmFloor)
task.wait(.5)
assert(plot.f1:GetAttribute("ReactionWU_sw")==2.5)
assert(plot.Foundation.SW:GetAttribute("DemandWU")==2.5)
assert(p:GetAttribute("Cash")==600)
return "PASS safe office forecast 2.5 WU, matched post and footing, one debit"
