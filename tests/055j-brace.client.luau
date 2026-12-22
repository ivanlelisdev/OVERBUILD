local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local m=plot.f1
local post=m.Front.SteelBay.West.Post
local result=game.ReplicatedStorage.BraceBay:InvokeServer(plot.Name,1,plot:GetAttribute("SupportRevision"))
if result=="STALE" then
    result=game.ReplicatedStorage.BraceBay:InvokeServer(plot.Name,1,plot:GetAttribute("SupportRevision"))
end
assert(result=="BRACED",result)
task.wait(.28)
local count=0
for _,item in m:GetDescendants() do
    if item.Name=="TemporaryShore" then
        count+=1
        local pin=item.Pin.Position
        local endPoint=item.Cleat.Position
        assert(math.abs(endPoint.X-plot.Deck.Position.X)<math.abs(pin.X-plot.Deck.Position.X))
        for _,v in item:GetChildren() do assert(v.Anchored and not v.CanCollide and not v.CanQuery and not v.CanTouch) end
    end
end
assert(count==4,count)
return {count,m:GetAttribute("StabilityClass"),plot:GetAttribute("PeakUtilization")}
