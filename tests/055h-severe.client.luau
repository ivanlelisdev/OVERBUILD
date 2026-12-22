-- Solo Client. See docs/visual-prototypes/055h for setup and timing.
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local r=game.ReplicatedStorage
local api=assert(r:FindFirstChild("Intervention"))
local function call(action,kind,target,token)
    return api:InvokeServer(action,id,kind,target,token)
end
local function quote(kind,target)
    local q=call("Quote",kind,target)
    assert(q.code=="QUOTED",q.code)
    return q
end
local post=plot.f1.Front.SteelBay.West.Post
local q=quote("Repair","f1/sw")
task.wait(.55)
local result=call("Commit",q.kind,q.target,q.token)
assert(result.code=="STALE",result.code)
task.wait(4)
local late=call("Quote",q.kind,q.target)
assert(late.code=="INELIGIBLE" and p:GetAttribute("Cash")==120)
assert(not post.Parent and plot:GetAttribute("FirstBrokenPost")==q.component)
return {result.code,late.code,q.component}
