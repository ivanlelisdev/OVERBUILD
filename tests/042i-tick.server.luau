-- Server after 022 and 038a-safe. Run once per measured client rate.
local plot=workspace.Plots[game.Players:GetPlayers()[1]:GetAttribute("PlotId")]
local health=require(game.ServerScriptService.SupportHealth)
local capacity=require(game.ServerScriptService.Capacity)
local expected,h=0,.1
repeat
    expected+=1
    h-=health.stepLoss(12/capacity(32,.6,h,1,nil,0),"concrete")
until h<=0 or expected>100
for _,post in plot.f1:GetDescendants() do
    if post.Name=="Post" then
        post:SetAttribute("Health",.1)
        post.Parent.Shoe:SetAttribute("OriginalQuality",.6)
    end
end
local deadline=time()+5
repeat task.wait() until plot:GetAttribute("DropSequence") or time()>deadline
local event=game.ServerStorage.DropHistory:Invoke(plot)[1]
assert(event.tick==expected,"expected step "..expected.." got "..event.tick)
assert(table.concat(event.failed,",")=="post/1/0/-1,post/1/0/0,post/1/1/-1,post/1/1/0")
assert(event.first==event.failed[1] and #event.survivors==0)
return {tick=event.tick,ids=event.failed,seed=event.seed}
