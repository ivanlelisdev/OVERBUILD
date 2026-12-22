local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local bar=p.PlayerGui.ExplorationHUD.Bar
local r=game.ReplicatedStorage
local goal=5
for i=(plot:GetAttribute("FloorCount") or 0)+1,goal do
    local q=r.PreviewFloor:InvokeServer(id,i,"office")
    assert(q.code=="QUOTED" and not q.risky,q.code)
    local key="stage"..i
    local result=r.CommitFloor:InvokeServer(key,id,i,120,nil,"office",q.token)
    assert(result.code=="COMMITTED",result.code)
    local retry=r.CommitFloor:InvokeServer(key,id,i,120,nil,"office",q.token)
    assert(retry.code=="COMMITTED" and retry.balance==result.balance)
    task.wait(.45)
end
return {bar.Height.Text,bar.ObjectiveTitle.Text,bar.Objective.Text,bar.Benefit.Text,p:GetAttribute("TitleCount"),plot:GetAttribute("PeakUtilization")}
