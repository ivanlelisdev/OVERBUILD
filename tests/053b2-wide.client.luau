-- Client after 022 and two completed floors in 053b.
local plot = workspace.Plots[game.Players.LocalPlayer:GetAttribute("PlotId")]
local slab = plot.Foundation.Base.Slab
local function near(a,b)
    assert(math.abs(a-b)<.001, tostring(a).." expected "..b)
end
near(slab.Size.X,37.4)
near(slab.Size.Z,37.4)
assert(plot.ScaleSpawn.Position.Z > slab.Position.Z + slab.Size.Z/2)
for level = 1,2 do
    local f = plot["f"..level]
    near(f.Deck.Header.Size.X,34.8)
    near(f.Deck.Deck.Size.Z,29.2)
    near(f.Deck.Header.Position.Y,10*level+10.35)
    local shoes, bars = 0,0
    for _,part in f:GetDescendants() do
        if part.Name=="Shoe" then
            local v = part.Position-slab.Position
            near(math.abs(v.X),16)
            near(math.abs(v.Z),16)
            local corner = (v.Z>0 and "S" or "N")..(v.X>0 and "E" or "W")
            local column = plot.Foundation[corner].Column
            near(column.Position.X,part.Position.X)
            near(column.Position.Z,part.Position.Z)
            shoes += 1
        elseif part.Name:match("^Mullion1%d$") then
            bars += 1
        end
    end
    assert(shoes==4 and bars==24)
end
return "PASS two levels, aligned corners, 24 extra mullions each"
