-- In solo Studio after building five offices.
assert(game:GetService("RunService"):IsStudio())
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local before=p:GetAttribute("TowerTitle")
assert(before=="Site Lead" and p:GetAttribute("TitleCount")==2)
for _,post in plot.f3:GetDescendants() do
    if post.Name=="Post" then post:SetAttribute("Health",0) end
end
task.wait(1)
assert(plot:GetAttribute("OperatingFloorCount")==2 and p:GetAttribute("TowerTitle")==before)
return {before,plot:GetAttribute("LostBayLevel"),p:GetAttribute("BestOperating")}
