-- Solo Client after 022. Surviving shop, home and office. Two homes and an office above cut.
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local r=game.ReplicatedStorage
for i,use in {"retail","residential","office","residential","residential","office"} do
    local quote=r.PreviewFloor:InvokeServer(id,i,use)
    local receipt=r.CommitFloor:InvokeServer("economy"..i,id,i,120,nil,use,quote.token)
    assert(receipt.code=="COMMITTED",receipt.code)
    task.wait(.3)
end
return p:GetAttribute("Cash")
