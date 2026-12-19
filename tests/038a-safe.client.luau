-- Solo Client after 022. Previews must not buy, reserve or modify the tower.
local r = game.ReplicatedStorage
local preview = assert(r:FindFirstChild("PreviewFloor"),"missing preview")
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
assert(preview:InvokeServer("other",1,"office").code == "FORBIDDEN")
for i=1,2 do
    local revision = plot:GetAttribute("SupportRevision")
    local cash = p:GetAttribute("Cash")
    local q = preview:InvokeServer(id,i,"generator")
    assert(q.code=="QUOTED" and not q.risky,q.code)
    assert(plot:GetAttribute("SupportRevision")==revision and p:GetAttribute("Cash")==cash)
    assert(not plot:FindFirstChild("f"..i))
    local result = r.CommitFloor:InvokeServer("safe"..i,id,i,120,nil,"generator",q.token)
    assert(result.code=="COMMITTED",result.code)
    task.wait(.3)
    assert(q.demand==i*6 and plot.f1:GetAttribute("ReactionWU_sw")==q.demand)
end
return "PASS read-only 6 and 12 WU quotes matched"
