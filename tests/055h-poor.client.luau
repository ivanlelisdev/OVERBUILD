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
local q=quote("Footing","base")
local result=call("Commit","Footing","base",q.token)
assert(result.code=="INSUFFICIENT_FUNDS",result.code)
assert(p:GetAttribute("Cash")==0 and plot:GetAttribute("PeakUtilization")>1)
return result.code
