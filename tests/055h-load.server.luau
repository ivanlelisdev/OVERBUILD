-- Solo Server after 055g setup. Select the same mode in both tests.
local mode="column"
assert(game:GetService("RunService"):IsStudio())
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local post=plot.f1.Front.SteelBay.West.Post
if mode=="column" then post.Parent.Shoe:SetAttribute("OriginalQuality",.75)
elseif mode=="damage" then post:SetAttribute("Health",7/12)
elseif mode=="foot" then plot.Foundation.SW.Column:SetAttribute("Health",7/12)
elseif mode=="severe" then post:SetAttribute("Health",.25)
elseif mode=="poor" then
    p:SetAttribute("Cash",0)
    plot.Foundation.SW.Column:SetAttribute("Health",7/12)
else error("unknown mode") end
task.wait(.05)
return plot:GetAttribute("PeakUtilization")
