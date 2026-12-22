local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local bar=p.PlayerGui.ExplorationHUD.Bar
local r=game.ReplicatedStorage
local panel=bar.Milestone
local last=panel.AbsolutePosition.Y
for _,field in {bar.Height,bar.ObjectiveTitle,bar.Objective,bar.Benefit} do
    assert(field.TextFits and field.AbsolutePosition.Y>=last-1,field.Name)
    last=field.AbsolutePosition.Y+field.AbsoluteSize.Y
    assert(field.AbsolutePosition.X+field.AbsoluteSize.X<=panel.AbsolutePosition.X+panel.AbsoluteSize.X)
end
assert(last<=panel.AbsolutePosition.Y+panel.AbsoluteSize.Y)
return {tostring(bar.AbsoluteSize),bar.Height.Text,bar.ObjectiveTitle.Text,bar.Objective.Text,bar.Benefit.Text}
