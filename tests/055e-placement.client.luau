-- Run at each indicated stop on a new solo plot, before the first rent tick.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local q=p.PlayerGui.QuickBuild
local balance=p:GetAttribute("Cash")
local guide=workspace:FindFirstChild("FoundationGuide")
local floor=plot:FindFirstChild("f1")
if not plot:FindFirstChild("Foundation") then
    assert(guide and balance==800 and not floor)
    for _,v in guide:GetChildren() do
        assert(v.Anchored and not v.CanCollide and not v.CanTouch and not v.CanQuery)
    end
    assert(q.PlaceFoundation.Visible~=q.FoundationReview.Visible)
    return q.FoundationReview.Visible and "Review $800" or "Start $800"
end
assert(not guide and not q.PlaceFoundation.Visible and not q.FoundationReview.Visible)
if floor then
    assert(plot:GetAttribute("FloorCount")==1 and not plot:FindFirstChild("f2"))
    assert(balance==600 and floor:GetAttribute("RecurringRent")==12)
    assert(p.PlayerGui.ExplorationHUD.Bar.Objective.Text:find("Office open",1,true))
    return "One operating office $600"
end
assert(balance==720)
local state=workspace.PlotCrane:GetAttribute("State")
if state=="Seated" then
    assert(q.Dock.Buy.Visible and q.Dock.LoadForecast.Visible and workspace:FindFirstChild("FloorPreview"))
    assert(q.Dock.Quote.Text:find("$120",1,true) and q.Dock.Quote.Text:find("+$12",1,true))
elseif state=="Delivering" then
    assert(not q.Dock.Buy.Visible and q.Dock.Cancel.Visible)
else
    assert(not workspace:FindFirstChild("FloorPreview"))
end
return state.." $720"
