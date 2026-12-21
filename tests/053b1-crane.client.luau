-- Run on Client after 022 and before 035. Check the projected slab and stay anchors.
local rig = workspace.PlotCrane
local plot = workspace.Plots[game.Players.LocalPlayer:GetAttribute("PlotId")]
local slab = plot.Foundation.Base.Slab
local mast, boom = rig.CraneMast, rig.CraneBoom
local pad = mast.Base.Pad
local gap = slab.Position.X - 18.7 - pad.Position.X - pad.Size.X/2
assert(math.abs(gap - .8) < .001)
assert(math.abs(pad.Position.Z - slab.Position.Z) < .001)
assert(math.abs(boom.Pivot.Seat.Position.X - pad.Position.X) < .001)
local count = 0
for _, rod in boom.Stays:GetChildren() do
    if rod.Name:match("^Stay") then
        local half = rod.CFrame.RightVector * rod.Size.X/2
        local cleat = boom.Stays["Cleat"..rod.Name:sub(5)]
        assert(math.abs((rod.Position-half).X - pad.Position.X) < .001)
        assert(math.abs((rod.Position+half).X - cleat.Position.X) < .001)
        assert(math.abs((rod.Position+half).Y - cleat.Position.Y) <= cleat.Size.Y/2)
        count += 1
    end
end
assert(count == 6)
return "PASS clearance and six stays"
