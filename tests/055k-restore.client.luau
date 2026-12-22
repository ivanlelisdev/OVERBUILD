local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local bar=p.PlayerGui.ExplorationHUD.Bar
local r=game.ReplicatedStorage
local api=r.Recovery
local claim=api:InvokeServer("Claim")
assert(claim.code=="PAID")
for i=3,5 do
    local q=api:InvokeServer("Quote",i)
    assert(q.code=="QUOTED",q.code)
    local result=api:InvokeServer("Restore",i,q.revision)
    assert(result.code=="RESTORED",result.code)
    task.wait(.4)
end
assert(p:GetAttribute("TitleCount")==2 and p:GetAttribute("BestOperating")==5)
return {bar.Height.Text,bar.Objective.Text,p:GetAttribute("TowerTitle"),claim.amount}
