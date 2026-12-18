-- Fresh solo Play after 022. Set touch true for the simulated phone.
local touch = false
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local site = plot.Deck.FoundationSite
local dock = p.PlayerGui.QuickBuild.Dock
local input = game:GetService("UserInputService"):CreateVirtualInput()
local function press(b)
    assert(b.Visible and dock.Visible and b.TextFits, b.Name)
    local pos = b.AbsolutePosition + b.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset()
    if touch then
        input:SendTouch(1, Enum.UserInputState.Begin, pos)
        task.wait(.06)
        input:SendTouch(1, Enum.UserInputState.End, pos)
    else
        input:SendMousePosition(pos)
        input:SendMouseButton(pos, Enum.UserInputType.MouseButton1, true)
        task.wait(.06)
        input:SendMouseButton(pos, Enum.UserInputType.MouseButton1, false)
    end
end
local function waitUntil(check, message)
    local deadline = os.clock() + 10
    repeat task.wait() until check() or os.clock() > deadline
    assert(check(), message)
end
assert(p:GetAttribute("Cash") == 720)
local camera = workspace.CurrentCamera
camera.CameraType = Enum.CameraType.Scriptable
camera.CFrame = CFrame.lookAt(Vector3.new(-23, 9, -12), Vector3.new(-36, 4, -30))
task.wait(.5)
press(dock.Preview)
waitUntil(function() return site.ManualAlignment.Enabled end, "delivery")
-- Allow the proximity prompt to register after the crane seats.
task.wait(.6)
site.ManualAlignment:InputHoldBegin()
site.ManualAlignment:InputHoldEnd()
waitUntil(function() return dock.Buy.Text == "Drop" and dock.Buy.Visible end, "alignment")
task.wait(1.5)
press(dock.Buy)
waitUntil(function() return dock.Quote.Text:find("Missed") end, "miss")
assert(not plot:FindFirstChild("f1") and p:GetAttribute("Cash") == 720)
waitUntil(function() return site.ConfirmFloor.ActionText == "CENTER - Drop" end, "center")
task.wait(.16)
press(dock.Buy)
local f = assert(plot:WaitForChild("f1", 4), "retry")
assert(f:GetAttribute("OriginalQuality") == 1 and f:GetAttribute("PrecisionBonus") == 6)
assert(p:GetAttribute("Cash") == 606)
return {touch and "touch" or "mouse", dock.Buy.AbsoluteSize.Y, p:GetAttribute("Cash"), f:GetAttribute("OriginalQuality")}
