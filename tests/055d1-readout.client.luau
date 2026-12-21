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
for _,v in gui.QuickBuild:GetChildren() do
    if v:IsA("GuiButton") and v.Visible then
        assert(separate(bar,v) and separate(bar.Evacuate,v),v.Name)
    end
end
assert(bar.Cash.Text == tostring(player:GetAttribute("Cash")))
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
    assert(bar.Income.Text==string.format("+%d / %ds",plot:GetAttribute("RecurringRent"),plot:GetAttribute("RentPeriod")))
    if peak>1 then
        assert(bar.StabilityTitle.Text==plot:GetAttribute("LocalStrainLocation"))
        assert(bar.Objective.Text=="Inspect the stressed bay")
    end
end
return "PASS "..tostring(bar.Parent.AbsoluteSize).." "..bar.Cash.Text.." "..bar.Income.Text.." "..bar.Stability.Text
