-- Server after 042d-build. Remove paths through the third floor only.
local plot = workspace.Plots[game.Players:GetPlayers()[1]:GetAttribute("PlotId")]
local frame = plot.f2.Deck.Deck.CFrame
assert(plot:GetAttribute("Power")==2 and plot:GetAttribute("Occupancy")==4)
for _,post in plot.f3:GetDescendants() do
    if post.Name=="Post" then post:SetAttribute("Health",0) end
end
task.wait(.8)
local history = game.ServerStorage.DropHistory:Invoke(plot)
assert(#history==1 and #history[1].slabs==2)
assert(history[1].slabs[1].key=="f3" and history[1].slabs[2].key=="f4")
assert(plot.Foundation:GetAttribute("TransferredWU")==34 and plot.f2.Deck.Deck.CFrame==frame)
assert(plot.f1:GetAttribute("HasGroundPath") and plot.f2:GetAttribute("HasGroundPath"))
assert(plot:GetAttribute("Power")==1 and plot:GetAttribute("Occupancy")==0)
return "PASS 3+4 separated, 1+2 carry 34 WU"
