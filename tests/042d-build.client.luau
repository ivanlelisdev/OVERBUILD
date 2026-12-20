-- Fresh solo Client after 022. Two operating levels below the intended cut.
local id = game.Players.LocalPlayer:GetAttribute("PlotId")
local r = game.ReplicatedStorage
for level,use in {"generator","office","residential","generator"} do
    local q = r.PreviewFloor:InvokeServer(id,level,use)
    assert(q.code=="QUOTED",q.code)
    local result = r.CommitFloor:InvokeServer("mid"..level,id,level,120,nil,use,q.token)
    assert(result.code=="COMMITTED",result.code)
    task.wait(.35)
end
return "four levels"
