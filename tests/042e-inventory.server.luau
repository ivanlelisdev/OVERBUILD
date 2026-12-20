-- Solo Server after 042d-cut and 042d-use. Repeated solves and restoration.
local plot = workspace.Plots[game.Players:GetPlayers()[1]:GetAttribute("PlotId")]
local function check(count)
    assert(plot:GetAttribute("OperatingFloorCount")==count,"wrong operating inventory")
    assert(plot:GetAttribute("FloorCount")==4 and plot:GetAttribute("DropSequence")==1)
    for i=1,4 do
        local model = plot["f"..i]
        assert(model:GetAttribute("InOperatingInventory")==(i<=count))
        assert(model:GetAttribute("HasGroundPath")==(i<=count))
    end
    assert(plot:GetAttribute("Power")==1 and plot:GetAttribute("Occupancy")==0)
end
check(2)
plot.f1.Front.SteelBay.East.Post:SetAttribute("Health",.99)
task.wait(.3)
check(2)
for _,post in plot.f3:GetDescendants() do
    if post.Name=="Post" then post:SetAttribute("Health",1) end
end
task.wait(.4)
check(4)
assert(not plot.f3:GetAttribute("Open") and not plot.f4:GetAttribute("Enabled"))
return "PASS inventory 2,2,4 with no automatic restart or repeated drop"
