-- Solo client after 022. Start with enough cash for exactly one more floor.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local dock = p.PlayerGui.QuickBuild.Dock
assert(dock:FindFirstChild("Auto"), "missing auto-crane")
for i = 1, 5 do
    local r = game.ReplicatedStorage.CommitFloor:InvokeServer("seed"..i, id, i, 120, nil, "structural")
    assert(r.code == "COMMITTED", r.code)
end
task.wait(.5)
assert(plot:GetAttribute("FloorCount") == 5 and p:GetAttribute("Cash") == 120)
assert(dock.Auto.Visible and dock.Auto.TextFits)

local b = dock.Auto
local input = game:GetService("UserInputService"):CreateVirtualInput()
local pos = b.AbsolutePosition + b.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset()
input:SendTouch(1, Enum.UserInputState.Begin, pos)
task.wait(.1)
input:SendTouch(1, Enum.UserInputState.End, pos)
local deadline = os.clock() + 25
repeat task.wait(.2) until (dock.Auto.Visible and dock.Auto.Text == "Resume") or os.clock() > deadline
local function paused()
    assert(plot:GetAttribute("FloorCount") == 6)
    assert(dock.Visible and dock.Auto.Visible and dock.Auto.Text == "Resume")
    assert(dock.Cancel.Text == "Stop" and dock.Quote.Text:find("Paused"))
    assert(not dock.Buy.Visible and not workspace:FindFirstChild("FloorPreview"))
    assert(p:GetAttribute("Cash") >= 0 and p:GetAttribute("Cash") < 120)
end
paused()
task.wait(7)
paused()
return "PASS paused at six floors", p:GetAttribute("Cash")
