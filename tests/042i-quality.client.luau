-- Solo Client after 022 and 026-alignment. Compare a precise and standard office.
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local second=game.ReplicatedStorage.CommitFloor:InvokeServer("standard",id,2,120,nil,"office")
assert(second.code=="COMMITTED")
task.wait(.4)
assert(plot.f1:GetAttribute("PrecisionBonus")==6 and plot.f2:GetAttribute("PrecisionBonus")==0)
for _,model in {plot.f1,plot.f2} do
    assert(model:GetAttribute("OriginalQuality")==1)
    assert(model.Front.SteelBay.East.Post:GetAttribute("EffectiveCapacityWU")==32)
end
return "T15 precise and standard 32 WU, bonus 6 vs 0"
