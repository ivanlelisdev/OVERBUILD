-- Client at spawn, after 022, after first office and during 038a-risk.
local player = game.Players.LocalPlayer
local plot = workspace.Plots[player:GetAttribute("PlotId")]
local gui = player.PlayerGui
local bar = gui.ExplorationHUD.Bar
local function separate(a,b)
    local delta = b.AbsolutePosition-a.AbsolutePosition
    return delta.X>=a.AbsoluteSize.X or delta.Y>=a.AbsoluteSize.Y
        or -delta.X>=b.AbsoluteSize.X or -delta.Y>=b.AbsoluteSize.Y
end
for _,v in bar:GetChildren() do
    if v:IsA("TextLabel") then assert(v.TextFits,v.Name) end
end
local widgets={bar.Evacuate,bar.Milestone,bar.Capacity,bar.Cash,bar.Income,gui.AudioSettings.Toggle}
local quick=gui.QuickBuild
if quick.Dock.Visible and quick.Dock.Preview.Visible then table.insert(widgets,quick.Dock.Preview) end
for _,v in quick:GetChildren() do
    if v:IsA("GuiButton") and v.Visible then table.insert(widgets,v) end
end
for i,v in widgets do
    local pos=v.AbsolutePosition-bar.AbsolutePosition
    local corner=pos+v.AbsoluteSize
    assert(pos.X>=-1 and pos.Y>=-1 and corner.X<=bar.AbsoluteSize.X+1 and corner.Y<=bar.AbsoluteSize.Y+1,v.Name)
    if v:IsA("GuiButton") then assert(math.min(v.AbsoluteSize.X,v.AbsoluteSize.Y)>=44,v.Name) end
    for j=1,i-1 do
        assert(separate(v,widgets[j]),v.Name.." overlaps "..widgets[j].Name)
    end
end
assert(bar.Cash.Text == "$"..tostring(player:GetAttribute("Cash")))
local count = plot:GetAttribute("FloorCount") or 0
assert(bar.Height.Text:match("^"..count.." / "))
if count == 0 then
    local price = plot:FindFirstChild("Foundation") and game.ReplicatedStorage.CommitFloor:GetAttribute("FloorPrice")
        or game.ReplicatedStorage.PlaceFoundation:GetAttribute("Price")
    assert(bar.ObjectiveTitle.Text:find("$"..price,1,true))
else
    local peak = plot:GetAttribute("PeakUtilization")
    if (plot:GetAttribute("LostBayLevel") or math.huge)<=count then
        assert(bar.Stability.Text=="Disconnected")
        return "PASS lost bay"
    end
    assert(bar.Stability.Text:find(string.format("%.1f%%",100*peak),1,true))
    assert(bar.Progress:GetAttribute("Fraction")==peak)
    assert(bar.Income.Text==string.format("+$%d / %ds",plot:GetAttribute("RecurringRent"),plot:GetAttribute("RentPeriod")))
    if peak>1 then
        assert(bar.StabilityTitle.Text==plot:GetAttribute("LocalStrainLocation"))
        assert(bar.Objective.Text=="Inspect the stressed bay")
    end
end
return "PASS "..tostring(bar.Parent.AbsoluteSize).." "..bar.Cash.Text.." "..bar.Income.Text.." "..bar.Stability.Text
