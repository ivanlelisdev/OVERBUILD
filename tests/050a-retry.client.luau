-- Solo Client after importing the claimed checkpoint into fresh Play.
local p = game.Players.LocalPlayer
local plot = workspace.Plots[p:GetAttribute("PlotId")]
local r = game.ReplicatedStorage.Recovery
local base, intact = plot.Foundation, plot.f1
local function check(cash, power)
    task.wait(.25)
    assert(p:GetAttribute("Cash")==cash, "balance")
    assert(plot:GetAttribute("Power")==power and plot:GetAttribute("OperatingFloorCount")==power)
    assert(plot.Foundation==base and plot.f1==intact and plot:GetAttribute("SolverVerified"))
    assert(plot:GetAttribute("SalvageDue")==0)
    local count=0
    for _,child in plot:GetChildren() do
        if child.Name:match("^f%d+$") then count+=1 end
    end
    assert(count==2)
end
check(510,1)
assert(plot:GetAttribute("LostBayLevel")==2 and not plot.f2:GetAttribute("HasGroundPath"))
assert(r:InvokeServer("Claim").code=="EMPTY")
check(510,1)
assert(r:InvokeServer("Quote",1).code=="STALE")
local q=r:InvokeServer("Quote",2)
assert(q.code=="QUOTED" and q.price==120)
local result=r:InvokeServer("Restore",2,q.revision)
assert(result.code=="RESTORED" and result.charged==q.price)
assert(r:InvokeServer("Restore",2,q.revision).code=="STALE")
assert(r:InvokeServer("Claim").code=="EMPTY")
check(390,2)
assert(not plot:GetAttribute("LostBayLevel") and plot.f2:GetAttribute("HasGroundPath"))
return "PASS EMPTY at 510, RESTORED 120, STALE retry, 390 cash, two live generators"
