-- Disposable solo Server only, after arming the client. Change mode per fresh session.
local mode="control"
assert(game:GetService("RunService"):IsStudio())
local player=game.Players:GetPlayers()[1]
local plot=workspace.Plots[player:GetAttribute("PlotId")]
local bay=plot.f1
local post=bay.Front.SteelBay.West.Post
local shoe=post.Parent.Shoe
local foot=plot.Foundation.SW
local column=foot.Column
assert(post:GetAttribute("ReactionWU")==30 and foot:GetAttribute("DemandWU")==30)
assert(player:GetAttribute("Cash")==120 and not plot:GetAttribute("DiagCase"))
local function now() return workspace:GetServerTimeNow() end
local start=now()
local function record(label)
    local line=string.format("%.3f %s %.3f %.3f %.4f %.4f %.4f %d",now()-start,label,
        post:GetAttribute("EffectiveCapacityWU") or 0,foot:GetAttribute("EffectiveCapacityWU") or 0,
        post:GetAttribute("Health") or 1,column:GetAttribute("Health") or 1,plot:GetAttribute("PeakUtilization") or 0,
        player:GetAttribute("Cash"))
    plot:SetAttribute("Trace",(plot:GetAttribute("Trace") or "")..line.."\n")
end
record("baseline")
plot:SetAttribute("DiagCase",mode)
local first=true
post:GetAttributeChangedSignal("Health"):Connect(function()
    if first and post:GetAttribute("Health")<.999 and time()>0 and now()-start>.1 then first=false record("wear") end
end)
plot:GetAttributeChangedSignal("FirstBrokenPost"):Once(function()
    record("break:"..tostring(plot:GetAttribute("FirstBrokenPost")))
end)
bay:GetAttributeChangedSignal("BraceStartedAt"):Connect(function()
    record(bay:GetAttribute("BraceStartedAt") and "brace" or "expiry")
end)
start=now()
plot:SetAttribute("DiagStart",start)
if mode=="foot" or mode=="footControl" then
    column:SetAttribute("Health",7/12)
elseif mode=="damage" or mode=="severe" then
    post:SetAttribute("Health",mode=="damage" and 7/12 or .25)
else
    shoe:SetAttribute("OriginalQuality",.75)
end
task.spawn(function()
    for _,t in {.08,.8,1.9,3,10,20,21,30,41} do
        repeat task.wait() until now()-start>=t
        record("sample")
    end
end)
return "running "..mode
