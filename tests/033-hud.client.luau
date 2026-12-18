-- Solo Studio Client after 022, before building a floor.
local player = game.Players.LocalPlayer
local gui = player.PlayerGui
local hud = gui.ExplorationHUD
local bar = hud.Bar
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local site = plot.Deck.FoundationSite
local function expect(cash, objective)
    assert(hud.Enabled and bar.Cash.Text == tostring(cash), bar.Cash.Text)
    assert(bar.Objective.Text == objective, bar.Objective.Text)
    assert(bar.Stability.Text == "Pending inspection")
end
local function press(prompt)
    assert(prompt.Enabled, prompt.Name)
    prompt:InputHoldBegin()
    prompt:InputHoldEnd()
    task.wait(.35)
end
local cam = workspace.CurrentCamera
cam.CameraType = Enum.CameraType.Scriptable
cam.CFrame = CFrame.lookAt(Vector3.new(-23,9,-12),Vector3.new(-36,4,-30))
task.wait(.4)
expect(720, "Preview floor 1")
for i = 1, 4 do press(site.FloorUse) end
assert(gui.StructuralInspection.Enabled and not hud.Enabled)
press(site.FloorUse)
expect(720, "Preview floor 1")
press(site.PreviewPrompt)
expect(720, "Wait for the crane")
task.wait(3.6)
expect(720, "Confirm or cancel")
press(site.ConfirmFloor)
expect(600, "Wait for return")
task.wait(3.6)
expect(600, "Preview floor 2")
task.wait(7)
expect(612, "Preview floor 2")
cam.CameraType = Enum.CameraType.Custom
return "PASS quote handoff, crane objectives, purchase and office rent"
