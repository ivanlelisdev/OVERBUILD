-- Two standard offices. Fresh Play for each sign. Arm 042c-observe first.
local sign = 1
local plot = workspace.Plots[game.Players:GetPlayers()[1]:GetAttribute("PlotId")]
local lower = plot.f1
local x = lower.Deck.Deck.Position.X
local function sever(side)
    for _,post in lower:GetDescendants() do
        if post.Name=="Post" and (post.Position.X-x)*side>0 then post:SetAttribute("Health",0) end
    end
end
sever(sign)
task.wait(.1)
local moment = lower:GetAttribute("OutwardMomentXZ")
assert(moment.X*sign>0 and math.abs(moment.Y)<.001)
-- Let the wear loop break both remaining posts in one verified batch.
for _,post in lower:GetDescendants() do
    if post.Name=="Post" and (post.Position.X-x)*sign<0 then post:SetAttribute("Health",.001) end
end
task.wait(.45)
local history = game.ServerStorage.DropHistory:Invoke(plot)
local event = history[1]
assert(#history==1 and #event.slabs==2)
assert(event.direction.X*sign>.999,"fall did not follow moment")
assert(math.abs(event.pivot.X-x-8*sign)<.01)
return {moment=moment.X,axis=event.direction.X,pivot=event.pivot.X,seed=event.seed}
