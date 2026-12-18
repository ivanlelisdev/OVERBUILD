-- Fresh solo Client after 022. Keep the entrance in view.
local cam=workspace.CurrentCamera
cam.CameraType=Enum.CameraType.Scriptable
cam.CFrame=CFrame.lookAt(Vector3.new(-23,9,-12),Vector3.new(-36,4,-30))
local plot=workspace.Plots["plot-1"]
local site=plot.Deck.FoundationSite
task.wait(.3)
local function press(p)
 assert(p.Enabled,p.Name)
 p:InputHoldBegin() p:InputHoldEnd() task.wait(.3)
end
for i=1,4 do press(site.FloorUse) end
local player = game.Players.LocalPlayer
local screen = player.PlayerGui.StructuralInspection
local card = screen.Frame
assert(screen.Enabled and card.Heading.Text:find("120 cash"))
assert(card.Weight.Text:find("+16 WU", 1, true))
assert(card.Capacity.Text:find("Base post capacity   +32 WU", 1, true))
assert(card.Margin.Text:find("+16 WU", 1, true))
press(site.PreviewPrompt)
task.wait(3.7)
assert(screen.Enabled and site.ConfirmFloor.Enabled)
press(site.PreviewPrompt)
task.wait(3.7)
assert(player:GetAttribute("Cash") == 720 and not plot:FindFirstChild("f1"))
assert(not plot.Foundation:GetAttribute("PostCapacityWU"))
local function buy(key, price)
    return game.ReplicatedStorage.CommitFloor:InvokeServer(key, plot.Name, 1, price, nil, "structural")
end
assert(buy("low", 119).code == "PRICE_CHANGED")
assert(buy("low", 120).code == "REQUEST_CONFLICT")
assert(buy("high", 121).code == "PRICE_CHANGED")
assert(player:GetAttribute("Cash") == 720 and not plot:FindFirstChild("f1"))
local receipt = buy("ok", 120)
assert(receipt.charged == 120 and receipt.balance == 600)
assert(buy("ok", 120).balance == 600)
task.wait(.4)
assert(player:GetAttribute("Cash") == 600)
assert(plot.Foundation:GetAttribute("PostCapacityWU") == 160)
assert(card.Capacity.Text:find("F1 post capacity   +32 WU", 1, true))
press(site.FloorUse)
assert(screen.Enabled and not card.Margin.Visible)
press(site.FloorUse)
assert(not screen.Enabled)
cam.CameraType = Enum.CameraType.Custom
return "PASS preview, cancel, stale prices, replay, correct lower group and inspection"
