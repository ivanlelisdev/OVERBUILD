local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local bar=p.PlayerGui.ExplorationHUD.Bar
local r=game.ReplicatedStorage
local function buy(i)
    local result=r.CommitFloor:InvokeServer("goal"..i,id,i,120,nil,"office")
    assert(result.code=="COMMITTED",result.code)
    return result
end
for i=1,3 do buy(i) end
task.wait(.6)
local money=p:GetAttribute("Cash")
local earned=p:GetAttribute("TowerTitle")
assert(earned=="Builder" and p:GetAttribute("TitleCount")==1,"Missing title or duplicate")
buy(3)
task.wait(.3)
assert(p:GetAttribute("Cash")==money and p:GetAttribute("TitleCount")==1)
return {money,earned,bar.Height.Text,bar.Objective.Text}
