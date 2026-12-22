-- Client after 055j-brace. Match damage mode in 055h-load.
local mode="damage"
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
assert(api:InvokeServer("Quote","other","Footing","base").code=="FORBIDDEN")
local kind=mode=="column" and "Rework" or mode=="damage" and "Repair" or "Footing"
local target=kind=="Footing" and "base" or "f1/sw"
local before=p:GetAttribute("Cash")
local cancel=quote(kind,target)
assert(call("Cancel",kind,target,cancel.token).code=="CANCELLED")
assert(call("Commit",kind,target,cancel.token).code=="STALE" and p:GetAttribute("Cash")==before)
assert(plot.f1.Front.SteelBay.West.Post:FindFirstChild("TemporaryShore"))
if mode~="foot" then
    local wrong=quote("Footing","base")
    assert(wrong.after.peak>1 and wrong.after.level==1)
    assert(call("Commit","Footing","base",wrong.token).code=="WRONG_TARGET")
    assert(p:GetAttribute("Cash")==before)
end
local q=quote(kind,target)
assert(q.after.peak<1 and q.current.peak<=1.3)
local post=plot.f1.Front.SteelBay.West.Post
assert(post:FindFirstChild("FaultBand") and not post:FindFirstChild("RepairSleeve"))
local receipt=apply(q)
task.wait(.2)
assert(post:FindFirstChild("RepairSleeve") and not post:FindFirstChild("FaultBand"))
assert(before-p:GetAttribute("Cash")==q.price)
plot:SetAttribute("ExpectedPeak",q.after.peak)
return {kind=kind,price=q.price,component=q.component,current=q.current.peak,immediate=q.immediate.peak,after=q.after.peak,balance=receipt.balance}
