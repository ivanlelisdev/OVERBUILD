-- Solo client after 022 and 038a-safe. Repeat in a fresh session with 045-upgrade.
local id=game.Players.LocalPlayer:GetAttribute("PlotId")
local r=game.ReplicatedStorage
for level=3,4 do
    local q=r.PreviewFloor:InvokeServer(id,level,"generator")
    assert(q.code=="QUOTED" and not q.risky,q.code)
    local receipt=r.CommitFloor:InvokeServer("quake"..level,id,level,120,nil,"generator",q.token)
    assert(receipt.code=="COMMITTED",receipt.code)
    task.wait(.35)
end
return "four generators"
