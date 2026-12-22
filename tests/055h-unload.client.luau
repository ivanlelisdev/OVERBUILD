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
local function apply(q)
    local first=call("Commit",q.kind,q.target,q.token)
    assert(first.code=="COMMITTED",first.code)
    local retry=call("Commit",q.kind,q.target,q.token)
    assert(retry.code=="COMMITTED" and retry.balance==first.balance)
    assert(first.charged==q.price and math.abs(plot:GetAttribute("PeakUtilization")-q.immediate.peak)<.0001)
    return first
end
local q=quote("Unload","f6")
assert(q.price==0 and q.refund==0 and q.powerLost==1 and q.after.peak==.9375)
local receipt=apply(q)
task.wait(.6)
assert(receipt.balance==0 and p:GetAttribute("Cash")==0 and not plot:FindFirstChild("f6"))
assert(plot:GetAttribute("Power")==5 and plot:GetAttribute("FloorCount")==5 and plot:GetAttribute("OperatingFloorCount")==5)
plot:SetAttribute("ExpectedPeak",q.after.peak)
return {q.after.peak,plot:GetAttribute("Power"),receipt.balance}
