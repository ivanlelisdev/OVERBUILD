-- Client with the lab open in its original state. Use simulated landscape touch.
local p = game.Players.LocalPlayer
local lab = p.PlayerGui.SupportLab
local panel = lab.Panel
local bay = panel.View.f1
local frame = bay.Front.SteelBay
local original = frame.East
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local live = plot.f1.Front.SteelBay.East
local poses = {}
for _, part in bay:GetDescendants() do
    if part:IsA("BasePart") then poses[part] = part.CFrame end
end
local input = game:GetService("UserInputService"):CreateVirtualInput()
local function tap(button)
    local pos = button.AbsolutePosition + button.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset()
    input:SendTouch(1, Enum.UserInputState.Begin, pos)
    task.wait(.1)
    input:SendTouch(1, Enum.UserInputState.End, pos)
    task.wait(.3)
end
local function checkLive()
    assert(plot.f1.Front.SteelBay.East == live and live ~= original)
    assert(plot.f1:GetAttribute("PostCapacityWU") == 128)
    assert(plot:GetAttribute("SupportRevision") == 1 and p:GetAttribute("Cash") == 600)
end
local function checkMissing()
    assert(not frame:FindFirstChild("East") and original.Parent == lab.Parked)
    assert(bay:GetAttribute("PostCapacityWU") == 96 and panel.Toggle.Text == "Undo")
    assert(panel.Toggle.TextFits and panel.Rating.TextFits and panel.Title.TextFits)
    for part, pose in poses do
        assert(part:IsDescendantOf(bay) == not part:IsDescendantOf(original))
        assert(part.CFrame == pose)
    end
    checkLive()
end
for _ = 1, 2 do
    tap(panel.Toggle)
    checkMissing()
    tap(panel.Toggle)
    assert(frame.East == original and original.Shoe:GetAttribute("SocketId") == "f1/se")
    assert(original.Shoe:GetAttribute("ComponentId") == "post/1/1/0")
    assert(bay:GetAttribute("PostCapacityWU") == 128)
    for part, pose in poses do assert(part:IsDescendantOf(bay) and part.CFrame == pose) end
    checkLive()
end
tap(panel.Toggle)
checkMissing()
tap(panel.Close)
assert(not p.PlayerGui:FindFirstChild("SupportLab") and original.Parent == nil)
checkLive()
return "PASS two reversals, exact parts and poses, close during removal, live bay intact"
