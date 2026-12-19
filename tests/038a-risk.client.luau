-- Solo Client after 038a-risk server.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local r = game.ReplicatedStorage
local function quote()
    local q = r.PreviewFloor:InvokeServer(id,3,"generator")
    assert(q.code=="QUOTED" and q.risky and q.level==1 and q.side=="East",q.code)
    assert(q.previousDemand==12 and q.demand==18)
    return q
end
local function request(key,token)
    return r.CommitFloor:InvokeServer(key,id,3,120,nil,"generator",token).code
end
local q = quote()
assert(request("unquoted",nil)=="RISK_REQUIRED")
assert(r.ExtendEdge:InvokeServer(id,2,3,q.revision).code=="COMMITTED")
assert(request("old",q.token)=="STALE")
assert(r.ExtendEdge:InvokeServer(id,2,0,q.revision+1).code=="COMMITTED")
assert(not plot:FindFirstChild("f3") and p:GetAttribute("Cash")==480)
q = quote()
assert(request("approved",q.token)=="COMMITTED")
assert(request("approved",q.token)=="COMMITTED")
assert(request("approved","changed")=="REQUEST_CONFLICT")
task.wait(.3)
assert(plot.f1:GetAttribute("ReactionWU_se")==q.demand and p:GetAttribute("Cash")==360)
assert(math.abs(plot.f1:GetAttribute("PeakEdgeUtilization")-q.after)<1e-6)
return "PASS unquoted rejection, stale rejection, 18 WU and peak matched, one debit, retry"
