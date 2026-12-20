-- Solo Server after 022 and two standard offices. Run paired Client observer first.
local plot = workspace.Plots[game.Players:GetPlayers()[1]:GetAttribute("PlotId")]
local function sever(floor)
    for _,part in floor:GetDescendants() do
        if part.Name=="Post" then part:SetAttribute("Health",0) end
    end
end
sever(plot.f2)
task.wait(.7)
assert(plot:GetAttribute("DropSequence")==1 and plot.f1:GetAttribute("HasGroundPath"),"missing upper event")
sever(plot.f1)
task.wait(.8)
assert(plot:GetAttribute("DropSequence")==2 and plot.Foundation:GetAttribute("TransferredWU")==0)
local history = game.ServerStorage.DropHistory:Invoke(plot)
local a,b = history[1],history[2]
assert(#history==2 and #a.slabs==1 and #b.slabs==1)
assert(a.slabs[1].key=="f2" and b.slabs[1].key=="f1" and a.tick<b.tick)
assert(a.direction==Vector3.zero and b.direction==Vector3.zero)
assert(a.revision<b.revision and b.at-a.at>=.6)
return {first=a.tick,second=b.tick,delta=b.at-a.at,seed=a.seed}
