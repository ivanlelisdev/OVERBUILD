-- Run before and after the 035j connections client check.
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local connected = plot.f1:GetAttribute("HasGroundPath")
for i = 1, 2 do
    local floor = plot["f"..i]
    assert(floor:GetAttribute("WeightWU") == 24)
    assert(floor:GetAttribute("VerticalLoadWU") == (connected and (3-i)*24 or nil))
    assert(floor:GetAttribute("LoadAboveWU") == (connected and (2-i)*24 or nil))
end
return connected and "PASS restored 48/24" or "PASS disconnected readings absent"
